// mendokusai! — a little motion, then calm.
(() => {
  const root = document.documentElement;
  const calm = matchMedia("(prefers-reduced-motion: reduce)").matches;
  const systemDark = matchMedia("(prefers-color-scheme: dark)");

  const SHOCK_MS = 3200;
  const SWEEP_MS = 1800;
  const SWEEP_MIN_MS = 60_000;
  const SWEEP_MAX_MS = 240_000;

  // ---- Theme ------------------------------------------------------------

  const store = {
    get: (k, s = localStorage) => { try { return s.getItem(k); } catch { return null; } },
    set: (k, v, s = localStorage) => { try { s.setItem(k, v); } catch {} },
  };

  const mutedTheme = () => store.get("theme") || (systemDark.matches ? "dark" : "light");

  // ---- Sequins ---------------------------------------------------------

  let banner = null;
  let tileReady = false;

  const VEILS = { dark: "rgba(40,42,54,.22)", light: "rgba(247,245,251,.08)", obnoxious: null };

  function sequinsFor(theme) {
    banner?.setMode(theme === "obnoxious" ? "obnoxious" : "calm", VEILS[theme]);
    if (theme === "obnoxious" && !tileReady && window.Sequins) {
      // Same generator as the banner, so the page and the banner match.
      const t = Sequins.tile(11);
      root.style.setProperty("--sequin-tile", `url(${t.url})`);
      root.style.setProperty("--sequin-tile-size", `${t.width}px ${t.height}px`);
      tileReady = true;
    }
  }

  function applyTheme(theme) {
    root.dataset.theme = theme;
    document.querySelectorAll("[data-set-theme]").forEach((b) => {
      b.setAttribute("aria-pressed", String(b.dataset.setTheme === theme));
    });
    sequinsFor(theme);
  }

  function settle() {
    if (!("shock" in root.dataset)) return;
    delete root.dataset.shock;
    store.set("shocked", "1", sessionStorage);
    applyTheme(mutedTheme());
    banner?.ripple(); // one last flourish as it calms down
  }

  // ---- Docking ----------------------------------------------------------

  function watchHero() {
    const hero = document.querySelector("[data-hero]");
    if (!hero) return;
    new IntersectionObserver(
      ([entry]) => document.body.classList.toggle("is-docked", !entry.isIntersecting),
      { threshold: 0, rootMargin: "-40px 0px 0px 0px" }
    ).observe(hero);
  }

  // ---- Menu (🍔 / 🍽️) ---------------------------------------------------

  function wireMenu() {
    const dock = document.querySelector("[data-dock]");
    const button = document.querySelector("[data-menu-button]");
    if (!dock || !button) return;
    const set = (open) => {
      button.setAttribute("aria-expanded", String(open));
      dock.toggleAttribute("data-open", open);
    };
    button.addEventListener("click", () => set(button.getAttribute("aria-expanded") !== "true"));
    document.addEventListener("keydown", (e) => e.key === "Escape" && set(false));
  }

  // ---- Shimmer: one sweep at a random 1–4 minute interval ----------------

  function scheduleSweep() {
    const wait = SWEEP_MIN_MS + Math.random() * (SWEEP_MAX_MS - SWEEP_MIN_MS);
    setTimeout(() => {
      if (!document.hidden && root.dataset.theme !== "obnoxious") {
        root.classList.add("is-sweeping");
        banner?.ripple();
        setTimeout(() => root.classList.remove("is-sweeping"), SWEEP_MS + 100);
      }
      scheduleSweep();
    }, wait);
  }

  // ---- Doodles: strokes draw themselves in -------------------------------

  function wireDoodles() {
    const doodles = document.querySelectorAll("[data-doodle]");
    if (!doodles.length || calm) return;

    doodles.forEach((fig) => {
      const strokes = [...fig.querySelectorAll("svg path, svg polyline, svg line")].filter((el) => {
        const s = getComputedStyle(el);
        return s.stroke && s.stroke !== "none" && typeof el.getTotalLength === "function";
      });
      if (!strokes.length) return;

      const total = strokes.length;
      strokes.forEach((el, i) => {
        const len = Math.ceil(el.getTotalLength()) + 1;
        el.dataset.draw = "";
        el.style.setProperty("--len", len);
        // Spread the drawing over ~1.6s no matter how many strokes there are.
        el.style.setProperty("--delay", `${(i / total) * 1.6}s`);
        el.style.setProperty("--dur", `${Math.min(0.9, Math.max(0.2, len / 600))}s`);
      });
      fig.classList.add("is-drawable");
    });

    const io = new IntersectionObserver(
      (entries) => {
        entries.forEach((e) => {
          if (e.isIntersecting) {
            e.target.classList.add("is-drawn");
            io.unobserve(e.target);
          }
        });
      },
      { threshold: 0.35 }
    );
    document.querySelectorAll(".doodle.is-drawable").forEach((d) => io.observe(d));
  }

  // ---- Boot -------------------------------------------------------------

  document.addEventListener("DOMContentLoaded", () => {
    const canvas = document.querySelector("[data-sequins]");
    if (canvas && window.Sequins) banner = Sequins.banner(canvas, { still: calm, missing: 3 });

    applyTheme(root.dataset.theme);

    document.querySelectorAll("[data-set-theme]").forEach((b) => {
      b.addEventListener("click", () => {
        settle();
        store.set("theme", b.dataset.setTheme);
        applyTheme(b.dataset.setTheme);
      });
    });

    systemDark.addEventListener("change", () => {
      if (!store.get("theme") && !("shock" in root.dataset)) applyTheme(mutedTheme());
    });

    if ("shock" in root.dataset) setTimeout(settle, SHOCK_MS);

    watchHero();
    wireMenu();
    wireDoodles();
    if (!calm) scheduleSweep();

    console.log("%cmendokusai! 🗿", "font: 2em Cookie, cursive; color: #ff79c6");
  });
})();
