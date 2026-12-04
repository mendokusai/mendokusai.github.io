---
title: A Decade Later
date: 2026-12-01 09:00
tags: [meta, elixir]
summary: The old page was a GIF, a typing effect, and a moai. It held up for ten years. Here's what replaced it.
---

I used to do a blog back when it was the thing to do. I enjoyed it, but mostly I had a job where I could do it. I had the time to sit at a desk and learn `HTML`, `jQuery` and how to navigate Blogger to get it up online.

Now, with Claude, what's to stop you? Oh sure, there's the fear of being DoXXed, having your public software hacked, your details stolen, your GitHub Actions being turned into a bot army printer _for someone else_, and so many more horrible things! Wait, why am I doing this? Oh right, because it felt like a good thing to do again.

In [2016](/2016/) I put up _this_ rudimentary GitHub page, and it's sat there quietly serving a mainly static page for a long while. It's always annoyed me that it never did more, or I never posted more, so I'm going to try to do so. At least twice, and then I'll let it languish again for another decade.

> [!NOTE] Promises
> - I'll try desperately not to lean into Claude to do the writing for me.
>
> - I will lean into Claude to set up any and all work to format and make building the page as easy as possible.
>
> - I may check it for spelling and grammar.

I do spend the day in the terminal, so I tend to be pretty tired of it by happy hour. Still, the job has changed so dramatically in the past few years that it warrants comment.

When this was first started, everything was a framework. I think the appeal of the github.io page (for me) was that we didn't need to strike up a whole webapp for a change just to deliver some text. Of course, you could wire in a Hugo or _something_ to build a web presence if you wanted, but you didn't have to.

Now the landscape is bizarro. Want to build a full-fidelity clone of a properly dense application? [1M tokens later] There you go. Oh, you want it purple? [1K tokens later] Done!

I'm optimistic that this era's going to unveil some really great creativity (did you see the [Austrian Sandwich Simulator?](https://stulle.app/)) :dynotime:

An example of this newfound golden age is that emoji. Did you catch it? Emoji didn't exist on this application 3 seconds ago, but now they're here and I love it.

```diff
 .prose img.emoji {
   height: 1.45em;
   margin: 0 0.05em;
   vertical-align: -0.38em;
-  transition: transform 0.15s cubic-bezier(0.3, 1.6, 0.5, 1);
+  position: relative;
+  transition:
+    transform 0.15s cubic-bezier(0.3, 1.6, 0.5, 1),
+    scale 0.2s ease-out;
 }
 /* A line of nothing but emoji goes big, like Slack. */
 .prose img.emoji--jumbo {
   height: 2.75em;
   vertical-align: middle;
 }
+/* Hover: a quick pop to 1.6x. Keep hovering for a second and it grows on to 3x
+   (the separate `scale` multiplies with the transform: 1.6 x 1.875 = 3).
+   The delay is only on the way in, so letting go shrinks it straight back. */
 .prose img.emoji:hover {
+  z-index: 2;
   transform: scale(1.6) rotate(-6deg);
+  scale: 1.875;
+  transition:
+    transform 0.15s cubic-bezier(0.3, 1.6, 0.5, 1),
+    scale 0.35s cubic-bezier(0.3, 1.4, 0.5, 1) 1s;
 }
 @media (prefers-reduced-motion: reduce) {
   .prose img.emoji:hover {
     transform: none;
+    scale: none;
   }
 }
```

How good is that?

Anyway, this is what I hope to write about. Joy.
