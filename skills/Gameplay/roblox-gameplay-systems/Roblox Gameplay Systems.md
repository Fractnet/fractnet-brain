---
name: roblox-gameplay-systems
last_reviewed: 2026-12-10
---

# Roblox Gameplay Systems

> Reference: [[skills/Gameplay/roblox-gameplay-systems/Roblox Gameplay Systems - Extended Reference|Systems (combat, damage, quests, progression, tools)]]
> More: [[skills/Gameplay/roblox-gameplay-systems/Roblox Gameplay Systems - Genres and 2D Reference|Genres and 2D]] · [[skills/Gameplay/roblox-gameplay-systems/Roblox Gameplay Systems - Worked Builds Reference|Worked Builds]]
## Quick Reference

Building game systems end to end: combat, damage, status effects, quests, progression, rounds, inventories, shops, codes, daily rewards, rebirth, leaderboards, pets, genre systems (obby, tycoon, tower defense, racing, horror, arena) and 2D games.

**Shape of every system**: config module (data, no logic) -> server service (validates, owns state, mutates synchronously, marks the profile dirty) -> remotes declared in one place with rate limit + arg validators -> client controller that only requests and renders attributes -> tests.

**Rules that stop the common bugs**
- One player-data writer, one `ProcessReceipt`, one server entry script, one place that creates remotes.
- Check and write with no yield between them (or a per-player busy flag); value-granting actions are idempotent.
- Rewards are mark-and-grant in one synchronous block; refuse (mark nothing) on a full bag for free rewards; force-grant paid receipts.
- Time is server UTC (day index from `os.time()` with an explicit offset); never the client's clock.
- Codes: server-only list, normalised input, rate limit plus miss lockout, never reveal unreleased codes.
- Leaderboards: the profile is the truth, the ordered store an index; write on an interval only when changed; weekly boards are a new store each week.
- Damage: one ordered pipeline (base -> multipliers -> armour/resist -> crit -> clamp) computed on the server.

**Worked builds** (see Worked Builds reference): codes, daily rewards, global leaderboards, melee combat, pet hatching, quest chains, rebirth, round loop, saved inventory, shop with passes and products, arena shooter, roleplay town, survival gather-craft-place.

Related: [[skills/Gameplay/roblox-npc-ai/Roblox NPC AI|NPC AI]] for enemies, [[skills/Gameplay/roblox-physics/Roblox Physics|Physics]] for movers and vehicles, [[skills/Design/roblox-monetization/Roblox Monetization|Monetization]] for purchases.
