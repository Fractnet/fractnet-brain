---
title: The Roblox Algorithm Explained Like You're 5 Years Old
tags:
  - research/video
  - roblox/growth
---

# Roblox algorithm basics (ads vs home recs)

- Source: Tizzy RBLX, https://www.youtube.com/watch?v=inWzxY26NXo
- Date: 2026-05-16 · Length: 18:18 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: ads buy initial data; home recommendations rank you against games with your players on stats; fix the worst stat, then run ads again. Rated 6/10: clear model, partly outdated (pre-June 2026).

## Model
- Traffic first: Roblox ads, short-form video (TikTok/Shorts), free UGC.
- Ad players are the cheapest possible players, not the most qualified: expect weak stats, idle lobbies.
- Ad traffic is read mainly as initial data (playtime, D1, D7, ARPPU, conversion), then you are ranked against the genre, then against "experiences with similar players".
- Check Analytics > Acquisition > Home Recommendations benchmark (QPTR, deep playthrough, 7-day playtime and play days per user), not the Overview tab. Overview vs. genre can look green while vs. similar players is red.
- Farmers-market analogy: home recs and sponsored ads are separate markets; front-of-line spots go to games with the best stats. Winner takes most.
- His Farmer Die survives mostly on high intentional co-play.
- Beta mode keeps a game out of home recs: tune stats on ad traffic, then go public. Big studios then flood data (~$10K/day) and explode in 2-3 days.

## Process
1. Run ads, read the benchmark. 2. Pick the worst stat (often D1). 3. Ship an update aimed at it. 4. Run ads again to feed fresh data. Repeat.
- More ads with no meaningful update won't get you into home recs.

## Stale or disputed
- "Rolling 7-day window": stale. Since June 2026 RFY uses 28 days (D1, D2-7, D8-28); see [[skills/Design/roblox-growth-design/Roblox Growth Design - Evidence and Metrics Reference|Evidence and Metrics]].
- Beta mode: brain records community disagreement (may hurt home recs).

## Apply to Fractnet (our application, not the video's claims)
- After launch, judge only against the similar-players benchmark; log it in `studio/analytics/`.
- Update cadence: one update per worst metric, then a short ad burst.

Return to [[research/README|Research Index]].
