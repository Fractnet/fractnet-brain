---
title: FULL ANALYTICS of my Roblox Game (PART 1)
tags: [research/video]
---
# Analytics snapshot of a ~500-CCU short-session game
- Source: Seibo, https://www.youtube.com/watch?v=ovOv6uu5Llw
- Date: 2026-11-10 · Length: 8:26 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: A 2-week-old casual game (Draw Perfect Circle) at 400-600 CCU shares dashboard numbers: strong play-through, ok D1, weak D7 and very low revenue. Rated 4/10: real recent numbers, but the creator doesn't interpret them; value is the data points.

## Numbers shown (released 2026-10-27, daily updates)
- 400 CCU live, 600 peak; session 8.8 min and rising; high crash rate (shrugged off).
- Thumbnail "qualified play-through rate" 5.29% (his past games ~1%); home-rec play-through 5-7%.
- D1 "heading to P90"; D7 expected ~1.5%; new-user first-session retention 62%.
- Returning-user sessions shorter than new-user sessions, the reverse of what he sees elsewhere.
- Stopped ads once Home rec plays crossed ad plays.
- Audience: 25% US; ~70% female and ~half 21+ (captions; surprising, unverified).
- Revenue ~2,000 R$/day at ~400 CCU; ~0.1 R$ per daily user. Top product "Auto Perfect" at 90 R$: 381 sales. Likes 41 vs 29 dislikes.
- Funnel: ~65% reach match 3, ~63% reach match 5.

## Read against our yardsticks
- 8.8 min sits in the 7-12 min bucket of [[research/sources/roblox-benchmark-percentiles-2025|benchmark percentiles]]: D7 1.5% ≈ P75, so his "mean" guess is optimistic.
- 2K R$/day at 400 CCU is at the low end of the Revenue vs CCU range in [[skills/Design/roblox-growth-design/Roblox Growth Design - Benchmarks and Sources Reference|Benchmarks and Sources]] §11.1.
- 62% first-session retention matches the "~60% is good" anecdote there.
- An auto-win product selling 381 times at 90 R$ suggests underpricing and a design gap: the skill itself is what players pay to skip.

## New vs the brain
- Already covered: stop-ads-when-Home-exceeds-ads rule (Benchmarks §11.2); Home dashboard path (Evidence and Metrics §2).
- New: one more dated data point for short-session casual games; returning sessions shorter than new is a warning sign worth tracking.
- Flag: "qualified play-through rate" is the pre-June 2026 name; Roblox split it into play-through and bounce (see [[research/sources/rfy-28-day-retention-window|rfy-28-day-retention-window]]).

## Mistakes to avoid
- Ignoring crash rate: crashes feed first-play bounce.
- 0.1 R$/DAU with a 90 R$ "win button" as the main product.

## Apply to Fractnet (our application, not the source's claims)
- Track new vs returning session length as a pair; returning shorter = no midgame.
- For skill-toy games, sell cosmetics and ladders, not auto-win; test a higher price on any product with high volume.

Return to [[research/README|Research Index]].
