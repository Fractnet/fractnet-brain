---
title: "Server Authority: Tech Deep Dive + Engineering Insights"
tags: [research/source]
---
# How Server Authority works: prediction, rollback, resimulation
- Source: Khanovich (Roblox engineer), https://devforum.roblox.com/t/server-authority-tech-deep-dive-engineering-insights/4624565
- Date: 2026-05-08 · Type: DevForum engineering post · Studied: 2026-12-10
- TL;DR: Explains why client authority is cheatable, why naive server authority feels bad, and how prediction + "time travel" correction work, with the resim cost and the misprediction debugger shortcuts. Rated 7/10: the debug tool and cost model are directly useful. Release setup and limits: [[research/sources/server-authority-release|Server Authority release]].

## The model in four steps
- Client authority (default Roblox): instant, but others are seen in the past (jittery collisions) and memory edits, packet edits and injected scripts let players fly/teleport.
- Naive server authority: wait a round trip per input. Reproduce it with `HumanoidRootPart:SetNetworkOwner(nil)` and try an obby at 200 ms.
- Prediction: client simulates immediately with synced timestamps and identical scripts/physics.
- Correction: on each server update, compare with the stored prediction for that timestamp; on mismatch reset to server state and resimulate every frame since.
- Prior art: Quake 3, Overwatch GDC talk, Chickynoid (used by Roblox for early tests).

## Costs and rules
- Mispredictions are unavoidable: player-player contact, Windows vs Linux floating-point drift, tiny physics errors even when jumping on flat ground.
- Resim cost: 100 ms latency resim = 6.25x a normal frame's physics (100 / 16); grows with latency. Design as if every frame may resimulate.
- During resim only `RunService:BindToSimulation` runs: no Heartbeat, no RenderStepped. Predicted objects must run the same code on client and server inside BindToSimulation, reading replicated InputActions.
- Vehicles made deterministic by quantizing positions/velocities; causes drift in some BodyMovers/Constraints (open issue at time of post).

## Misprediction debugger (Studio, SA games)
- Ctrl/Cmd+Shift+F6 enables it (may need to unbind clashing Studio shortcuts).
- Timeline Mode Ctrl/Cmd+Shift+I records recent mispredictions; Ctrl/Cmd+P pause; Ctrl+Scroll scrub.
- Ctrl/Cmd+U bounding boxes; Ctrl/Cmd+L labels showing which properties mispredicted; Ctrl+Y pre- vs post-correction positions.
- Racing template shows constant velocity micro-mispredictions that don't change final positions: not every red flag is a bug.

## Roadmap at time of post
- Dynamic input-latency injection for low-end devices (trade input lag for less resim); partial prediction; low-fidelity resim research; less visual snap.
- No built-in server-side rewind (lag-compensated hit detection) yet: shooters must build their own.

## New vs the brain
- New: debugger shortcuts. Contradicts [[skills/Core/roblox-networking/Roblox Networking Reference|Networking Reference]] §0, which says the overlay's shortcuts are undocumented: they are documented here (staff post, not docs).
- New: 6.25x resim math, "no Heartbeat during resim", Windows/Linux drift, missing server rewind. The brain's side-effect/idempotency advice ([[skills/Core/roblox-security/Roblox Security Reference|Security Reference]]) already matches.

## Mistakes to avoid
- Simulation logic in Heartbeat/RenderStepped in SA games (silently skipped on resim).
- Treating every velocity misprediction as a bug; chasing determinism in constraint-heavy vehicles.
- Assuming hit detection is lag-compensated.

## Apply to Fractnet (our application, not the source's claims)
- Shooter concepts: budget our own server-side rewind before choosing SA.
- Profile client CPU on a low-end phone at 200 ms with network simulation; count resim frames.
- Put the debugger shortcuts in our QA notes and use Timeline Mode before filing engine bugs.

Return to [[research/README|Research Index]].
