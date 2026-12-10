---
title: "My Roblox Years: Dungeon Life and New Product Science"
tags: [research/source]
---
# Dungeon Life: prototype-and-measure postmortem
- Source: Jamie Fristrom (Torpex Games), Game Developer, https://gamedeveloper.com/business/my-roblox-years-dungeon-life-and-new-product-science
- Date: 2019-07-18 · Type: Article (postmortem) · Studied: 2026-12-10
- TL;DR: An investor-funded pro team out-produced most Roblox competitors yet failed; retention-tested prototypes picked the best idea but could not save it after a front-page feature. Rated 5/10: sound method, but 2019 numbers and platform mechanics are stale.

## Method ("new product science")
- Several prototypes, 1-4 weeks each (~2 weeks average), no monetization, meant to be fun without rewards.
- Launch each straight to live players; let retention pick the winner instead of gut feel.
- Roblox ads used as cheap player-behavior research: ~$0.02 per click in 2019 (stale; see below).
- Dungeon Life began as a permadeath prototype; the leveling system came only after it was chosen.
- In-game feedback box sent events to Google Analytics, so common complaints surfaced; later a custom analytics backend. Built in roblox-ts.

## Numbers before and after the feature
- Pre-feature: ads paid for themselves, >80% thumbs up, ~15 min average session, ~10% retention (window not stated; his best ever).
- After the front-page feature: ~65% thumbs up, ~5% retention, sessions <10 min.
- A month of fixes gave marginal gains. Top complaint was slow movement; raising walk speed visibly helped engagement but did not save it.
- His estimate: the games needed ~100x better performance to be profitable. Financial failure overall.

## Why it slipped
- Broader audience at feature time: early metrics came from a self-selected cohort.
- Hardcore fans' requests did not address what new players left over.
- Production values matched top games; production values were not the bottleneck.

## New vs the brain
- New: a dated (2019) case of metrics collapsing when traffic broadens, with before/after figures (80%→65% likes, 10%→5% retention, 15→<10 min).
- Already covered by [[skills/Design/roblox-growth-design/Roblox Growth Design - Benchmarks and Sources Reference|Benchmarks and Sources]]: launch D1 settling lower as recs reach less-matched cohorts.
- Already covered by [[skills/Design/roblox-growth-design/Roblox Growth Design - Positioning and Packaging Reference|Positioning and Packaging]]: prototype the uncertain mechanic before a content shell.
- Stale: $0.02/click predates Ads Manager's CPP/auction model; the brain's current ads figures (~$0.002-0.011 CPP) win.

## Mistakes to avoid
- Listening to veterans when new players are the ones churning.
- Judging a prototype on its first self-selected cohort, then expecting the same numbers at scale.
- Treating polish as the fix for a weak core.

## Apply to Fractnet (our application, not the source's claims)
- Keep the prototype gate: 1-2 week greybox per idea, small ad test, pick by D1/D7 and session length, not by team taste.
- Add an in-game feedback prompt logged via AnalyticsService custom events; tag by new vs returning player.
- Before any big exposure (featured, Standout, ads scale-up), sanity-check basics like WalkSpeed against genre norms.
- Plan for a metrics drop when traffic broadens; set the kill/continue threshold before the push.

Return to [[research/README|Research Index]].
