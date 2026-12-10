---
title: Mastering Server Authority to Build Competitive Multiplayer Games | RDC 2026
tags: [research/video]
---
# Server Authority scripting rules and a live-game port
- Source: Roblox (RDC 2026 talk: Brian, PM; Jason Knight, engineer; Drew Hamilton, C Games), https://www.youtube.com/watch?v=9IqNHhYXK0s
- Date: 2026-10-12 · Length: 28:03 · Studied: 2026-12-10
- TL;DR: Three rules for scripts under Server Authority (shared sim module, BindToSimulation, fully synced data), three common pitfalls, and how a 10-year-old FPS engine was ported. Rated 7/10: the pitfalls and port order are actionable for any PvP game. Release setup: [[research/sources/server-authority-release|release]]; internals: [[research/sources/server-authority-deep-dive|deep dive]].

## The three rules (jetpack demo)
- One ModuleScript with `start`, required by both a Script and a client script. No LocalScript driving the local Humanoid: the client no longer owns it.
- All update logic in `RunService:BindToSimulation` (re-run on resim), not RenderStepped/Heartbeat.
- Every value the sim reads is synced: InputActions under each Player (not UserInputService, not StarterPlayer), attributes on a predicted instance (HumanoidRootPart is predicted by default), or ValueBase objects.
- Rocket launcher: projectile created on client and server and stitched by the engine; no fake rockets or SetNetworkOwner tricks.
- Test: Studio network sim 60 ms + 10 ms jitter; target 100% instance prediction success.

## Pitfalls seen across creators
- Reading plain Luau state (e.g. a local `fuel` variable) inside the sim: rollback reuses stale values.
- VFX/SFX inside the sim replay on every resim (stacked jump sounds). `task.defer` escapes the guard rails for effects.
- Predicting too much: 10,000 predicted instances forces added input latency so the client doesn't fall into an unrecoverable catch-up loop. Keep the sim small.
- Some misprediction (remote players, 0.00001 physics drift) is normal; janky character motion is not.

## Porting Global Anarchy (C Games)
- Prereqs first: Deferred signals and Next Gen Replication. Deferred alone cut frame time ~6-8 ms to ~4-5 ms.
- Port the weakest link first: the client-driven character controller, as a proof of concept, then into the engine, then the game.
- Chose ValueBase over attributes because the animation state already lived in them.
- The whole game breaks mid-port; then the work is chasing mispredictions per instance and property.
- Payoff: one shared codebase; a ~1,000-line anti-fly script in Aftermath becomes deletable.

## Roadmap (as stated, Oct 2026)
- Larger attribute size; less bandwidth; smoothing tools; fighting template; a Studio "build skill" that reviews code against these rules.
- Character Controller Library (Luau, customizable) v2 shipped with crouch and sprint, built on SA. Aurora Scripts dropped.

## New vs the brain
- Already covered: BindToSimulation/InputAction, deferred + NGR prerequisites, resim cost, debugger ([[skills/Core/roblox-networking/Roblox Networking Reference|Networking Reference]] and both source notes above).
- New: ValueBase as a sync option, `task.defer` for in-sim effects, the over-prediction latency trap, deferred-signal perf gain, port order, CCL v2.

## Mistakes to avoid
- LocalScripts on the local humanoid in an SA game.
- Sounds/particles fired directly from simulation callbacks.
- Marking whole maps or crowds as predicted.

## Apply to Fractnet (our application, not the source's claims)
- SA code review checklist: shared module, BindToSimulation only, no plain-Luau sim state, effects via `task.defer`, predicted-instance count.
- New PvP games: start on CCL v2 abilities instead of a custom controller.
- Switch existing games to Deferred signals early, SA or not, and measure frame time.

Return to [[research/README|Research Index]].
