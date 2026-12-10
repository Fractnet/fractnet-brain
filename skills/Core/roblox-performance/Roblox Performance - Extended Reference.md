---
title: Roblox Performance - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Performance - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Automated Luau Checks - fwjelaa Hook and Audit
- Avoid: Adding `fwjelaa-ignore` to make the feedback stop instead of fixing the line.
- Avoid: Treating a clean hook run as a security review.
- Avoid: Wrapping a DataStore call in `pcall` but ignoring the success flag, then saving over data that failed to load.

## Client Zone Culling for Interiors and Cities
- Avoid: Culling before measuring -> Profile on target phone first
- Avoid: Culling gameplay collision or prompts -> Cull decor only
- Avoid: Restoring to the wrong parent -> Record original parent
- Profiled worst spots with culling off; gain expected and measured.
- Cullable groups are decor-only Models with recorded home parents.
- Room/floor/cell resolver uses the camera; hysteresis on hide.

## Hunting Memory Leaks Step by Step
- Avoid: Leaving `Workspace.PlayerCharacterDestroyBehavior` off.
- Avoid: Calling "memory did not drop after players left" a leak on the server.
- Avoid: Measuring once instead of measuring a slope after warm-up.
- `PlayerCharacterDestroyBehavior = Enabled` (or `Destroy()` old characters) so their connections are released.
- Workload held constant; at least three samples after warm-up.
- Growth expressed as MB per hour or KB per repetition.

## Memory Budgets and Leaks
- Avoid: Trusting `Destroy()` to clean up connections made on other objects.
- Avoid: Per-player tables with no `PlayerRemoving` cleanup.
- Avoid: Spawning infinite loops per object.
- Client and server memory baselines recorded per release, by category.
- Soak tests exist for respawn, zone change, menu open/close, equip/unequip.
- Every system with connections has a cleanup owner and uses `Destroying`/`PlayerRemoving`.

## MicroProfiler Guide
- Studio skews the picture. Server and client share the process in a solo test, and Studio has its own UI cost.
- The profiler has overhead. Capturing, especially at many frames or with X-Ray, costs time.
- One frame is an anecdote. Look at 30 to 90 frames; use Timers for totals.
- Profiled on the device class with the problem, not only in Studio.
- Captured enough frames to see the pattern (30 to 90), and looked at Timers mode.
- Identified the family: script, physics, render, network, UI.

## Mobile and Low-End Optimization
- Avoid: Testing phones only in the Device Simulator.
- Avoid: Effects designed on high and "scaled down" by just lowering rate, leaving overdraw-heavy layers in.
- Avoid: Gameplay information that disappears on low quality.
- Baseline device chosen and kept in the office (low Android, older iOS).
- 15-minute soak on a real phone each release, numbers recorded.
- In-game graphics preset with a sensible default and live switching.

## Network Bandwidth Budgets and Measuring Them
- Avoid: Trusting the "50 KB/s per client" folklore as a hard limit.
- Avoid: Measuring with 2 clients and shipping to 30-player servers.
- Avoid: Looking for per-remote stats in the Developer Console Network tab (it shows web calls).
- A per-player budget per category, each row with an owner.
- Fan-out arithmetic done for every broadcast at full server size.
- Top talkers measured (A/B or instrumented remotes).

## Network Performance
- Avoid: Large values in attributes on the Player or on Workspace objects that change often.
- Avoid: `FireAllClients` for effects only nearby players can see.
- Avoid: Firing remotes on mouse move, RenderStepped or Heartbeat without throttling.
- Outgoing kbps per player measured with a multi-client test during combat and menus.
- Data ping close to network ping under load.
- No large or frequently changing attributes on Player or broadly replicated instances.

## Performance Fundamentals
- Avoid: Optimising in Studio and declaring victory.
- Avoid: Reading fps instead of milliseconds, and averages instead of worst frames.
- Avoid: Ignoring the server because "my fps is fine".
- The problem is named: compute, memory, or load time; client, server, or both.
- A reproducible scenario exists with production-like load.
- Baseline numbers recorded (frame ms, memory MB by category, join seconds) on a real low-end device.

## Physics Performance
- Avoid: Unanchored decoration. Check with a script: count unanchored parts not in characters.
- Avoid: `PreciseConvexDecomposition` by default on imported meshes.
- Avoid: Leaving `CanQuery` and `CanTouch` on visual geometry.
- All static geometry anchored; visual-only parts have `CanCollide`, `CanTouch`, `CanQuery` off.
- Collision fidelity audited; no precise fidelity on small or distant meshes.
- Large complex meshes use simple invisible colliders.

## Rendering Performance
- Avoid: Judging render cost on a desktop GPU.
- Avoid: Breaking instancing by importing whole scenes or re-uploading assets.
- Avoid: Precise render fidelity everywhere.
- Draw calls and triangles checked in the busiest view on a mid phone.
- Repeated meshes share ids and appearance so they instance.
- `RenderFidelity` Automatic or Performance; it is ignored when `Workspace.MeshStreamingAndImprovedLoDs` is Enabled.

## Script Performance
- Avoid: Heavy work in `PreRender`/`RenderStepped`.
- Avoid: One connection per object instead of one loop over a list.
- Avoid: Loops that keep running while their UI or object is hidden.
- Script Profiler run on client and server under realistic load; top 5 functions known.
- Every per-frame loop has an idle gate (hidden, off-screen, far).
- Non-critical updates moved to a cadence scheduler with random phase.

## Weather Performance Budgets and Quality Tiers
- Avoid: Budgeting by `Rate` -> Budget alive count = rate x lifetime
- Avoid: Tiers thin the fog -> Air identical on every tier
- Avoid: Relying on engine auto-scaling -> Your own per-tier caps
- Per-tier budgets written for alive particles, large particles, rays, segments and script time.
- Visibility and gameplay identical across tiers.
- Starting tier from saved quality where manual, else platform default.

## Procedure: performance audit

### Procedure
1. Name the problem. Exactly one of: compute (frame time), memory (growth or crashes), or load time (join, zone load). Then client, server or both. Read frame time in milliseconds and worst frames, not average fps.

2. Reproduce with production-like load. Two clients in Studio are not a 30-player server. Studio numbers include Studio itself: measure client memory and frame time on the device class the players use (a low-end Android phone and an older iPhone are the usual baselines). Record baseline numbers before touching code: frame ms, memory MB by category, join seconds.

3. Profile compute with the MicroProfiler.
   - Open with Ctrl+F6, or Ctrl+Alt+F6 (docs disagree; try both). Pause with Ctrl+P to inspect a frame. Capture 30 to 90 frames and use Timers mode to sort labels by total time and call count.
   - For the server: Developer Console, MicroProfiler, Server tab, up to 60 frames.
   - Identify the family first: script, physics, render, network, UI.
   - Add your own labels with `debug.profilebegin("ConstantName")` and `debug.profileend()` around suspect systems. Use constant strings, keep begin and end balanced, and never span a yield.

4. Compare against budgets (rules of thumb for a 60 fps phone target, from the vault):
   - Rendering 8 to 10 ms, engine simulation 2 to 3 ms, your client scripts 2 ms total, headroom 2 to 3 ms.
   - Server scripts under about 5 ms average per heartbeat at full player count.
   - Measured content budgets from the reference project: a weapon kit folder under 2,500 instances; a sword swing's VFX at most 140 beams and 30 emitters (44 and 10 on low quality); at most 3 Highlights per effect, pooled; ambient effects asleep beyond 300 studs.

5. Hunt memory leaks by slope, not by snapshot.
   - Hold the workload constant, take at least three samples after warm-up, express growth as MB per hour or KB per repetition, and estimate time to the ceiling.
   - Find the growing category with the Developer Console memory view or `Stats:GetMemoryUsageMbForTag`. Use `debug.setmemorycategory` in large scripts so the heap view is readable.
   - Build a loop that multiplies the leak (respawn, zone change, menu open and close, equip and unequip), bisect systems by disabling them cleanly, then take heap snapshots before and after N repetitions to find the holder.
   - Usual causes: connections to other objects that `Destroy()` does not clean, per-player tables never cleared on `PlayerRemoving`, infinite loops spawned per object, uncapped caches and pools, menus cloned on every open.
   - Server memory that does not drop after players leave is not proof of a leak.
   - Targets: server about 6.25 GiB plus 100 MiB per player at peak, kept under 50% (Roblox docs; another docs page says stay under about 3 GB). Client: stay well under 1 GB on low-end phones in the heaviest area (rule of thumb). Investigate when the crash rate exceeds 2 to 3% (Roblox docs).

6. Measure bandwidth.
   - Write a per-player budget per category with an owner. A worked example for a 20-player action game is about 30 kbps per player server to client (rule of thumb, not a standard).
   - Do the fan-out arithmetic for every broadcast at full server size: one `FireAllClients` per hit is multiplied by every player.
   - The Developer Console Network tab shows web calls, not replication. Measure top talkers by A/B toggling or by instrumenting remotes.
   - Position-like streams go on unreliable remotes, batched under 1,000 bytes. Use interest tiers by distance. Anchor physics props unless they must move. Check the join payload with Print Join Size Breakdown.
   - Clients have about 500 remote requests per second; a per-frame reliable remote spends 60 of them.

7. Audit instance counts and place size.
   - Record per-folder instance counts, with client-replicated folders (ReplicatedStorage, Workspace, StarterGui) separate.
   - No backups, archives or imported sources inside the place; export to `.rbxm` on disk and rely on Version History. The reference project reached about 1.07 million instances, where Studio ran at about 15 fps with about 18 GB of memory and cloud saves timed out (measured).
   - Split scripts before they reach about 200,000 characters (measured cap; undocumented).
   - Delete only what is proven unreferenced, never on a name grep alone.

8. Mobile pass.
   - 15-minute soak on a real phone each release; thermal throttling does not show in 60 seconds.
   - An in-game graphics preset with live switching. Every effect has a low tier; onlooker effects are halved; ambient effects sleep with distance. Gameplay information (telegraphs) is identical on every tier.
   - Textures sized to on-screen use, mostly 512 or below.
   - Do not trust the Device Simulator for performance.

9. Fix one thing at a time, re-measure in the same scenario, and leave a guard: a label, a budget assertion, a soak test or a regression check.

### Hard rules
- No fix without a profile or measurement that points at it.
- One change per measurement.
- Never declare victory from Studio numbers alone.
- Never add a periodic "clear everything" to hide a leak.

### Report format
A table: symptom, measurement (before), cause, fix, measurement (after), guard left behind. Then any budgets that are missing.

### Checks before finishing
- [ ] Problem named (compute, memory, load; client or server).
- [ ] Baseline on a real target device recorded.
- [ ] Biggest item in the profile is the one fixed.
- [ ] Before and after numbers written down.
- [ ] Per-player tables cleared on leave; effects pooled with caps.
- [ ] A regression guard added.
