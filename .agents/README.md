# Fractnet skills

One copy of every studio skill, shared by Claude Code, Codex and Antigravity. Each skill is `skills/<name>/SKILL.md`: a short procedure that points into brain notes instead of repeating them.

## Setup

- Brain repo: run `./.agents/link-skills.ps1` once after cloning (Claude Code reads `.claude/skills`; Codex and Antigravity read `.agents/skills` directly).
- Game repo: `./scripts/update-brain.ps1` links `.agents/skills` and `.claude/skills` to `.brain/.agents/skills`. Updating the brain updates every game's skills.

## Calling a skill

Agents pick a skill by itself when the request matches its description. To force one:

| Agent | How |
| --- | --- |
| Claude Code | `/research-source <link>`, or name it in a message |
| Codex | `$research-source <link>`, or `/skills` to pick from a list |
| Antigravity | Name it in a message: "use the research-source skill on <link>" |

## Skills

| Skill | Use when | Runs in |
| --- | --- | --- |
| `research-source` | Study a video, post, doc or article into a rated research note | brain |
| `game-concept` | Judge, compare or pick a game idea or niche | brain |
| `brain-upkeep` | Copy approved patterns into the brain, push it, update games | brain |
| `launch-gate` | Go/no-go before publishing or starting ads | game |
| `thumbnails-ads` | Thumbnails, icons, ad creatives, CTR and ad tests | game |
| `security-review` | Remotes, data, purchases, "can this be exploited" | game |
| `debugging` | Errors, "broken", desync, works in Studio but not live | game |
| `performance-audit` | Lag, low fps, memory growth, phone crashes | game |
| `ui-review` | Build or check any UI on phone, tablet, PC and console | game |
| `quality-score` | Score an output 0-10 before it becomes a pattern | either |

Editing a skill: change it here in the brain, push, then run `update-brain.ps1` in each game. Keep each SKILL.md under about 3 KB; detail belongs in brain notes.

Some procedures are adapted from the fwjelaa vault (CC BY 4.0); see `LICENSE`.
