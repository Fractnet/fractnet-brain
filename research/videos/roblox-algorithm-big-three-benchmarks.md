---
title: "How the Roblox Algorithm ACTUALLY Works"
tags: [research/video]
---
# Algorithm "big three" stats with one game's benchmark bars
- Source: Arow, https://www.youtube.com/watch?v=YCyD6LmvUVc
- Date: 2026-12-12 · Length: 7:04 · Studied: 2026-12-14 (full auto transcript + on-screen dashboard; claims checked against create.roblox.com/docs/discovery)
- TL;DR: Beginner overview built on playtime, payer conversion and D7, with his own dashboard percentiles as the only new data. Rated 4/10: mostly confirms the brain; one bad monetization tip; sponsor segment (Forge GUI thumbnails).

## New details
- His game (~1-2K CCU), dashboard benchmarks (his %ile; P50 / P90):
  - Avg playtime 23.1 min (84th; 11.8 / 29.6 min).
  - Payer conversion 1.44% (83rd; 0.48% / 2.02%).
  - D7 2.55% (84th; 0.84% / 2.97%).
- Rough read: ~80-85th on all three lined up with ~1-2K CCU; he claims 1K-10K CCU games usually sit near 90th. One game, his claim: rough reference only.
- His D7 bars fit the brain's anecdote (D7 ~2% ≈ P85-90 for a simulator) and sit near GameAnalytics' 19-24 min bucket at P50 (1.6%), not at its P90 (5.2%, a different measure). Dashboard bars compare same-genre or similar-player games: compare within genre.
- Ad-run dips in dashboard stats are dilution, not a penalty: ad-acquired users' engagement and spend don't enter Home ranking (official, already in the brain). Judge on Home-recommendation cohorts.

## New vs the brain
- Already covered, dropped: D7 over D1 / play days over D1, D2-7, D8-28 ([[research/sources/rfy-28-day-retention-window|rfy-28-day-retention-window]]); ad users excluded from ranking and the 60 min/day playtime cap ([[skills/Design/roblox-growth-design/Roblox Growth Design - Evidence and Metrics Reference|Evidence and Metrics]]); watch impressions-by-thumbnail ([[skills/Design/roblox-growth-design/Roblox Growth Design - Positioning and Packaging Reference|Positioning and Packaging]]); daily reward, weekly event, notifications, timed free rewards (Game Design Reference retention kit, [[research/videos/algorithm-docs-walkthrough|algorithm-docs-walkthrough]]).
- New: one game's dashboard percentile bars for playtime, payer conversion and D7 together, tied to a CCU band.
- Corrected: he calls payer conversion "the most important" stat. Official docs rank PTR, first-play bounce, play days and playtime as most important; spend days and Robux spent per user are second tier. Conversion only feeds spend days.

## Mistakes to avoid
- His tip: spam dev products across the map and GUI, and make them cheaper. Clutter hurts first-session bounce, and cheaper prices can lower Robux spent per user, the actual signal. Keep store placements deliberate.
- Trusting the Forge GUI 12-13% thumbnail CTR claims: sponsor promo, unverified.
- Reading high percentiles at low volume as proof the game scales (see [[research/videos/rdc26-discovery-algorithm|rdc26-discovery-algorithm]]).

## Apply to Fractnet (our application, not the source's claims)
- Launch reviews: read the playtime, payer conversion and D7 bars together; ~80th+ on all three is a rough 1K+ CCU signal, provided it holds as Home volume grows. Below 50th on any one: fix that first.
- Exclude ad-run days when judging whether an update helped; compare Home-recommendation cohorts only.
- Ship a daily reward and a weekly event with an experience notification by the first content update, not later. Timed rewards past 60 min/day add nothing to ranking.

Return to [[research/README|Research Index]].
