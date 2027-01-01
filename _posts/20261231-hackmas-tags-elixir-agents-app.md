---
title: Hackmas - 2026
date: 2026-12-31 11:20
tags: [Hackathon, Elixir, LLM, Agents, Apps]
summary: Hackmas 2026 entry - Lyreboard
image: /images/hackmas/social-card.png
---

<figure>
  <img src="/images/hackmas/captain_philips.png" alt="Captain Phillips film meme, but instead of I'm the captain, I'm the stakeholder now" width=400>
  <figcaption>Dev Mode: Founder</figcaption>
</figure>

As a happy [Fly.io](https://Fly.io) user, I spotted a hacking event on their mailing list - [Hackmas](https://fly.io/hackmas/) - and had to give it a go.

Since it's the great no-work week of the year - that fantastic week between Christmas and New Year's of no big responsibilities - it was a perfect window to launch into a greenfield app build. I normally use this week _either_ for a trip somewhere with the family, or for tooling around the house looking for projects to do. So a week of building felt just right - especially if the build was an agent tool using Fly Sprites.

[Sprites](https://docs.fly.io/sprites) are pretty great; they're a lighter version of Fly VM machines. They may not have all the bells and whistles of a hard-chugging, prod-ready server, but they're cheaper, charge only for use, and boy are they snappy.

I'm pretty sure Fly is on a mission currently to get the word out and get people using Sprites, hence the hackathon. The prompt was to build a personal agent and use at least one of their connectors - credential-embedded connections to external services.

What was most fun for me, compared to, say, work, which is _work_, was that I didn't need to check in with _anyone_. This was my app for me. I'm the stakeholder now. It was a joy to just conjure up whatever the hell I wanted. What I found especially great: I'd created the app, [Lyreboard](https://lyreboard-prod-2mu.sprites.app/), as a notetaking app I could use when I go to a home store. I had taken a photo of a list of hardware I wanted, and was annoyed I couldn't check it off like a to-do, so on coming home, I made it happen. One prompt and it was ready. A photo of a list -> [agent] -> generate text to-dos. Glorious when it just works.

I won't say the code is perfect, or that it can handle serious traffic, but for a one-off application serving one or a handful of users, it's pretty great. It's super rewarding to _just_ build and have it come alive. Many of the features, once it was off the ground, were able to be one-shotted. Need a thing? Articulate, review, approve, merge/deploy, repeat.

With an agentically built application, I feel the big questions come at the beginning - purpose, structure, design, style - and then everything else flows from there.

> ## Features

Lyreboard is primarily a tool so I can write notes (I often do this on a walk, or while waiting around). That was the first goal. From there, I wanted to ensure we could do to-dos, checkboxes, etc., quickly and easily. I normally use Google Keep and one of my biggest annoyances is the fact that it will autocorrect my text. Sometimes, sure, it's right, but if I'm making a note about work code, it will autocorrect to something horribly off, and then I need to go back and delete the wrong word to write the correct word - tedious when in the flow. A big early goal was to do the red squiggly to show the wrong word, offer a suggestion, but never change anything. And, more importantly, to have a vocabulary grow from usage so that it might instead suggest the word you want. It's using Haiku under the hood to handle that. And then because we've got a Fly connector to Anthropic set up, it was simple enough to add a keyword `Q?` to kick off an agentic question. From here, it can further do a web search (only if approved).

> ## Ugly Sweater

<figure class="center">
  <img src="/images/hackmas/ugly-sweater.gif" width=350 alt="ugly sweater mode: christmas lights, snow flakes, sweater feeling">

  <figcaption>Christmas to the max as a theme.</figcaption>
</figure>

One of the prizes in the challenge is the "Ugly Sweater Prize" for best ugly sweater. Having moved to Australia, I've never needed a sweater for Christmas; however, I've always appreciated VLC's and Hacker News' Xmas livery, so I made sure to do the same. Lyreboard has a few different color modes: light, dark, a few different themes, but from December 1 to January 5, it's Xmas all the way. I wanted to set it and forget it - hopefully I'll be using Lyreboard for long enough that when December comes back around, it'll snap to holiday mode and I'll have a little laugh.

> ## MCP

One of the things I didn't set out to do, but was really surprised by, was adding an [MCP server](https://modelcontextprotocol.io/docs/2026-07-28/getting-started/intro) to the application. MCP has always been such a buzzword to me, but by doing it, I'm effectively allowing an agent to interact with the app, and then I can allow an agent to be a user and then build around it.

One of the features I added was to turn a note into an issue with a basic state `[todo, doing, done]`. Combined with the to-dos in the note, that lets Lyreboard effectively manage an application - something I've leaned into with Linear and GitHub issues - with agentic building. Using Lyreboard gives me a way to extend the capability in whatever direction feels good. So far it's super basic, but who knows, maybe nested issues and convoluted states become the way?

> ## Voice mode

Another standout was adding a connector for voice-to-text with [Deepgram](https://deepgram.com/). I've been doing app development for more than a decade now and I've never had a quicker turnaround. It was from 'welp, maybe I should try adding voice notes' to a working prototype in **five minutes**. Their signup process was a breeze, $200 in free usage credits. It's of that order where surely I'm the product, right? Anyway, five stars, Deepgram.

[<img src="https://lyreboard-prod-2mu.sprites.app/icons/social-card-c293c56264a5e9dbcad496ba3f42c23c.png" alt="Lyreboard social card">](https://lyreboard-prod-2mu.sprites.app/)

