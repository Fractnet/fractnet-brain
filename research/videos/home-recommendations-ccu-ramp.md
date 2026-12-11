---
title: 0 to 20,000 CCU: How the Roblox Algorithm ACTUALLY Works
tags: [research/video]
---
# Home recommendations: test tiers, thresholds and a 20K-CCU ramp
- Source: Typical, https://www.youtube.com/watch?v=5rSW0m-2EnY
- Date: 2026-11-16 · Length: 12:23 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: Home recs are personalized and tiered: win a small test cohort on per-player stats vs similar games and impressions step up; ads only buy steady data. Operator went 328 → 7,620 → ~21K CCU in about two weeks. Rated 6/10: current (post-June 2026), matches official docs, adds operator thresholds; little proof beyond his own games.

## How the tiers look (operator's experience)
- First ~100 to a few thousand Home impressions = small test group. Good stats → next day 10-15K/day → then a few hundred thousand/day.
- Stats that slip as the audience widens reverse you just as fast. Competitors improving can drop you with your stats unchanged.
- You compete within your players' genre pool (e.g. "10M tycoon players", not all 30M online). Niche games cap low.
- Stats are per-player averages: a 100-CCU game competes with a 1M-CCU one.
- Case: 328 CCU (Sun Nov 8) → 7,620 (Nov 12) → ~21K, 0 to 20K in ~14-16 days.

## Thresholds he uses
- Signal order (his, matching official "most important"): play-through on thumbnail, first-play bounce, D1/D7/D28, playtime; then spend, co-play, qualified sessions.
- Bounce: both buckets (<60 s, 61-180 s) under 10%; 3-4% is excellent.
- D1: minimum 12-13%, target 15-20%. If a playable game sits at 3-4% D1, the core loop is bad: move on (he once took a month to fix one).
- Custom thumbnails required; defaults get zero Home impressions. Less busy = higher click rate; avoid an obvious AI look.
- No cutscene in the first 30 s; aim for fun in the first 10 s.

## Ads vs socials
- Ad players don't count toward Home ranking; ads give steady 30-50 CCU (up to 150-200 with good click rate) = steady data to fix against.
- TikTok/YouTube shorts give spiky CCU (0 → 50 → 0): harder to read.

## New vs the brain
- Already covered: official signal list, per-user averaging, ad exclusion from ranking, seasonality and competitor effects in [[skills/Design/roblox-growth-design/Roblox Growth Design - Evidence and Metrics Reference|Evidence and Metrics]] §2; cohort expansion and relative shelf in Benchmarks §11.2; [[research/videos/roblox-algorithm-basics|roblox-algorithm-basics]].
- New: concrete impression step sizes per tier; "default thumbnail = zero Home impressions"; bounce <10% target for both buckets; a dated 0→21K ramp.
- Check vs [[research/sources/roblox-benchmark-percentiles-2025|benchmark percentiles]]: "minimum" 12-13% D1 is ≈P75-P90 for 7-18 min games; 15-20% is P90+. His bar is top-quartile, not typical.

## Added on re-check (2026-12-11)
- Roblox doesn't count misclicks: only real (qualified) sessions count.
- Where to read it: Creator Hub > Analytics > Acquisition > Home recommendations.
- Updates matter: a game with nothing new gives players no reason to return; check stats daily.

## Mistakes to avoid
- Treating Home placement as permanent.
- Long intros or cutscenes before control.
- Months of fixing a 3-4% D1 game instead of cutting it.

## Apply to Fractnet (our application, not the source's claims)
- Prototype gate: bounce <10% in both buckets and D1 ≥ P75 for the session bucket before any second ad wave; kill below ~5% D1.
- Use ads for steady data, not shorts, while fixing stats; record daily Home impressions to see which tier we're in.
- Pick genres with a big player pool; check our ideal player's cohort size before building.

Return to [[research/README|Research Index]].
