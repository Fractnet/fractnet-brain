---
title: How to Boost your Game using Roblox Funnel Analytics
tags: [research/video]
---
# Onboarding funnel across a lobby and a teleported game place
- Source: GnomeCode, https://www.youtube.com/watch?v=u_8p65Bsm2Y
- Date: 2025-03-08 · Length: 7:55 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: Wire `LogOnboardingFunnelStepEvent` through a linear game (lobby, elevator teleport, 60 rooms) to find the exact rooms where players quit, then tune difficulty there. Rated 6/10: short, concrete worked example with real numbers; the API itself is already in the brain.

## Setup (Doors-style game "Gnome Hotel")
- Why: approval had dropped to ~65%; the game is linear, so one onboarding funnel covers the whole run.
- Step 1 "Joined Game" in the lobby's `PlayerAdded` (server script, `AnalyticsService`).
- Step 2 "Elevator Teleport" logged for each player just before the teleport call.
- Step 3 "Joined Hotel" in the game place's `PlayerAdded`; the funnel continues across places in one experience.
- Steps 4-63: door script logs step = door number + 3, name "Enter Door N".
- Data: events show in "View events" within ~24 h; the funnel chart needed a few more days.

## Results (n ≈ 6,000)
- 25.82% (~1,500) finished all 60 rooms.
- Lobby → elevator only ~85%: players idle, chat, or dislike the lobby.
- Drop at door 9 (first Shadow Monster) and the biggest at doors 20-22 (bacon chase); steady after that.
- All steps green in the dashboard; red bars mark steps needing work.
- Planned fix: a hint before the chase so players don't die instantly.

## New vs the brain
- Already covered: `LogOnboardingFunnelStepEvent`, limits (10 funnels, 100 steps) in [[skills/Design/roblox-analytics/Roblox Analytics Reference|Analytics Reference]] §1; tutorial completion benchmarks in Benchmarks and Sources.
- New: one funnel spanning a lobby and a teleported place; step offset for room numbers; using the funnel for whole-run difficulty, not just the tutorial. A teleport step isolates teleport failures from player choice.
- Note: 60+ steps uses most of the 100-step cap; logging every room is fine only for one funnel.

## Mistakes to avoid
- Reading the chart on day 1: wait for a few days of data.
- Logging a step before the action succeeds (log the teleport arrival in the destination place too, as he does).

## Apply to Fractnet (our application, not the source's claims)
- Any lobby + match game: log join, queue/elevator, teleport sent, arrived in match, first objective, match end.
- Use the drop per room/stage to place hints and difficulty fixes; re-check the same steps after each change.
- Our milestone list stays the one in [[skills/Design/roblox-growth-design/Roblox Growth Design - Evidence and Metrics Reference|Evidence and Metrics]] §3 (join, control, first action, first reward, loop complete).

Return to [[research/README|Research Index]].
