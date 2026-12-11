---
name: performance-audit
description: Measure-first performance audit for Roblox covering frame time, memory, network, physics, rendering and mobile budgets, with before and after numbers. Use for lag, low fps, stutter or spikes, memory growing over time, high ping, phone crashes, slow server, or "optimize this". Not for errors (debugging).
---
# Performance audit

Runs in the game repo. `<brain>` = `.brain/`. No optimisation without a measurement or an obvious static cost.

## Steps

1. **Target.** Which device and scene, and what "good" means. Default budgets: "Starting Performance Targets" in `<brain>/skills/Core/roblox-performance/Roblox Performance Reference.md`. Mobile first.
2. **Measure.** Ask the user for, or capture through Studio MCP if available: MicroProfiler dump (Ctrl+F6), F9 memory by category, network KB/s, Script Profiler. Name the top costs with numbers.
3. **Static scan** for known costs in the code path:
   - per-frame loops and connections never disconnected
   - unbounded tables, remotes fired per frame
   - unanchored or high-collision parts, particles, texture memory, draw calls
   - `Instance.new` in hot loops
4. **Fix the biggest cost first**, one change at a time. Patterns: "Optimization Patterns" and "Mobile-Specific Optimization" in the same note.
5. **Re-measure** the same scene. Keep a fix only if the number moved.

Full procedure if needed: `<brain>/skills/Core/roblox-performance/Roblox Performance - Extended Reference.md`, "Procedure: performance audit".

## Report

| Cost | Before | Change (file:line) | After |
| --- | --- | --- | --- |

Mark static-only findings as unmeasured. Never claim a speed-up you didn't measure.
