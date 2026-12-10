---
title: Stop Making AI SLOP in Roblox (Claude Code Tutorial)
tags:
  - research/video
  - ai-tools
---

# Claude Code anti-slop setup

- Source: 30dev, https://www.youtube.com/watch?v=erYImfnGv-0
- Date: 2026-11-19 · Length: 21:25 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: slop comes from bad setup and letting the AI decide creatively. Use the desktop Code tab, a vault, skills, Studio + Blender MCPs; you own every creative decision. Rated 4/10: we already run this setup.

## Setup (mostly already ours)
- Claude desktop app Code tab, not claude.ai web: local file access. Mobile app can steer long runs.
- Vault as structured memory; compaction re-reads chat history, so short MD files save tokens.
- Skills = instruction files loaded on demand; can be auto-triggered from the vault instead of slash commands.
- Studio MCP: AI Assistant > ... > Settings > MCP servers > enable. Blender MCP: Claude drives Blender headless; he has 0 hours in Blender.
- Plugins he likes: Superpowers (he credits Anthropic; verify, likely community), Ponytail (token-lean code), GitHub (backups).

## Habits worth keeping
- Claude is a tool, not an idea generator: you choose values, style, references. "Make it 100x prettier" fails; "RDR2 lighting/textures/camera + 10-15 reference images" works.
- Blender models: greybox the mesh first, then texture. AK-47 from one prompt + ~14 references (12 real, 2 CS:GO).
- No AI sound effects: Creator Store audio is better.
- Tell Claude to ask questions and never assume; read its reports so breakage is caught early.
- When an output is right, have it saved to the vault as the workflow to repeat.

## Mistakes to avoid
- Generic "make it better" prompts with no references.
- Turning on claude.ai chat memory and treating it as project memory; it is unstructured.
- Installing plugins/skills from GitHub without reading them.

## Apply to Fractnet (our application, not the video's claims)
- Nothing new to set up. Keep the approve-then-log loop (`studio/patterns/`).
- Add to game AGENTS.md prompts: greybox-then-texture for Blender models; audio from Creator Store.
- See [[research/videos/claude-obsidian-vault-basics|claude-obsidian-vault-basics]] (same ground).

Return to [[research/README|Research Index]].
