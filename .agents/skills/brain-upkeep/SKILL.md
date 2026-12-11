---
name: brain-upkeep
description: Keep the Fractnet brain current. Copy approved "Pattern for brain" handoff sections into studio/patterns, update indexes, push the brain, and bump .brain (and its skills) in each game. Use for "update the brain", "sync the brain", "save this pattern", after the user approves an output, or after editing a skill. Not for studying outside sources (research-source).
---
# Brain upkeep

Runs in the brain repo (this PC: `Desktop\Projects\Fractnet\Repositories\Vaults\roblox-brain`). Games live in `Desktop\Projects\Fractnet\Repositories\Games\`.

## Steps

1. **Sync.** In the brain: `git pull` on `main`.
2. **Collect patterns.** In each game repo, grep `handoff/*.md` for `## Pattern for brain`. Skip any already in `studio/patterns/` (match the game and file path on the `From:` line).
3. **Write each pattern** as `studio/patterns/<kebab-slug>.md` from the template in `studio/patterns/README.md`: the exact choices that made it right (sizes, colours, timings, structure), file paths, reference image, and a repeatable prompt or steps. Add one line to that README's Entries.
4. **Other studio notes** the user asked for go in `studio/games`, `studio/systems` or `studio/analytics`, each with an index line.
5. **Skill edits** go in `.agents/skills/<name>/SKILL.md` here. Keep each under about 3 KB, and update the table in `.agents/README.md`. Agents load skills from this clone through user-level links, so a commit here is live on this PC at once.
6. **Commit** in the brain: `brain: <what>`, last line `Agent: <agent>`, no other trailers. **Push only after the user's OK** (research-only pushes are pre-approved).
7. **Update games.** For each game, on a clean `main`: `./scripts/update-brain.ps1`. It bumps `.brain` and commits. Push after the user's OK.

## Report

The patterns added, the commits, and which games were bumped or skipped and why (dirty tree, not on main).
