---
name: roblox-ai-tools
last_reviewed: 2026-12-10
---

# Roblox AI Tools

> Reference: [[skills/Tools/roblox-ai-tools/Roblox AI Tools - Extended Reference|Full reference]]
## Quick Reference

Using AI agents and generators for Roblox work: code assistants, Studio Assistant, MCP agents, 3D/texture/audio/image generation, in-game LLM NPCs, and the policies around AI content.

**What models get wrong in Roblox** (check every AI diff for these): deprecated APIs (`wait`, `spawn`, legacy chat, old teleport/badge calls), client-trusted remotes, `SetAsync` player data, `ProcessReceipt` returning booleans, unpinned or invented APIs and asset ids, UI that ignores safe areas and touch, physics fixed by setting CFrame every frame.

**Working rules**
- Plan multi-system work first; small steps; snapshot plus named save before bulk AI edits.
- Prompt with the exact API, constraint and acceptance check; verify by running (Studio playtest, tests), not by reading.
- Do not let the maker grade itself: an independent reviewer or rubric decides quality (see Game Design - Concept Selection reference).
- Sub-agents and skills cost tokens on every load: keep skill descriptions short, load references on demand.
- Keep unreleased game code private: choose the account type and training setting deliberately, deny secret files in agent permissions, never paste sessions publicly.
- AI output is not ownerless: check each tool's licence (free-plan output may not be allowed in a monetised game). Generated assets still go through import QA (scale, pivot, budgets, collision).
- AI thumbnails and trailers must show what the game actually contains.

See the reference for the per-domain AI pitfalls, asset generation pipelines, cost benchmarks and Windows tooling pitfalls, and [[skills/Tools/roblox-studio-mcp/Roblox Studio MCP|Studio MCP]] for agent-driven Studio work.
