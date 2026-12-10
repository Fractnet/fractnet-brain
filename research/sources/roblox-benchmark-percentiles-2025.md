---
title: The 2025 Roblox Benchmark Report
tags: [research/source]
---
# GameAnalytics Roblox percentile benchmarks (2025)
- Source: GameAnalytics, https://www.gameanalytics.com/reports/2025-roblox-report
- Date: unconfirmed (page listed as updated 2026-08-24; data Jan 2023-Jul 2025) · Type: Industry report (ungated) · Studied: 2026-12-10
- TL;DR: Percentile tables for D1/D7/D30, sessions, ARPPU, bucketed by average session length; longer sessions track with higher retention and ARPPU. Rated 8/10: the only third-party percentile table we have, directly usable as targets.

## Sample and caveats
- Thousands of GameAnalytics-integrated titles, mostly >1M MAU; claims 47% of Roblox engagement. Not the whole ecosystem, skewed to bigger games.
- Session length rounded down to the minute. No D28, no payer conversion, no ARPDAU, no genre split.
- Retention here is GameAnalytics' own measure, not the Creator Dashboard's; compare trends, not exact points.

## Game-level 2025, by average session length (P50 / P75 / P90)
- 0-3 min: D1 4.3% / 7.4% / 9.3%; D7 0.4% / 1.0% / 1.8%; D30 0.13% / 0.31% / 0.62%.
- 7-12 min: D1 7.9% / 9.8% / 11.6%; D7 0.9% / 1.5% / 2.0%; ARPPU $0.77 / $1.28 / $1.87.
- 13-18 min: D1 10.2% / 12.2% / 15.0%; D7 1.2% / 1.8% / 2.7%; D30 0.34% / 0.56% / 1.02%.
- 19-24 min: D1 11.5% / 13.6% / 18.2%; D7 1.6% / 2.8% / 5.2%; ARPPU $1.71 / $2.61 / $3.42.
- 25+ min: D1 10.8% / 12.3% / 18.9%; D7 1.8% / 2.9% / 5.9%; D30 0.50% / 1.20% / 1.45%; ARPPU $2.12 / $2.82 / $6.40.
- Gains flatten past ~19 min: D1 at P50/P75 barely moves from 19-24 to 25+.

## Platform-level 2025 (P25 / P50 / P75 / P90)
- Average session length: 2.4 / 6.6 / 14.5 / 26.4 min (2023 P50 was 7.6).
- Daily playtime: 6.6 / 16.8 / 34.6 / 64.9 min. Sessions/day: 1.4 / 2.0 / 3.5 / 6.0.
- ARPPU per day: $0.13 / $0.72 / $3.00 / $9.91. Top tail grew most 2024→2025 (P95 $14.62→$20.65).
- Device mix: PC+mobile 48%, PC only 38%, mobile only ~7-10%, console ~2% (GameAnalytics' device labelling; differs from Roblox's mobile-heavy splits).

## New vs the brain
- New: a full percentile table by session bucket. The brain has only anecdotal percentiles in [[skills/Design/roblox-growth-design/Roblox Growth Design - Benchmarks and Sources Reference|Benchmarks and Sources]] (e.g. D7 2% ≈ P85-90 for a simulator).
- Consistent: D7 ~2% sits near P90 for 7-12 min games here, matching that anecdote.
- Tension: the brain's "~10 min is what the algo rewards" vs P50 session 6.6 min here; 10 min is roughly P65-70 platform-wide.
- The brain's anecdotal 15-20% D1 cases are P90+ by this table; flag them as top-decile, not typical.

## Mistakes to avoid
- Comparing our dashboard D1 to these numbers without noting the different measurement and big-game skew.
- Chasing session length for its own sake; the retention lift flattens after ~19 min.

## Apply to Fractnet (our application, not the source's claims)
- Default targets for a prototype to continue: D1 ≥ P75 for its session bucket (≈10-12%), D7 ≥ 1.5%.
- Store this table in studio/analytics as the external yardstick; record which session bucket each game sits in.
- Use Creator Dashboard benchmarks first; use this only when ours lack a comparison set.

Return to [[research/README|Research Index]].
