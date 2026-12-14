---
title: I Made 2 Viral Games in a Row (Here's What I've Learned)
tags: [research/video]
---
# Two viral games: trend idea, 1-2 week MVP, late monetization
- Source: Rapstrike GFX, https://www.youtube.com/watch?v=0jAhkTPKBq4
- Date: 2026-12-12 · Length: 8:05 · Studied: 2026-12-14
- TL;DR: Solo dev behind "Make a Pancake" (claims 22M visits, 12K CCU peak) and "Make a Character" (~1K CCU, 2.5K peak) lists his four steps: copy a proven off-platform trend, ship a toddler-simple loop in 1-2 weeks, monetize only after 1K CCU, build with Claude + ForgeGUI. Rated 3/10: short, the last quarter is a ForgeGUI ad, almost everything is already in the brain, and his monetization timing conflicts with Roblox's docs.

## Idea
- Two routes: Creator Exchange niche scan (top-game visits per niche, find an undone genre), or a social-media trend copied into Roblox.
- His pick: pancake art, a 2013-2016 YouTube trend with "over 5 billion" views. Point: a trend can be years old; the audience is proven either way. "Don't guess. Pick an idea people already love."

## Core loop and build
- Loop must be replayable and simple enough that a 5-year-old gets it within a minute.
- 1-2 weeks maximum to an MVP, then update daily if it gets traction.
- His regret: when Make a Pancake took off he was busy on other games and left money on the table. A game with traction should get all your time.
- Claude wrote scripts and loop logic; ForgeGUI (sponsor) made UI, images, models and sounds.

## Monetization (his order)
- Focus on retention and playtime first; added game passes at ~1K CCU, then repeatable dev products (boosts, currency); at ~5K CCU added 4 more dev products, which he says lifted revenue ~40%.
- Auto pass prompts, but not on spawn: let players understand the game first.
- Claims dev products are "usually" ~85% of income because passes cap per-player spend. Unsourced.
- Aggressive popups and paywalls kill retention; a good-looking shop UI multiplies revenue.
- Revenue shown: ~$2K per 3 days (~$20K/month) on one game, self-reported, a month old.

## Checked
- Roblox's discovery docs list "Spend days per user" and "Robux spent per user" as Important signals, and say retention, engagement and monetization feed recommendations (create.roblox.com/docs/production/promotion/discovery, checked 2026-12-14). Holding all monetization back until 1K CCU means those signals are empty while the game is being tested.
- Make a Pancake exists (place 10650979742 on RoTrends); his ownership and the visit/CCU/revenue figures are unverified.
- ForgeGUI claims (publishes straight to Roblox, commercial licence, $22/month for 150K credits) are sponsor copy, not checked.

## Mistakes to avoid (his)
- Prompting purchases on spawn; pay-to-win walls.
- Leaving a game with traction to start the next one.

## New vs the brain
- Covered: off-platform trend demand ([[research/videos/off-platform-idea-sources|off-platform-idea-sources]], [[research/videos/singing-brainrot-7-day-hit|singing-brainrot-7-day-hit]]), Creator Exchange scan ([[research/videos/viral-game-validation-checklist|viral-game-validation-checklist]]), consumables over passes and prompts at need ([[research/videos/monetization-cheap-repeat-products|monetization-cheap-repeat-products]]), daily patches while hot ([[research/videos/build-a-base-38k-ccu-breakdown|build-a-base-38k-ccu-breakdown]]), ForgeGUI ([[research/videos/ai-roblox-workflow-28-tips|ai-roblox-workflow-28-tips]]).
- Small adds: a dead trend (years old) still counts as demand evidence if its view total is large; the "drop everything for the game with traction" regret.

## Rejected
- Monetize only after 1K CCU. Conflicts with the official discovery signals above and with [[research/videos/first-ads-loss-case|first-ads-loss-case]] (don't advertise an unmonetized game). Our rule stays: ship a light, non-pay-to-win product set at launch.
- "Dev products are ~85% of income": no source; treat as one dev's mix, not a benchmark.

## Apply to Fractnet (our application, not the video's claims)
- Concept gate: an old trend is valid demand evidence when its total views are large and dated; record the trend's years and totals.
- Launch with one cheap consumable and one pass, prompts gated until the player has finished the first loop; add more dev products as CCU grows and log the revenue change per batch in studio analytics.
- When a game shows traction, pause other prototypes and move to the daily-patch cadence.

Return to [[research/README|Research Index]].
