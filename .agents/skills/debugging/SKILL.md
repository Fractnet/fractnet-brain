---
name: debugging
description: Find and fix the root cause of a Roblox bug by reproducing, isolating, bisecting, fixing and verifying. Use for errors in Output, "it's broken", "doesn't work", infinite yield, nil errors, desync, rubber-banding, races, physics ownership, "works in Studio but not live", or a failing check or test. Not for slowness (performance-audit).
---
# Debugging

Runs in the game repo. `<brain>` = `.brain/`.

## Steps

1. **Symptom lookup.** Grep `<brain>/skills/Core/roblox-debugging/Roblox Debugging - Symptoms Reference.md` for the error text or symptom. Read only the matching entry.
2. **Reproduce.** Exact steps, where it happens (Studio, live, server, client, one device), and the full error with its stack. Ask the user for the Output or F9 text if you can't run it. Without a repro, collect evidence before you change code.
3. **Isolate.** Which side (server or client), which module, which line. Read the code path end to end. Check the usual causes: a module yielding at require, `WaitForChild` on a wrong path, client and server disagreeing on state, network ownership, the order of `Start()` calls.
4. **One hypothesis at a time.** Add a minimal probe (a tagged `print` or `warn`), confirm or reject it, then remove the probe. If it used to work, bisect: `git log` and `git bisect`, or revert suspects one by one.
5. **Fix the root cause**, not the symptom. No blind retries, `task.wait` padding or `pcall` swallowing errors.
6. **Verify.** Re-run the same repro, then the checks in `AGENTS.md`. If you can't playtest, say exactly what the user must test.

## Report

Cause (file:line), fix, evidence that it's fixed (or the test the user still has to run). Remove all probes.

Deeper method: `<brain>/skills/Core/roblox-debugging/Roblox Debugging.md` and `... - Testing and QA Reference.md`.
