// Generated sequin fabric. Flat discs in rows; each has a "facet" (how readily
// it catches light). Light arrives as ripples (a band that sweeps across, and
// only well-angled sequins in it flare) and, when obnoxious, random twinkles.
// A few sequins are missing, always the same ones, like a well-loved jacket.
window.Sequins = (() => {
  const LEVELS = 24;
  const SHADOW = [70, 0, 42];
  const LIT = [236, 22, 150];
  const GLINT = [255, 236, 250];
  const FABRIC = "#0a0006";

  const mix = (a, b, t) => a.map((v, i) => Math.round(v + (b[i] - v) * t));

  // Tiny seeded PRNG so the fabric (and its missing sequins) is the same every visit.
  function rng(seed) {
    return () => {
      seed |= 0;
      seed = (seed + 0x6d2b79f5) | 0;
      let t = Math.imul(seed ^ (seed >>> 15), 1 | seed);
      t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
      return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
    };
  }

  function sprite(size, dpr, level) {
    const d = Math.ceil(size * dpr);
    const c = document.createElement("canvas");
    c.width = c.height = d + 2;
    const g = c.getContext("2d");
    const r = d / 2, cx = r + 1, cy = r + 1;
    const base = mix(SHADOW, LIT, Math.min(1, level * 1.5));
    const hot = mix(base, GLINT, Math.max(0, level - 0.45) / 0.55);

    // A flat mirror: gentle linear sheen, not a sphere.
    const grad = g.createLinearGradient(cx - r, cy - r, cx + r, cy + r);
    grad.addColorStop(0, `rgb(${hot})`);
    grad.addColorStop(0.5, `rgb(${mix(hot, base, 0.6)})`);
    grad.addColorStop(1, `rgb(${mix(base, [30, 0, 20], 0.35)})`);
    g.fillStyle = grad;
    g.beginPath(); g.arc(cx, cy, r, 0, Math.PI * 2); g.fill();

    g.lineWidth = Math.max(1, dpr * 0.8);
    g.strokeStyle = "rgba(8,0,6,.7)";
    g.beginPath(); g.arc(cx, cy, r - g.lineWidth / 2, 0, Math.PI * 2); g.stroke();
    g.strokeStyle = `rgba(255,220,240,${0.15 + level * 0.6})`;
    g.beginPath(); g.arc(cx, cy, r - g.lineWidth * 1.5, Math.PI * 1.05, Math.PI * 1.6); g.stroke();

    g.fillStyle = "rgba(10,0,8,.75)";
    g.beginPath(); g.arc(cx, cy - r * 0.62, Math.max(0.6, r * 0.1), 0, Math.PI * 2); g.fill();
    return c;
  }

  const spritesFor = (size, dpr) =>
    Array.from({ length: LEVELS }, (_, i) => sprite(size, dpr, i / (LEVELS - 1)));

  const steps = (size) => ({ x: size * 0.98, y: size * 0.86 });

  // Where a missing sequin was: dark fabric and two loose threads.
  function drawMissing(ctx, x, y, size) {
    const r = size / 2;
    ctx.strokeStyle = "rgba(255,150,210,.35)";
    ctx.lineWidth = 0.6;
    ctx.beginPath();
    ctx.moveTo(x + r * 0.8, y + r * 0.35); ctx.lineTo(x + r * 1.15, y + r * 0.6);
    ctx.moveTo(x + r * 1.05, y + r * 0.3); ctx.lineTo(x + r * 0.9, y + r * 0.75);
    ctx.stroke();
  }

  // ---- The banner -------------------------------------------------------

  function banner(canvas, opts = {}) {
    const ctx = canvas.getContext("2d");
    const missingCount = opts.missing ?? 3;
    let size, dpr, w, h, cells, sprites, step;
    let mode = "calm";
    let veil = "rgba(0,0,0,0)";
    const ripples = [];
    let running = false;
    let visible = true;
    let last = 0;

    function layout() {
      size = parseFloat(getComputedStyle(canvas).getPropertyValue("--sequin-size")) || 11;
      dpr = Math.min(2, window.devicePixelRatio || 1);
      w = canvas.clientWidth; h = canvas.clientHeight;
      canvas.width = Math.round(w * dpr); canvas.height = Math.round(h * dpr);
      step = steps(size);
      const cols = Math.ceil(w / step.x) + 2, rows = Math.ceil(h / step.y) + 1;
      const rand = rng(20161201);
      cells = [];
      for (let y = 0; y < rows; y++) {
        for (let x = 0; x < cols; x++) {
          cells.push({
            x: x * step.x + (y % 2 ? step.x / 2 : 0) - step.x,
            y: y * step.y - step.y / 3,
            facet: rand() ** 2.2,
            base: 0.2 + rand() * 0.4,
            glow: 0,
            missing: false,
          });
        }
      }
      // Missing sequins: seeded, kept to the visible middle rows.
      const pick = rng(42);
      for (let i = 0; i < missingCount; i++) {
        const row = 1 + Math.floor(pick() * Math.max(1, rows - 2));
        const col = 2 + Math.floor(pick() * Math.max(1, Math.min(cols, 140) - 4));
        const cell = cells[row * cols + col];
        if (cell) cell.missing = true;
      }
      sprites = spritesFor(size, dpr);
      draw();
    }

    function draw() {
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
      ctx.fillStyle = FABRIC;
      ctx.fillRect(0, 0, w, h);
      const d = size + 2 / dpr;
      for (const c of cells) {
        if (c.missing) { drawMissing(ctx, c.x, c.y, size); continue; }
        const level = Math.min(1, c.base + c.glow);
        ctx.drawImage(sprites[Math.round(level * (LEVELS - 1))], c.x, c.y, d, d);
      }
      ctx.fillStyle = veil;
      ctx.fillRect(0, 0, w, h);
    }

    function tick(now) {
      const dt = Math.min(50, now - last); last = now;
      const wild = mode === "obnoxious";
      if (wild && Math.random() < dt / 1400) ripple();
      for (const r of ripples) r.x += r.speed * dt;
      while (ripples.length && ripples[0].x > w + 300) ripples.shift();

      let lit = false;
      const decay = Math.pow(0.9965, dt * (wild ? 1.4 : 1));
      for (const c of cells) {
        if (c.missing) continue;
        if (wild && Math.random() < 0.05 * c.facet * dt / 16) c.glow = Math.max(c.glow, 0.6 + Math.random() * 0.4);
        for (const r of ripples) {
          const band = c.x + c.y * r.tilt - r.x;
          if (Math.abs(band) < r.width && c.facet > 0.25) c.glow = Math.max(c.glow, c.facet * (1 - Math.abs(band) / r.width));
        }
        c.glow *= decay;
        if (c.glow > 0.01) lit = true; else c.glow = 0;
      }
      draw();

      if (visible && !document.hidden && (wild || ripples.length || lit)) {
        requestAnimationFrame(tick);
      } else {
        running = false;
      }
    }

    function wake() {
      if (running || opts.still) return;
      running = true;
      last = performance.now();
      requestAnimationFrame(tick);
    }

    function ripple() {
      if (opts.still) return;
      ripples.push({ x: -150, speed: 0.7 + Math.random() * 0.5, tilt: (Math.random() - 0.5) * 0.8, width: size * 4 });
      wake();
    }

    function setMode(next, nextVeil) {
      mode = next;
      veil = nextVeil || "rgba(0,0,0,0)";
      if (mode === "obnoxious") wake(); else draw();
    }

    new IntersectionObserver(([e]) => { visible = e.isIntersecting; if (visible && mode === "obnoxious") wake(); }).observe(canvas);
    document.addEventListener("visibilitychange", () => { if (!document.hidden && mode === "obnoxious") wake(); });
    let resizeTimer;
    addEventListener("resize", () => { clearTimeout(resizeTimer); resizeTimer = setTimeout(layout, 120); });

    layout();
    return { ripple, setMode };
  }

  // ---- A seamless tile for page backgrounds ------------------------------

  function tile(size, opts = {}) {
    const dpr = Math.min(2, window.devicePixelRatio || 1);
    const step = steps(size);
    const cols = 16, rows = 16; // even rows keep the stagger seamless
    const W = cols * step.x, H = rows * step.y;
    const c = document.createElement("canvas");
    c.width = Math.round(W * dpr); c.height = Math.round(H * dpr);
    const ctx = c.getContext("2d");
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    ctx.fillStyle = FABRIC;
    ctx.fillRect(0, 0, W, H);
    const sprites = spritesFor(size, dpr);
    const d = size + 2 / dpr;
    for (let y = -1; y <= rows; y++) {
      for (let x = -1; x <= cols; x++) {
        // same value for wrapped copies so the edges match
        const wy = (y + rows) % rows, wx = (x + cols) % cols;
        const r = rng(wy * 997 + wx * 31 + 7)();
        const level = 0.15 + r * 0.45 + (r > 0.94 ? 0.35 : 0);
        ctx.drawImage(sprites[Math.round(Math.min(1, level) * (LEVELS - 1))],
          x * step.x + (wy % 2 ? step.x / 2 : 0) - step.x / 2, y * step.y - step.y / 3, d, d);
      }
    }
    return { url: c.toDataURL("image/png"), width: W, height: H };
  }

  return { banner, tile };
})();
