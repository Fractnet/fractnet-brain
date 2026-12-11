---
name: quality-score
description: Score a built output 0-10 on the studio rubrics (game system or code, UI, world or level, 3D model, PBR material, sky and lighting, animation, VFX, tutorial) with hard gates and an 8.5 pass bar. Use when the user asks to "score", "rate" or "grade" work, asks "is this good enough", or before an output is proposed as a Pattern for brain.
---
# Quality score

`<brain>` = `.brain/` in a game, the repo root in the brain. Rubrics: `<brain>/skills/Tools/roblox-tooling/Roblox Tooling - Quality Rubrics Reference.md`. Read only the section for this kind of output. Thumbnails: use the rubric in `thumbnails-ads`.

## Steps

1. **Pick the rubric** section for the output kind, and name it.
2. **Hard gates first.** Any failed gate caps the score at 5.0. Name the failed gate.
3. **Score each criterion** 0, 1 or 2 with **evidence**: file:line, a screenshot, a measurement or a test result. If you can't see it (Studio-only), score it `?` and say what the user must check. Never assume a pass.
4. **Compute**: `score = 10 × Σ(W × pts/2) / ΣW`, rounded to one decimal.
5. **Be strict about your own work.** If you built it, say so, and score as a reviewer who didn't.

## Report

```
<kind> · <score>/10 · PASS (≥ 8.5) | FAIL
Gates: all pass | failed: <gate>
| # | Criterion | W | Pts | Evidence |
Fix next: <lowest weighted criterion and the concrete change>
```

On a PASS that the user approves, suggest a `## Pattern for brain` section in the handoff note (see `AGENTS.md`).
