---
title: "What I Learned After Spending 50,000 Robux on Ads"
tags: [research/video]
---
# First ad run at a loss: 52 credits, 1,800 plays, 137 R$ back
- Source: Raul, https://www.youtube.com/watch?v=7vYv8DA7pqU
- Date: 2026-08-06 · Length: 7:11 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: A small dev's first ads on a plant game. Weak thumbnails held CTR near 1%, and copying top games' thumbnails nearly doubled it. The game had almost nothing to buy, so ~50K R$ of ads returned 137 R$. Rated 4/10: an honest small-budget loss with full numbers, from one game.

## The numbers
- Three campaigns, **52+ credits total** (he says ~50K R$). **400,000 impressions, ~1,800 plays, 135 h playtime** (≈4.5 min per play), **137 R$ revenue**.
- Impressions to plays ≈ 0.45%. About 35 plays per credit, against ~300 in [[research/videos/two-stage-ad-campaign|two-stage-ad-campaign]].
- First run: 16 credits over 5 days with the old thumbnails plus one new one, at ~1% CTR. One campaign earned 3 R$.
- Thumbnails remade by copying popular games' style: **CTR 1% → 1.95%** and 800+ plays. Peak was 34 CCU, settling at 4-15.
- Ads Manager showed 3,000 clicks while the game counted 17 players. Plays analytics lagged about a day.

## What he changed before and during
- Polished and fixed bugs daily for a week before spending. Swapped a ProximityPrompt harvest for walk-near-to-collect after feedback, which was much better.
- Had almost no passes, so he cloned them as cheaper temporary boosts. That was still too little to recover spend.
- He says the thumbnail on an active ad can't be swapped, so he cancelled and relaunched and lost the learning progress.
- Benchmarks unlocked during the run, but early values are unreliable on thin data.

## New vs the brain
- Conflict: "can't swap thumbnails" against [[skills/Design/roblox-growth-design/Roblox Growth Design - Benchmarks and Sources Reference|Benchmarks §11.3]], which says you can add creatives to a running campaign. Replacing may differ from adding. Verify, because a relaunch resets learning.
- Already covered: ~1% CTR is the thumbnail-problem zone, analytics lag, don't advertise an unmonetized game.
- New: a full small-budget loss datapoint to set against success stories.

## Mistakes to avoid
- Running ads on a game with nothing worth buying.
- Starting with thumbnails you already doubt. Your taste doesn't count; the genre's CTR leaders do.
- Panicking over click-vs-play gaps on day one.

## Apply to Fractnet (our application, not the source's claims)
- Pre-ad gate: monetization live and tested, 8+ thumbnails modelled on the genre leaders, collect interactions without prompts where possible.
- Load every creative before launch so we never relaunch mid-learning.
- Expect a ~1-2% CTR prototype to return very little. Treat it as data spend with a fixed cap.

Return to [[research/README|Research Index]].
