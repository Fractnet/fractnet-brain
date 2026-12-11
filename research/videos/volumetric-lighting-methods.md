---
title: How to Make VOLUMETRICS in Roblox
tags: [research/video]
---
# Fake volumetric light: parts, meshes, particles, beams
- Source: Ice Guy, https://www.youtube.com/watch?v=GbVhFtF_3wQ
- Date: 2026-10-03 · Length: 16:32 · Studied: 2026-12-11 (full auto transcript)
- TL;DR: Roblox has no real volumetrics; fake them by stacking many near-transparent layers. Four methods with different cost and look, plus a camera-attached beam rig for whole-scene fog. Rated 7/10: fills a gap (the brain has no volumetrics), specific settings and cost notes; some claims are his own tests only.

## Principle
- Every method is layered transparent surfaces; cost always grows with layer count. Find the fewest layers that still read.
- Layers only read from one axis; viewed edge-on the effect fades. Fix by crossing a second rotated stack, which doubles cost.
- Plain distance fog: use `Atmosphere`, not layers.

## Method 1: part or mesh stacks
- Parts: stack semi-transparent parts with an even gap; gap = quality vs cost dial.
- Mesh: Blender plane + Array modifier (relative offset 0, Z offset, count N), export FBX, import, ungroup, DoubleSided on, Transparency ≥ 0.9.
- Darker colour = clearer falloff; too dark becomes a void.
- Best for one precise shaft (window light). Fit the stack to exactly where the light ends; no wasted layers.
- His finding: part stacks catch shadows and PointLight colour; mesh stacks do not (cause unknown). Weak for large outdoor scenes; many triangles and draw calls.

## Method 2: particle volume
- ParticleEmitter: LightInfluence 1; transparency curve 1 at start and end (no pop), ~0.85 in between.
- Density dials: Size (bigger = more overlap), Lifetime, Rate (Rate × Lifetime = live count). Speed under 10 or particles visibly move; small spread.
- Cost: his scene ~5,000 tris, one draw call. Cheapest; can drift for animated smoke and hill fog.
- Weak: poor shadows, dark inside the fog, clipping at large scale, particles despawn when off-screen so they fade in slowly. Not for interiors.
- Strength: takes light colour. Car headlight glow: bright light, small Range, kept inside the volume so edges don't show.

## Method 3: beam stack
- Part with two Attachments rotated 90°, Beam between them, LightInfluence 1, Width0/1 ~100, flat (no FaceCamera). Duplicate at even spacing (he uses 1 stud), then set all Transparency ~0.996.
- Best look: catches tree shadows outdoors and warps around PointLights; spot and surface lights also show.
- Cost: each beam is its own draw call (his claim). Worst for performance.

## Method 4: camera-attached beam fog (from a guest dev)
- A rig of beams parented to the camera like a viewmodel, scaled to the viewport and FOV; attributes: amount, colour, spread (studs between beams), transparency. Smaller spread = smoother.
- Fixed cost wherever you look. Pair with lower ExposureCompensation and a little more contrast. Asset is free via his Discord (unreviewed).

## Mistakes to avoid
- Dense stacks: shadows stop fading and it lags.
- Particle fog for quick indoor effects (slow to fill).
- Light Range poking past the volume edge.

## Apply to Fractnet (our application, not the video's claims)
- Default ladder: Atmosphere for fog, one particle volume for ambient haze, a fitted part stack only for hero light shafts, beams only on PC-heavy showcase scenes.
- Measure draw calls and triangles in the MicroProfiler before keeping any stack (see [[research/videos/memory-drawcall-network-optimization|draw-call budget]]); low graphics levels have no shadows, so shafts must still look OK without them.
- Worth building our own camera-rig fog module rather than inserting his asset; review before use.
- Propose a short volumetrics section in the lighting skill once one of these passes a quality-score.

Return to [[research/README|Research Index]].
