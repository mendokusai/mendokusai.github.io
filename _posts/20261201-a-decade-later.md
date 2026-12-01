---
title: A Decade Later
date: 2026-12-01 09:00
tags: [meta, elixir]
summary: The old page was a GIF, a typing effect, and a moai. It held up for ten years. Here's what replaced it.
draft: true
---

> [!NOTE]
> Draft written by Claude from our planning chat. Rewrite freely, then delete `draft: true`.

In 2016 I put up a page. It picked a random GIF out of six, typed my name out one letter at a time with React Typist, and blinked a 🗿 at you when it was done. I was pretty pleased with myself. It was more than a static page! It *moved*!

Then I left it alone for ten years.

{% doodle moai-placeholder.svg margin "placeholder doodle, replace me" %}

Not on purpose. Software is the day job, parenting is the other half, and "I should really use my site for something" is the kind of thought that loses every time to "it's 9pm and I'm tired." Every year or so I'd look at it, think *I'll redo this properly*, and close the tab. The old one is still up at [/2016](/2016/), unchanged, if you want to see what that looked like.

## What changed

This time I gave myself a rule: build it once, let it run forever.

- **It's Elixir.** I write Elixir all day, so the site is built with [Tableau](https://github.com/elixir-tools/tableau), a static site generator in a language I can actually debug at 9pm. The output is plain HTML, so if Tableau ever goes away, the site doesn't.
- **Writing is a markdown file.** Drop it in a folder, push, and it's live. No CMS, no dashboard, no account I'll forget the password to.
- **It still moves.** The sequins up top shimmer once when you arrive and then calm down. Every couple of minutes they catch the light again. Press 🗿 if you want them to never calm down.

## What it's for

Mostly for me: a place to think out loud about software. Partly for anyone wondering who I am and how I work. That's what the [Manifesto](/manifesto) is for.

The other creative stuff I keep promising myself is still TBD. But I have a reMarkable now, so expect some very bad drawings in the margins.

```elixir
"mendokusai"
|> String.upcase()
|> Kernel.<>("!")
# => "MENDOKUSAI!"
```

More soon. Probably. Mendokusai.
