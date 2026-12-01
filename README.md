# mendokusai!

Ryan Pauley's site. Built with [Tableau](https://github.com/elixir-tools/tableau), deployed to GitHub Pages by `.github/workflows/deploy.yml` on every push to `master`.

The plan and the reasoning behind it are in [PLAN.md](PLAN.md).

## Run it

```sh
mix deps.get
mix tableau.server     # http://localhost:4999, live reloads, shows drafts
MIX_ENV=prod mix build # what CI builds, into _site/
```

## Write a post

Drop a file in `_posts/`, e.g. `_posts/20261215-something.md`:

```yaml
---
title: Something
date: 2026-12-15 09:00
tags: [elixir]
summary: Optional one-liner for lists, RSS and social cards.
draft: true   # remove to publish
---
```

- It lands at `/post/something` (the filename minus its date prefix; override with `slug:`).
- Newest `date` first. Future-dated posts wait until a build after that date.
- Tags make `/tags/<tag>` pages; the chip row on the home page appears once there are 2+ tags.
- The RSS feed (`/feed.xml`) is full text.

### Doodles

Export from the reMarkable as SVG (or PNG) into `extra/doodles/`, then on its own line:

```
{% doodle my-drawing.svg margin "optional caption" %}
```

Placement is `margin` (default; beside the text, out in the gutter on wide screens), `inline` (small float) or `wide`. SVG strokes draw themselves in when scrolled into view.

## Other content

- **Manifesto:** `_pages/manifesto.md`. The first numbered list renders as the big tenets.
- **Sightings:** `_data/sightings.yml`.
- **Footer links:** `lib/components.ex`.
- **Sequins:** generated in `extra/js/sequins.js` (banner, ripples, the obnoxious page tile, the three missing sequins). Sequin size, banner height and every font size are knobs at the top of `extra/css/site.css`; `--scale: 0.8` shrinks all the type 20%.
- **Docked wordmark texture:** `extra/images/sequins.webp` (fills the sidebar letters).
- **Hand-drawn chrome:** `extra/doodles/chrome/` (arrow, underline, circle). Placeholders; replace with your reMarkable versions, see the README in there.
- **Social card:** `extra/images/og.jpg` (1200×630).
- **Analytics:** set `config :site, goatcounter: "<code>"` in `config/config.exs`.
- **The 2016 site:** `extra/2016/`, served at `/2016/`. Don't touch it; it's a museum.

## Moving to ryanpauley.com

1. Change `url` in `config/prod.exs` to `https://ryanpauley.com`.
2. Add `extra/CNAME` containing `ryanpauley.com`.
3. At the registrar: apex `A` records to GitHub Pages' IPs and `www` `CNAME` to `mendokusai.github.io`.
4. Repo Settings → Pages → Custom domain, then enable "Enforce HTTPS".
