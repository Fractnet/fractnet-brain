---
title: This High School Student Made 20 MILLION Robux with AI (NO BS)
tags: [research/video]
---
# Solo AI dev, two 10K+ CCU games: lessons

- Source: Tap (interviewing solo dev "Flow"), https://www.youtube.com/watch?v=Ykf5gwQbkOw
- Date: 2026-12-10 · Length: 29:24 · Studied: 2026-12-11 (full auto transcript)
- TL;DR: a 17-year-old solo dev using Claude hit 10K+ CCU twice after three flops; wins came from a two-sentence concept, a polished core loop and a post-launch fix sprint driven by funnels, watched playtests and competitor play. Mostly confirms the brain.

## Case numbers (his claims, unverified)
- Learned scripting Oct 2025; started building with Claude Apr 2026; first release Jun 2026. ~7-8 months in.
- Flops first: incremental (~2 months of work, 4 min playtime, ~0.2 on a stat he names), round-based, tycoon.
- Cut All the Grass (cleaning game): peak ~15K CCU, died fast. His read: monotonous, no replayability.
- Ragdoll Destruction: 12K CCU, ~11M visits; taken down in a recent "ragdoll purge" moderation wave, appeal open with support.
- ~$50K USD over ~2 months from the two hits. The video title says 20M Robux; nothing in the talk backs that figure.

## Concept and design
- Concept test: explainable in two sentences, loop clear from the name alone (Cut All the Grass, Steal an Egg).
- Ask "what's the point, why play this?" His keyboard-running game had no goal; he names that as the main cause of the flop.
- Progression must be simple to read.
- Variation between sessions drives D7/D30, which he says the algorithm weights heavily now. Example: Steal a Brainrot's spawns and PvP make each visit different (FOMO + PvP).
- Tutorial shows only the core loop; drip-feed the rest, or players feel overwhelmed or feel they have "finished" the game in 2 minutes.
- Polish the core loop before any feature; feature creep kills passion projects. Most front-page games take ~1 month; aim for many small games, each flop teaching one lesson.
- Make a game you enjoy playing yourself.

## Launch and iteration
- Blow-up signal: 70th-90th percentile stats on the ad traffic.
- Early ranking leans on playtime, retention, playthrough rate and first-play bounce; monetization stats matter later; D7/D30 later still.
- Day one: read funnels, conversion and drop-off, and session time.
- Ragdoll Destruction launched at ~4 min session time. ~2 hours of friend feedback plus playing competitors produced a list of 40 changes; he shipped all of them and hit 10K CCU 5 days later.
- Watch testers play: where they look, what they miss (for example a small unlock button on the right means they feel soft-locked and leave). Spectate live players too; funnels give the game-wide view.
- Short sessions are not fatal: a 5 min session repeated 5x a day is ~25 min average playtime, roughly 90th percentile for rejoins (his claim).
- "Does this have potential?" is a worthless question. Slime RNG's creator praised his incremental and it flopped. Weigh repeated criticism over praise, even from big devs.
- Optimization problems hurt his second game.

## Mistakes to avoid
- Treating release as "done": the first days are the most transformative.
- Showing every mechanic in the tutorial.
- Sunk cost on a flop. He kept going out of sunk cost and only found a better mindset after the second flop.
- Earnings are heavily top-skewed (he cites a top-1,000 dev ~$380K/yr figure that he misstates; ignore it).

## Apply to Fractnet
- Ours: add a "40-change sprint" to launch week: 2 hours of watched stranger playtests + 1 hour playing the top 3 competitors, log every friction point, ship the batch before the next ad push.
- Ours: in playtests, ignore verdicts like "this has potential"; record only where testers hesitate, miss UI or quit. Count a critique once it repeats.
- Ours: platform-risk check on genre choice. Ragdoll/violence-forward games can be purged in moderation waves; keep a place-version backup and a clean, policy-safe variant before scaling ads.
- Ours: in the concept gate, add the "what's the point?" line (the goal a player states after 1 minute) next to the two-sentence pitch.
- Ours: design for return visits, not just session length; track sessions per user per day beside session time so short-session games aren't misjudged.
