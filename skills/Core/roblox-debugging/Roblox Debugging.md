---
name: roblox-debugging
last_reviewed: 2026-12-10
---

# Roblox Debugging

> Reference: [[skills/Core/roblox-debugging/Roblox Debugging - Symptoms Reference|Symptoms (grep by what you see)]]
> More: [[skills/Core/roblox-debugging/Roblox Debugging - Testing and QA Reference|Testing and QA]] · [[skills/Core/roblox-debugging/Roblox Debugging - Extended Reference|Extended]]
## Quick Reference

**Start from the symptom.** Grep the symptoms reference for the words you would use ("black screen", "twice", "T-pose", "rollback", "nothing happens"). Each line gives likely cause and fix.

**Method**: reproduce -> isolate -> bisect -> verify.
- Write the repro first: start state, steps, expected, actual, how often. No code changes before a repro.
- Answer "server or client?" first; inspect both sides (Studio Client/Server toggle). Fix the first wrong value, not the visible one.
- Read the whole error, then the frame below the top (where the bad value came from), then scroll to the first error in Output.
- Bisect in a personal place, never the shared one. Keep Studio-gated cheats, test profiles and seeded RNG ready.

**Classes of bug**
| Symptom | First check |
|---|---|
| Desync | Classify: missing, stale, divergent or out of order; state goes through attributes, not events |
| Race / load order | Connect, then iterate existing (players, characters, tagged); re-check `player.Character == character` after waits; never `task.wait(n)` as a fix |
| Physics jitter | Who owns the assembly (root, mass, anchored), with 2+ clients; one mover per assembly |
| DataStore | Uncached read first; log request budget; never debug on the real key |
| UI layout | Device emulator in a play test; the ancestor, not the child ZIndex; DisplayOrder bands |
| Live-only | Job id and version in every log line; gated admin commands to fetch logs and dump state, added before incidents |

**Testing and QA** (see the Testing and QA reference): test every feature in Run, Test (both sides) and Server & Clients; Network Simulator at 3G for latency work; force stream-out to catch nil bugs; fixture saves for migrations; a controllable clock for time-based features.

See the Extended reference for per-topic deep dives and the debugging procedure.
