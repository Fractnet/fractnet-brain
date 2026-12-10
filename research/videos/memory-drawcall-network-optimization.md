---
title: Your Roblox Game LAGS (and how to fix it)
tags: [research/video]
---
# Memory, draw-call and network optimization pass
- Source: Crusherfire, https://www.youtube.com/watch?v=YWyJHwynM1M
- Date: 2025-07-25 · Length: 39:02 · Studied: 2026-12-10
- TL;DR: A practical audit on a real map: cut PhysicsParts, Sounds and texture memory; keep scene draw calls under ~500; batch CFrame writes with BulkMoveTo; keep moving things client-side to hold incoming data down. Rated 7/10: mostly known, but with measured numbers and a few settings the brain lacks.

## Memory (F9 > Memory, sort by size, read "Place Memory")
- PhysicsParts: his map ~420 MB; worry near 1 GB. Studio settings "Collision fidelity" visualizer colors meshes/unions; Explorer filter `CollisionFidelity = ...` finds offenders.
- Non-collidable props: Box. Round collidable props (bins, rocks): Hull. Complex collision: Box + hand-built invisible parts.
- Sounds: don't park hundreds of Sound instances in SoundService. Keep ids in a table, create on play, Destroy on Ended. His map: ~58 MB sounds.
- Maps not in play belong in ServerStorage, not ReplicatedStorage (memory and join time).
- Textures: 1024² costs 4x a 512²; pre-upload compression and dropping alpha don't help (transcoded). Use atlases/trim sheets.

## Frame rate (Ctrl+Shift+F2 stats)
- Budget cited from "Mr. Chicken Rocket" (name as heard): ~500 scene draw calls, ~500k triangles; thousands = problem.
- Occlusion culling skips NPCs, grass, ParticleEmitters, Beams, Trails. Each emitter/beam is its own draw call even with a shared texture.
- His "client fidelity" system disables emitters, beams and lights past a distance; low-fidelity setting also drops shadows. ShadowMap + GlobalShadows off = 0 shadow draws.
- Main draw-call culprits: duplicate meshes with different MeshIds (re-imported tree variants, mirrored container doors, truck wheels) and always-on emitters. Re-pointing to one MeshId halved container draws.
- Static NPCs: `Humanoid.EvaluateStateMachine = false`; mobile NPCs: disable unused HumanoidStateTypes.
- `workspace:BulkMoveTo(parts, cframes, Enum.BulkMoveMode.FireCFrameChanged)` for per-frame spinners: 0.49 ms per-part assign vs ~0.3 ms bulk vs 0.255 ms with the CFrame-only event mode.
- Workspace: `ClientAnimatorThrottling` Enabled, `PhysicsSteppingMethod` Adaptive, `PlayerCharacterDestroyBehavior` Enabled.

## Network (overall incoming KB/s)
- Target he cites: under 50 KB/s sustained. High values usually mean many unanchored assemblies.
- Spinners animated on each client from a server start timestamp instead of server CFrames or constraints.
- Never tween or play animations on the server; tell clients via a remote. Buffers for custom replication; cites a DevForum case from ~310 to ~5 KB/s.
- IKControl to fake physics with no replication cost (promised, not shown).

## New vs the brain
- Already covered: collision fidelity, MeshId batching, RenderFidelity tiers, PlayerCharacterDestroyBehavior, overdraw ([[skills/Gameplay/roblox-building/Roblox Building - World Budgets Reference|World Budgets]] "Instancing" and "Collision"; [[skills/Core/roblox-performance/Roblox Performance - Extended Reference|Performance Extended]]).
- New: BulkMoveTo with `BulkMoveMode` and its timing; `ClientAnimatorThrottling`; `PhysicsSteppingMethod` Adaptive; EvaluateStateMachine for static NPCs as a perf rule; sounds-as-ids memory pattern; emitters/beams not occlusion-culled.
- Flag: the brain calls 50 KB/s folklore, not a hard limit. It also says RenderFidelity is ignored when `MeshStreamingAndImprovedLoDs` is on, which the video omits.

## Mistakes to avoid
- Re-importing a multi-part model so identical pieces get unique MeshIds.
- Server-side tweens, animations or per-frame CFrames on decor.
- Precise collision on non-collidable props.

## Apply to Fractnet (our application, not the source's claims)
- Add to our perf audit: Explorer filters for `CollisionFidelity` and `RenderFidelity`, duplicate-MeshId scan, emitter/beam distance culling.
- Sound helper module: id table, create-play-destroy.
- Set the three Workspace properties in the base template; benchmark Adaptive stepping before shipping physics-heavy games.

Return to [[research/README|Research Index]].
