---
title: Tweening Is Holding You Back.. | Roblox Studio
tags: [research/video]
---
# Per-frame motion instead of tweens: Bézier, spring, orbit
- Source: Stewiepfing, https://www.youtube.com/watch?v=h-POiqC120Y
- Date: 2025-09-07 · Length: 16:11 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: TweenService only eases A to B, so drive motion yourself on `RunService.PreRender`: a quadratic Bézier arc (projectile look), a spring toward a target, and a circular orbit. Rated 4/10: correct beginner maths, but the title overstates it and the code has lifecycle gaps.

## Patterns shown
- Quadratic Bézier: P0 start, P1 control (height of the arc), P2 end; `t += dt / duration`, stop and disconnect at t ≥ 1; position = (1-t)²P0 + 2(1-t)t P1 + t²P2. Raising P1.Y raises the arc; endpoints never change.
- Wrapped in a module: `Bezier.new(p0, p1, p2, duration, part)`, `:Play(onComplete)`, `:Stop()`.
- Spring: per-frame `spring(current, target, velocity, stiffness, damping, dt)`; stiffness 10 with damping 0.5 oscillated too long, 1.5 looked right.
- Orbit: `angle += math.rad(90) * dt`; offset = (cos·r, 0, sin·r) around a centre; multiply by dt so speed is frame-rate independent.
- Demo uses a part with two Attachments and a Trail, so the path is visible.

## New vs the brain
- Already covered: springs and their frame-rate pitfalls in [[skills/Gameplay/roblox-animation-vfx/Roblox Animation and VFX - Animation Reference|Animation Reference]] ("Springs Damping and Smoothing": clamp dt, exact update); Bézier helpers in [[skills/Core/roblox-luau-core/Roblox Luau Core - Extended Reference|Luau Core Extended]]; TweenService scope in [[skills/Gameplay/roblox-animation-vfx/Roblox Animation and VFX Reference|Animation and VFX Reference]].
- Nothing materially new; useful only as a tiny projectile-arc module example.

## Mistakes to avoid
- The spring connection never disconnects: runs forever per object.
- Explicit spring step with raw dt explodes after a hitch (brain: clamp dt or use an exact update).
- One RunService connection per moving object; batch many into one loop.
- Setting `Position` per frame on server-owned parts from a LocalScript: client-only visual, fine for VFX, wrong for gameplay state.
- Not "tweens are bad": TweenService stays right for UI and simple property changes.

## Apply to Fractnet (our application, not the source's claims)
- Keep one shared client motion runner (one PreRender loop, list of active motions, auto-remove on finish) for arcs, orbits and springs.
- Projectile VFX: Bézier arc with P1 height from distance; gameplay hit decided on the server separately.
- Use our existing spring module with dt clamping rather than this ad-hoc one.

Return to [[research/README|Research Index]].
