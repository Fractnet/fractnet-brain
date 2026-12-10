---
title: Claude + Obsidian for Roblox Development Explained Like You're 5
tags:
  - research/video
  - ai-tools
---

# Claude + Obsidian vault basics

- Source: slinkygood, https://www.youtube.com/watch?v=mHcXNpLnU5I
- Date: 2026-11-19 · Length: 9:01 · Studied: 2026-12-10 (full auto transcript + description prompt)
- TL;DR: beginner intro to an Obsidian vault as Claude's memory: set it up, feed it reference images and tutorials, and log what worked. Rated 4/10 for us; we already run this pattern.

## Ratings (usefulness to Fractnet, 1-10)

### Core idea
- 8: Vault = a folder of Markdown notes Claude reads. Our brain is exactly this.
- 8: Claude forgets between chats; the vault holds the memory. Solved for us by AGENTS.md + `.brain/`.
- 9: After you approve an output, log it so it gets reused. Best tip; we had no place for it (now `studio/patterns/`).
- 5: Linked notes help the AI "connect the dots". Overstated: Claude only reads what it opens; the graph is for humans.
- 3: Aim for "the biggest vault ever". Bigger costs tokens and buries notes.

### Setup
- 2: Install Obsidian, create a vault, delete the welcome note. Trivial.
- 5: Open Claude on the exact vault folder. Our per-game `.brain` submodule is better.
- 5: Description prompt layout: `00 Start Here`, Game Idea, Bugs, Changelog, Systems, Scripts, References, Inbox. Overlaps our TODO/handoff; a Scripts folder in the vault drifts from repo code.
- 7: "Always read Start Here first; update it after every session." Same as our AGENTS.md + handoff notes.

### Feeding references
- 7: Send reference images; have Claude study them and save notes. Good for UI, thumbnails, builds.
- 7: It won't save anything unless told to. Make it a standing rule, not a per-prompt ask.
- 8: A "Takeaways for <game>" section per reference. Same as our "Apply to Fractnet".
- 6: Research unknowns and cite sources. Costs credits; only when it matters.
- 3: Download tutorial videos for Claude to study "frame by frame". Claude can't watch video; transcripts work, frames need extra tools and tokens.
- 4: "Now Claude makes perfect stud UI with Figma". Anecdote, no result shown.

### Claims
- 2: "Exact quality I want, literally whatever I want". A vault improves consistency, not quality.

## Mistakes to avoid
- Keeping code copies in the vault (drift from the repo).
- Growing the vault for its own sake.
- Expecting the AI to save lessons without a rule telling it to.

## Apply to Fractnet (our application, not the video's claims)
- Approved outputs: game agents add a `Pattern for brain` section to their handoff note (rule in template AGENTS.md); brain upkeep copies it into `studio/patterns/`.
- Reference images go in `research/references/` with "How it would work in Roblox" + "Apply to Fractnet".
- Skip: vault Scripts folder, graph size goals, downloading videos.

Return to [[research/README|Research Index]].
