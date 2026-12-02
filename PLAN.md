# A Decade Later — site plan

The 2016 page (React 15 + Typist + GIF roulette) gets rebuilt as a small engineer's blog that keeps the voice. Primary reader is me; secondary is employers. Build it once, then let it run forever.

## Stack & deploy

- **Tableau** (Elixir static site generator) → plain HTML.
- GitHub Action builds and deploys to **`mendokusai.github.io`**. Later: point `ryanpauley.com` at it (CNAME + DNS, done by hand).
- Elixir / Erlang pinned in `.tool-versions`.
- The React 15 / webpack 1 toolchain is removed. One PR from `feature/a-decade-later` to `master`.
- **Manual step:** repo Settings → Pages → Source → "GitHub Actions".

## Posts

- Drop a file in `_posts/YYYYMMDD-slug.md`. It shows up at the top of Latest.
- Frontmatter:
  ```yaml
  title: A Decade Later
  date: 2026-12-01 09:00
  tags: [elixir, meta]
  summary: optional, used in lists and RSS
  draft: true   # optional; drafts never publish
  ```
- The frontmatter `date` is the source of truth (not filename, not git). Newest first.
- URL: `/post/:slug`.
- Full-text RSS, syntax highlighting that follows the theme, reading time, Open Graph cards, sitemap.

## Pages

| Nav | What |
|---|---|
| **Latest** (home) | Masthead, tag chips (shown once ≥2 tags exist), every post newest first. No pagination until ~30 posts. |
| **Manifesto** | Manifesto first (big numbered tenets), then *About This Guy*, then *The Quotidian* (résumé-ish facts, contact). I write the words. |
| **Sightings** | Talks, podcasts, guest posts, etc. Data in `_data/sightings.yml`, newest first, emoji per kind (🎤 🎧 📝). |

Also: `/tags` index + `/tags/:tag`, and `/2016`, the old site preserved as a museum piece.

Footer: email `info@ryanpauley.com`, GitHub `mendokusai`, Bluesky `ryanpauley.bsky.social`, LinkedIn `ryanpauley5000`, RSS, "the old site".

Launch post: "A Decade Later", drafted with `draft: true`.

## Look

- **Palette** (Dracula-adjacent):
  - Dark: near-black purple `#282a36`, magenta `#ff79c6` highlight, yellow `#f1fa8c` contrast.
  - Light: inverted. Magenta deepened for contrast; yellow becomes a highlighter background, never text.
  - Obnoxious: full saturation, sequins everywhere.
- **Fonts** (self-hosted):
  - **Cookie**: the wordmark only (baseball-logo style, stroke outline + tail swash) and doodle captions.
  - **Inter**: headings + body.
  - **Departure Mono**: nav, dates, tags, code, toggles. This is the 8-bit nod.
- **Controls**: theme toggle ☀️ / 🌙 / 🗿 (obnoxious). Mobile menu 🍔 / 🍽️. Optional blinking 🗿 cursor. Cut anything that's too much.

## Masthead & motion

- Hero: "mendokusai!" in Cookie over the magenta sequin texture.
- On scroll (desktop) the hero shrinks and docks into a left sidebar with the nav. On mobile it docks into a slim top bar. Inner pages start docked.
- Experiment, easy to cut: when docked, sequins fill the letterforms (`background-clip: text`).
- The shimmer is a light sweep built in code over a **still** texture (not an animated GIF):
  - First load: obnoxious shock, then it settles into muted light/dark following `prefers-color-scheme`. Choice saved in `localStorage`.
  - Docked: still, with one sweep at a random 1–4 min interval. Paused when the tab is hidden.
  - Obnoxious mode: continuous.
  - `prefers-reduced-motion`: no shock, no shimmer.
- Placeholder CSS texture until the real one exists.

### Texture prompt (for the image generator)

> Seamless tileable texture, 2048×2048, top-down macro photograph of real hot-magenta metallic sequins sewn onto fabric. Sequins overlap loosely and slightly irregularly, each tilted at a slightly different angle so individual discs range from deep shadowed magenta to bright reflective pink — glossy, mirror-like plastic, not matte. Each sequin has a small hole at its center. No large hotspots, no vignette, no depth-of-field blur. Edges tile seamlessly.

Fallback: upscale a frame of the original `sequin_shimmer.gif`.

## Doodles (reMarkable)

- SVG exports live in `extra/doodles/` (served at `/doodles/`). Not `_posts/`: Tableau tries to parse every file in there as a post.
- Syntax, on its own line: `{% doodle file.svg margin "caption" %}`.
- Placements: `margin` (sidenote beside a paragraph; floats inline on mobile), `inline` (small float), `wide` (full width + optional Cookie caption).
- Each doodle sits on a **white paper card**, exactly as drawn, with no recoloring.
- If the SVG has stroke paths, they draw themselves in once when scrolled into view (off for reduced motion).

## Analytics

GoatCounter (free, no cookies). Code to be filled in once the account exists.

## Open items (resolve during build)

- ~~Exact markdown syntax for placing doodles.~~ Done: see above.
- Whether reMarkable SVG export keeps stroke paths (needed for draw-on).
- Shimmer look: tune by eye.

## Revisions (2026-12-02)

- **Sequins are generated** on a canvas (`extra/js/sequins.js`) instead of an image: small flat discs, ripples that light individual sequins, three missing ones (always the same). Reference look: "Shimmering Magenta Sequin Animation.gif".
- **Banner is a thin strip**; the wordmark hangs off its bottom edge like a sewn-on patch. Type is ~20% smaller; no wobble.
- **Wordmark will be hand-lettered** on the reMarkable (a font felt forced). Cookie stays as the stand-in.
- **Plain CSS stays**, with size knobs at the top of the stylesheet. No Tailwind.
- **Hand-drawn chrome** (arrow, underline, circle) from `extra/doodles/chrome/` replaces the ▸ markers and plain rings.
- **Obnoxious no longer shifts layout**: no borders or padding changes; the sequins fade to dark around the content instead.

## Revisions (2026-12-02, later): brush and kanji

These replace the sequin, hanging-patch and hand-lettering revisions above.

- **Banner:** three layers. Hard magenta, a giant cropped 面倒くさい in yellow (`#ffc916`) with a fat dark outline (Dela Gothic One), and a dry-brush bottom edge. No romaji in the banner; the sidebar wordmark is the only one.
- **Wordmark:** "mendokusai!" in Dela Gothic, pink gradient fill with the occasional highlight sweep (constant in obnoxious).
- **Sequins: parked.** Removed from the site (the canvas generator and image are in git history). Decision deferred.
- **Brush language** (`tools/brushes/`): calligraphy strokes with bristle texture, rendered to PNG masks so they take each theme's colour.
  - The vertical rule beside the sidebar: a deliberate dab, then the brush dragged down the page.
  - Horizontal strokes always run left to right with a slanted landing: the page-title swipe, the current nav item (yellow highlighter).
  - Code blocks are framed in stroke order: left side (its own stroke, lifts off early), then top → shoulder → right side → a hook pulled up and in, then the bottom.
  - The footer is the banner's edge, flipped.
- **Notes are post-its:** MDEx alerts render as tilted paper with a curled corner, muted per theme. Warnings and cautions are pink paper.
- **Colour roles:** pink is for brush strokes; yellow is for links, the current page and paper. Obnoxious background is plum (`#3a0f2c`).
- **Hand-drawn chrome (arrow, underline, circle) dropped**: the brush strokes do that job.
- **Syntax highlighting** covers Elixir, Erlang, HEEx, Ruby, Go, Rust, Python, JS/TS, HTML, CSS, Bash, SQL, JSON, YAML, TOML, Markdown, Dockerfile and diff.
