---
title: "Optimizing Discovery: How Great Games Reach Millions of Players on Roblox"
tags: [research/source]
---
# RFY moves to a 28-day retention view
- Source: John Ciancutti (Chief Growth Officer), Roblox Newsroom, https://about.roblox.com/newsroom/2026/06/optimizing-discovery-great-games-reach-millions-players-roblox
- Date: 2026-06-15 · Type: Official newsroom post · Studied: 2026-12-10
- TL;DR: Recommended For You now measures retention over 28 days (D1, D2-7, D8-28) instead of 7-day proxies, and splits the old qualified play-through signal into three. Rated 5/10: important official change, but thin and already in the brain.

## What changed
- Old: 7-day proxies for retention; Roblox says this let thumbnail-driven games with little lasting value outrank sticky games.
- New retention signals: Day 1, Day 2-7, Day 8-28. Early retention still counts, long-term value is prioritized.
- Former qualified play-through rate split into: play-through behavior, session quality, spend.
- Strong signals named: returning over time, bringing friends (co-play), spending.
- Effective the day of the post. Testing claimed "significantly better" surfacing; no figures given.
- Scale context: 132M DAU (Q1 2026).

## Where to look
- Creator Analytics dashboard shows each game's standing on these signals.
- The full signal list and weights are on the DevForum post "Recommended For You algorithm improvements that better value long-term retention", not in this article.

## New vs the brain
- Already covered by [[skills/Design/roblox-growth-design/Roblox Growth Design - Evidence and Metrics Reference|Evidence and Metrics]]: 28-day window, D1/D2-7/D8-28, PTR and first-play bounce split.
- Already covered by [[skills/Design/roblox-game-design/Roblox Game Design - Concept Selection Reference|Concept Selection]]: 28-day buckets.
- New detail only: Roblox's own stated reason (thumbnail-driven games outranking sticky ones) and co-play named as a top signal.

## Mistakes to avoid
- Judging a game at day 7; the ranking now waits on D8-28 behavior.
- Clickbait packaging: bounce and session quality now expose it.

## Apply to Fractnet (our application, not the source's claims)
- Review cycle per launch: D1 at day 3, D2-7 at day 10, D8-28 at day 31 before kill/scale calls.
- Every game needs a D8-28 reason to return (weekly content, long goals) and a friend-invite hook, designed before launch.

Return to [[research/README|Research Index]].
