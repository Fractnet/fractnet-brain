# Patterns

Outputs Fract approved, kept so agents can repeat them instead of being re-taught. One file per pattern: `<kebab-slug>.md`.

## Entries

- [[studio/patterns/game-teardown-grid|game-teardown-grid]]: grid to compare a niche's top games and pick the ~20% we change, for one ideal player.

Game agents cannot edit the brain. They put a `Pattern for brain` section in their handoff note; brain upkeep copies it here.

```md
---
title: <pattern name>
tags: [studio/pattern]
---
# <pattern name>
- Kind: UI | model | build | VFX | animation | audio | system | other
- From: <game repo>, <commit or file path> · Approved: <YYYY-MM-DD>
- Reference: <image path or link, if any>

## What it is
## Why it works
- <the specific choices Fract approved: sizes, colours, timings, structure>

## How to repeat it
- <steps or a prompt that reproduces it>
```
