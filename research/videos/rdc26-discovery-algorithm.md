---
title: "What Drives Discovery: Understanding the Algorithm | RDC 2026"
tags: [research/video]
---
# RDC 2026: what Home discovery rewards
- Source: Roblox (Benam Rezaie, Sandeep Rajagopal; guests Evan of Turning Tables, Andrew Rose of Voldex), https://www.youtube.com/watch?v=bkRZeTZAvLw
- Date: 2026-10-12 (upload, from info.json; talk given at RDC 2026) · Length: 33:04 · Studied: 2026-12-10 (auto transcript; speaker names may be mis-spelled)
- TL;DR: Discovery optimizes long-term retention plus long-term spend over 28 days; the click gates everything, and metrics must hold as volume grows. Rated 8/10: official, current, plus two operator playbooks with real numbers.

## What the algorithm rewards (staff)
- Goal: "long-term community value" = long-term retention + long-term monetization. Casual games and hits both welcome.
- Signals unchanged: play days, play time, intentional co-play days, Robux spend, spend days. Window went from 7 to 28 days, split D1 / D2-7 / D8-28 (see [[research/sources/rfy-28-day-retention-window|28-day window]]).
- Play-through split in two: do they click, then do they stay or bounce right away.
- 20+ signals overall; no single "most important" one. Benchmarks vs similar games sit in Creator Analytics, Acquisition page, Home recommendations tab. Fix the weakest signal first.
- 2x2: retention (vertical) x monetization (horizontal). Low/low = little Home; strong in one = moderate; strong in both = most impressions. Only counts if players click and stay.
- ~25% of the top 100 recommended games were published in the last 90 days.
- Storefront analogy: great bread with a bad storefront gets no tries; a nice storefront with bad bread fails too.

## Turning Tables launch playbook (70-80 games, 1B+ visits, ~1 launch/month)
- Built to last: meaningful progression; real reasons to return (new content, not "come back for a 1,000-coin pack"); social by design (hard co-op dungeon, not an invite-bonus popup); planned for live ops; planned monetization.
- "You can have 99th percentile stats and still get no impressions" if thumbnail and play-through are weak. Treat packaging as part of the game.
- He still cannot predict winners after 70 launches: ship MVPs, iterate. Track funnels, economy events, custom events beyond the dashboard.
- Launch ads = data collection at scale for funnels. Ship fixes in the first days (e.g. onboarding completion at 40%); use Experiments for A/B.
- Name testing: duplicate places with different names, run ads to each, all teleport into the main game. Renamed Time Bomb Arena to Time Bomb Tag ("tag" felt better for search).
- Many top-50 games get most players from search, friends and community, not Home. Aim to stop depending on the algorithm.

## Voldex on retention at scale (Brookhaven, Driving Empire, NFL Universe)
- Industry: 72% of PC/console playtime and 59% of mobile revenue come from games 6+ years old.
- New, less targeted players pull metrics down. Standout featuring on Driving Empire: average session time dropped at each of 4 featuring windows.
- Brookhaven: ~1.4M new players/day, still above 90th percentile on playtime, engagement, co-play. "I'm 90th percentile, why no impressions?": because the metrics fall as volume rises.
- Brookhaven spend is sub-50th percentile on D8-28 spend days and Robux, lifetime max spend under $70, no RNG, yet top-10 earning. Only ~10% of revenue comes from players in their first 30 days.
- Driving Empire impressions rose 29% after the algorithm change.

## New vs the brain
- Already covered by [[skills/Design/roblox-growth-design/Roblox Growth Design - Evidence and Metrics Reference|Evidence and Metrics]]: 28-day window, weakest-signal-first, retention x monetization both drive impressions.
- New: the 25%-new-games-in-top-100 figure; metrics-must-hold-at-volume explanation (with featuring dips); Brookhaven's revenue-by-tenure split; name testing by duplicate places + teleport; top games leaning on search/friends.
- Name testing via ads to duplicate places is a creator tactic, not a staff endorsement; check ads/teleport policy before copying it.

## Mistakes to avoid
- Reading a 90th-percentile dashboard at low volume as proof the game scales.
- "Come back tomorrow" rewards with no new content behind them; invite popups instead of real co-op.
- A year in the dark before any live players.

## Apply to Fractnet (our application, not the source's claims)
- Expect stats to drop each time impressions step up; compare cohorts by acquisition source and size before judging an update.
- Concept doc gets a "reason to return" line that names new content, and a co-op reason that is a mechanic.
- Launch with funnel events already wired (see [[research/videos/onboarding-funnel-analytics-setup|onboarding funnel]]); have a fix sprint booked for days 1-5.
- Track revenue by player tenure; if early-tenure players carry most revenue, our retention is the weak part.
- Track Home share of plays vs search/friends as a durability metric.

Return to [[research/README|Research Index]].
