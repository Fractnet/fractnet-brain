---
title: Roblox Debugging - Testing and QA Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Debugging - Testing and QA Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Automated Testing with TestEZ and Jest-Lua
- Avoid: Testing glue code and UI instead of economy, odds and data.
- Avoid: Calling `os.clock()`, `tick()` or `math.random` inside logic that tests need to control.
- Avoid: Mocking everything, so tests break on refactors and prove nothing.
- Economy formulas, odds, migrations, remote validators and config invariants have specs.
- Clock and randomness injected; no waits in unit tests.
- Fakes for DataStore and other services, able to simulate failures.

## Crash and Error Telemetry
- Avoid: Relying only on player reports to learn about errors.
- Avoid: Messages with ids and numbers in them.
- Avoid: Treating client-reported errors as trustworthy.
- Error Report reviewed after each release, filtered to new errors.
- Ignore and Group rules maintained.
- Error messages stable, variable data excluded.

## Debugger Breakpoints and Logging
- Avoid: Print-driven debugging with prints that never get removed (or that get removed and re-added weekly).
- Avoid: Breakpoints without a context, stopping the wrong side.
- Avoid: `pcall` everywhere, swallowing errors and their stacks.
- Team knows conditional breakpoints, logpoints and Trigger At.
- A shared logger with tags, levels and rate limiting.
- System boundaries use `xpcall` with traceback, and log failures.

## Developer Console and Stats
- Avoid: Reading memory in Studio and trusting it.
- Treating high memory as a bug. Docs: high usage alone is not necessarily a problem; investigate if the crash rate exceeds 2 to 3%, especially after an update.
- Avoid: Looking only at the client. The server view needs owner or edit permission; ask the owner to check.
- The team knows how to open the console on every platform, including the menu route on phones.
- Server output is checked in a live server after every release.
- Baseline memory per category recorded per release (client on a mid phone, server at full load).

## Dupe Hunting Test Script - Trades, Gifts, Drops and Rejoins
- Avoid: Auditing memory only, not the saved data read back after the attack.
- Avoid: Testing trades with one client and a dummy, so no real race ever happens.
- Avoid: Running attack scripts in the live universe.
- Conservation audit module covers every inventory and currency.
- Each attack in section 2 run with two or more clients.
- Each attack rerun with slow and failing store knobs.

## Gated Tester Commands and Debug Panels
- Avoid: Checking permission only on the client (hiding the button).
- Avoid: Allowlisting by username or a client-sent flag.
- Avoid: One "admin" boolean for everything, so a viewer can mint currency.
- Server-side role check on every call, by UserId or group rank.
- Per-command minimum role and test-only flag.
- Strict argument validation in each command.

## Genre QA Passes - Test Checklists per Game Type
- Avoid: Running only the generic release checklist and calling the game tested.
- Avoid: Testers who play normally. Nobody tried to break it, so nothing broke.
- Avoid: Testing odds by eye with 20 hatches.
- Generic release checklist done.
- Genre pass for each genre the game mixes (a tycoon with pets runs both).
- A named breaker ran it on a real server, with evidence per row.

## In-Game Bug Report Button with Automatic Context
- Avoid: Trusting the `userId` in the client payload.
- Avoid: No size limits; one exploiter fills your store.
- Avoid: One HTTP request per click with no batching or fallback.
- Build, JobId, time, position, device and recent client errors captured.
- Server validates types and sizes; identity from the server.
- Cooldown per player and cap per server.

## Load and Soak Testing Servers - Long Sessions and Many Clients
- Avoid: Soaking in Studio.
- Avoid: A long test with no churn: nobody leaves, so per-player leaks hide.
- Avoid: Sampling only total memory; no instance or custom counters to say where.
- Remote handlers delegate to service functions that synthetic load can call.
- Sampler logs memory, instances, heartbeat, bandwidth and custom counters.
- Soak on a published private server, several hours, with join and leave churn.

## Multi-Client and Device Playtesting Protocols
- Avoid: Running a live session for bugs Studio's eight-client test would have found.
- Avoid: Mixing verification, exploration and first-impression goals in one session.
- Avoid: No build label, so reports describe an old build.
- Session type chosen (verification, exploratory or experience).
- Studio rehearsal with Server & Clients, Device Simulator and Network Simulator done.
- Test place published; test data reset; build label visible.

## Multi-Client and Live Testing
- Avoid: Only ever testing as the first player in the server.
- Avoid: No snapshot path for late joiners.
- Avoid: Testing timing-sensitive features with zero latency.
- Two-client test with join order both ways for every multiplayer feature.
- Leave and rejoin mid-interaction tested.
- Network Simulator on for timing features.

## QA Checklists Before Release
- Avoid: One checklist for every change, so people skip it for small ones and then skip it for big ones.
- Avoid: Ticks without evidence.
- Avoid: Testing only on the developer's PC.

## Save Migration Tests - Fixture Saves and Golden Files
- Avoid: Only testing a "new player" profile per version.
- Avoid: Fixtures with real user names or chat content committed to the repo.
- Avoid: Goldens regenerated blindly whenever a test fails.
- At least one fixture per historical schema version.
- Pathological fixtures (missing tables, wrong types, NaN, unknown ids).
- Runner checks golden equality, idempotence and paid-value invariant.

## StreamingEnabled QA - Forcing Stream-Out to Catch Nil Bugs
- Avoid: QA in Studio with `LowMemory` on a powerful PC, so nothing ever streams out.
- Avoid: Turning streaming off to make bugs go away (Instance Streaming explains why that crashes phones on large maps).
- Avoid: Fixing nil errors with longer `WaitForChild` timeouts instead of tag-based setup.
- QA place or project config with `Opportunistic` and a reduced target radius.
- Each interactable used, left, returned to and used again.
- Far spawn, internal teleports and respawn tested.

## Testing Strategies and Frameworks
- Avoid: Reporting Edit-mode success as "works".
- Avoid: Testing pure logic through the UI by hand.
- Avoid: `math.random` inside formulas under test (non-deterministic failures).
- Every changed script compiles, type-checks and passes lint.
- Pure modules for money, drops, curves, migrations and validation, with specs.
- Randomness injected and seeded in tests.

## Testing Time-Based Features with a Controllable Clock
- Avoid: Calling `os.time()` directly in five systems, so time travel only half works.
- Avoid: Using the client's clock for claims.
- Avoid: Testing by waiting real time, so boundary cases never get tested.
- One Clock module; no stray `os.time(` or `DateTime.now(` elsewhere.
- Pure functions take `now`; boundary specs exist for each time feature.
- Negative durations clamped; caps on long absences.

## UI Automation with VirtualInput and StudioTestService
- Avoid: Trying to use VirtualInputManager; it is internal.
- Avoid: Reading `GetTestArgs` on the client and getting nothing.
- Avoid: Fixed `task.wait(2)` instead of waiting on a condition.
- Plugin runner runs suites sequentially and checks `EditModeActive`.
- Server reads args, client tests click via VirtualInput, server calls `EndTest`.
- Click helper verified once against a known button.
