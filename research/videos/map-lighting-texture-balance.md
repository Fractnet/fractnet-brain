---
title: "Map Design: Lighting and Environment (feat. Nikii13) | Inspire 2025"
tags: [research/video]
---
# Map lighting and texture balance (Inspire 2025 workshop)
- Source: Roblox Creators (speaker Nikii13, modeller on Pet Story), https://www.youtube.com/watch?v=nh-wfkm3W_U
- Date: 2025-08-06 · Length: 56:23 · Studied: 2026-12-10 (full auto transcript; ~half is livestream Q&A)
- TL;DR: Pick lighting depth by genre (mechanic-first games set global lighting only; detail games like Royale High / Dress to Impress invest in materials and local lights), keep textures small, and balance looks against low-end devices. Rated 4/10: friendly beginner walkthrough of a cottage build; little that the brain lacks.

## Choosing a lighting level
- Mechanic-first games (simulators, tycoons, the "stud" style trending on the front page): set Ambient, Brightness, Atmosphere, shadows and stop.
- Detailed showcase-style games: Realistic LightingStyle, materials, textures and local lights.
- Old Technology map: Soft + Prioritize Lighting Quality = old ShadowMap; Soft without it = Voxel; Realistic = Future.
- ShadowSoftness: keep at or near 0 for performance (her claim; unmeasured).
- Ambient black = deepest shadows (horror); Ambient white flattens them.

## Light sources
- PointLight for small lamps and accents; SpotLight follows the part Face; SurfaceLight lights from a face over its area (good for ceiling panels).
- Pattern: invisible part + light, a Neon or Metal visible fixture next to it.
- Night scenes are harder: no sun direction for reflections, so many point/surface lights are needed.

## Effects and textures
- Atmosphere Density ~0.8 for heavy fog; Glare/Haze add an air gradient that clashes with painted skyboxes.
- ColorCorrection tint for mood (blue for underwater, orange for warmth). DepthOfField only for showcases; costly on low-end. Bloom pays off only with lots of Neon.
- Terrain Clouds (Cover, Density) cast moving shadows; look best with the default sky.
- Texture sizes she uses: 256 for vines and flowers, 512 mid, 1024 only for hero detail (e.g. DTI PBR maps).
- Hand-painted pet textures with lights and shadows painted into the colour map, no normal map, for performance.

## New vs the brain
- Already covered by [[skills/Gameplay/roblox-lighting/Roblox Lighting - Extended Reference|Lighting Extended]] (Technology mapping, bloom threshold) and [[skills/Gameplay/roblox-modeling/Roblox Modeling - Blender Export Reference|Blender Export]] (256/512/1024 sizing).
- Stale/wrong: she calls 256 "the lowest" and 1024 "the highest" resolution; the brain says max 4096, 1024 practical default.
- Tension: painting light into textures vs the brain's "subtle painting, let engine light" ([[skills/Gameplay/roblox-modeling/Roblox Modeling - Extended Reference|Modeling Extended]]). Fine for pets/props, risky for environment pieces.
- Related: [[research/sources/environmental-art-curriculum|environmental-art-curriculum]].

## Mistakes to avoid
- Realistic lighting plus DoF in a mechanic-first game aimed at phones.
- 1024 textures on small scatter assets.
- Detail-heavy maps with high-poly models: lighting won't save the frame rate.

## Apply to Fractnet (our application, not the source's claims)
- Decide lighting tier in the concept doc: "global only" for sim/tycoon, "full" for showcase/social games.
- Default scatter textures to 256, props 512; justify every 1024.
- Low-quality setting script should disable DoF and extra lights, not ColorCorrection.

Return to [[research/README|Research Index]].
