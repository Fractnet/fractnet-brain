---
name: game-concept
description: Judge, compare or pick a Roblox game idea or niche with the teardown grid, validation checks and a red-team pass, then save a Build/Change/Kill verdict. Use for "game idea", "should we make X", "what should our next game be", "is this niche good", "what's trending", trend or fast-follow games. Not for studying one video (research-source) or launch readiness (launch-gate).
---
# Game concept

Runs in the brain repo; the result goes to `studio/games/<slug>.md`. `<brain>` below is the repo root there, or `.brain/` when reading from a game.

## Steps

1. **One sentence.** Ideal player (age, what else they play) + fantasy verb + the hook. If the fantasy doesn't read from the name and a thumbnail alone, fix that first.
2. **Market scan.** Top 3-5 games in the niche plus one fading or abandoned hit. For each: CCU, visits, age, last update, top-earning products. Use web search or the user's numbers; mark every figure as checked live, user-given or estimate. Search the concept on Roblox: many near-identical thumbnails means saturated.
3. **Teardown grid.** Fill `<brain>/studio/patterns/game-teardown-grid.md`, one row per game plus ours. Change about 20% of cells, each change backed by a reason; keep the rest proven.
4. **Validate.** Check demand, gap, readable mechanic and mobile friction against:
   - `<brain>/research/videos/viral-game-validation-checklist.md`
   - `<brain>/research/videos/off-platform-idea-sources.md` and `find-ideas-before-they-blow-up.md`
   - Trend or fast-follow games: `<brain>/skills/Design/roblox-growth-design/Roblox Growth Design - Trend Games Reference.md`
5. **Money.** Who pays (kids ask parents; teens and adults spend their own), the must-buy products, and whether ads will reach that audience. See `<brain>/research/videos/player-segment-monetization.md` and `100-ccu-ai-game-2m-robux.md`.
6. **Scope.** Solo + AI build time in weeks, the riskiest system, and the smallest playable test.
7. **Argue against it.** One honest red-team pass: the three strongest reasons it fails (saturation, wrong audience for ads, scope, retention after day 1, a dev already fixing the fading hit). Use "Concept debate" in `<brain>/skills/Design/roblox-game-design/Roblox Game Design - Concept Selection Reference.md`.
8. **Verdict.** Build, Change (name the one change that flips it) or Kill. Comparing ideas: a table, one column per idea, same rows.

## Save

`studio/games/<slug>.md` (add a line to `studio/games/README.md`):

```md
---
title: <game name>
tags: [studio/game]
---
# <game name>
- Status: concept · Verdict: Build | Change | Kill · Date: <YYYY-MM-DD>
- Pitch: <one sentence>
## Market
## Teardown grid
## Money and scope
## Risks (red team)
## Next step
```

Commit `studio: <slug> concept` with last line `Agent: <agent>`. Push only after the user's OK.
