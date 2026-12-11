---
title: Every Trick To GOOD Ai Roblox Games
tags: [research/video]
---
# 28 tips for AI-built Roblox games
- Source: Dumble, https://www.youtube.com/watch?v=yv-ZLjaULkg
- Date: 2026-11-09 · Length: 11:22 · Studied: 2026-12-11 (full auto transcript)
- TL;DR: beginner listicle of prompting, agent setup and game basics, shown on a one-day Fruit-Ninja-style sword game. Rated 4/10: almost all already in the brain or our agent setup; sponsored by ForgeGUI (about a third of tips route through it).

## Prompting
- Exact words over vague nouns ("curved katana with a glowing blue edge", not "a sword"); give place and size ("next to spawn, ~2x a character").
- Dictate instead of typing: rambling gives more context (Wispr Flow or OS voice typing).
- Add "Before you start, ask me five questions." to big prompts; claims visibly better results.
- Screenshot reference beats adjectives like "cool".
- One feature at a time, test, then the next.
- Bug reports: paste the red Output error, ideally plus a recording.

## Agent setup
- Make the agent press Play and check its own work before it says done; "fidelity passes" (repeat check-and-fix) as a short instruction, uncapped until it matches the reference.
- Memory file (CLAUDE.md), skills for repeated jobs, MCP to Studio and asset tools, multiple agents with one master that keeps them out of each other's files.
- Effort by task: high for system plans, low for a button colour.
- Pre-set permissions before leaving it overnight: his run stalled 10 min in on an approval, 8 h lost.
- Save a version before big changes (Studio version history).

## Game basics (all covered elsewhere)
- Locked art-style sheet; UI as a kit, not per button; replace default sounds.
- Every action gets three kinds of feedback: sound, shake, number popup.
- Mobile check in Studio phone view; claims ~80% of players on phone (unverified, no source).
- Loop in two sentences; something to do in the first 10 s (his: forced fake tutorial match).
- All tuning numbers in one settings script.
- Save progress first; show odds on paid random items (policy).
- Watch a playtester silently; every explanation you want to give is a fix.
- Several thumbnail versions, copy structure of top games; in-game photo camera without UI for screenshots.
- Ads: small budget over longer time, not $20 in 3 days (one anecdote).

## Mistakes to avoid
- Treating the sponsor's asset tool as required; most tips work without it.
- "It's broken" with no error; 10 asks in one prompt.

## Apply to Fractnet (our application, not the video's claims)
- Most is already in our setup (AGENTS.md, skills, MCP, coordinator + threads, quality-score, launch-gate, ui-review). No skill change needed.
- Worth trying: a "ask me up to five questions first" step at the start of game-concept or any new-system build when the brief is one line.
- Overnight or long autonomous runs: confirm permission mode before starting, so nothing waits on approval.
- Thumbnails: add a UI-hidden in-game photo camera to the template as a cheap capture route (compare with studio-ctr-gfx-thumbnails).

Return to [[research/README|Research Index]].
