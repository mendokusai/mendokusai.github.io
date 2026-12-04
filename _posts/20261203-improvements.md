---
title: Improvements
date: 2026-12-03 08:10
tags: [LLM, OpenAI, Emoji, Art]
summary:
---

I happened upon an old ~~[twitter](https://x.com/ryapauley/status/1537241081825603585)~~ ugh, _X_ post from 2022. I was an early adopter of AI art. At Sendle, not to brag, but we built a library of custom Slack emojis[^1]. DALL-E coming out was supposed to be this great new tool. The early days, though, didn't feel like a revolution, so much as it felt rudimentary, weird and kinda creepy.

<img src="/images/improvements/cabbage_revolution_2022.jpeg" alt="An early OpenAI image showing human creatures with cabbages on their heads. Hands raised, faces with mixed expressions. One has a beret. There's also unintelligible text at the bottom. Is it foreign? Unclear." width="600">

<em>Original image, testing the waters with DALL-E</em>

The images had a surprising amount of handmadeness. Swirls, non-straight lines that meandered and gave up before connecting. Details like paint and blotches of unrelated colors. Colors were unhuman, out of place or boorish. None of this was helped by me trolling the prompt to come up with something absurd, trying to break _something_.

> [!NOTE] Original Prompt:
> Revolutionaries carrying cabbage to rise up against a lettuce-based oligarchy

<figure class="right">
  <img src="/images/improvements/cabbage_detail_a.webp" alt="detail of the main image focusing on strokes and what feels human made">
  <figcaption>
    Details of the image.
  </figcaption>
</figure>

There was nothing about the textures involved. And this gibberish text at the bottom? What's that?! At the office, displaying my findings (DALL-E was still invite-only at the time), we wondered if some foreign text/art was pulled in for training data,[^2] but we couldn't really know. [I tried to research it just now](https://arxiv.org/abs/2204.06125), but I don't think the paper is going to explain the origin of the training data. Nevertheless, the early days of image generation were a very strange place.

<figure class="left">
  <img src="/images/improvements/batman_js_dalle.png" alt="a very strange rendition of Batman at a laptop, on fire, in a darkened space.">
  <figcaption>
    Maybe my first DALL-E image. Batman at a computer, the computer on fire.
  </figcaption>
</figure>

Turns out, an image with the Batman - common enough IP, right? - is not allowed:

_"We’re so sorry, but the image we created may violate our guardrails concerning similarity to third-party content. If you think we got it wrong, please retry or edit your prompt."_

Surprised? Not really, just a heady mix of disappointment and an awareness that countless artists are having their IP swallowed wholesale and their lives displaced by AI art.

### 2026

I decided to run the cabbage revolution prompt again, now that image models have grown well beyond laughably bad. The difference is pretty impressive.

<img src="/images/improvements/cabbage_revolution_2026.webp" alt="A mass of revolutionaries rioting under a banner of a cabbage, hurling cabbages, are met by an aristocracy made up of people donning lettuce - clearly the ruling class">

As long as you don't try to make it be anything else, you're pretty set. I've also found that you can tell ChatGPT to export a sprite sheet, and then instruct it to take those sprites and create an animated GIF, which it's able to pull together easily. Bad, but so easy.

I used to feel pretty good if I could come up with an emoji in the fashion of the <a href="https://gifer.com/en/ET4W" target="_blank" rel="noopener">Terry Gilliam school of animation</a> by the time a town-hall-style meeting had occurred, making light of a specifically funny instance noted in the back-chatter, but now, now it's an instant. What a time to be alive.

[^1]: Sendle Engineering had created something like 5,000 _custom_ emoji, many animated, by hand. We had annual awards for most & best.

[^2]: This reminded me of the recent bullshit about the frontier labs buying rare books, scanning them, and then destroying the books "because they can't sell them?"
