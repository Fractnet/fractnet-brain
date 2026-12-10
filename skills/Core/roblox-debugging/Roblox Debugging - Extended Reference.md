---
title: Roblox Debugging - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Debugging - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## A Stuck Player Watchdog That Logs the Cause
- Watchdog unfreezes stunned players: Intended holds not excluded -> One shared intended-hold list
- Heavy slow effects get "fixed": WalkSpeed compared with a constant -> Compare with the expected speed
- Exploiters spam the remote: No server rate limit -> Per-player cooldown on the server
- Client detects sustained input with no movement and reports with a cooldown.
- Server re-checks state itself and rate-limits reports.
- Anchored root, WalkSpeed, PlatformStand, controls and stale locks handled.

## Blind Review Scores - Noise, Panels and Shipping the Best Version
- Clip "passed" in iteration, failed at review: Single-reviewer scores run about 1 point high -> Decide with a 3-reviewer panel median per criterion
- A better earlier version is lost: Rebuilt in place without a backup -> Back up every scored version before rebuilding
- Shipped a regression: Shipped the latest build, not the best score -> Ship the best panel-scored version
- Every scored version backed up with its evidence
- Ship decision made on a 3-reviewer panel median per criterion, bar 8.5
- Shipped version is the best panel score; the ledger says which and why

## Client Hit Prediction for Melee Feedback
- "Hits land at the end of the animation": Feedback waits for a server round trip -> Play feel locally at the contact frame
- Attacker hears every hit twice: Server echo not suppressed -> Per-target echo window
- Third enemy in a sweep double-flashes: Echo keyed per swing, not per target -> Key by target
- Flash, hit-stop and sound play on the attacker's client at the contact frame.
- Damage, numbers and status effects only from the server.
- Server echo suppressed per target within a short window.

## Debugging Client-Server Desync
- Avoid: Debugging one side only. Always look at both.
- Avoid: Sending state as events (late joiners and re-streams break).
- Avoid: Client code writing replicated server state "just for display".
- Desync classified: missing, stale, divergent or out of order.
- Both sides inspected (Client/Server toggle or inspector tool).
- Server-owned state is read-only on the client, with a check that flags violations.

## Debugging DataStore Problems
- Avoid: Verifying a save with a cached `GetAsync`.
- Avoid: Debugging on the real key, or testing migrations in Studio against live stores.
- Avoid: Retrying throttled requests immediately in a loop (makes throttling worse).
- Symptom classified; uncached read done before anything else.
- Budget logged periodically and before bursts.
- Autosaves staggered; leaderboards and counters batched.

## Debugging Live Servers
- Avoid: No job id or version in logs, so live reports cannot be matched to a server.
- Avoid: Relying only on the Error Report for bugs that are not errors.
- Avoid: Debug tooling added during the incident instead of before it.
- Job tag and version logged at start, in every event, and visible in a menu.
- Gated admin commands: teleport to job, fetch server log, dump system state, raise log level temporarily.
- Every system registers a state dump.

## Debugging Physics and Network Ownership
- Avoid: Reading code before checking who owns the assembly.
- Avoid: Testing ownership bugs with one client.
- Avoid: Setting `CFrame` on unanchored assemblies every frame.
- Assembly answered: root, connected parts, mass, anchored.
- Owner answered, with a watcher over time and two or more clients.
- One mover per assembly (kinematic or constraints, not both).

## Debugging Race Conditions and Yield Order
- Avoid: `task.wait(n)` as a fix for load order.
- Avoid: Connecting `PlayerAdded` or `CharacterAdded` after a yield, without handling players or characters already present.
- Avoid: Holding a character reference across a yield without re-checking it is still current.
- Every "on added" subscription uses connect, then iterate existing, with a double-init guard.
- Character bindings clean up on respawn and re-check `player.Character == character` after waits.
- Server handlers change state before yielding, or hold a per-player busy flag.

## Debugging UI Layout and Input
- Avoid: Debugging layout in Edit mode instead of the device emulator in a play test.
- Avoid: Raising `ZIndex` on a child when its ancestor is the problem.
- Avoid: Trusting `ClipsDescendants` with rotated children.
- Studio debug tools: object-at-pointer, outline toggle, absolute size chain, selection logger.
- DisplayOrder bands written down and assigned to every ScreenGui.
- Rotated or rounded clipping uses CanvasGroup, sparingly.

## Reading Luau Errors and Stack Traces
- Avoid: Reading the top frame and fixing the line that crashed instead of the caller that passed nil.
- Avoid: Treating "Infinite yield possible" as harmless without checking for an earlier error.
- Avoid: Fixing the 20th consequence error instead of the first one.
- I read the whole message and identified which expression was nil or wrong.
- I checked the frame below the top for where the bad value came from.
- I scrolled to the first error in the Output.

## Server-Authoritative Freeze and Stun Timestamps
- Player frozen forever after an error: Unfreeze depended on a delayed callback -> Timestamp that expires by itself
- Second freeze ends early: First freeze's timer cleared the flag -> `max` of end times
- Target perma-locked by a group: No immunity -> Immunity window after each freeze
- Freeze, stun and root use `…Until` server-time attributes on the character.
- Overlaps merge with `max`; immunity starts at the end of the freeze.
- Released on death; cleared naturally on respawn.

## Streaming Joins - Frozen Players and Loading Screen Teardown
- Other players hang mid-air after spawning: Their client has not started simulating yet -> Expected; spawn on ground, optional cosmetic fade
- Players stuck after a join "fix": Server anchored roots, unanchor missed -> Never anchor to hide join poses
- Loading screen never leaves for some players: `WaitForChild` without timeout on streamed instance -> Timeouts plus a watchdog
- No server-side anchoring of characters to hide join behaviour.
- Spawns stand on solid ground and stream in first.
- Loading screen teardown is one idempotent function.

## The Debugging Method - Reproduce Isolate Bisect
- Avoid: Starting to change code before having a repro.
- Avoid: Fixing the visible wrong value instead of the first wrong value.
- Avoid: Bisecting in a shared place and breaking other people's tests.
- Repro written down with start state, steps, expected, actual and a rate.
- Cheat service, test profiles and seeded RNG exist, Studio-gated.
- Server or client answered first.

## ipairs Stops at the First nil - Cleanup Tables That Leak
- Looping sound never stops, gets louder: `ipairs` over a cleanup list with a `nil` before it -> `track()` that skips `nil`, or `table.pack(...).n`
- Works on most weapons, leaks on one: That weapon's optional layer is missing -> Same; add a test weapon with every optional part missing
- `#t` gives different answers after refactor: Table with holes; border is ambiguous -> Do not store `nil` in arrays
- No array is built from values that can be `nil`.
- Cleanup helpers have an `add` that ignores `nil`.
- Varargs with possible holes use `select("#", …)` or `table.pack`.

## Procedure: debugging

### Procedure
1. Classify the symptom with the quick finder in `23 Debugging Deep Dives/Debugging Start Here.md`:
   - Error text in Output: read errors (step 3).
   - Works in Studio, broken live: live servers, then race conditions.
   - UI shows a wrong number: desync.
   - Progress lost, rolled back or duplicated: DataStore problems.
   - Things vibrate or players get launched: physics and network ownership.
   - Button does nothing on phone or controller: UI layout and input.
   - Lag that grows over hours: memory leaks (use the performance-audit procedure).
   - Hitches: MicroProfiler.

2. Reproduce. Write the repro down: start state, steps, expected, actual, and a rate ("fails 3 times in 10"). Use Studio-gated tools to reach the state fast: a cheat service, test profiles, seeded RNG. Test with two or more clients when anything is shared, and with simulated latency when timing might matter.

3. Read the error properly.
   - Read the whole message and identify which expression was nil or wrong.
   - Scroll to the first error in Output. Later errors are often consequences.
   - Look at the frame below the top of the stack: the caller usually passed the bad value.
   - "Infinite yield possible" is a warning that often follows an earlier error; check before ignoring it.
   - Do not parse `debug.traceback` text; use `debug.info` when you need structured data.
   - Do not raise script timeouts; make long work yield.

4. Answer server or client first. Inspect both sides (Studio's Client/Server toggle). Many bugs are one side holding a stale or divergent copy.

5. Isolate the first wrong value. Do not fix the visible wrong value; find where it first became wrong. Put a tripwire on the value (an attribute changed signal, a single setter with an assertion) and trace back.

6. Bisect. On a copy of the place, never in a shared place others are testing in: disable systems by halves until the bug disappears, recording each step. For "it worked last week", bisect Version History, but not for bugs that live in stored data.

7. Explain before fixing. Write one sentence describing the sequence of events that produced the bad value. If you cannot, keep looking.

8. Apply the right fix pattern by family.
   - Desync: state goes through attributes or snapshots; moments go through remotes. Server-owned state is read-only on the client. Remote-driven state carries versions and can resync. Player-facing timers use `workspace:GetServerTimeNow()` and a server-set end time, never `os.clock()` or `os.time()` compared across machines. Never send state as events (late joiners and re-streamed instances miss them).
   - Races and yield order: every "on added" subscription connects first, then iterates existing players or characters, with a double-init guard. After any wait, re-check `player.Character == character`. Server handlers change state before yielding or hold a per-player busy flag. Module top levels never yield; a bootstrap defines init order. Readiness is an explicit flag or signal, never `task.wait(n)`.
   - Physics and ownership: answer which assembly and who owns it (watch over time with two clients) before reading code. One mover per assembly. Explicit ownership for NPCs, vehicles and interactive props, re-asserted after welds. Restore Humanoid state on every exit path of an ability, with a time cap. Do not use `TouchEnded` for zone exits.
   - UI and input: debug in a play test with the device emulator, not Edit mode. Check ancestors' `ZIndex` and `DisplayOrder`, one `UIScale` per branch, `gameProcessedEvent` respected, decorative full-screen frames not `Active`, and a `SelectedObject` set when a menu opens.
   - DataStores: do an uncached read first (`UseCache = false`), check budgets, look for stuck leases and writer identity, check version history for every loss report. Never debug on a real player's key.
   - Live servers: match reports to servers with job id and place version in every log line. Use gated admin commands (fetch server log, dump system state, raise log level). Ship logs off-server batched and without personal data. Feature flags let you turn a system off without a release. Open Cloud Luau Execution does not reach running live servers.

9. Verify. Run the repro at least twice as many times as it originally took to fail, under stress (latency, a real phone, multiple clients). Three clean runs do not prove a timing bug fixed.

10. Leave a guard. An assertion, validation, test, counter or debug tool that would catch this bug or its cousins. Write one line in the bug log. Remove injected delays and debug seeds before publishing.

### Hard rules
- No code changes before a written repro (except adding logging).
- No `task.wait(n)` as a fix for load order.
- No silencing nil errors with `if x then` everywhere; find the missing data.
- No untested fix code run in a production console.
- Debug and admin remotes are Studio-gated or allowlisted on the server and validate input.

### Report format
```
Symptom: ...
Repro: steps, rate
Cause (one sentence): ...
Fix: file and change
Verified: N runs under <conditions>, 0 failures
Guard left: ...
```

### Checks before finishing
- [ ] Repro written with a rate.
- [ ] Server or client answered.
- [ ] First wrong value found.
- [ ] Cause explained in one sentence.
- [ ] Verified at twice the original run count under stress.
- [ ] Guard added; debug-only code removed.
