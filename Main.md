---
title: Roblox Main Router
tags:
  - roblox
  - ai-router
  - main
---

# Roblox Main Router

This is the Fractnet brain: general Roblox knowledge, included in projects as the `.brain/` submodule. It routes you to notes; it is not task context in itself. Never preload the vault.

Studio conventions, types and project standards live in each repo's `AGENTS.md` and `docs/standards/`, not here. The repo's instructions and established code always win over notes here.

## Route

1. Look at the active repo first.
2. Load one category router.
3. Load one matching quick note.
4. Add another quick note only when the task clearly crosses domains.
5. Open a reference only for a specific missing detail, and read only the relevant section.

## Categories

| Request involves | Load |
| --- | --- |
| Luau, architecture, networking, security, persistence, cross-server state, performance, debugging and QA | [[skills/Core/Core Skills|Core Skills]] |
| Building, modeling, gameplay systems, physics, NPCs, cameras, input, GUI, animation, VFX, lighting, audio, localization | [[skills/Gameplay/Gameplay Skills|Gameplay Skills]] |
| Game loops, concept selection, psychology, discovery, trends, retention, analytics, economy, monetization, production | [[skills/Design/Design Skills|Design Skills]] |
| Studio access, Rojo, package managers, linting, audits, CI, Open Cloud, publishing, AI tools | [[skills/Tools/Tools Skills|Tools Skills]] |
| Frameworks, third-party libraries, package APIs, migrations | [[skills/Packages/Packages|Packages]] |

## Studio and research

- [[studio/README|Studio]]: our own approved patterns, reusable systems, past games and analytics. Check it first when repeating a look, reusing a system or judging an idea.
- [[research/README|Research]]: studied videos and reference images from outside. For game ideas, niche, style, marketing or monetization.

Load the index, then one entry. New findings go in these folders, not in `skills/`.

## Agent skills

Repeatable studio workflows (research a source, judge a game concept, launch gate, security review and more) live in `.agents/skills/`, shared by every agent. Index and how to call them: `.agents/README.md`. Those are procedures; the notes in `skills/` are knowledge.

## Context budget

- At most three notes before you start work: Main, one category router and one quick note.
- Do not reopen a note you already loaded unless it changed.
- Navigation, backlinks and related-note lists are not instructions to load anything.
- Never follow links recursively or scan a whole category.
- Search a reference by heading and read the smallest relevant section.
- If no route matches, choose the closest category and begin with one quick note.
- Debugging by symptom: grep [[skills/Core/roblox-debugging/Roblox Debugging - Symptoms Reference|Symptoms]] directly.

Adapted from [TabooHarmony/roblox-brain](https://github.com/TabooHarmony/roblox-brain) (MIT). Notes whose front matter says `source: fwjelaa vault` are condensed from the fwjelaa vault (CC BY 4.0). See `LICENSE`.
