---
title: Make Your Roblox Game Look 10x Better With Lighting
tags: [research/video]
---
# Quick lighting pass, Highlight retro look, texture variation
- Source: Develuper, https://www.youtube.com/watch?v=vkEXLmRAQgs
- Date: 2026-04-21 · Length: 4:37 · Studied: 2026-12-11 (full auto transcript)
- TL;DR: standard Lighting tab pass (Realistic, ambients, Atmosphere, bloom, sun rays, sky, colour correction), then two style tricks: a Highlight outline for a retro look and scripted random textures and colour tints on map parts. Rated 4/10: the pass is in the brain already; the two tricks are new but need perf checks.

## Lighting pass (all covered)
- Realistic LightingStyle, a bit more Brightness; Ambient sets shadow tone, OutdoorAmbient the outdoor fill.
- Atmosphere Density 0.3-0.4, Offset 0; small light Glare, a bit of darker Haze for depth without fog.
- More Bloom; some SunRays for late-afternoon looks; toolbox sky.
- ColorCorrection last: soft tint (light blue), saturation by style, and contrast as the key step.

## Style tricks (new)
- Retro look: a Highlight on every character, applied by script, with DepthMode Occluded so it doesn't show through walls. Flag: Roblox only renders a limited number of Highlights at once (31 at time of writing; verify), so this breaks in full servers.
- Variation: script picks 3-4 similar texture IDs and applies one at random to every face of each map part, plus random small tint shifts from a tone palette. Flag: a Texture per face adds instances and memory; do it once at build time, not every server start, and check memory.

## Also seen in RingWorld's lighting video (UlvSrWHESwA, re-checked, still 3/10 and no note)
- Pick the mood first; ClockTime sets shadow direction for contrast.
- Two PointLights per lamp (bright short range + dim long range) to fake falloff.
- Looping ambient sound in SoundService is part of atmosphere; SunRays effects stack.

## Mistakes to avoid
- Highlights that show through walls; using Highlights on every NPC in a crowd.

## Apply to Fractnet (our application, not the video's claims)
- For a stylised retro game, test SelectionBox or outline meshes against Highlight before committing, because of the Highlight cap.
- Texture variation: bake it in Studio with a command-bar or plugin script and save, rather than a runtime script.
- Near + far PointLight pair: try on night maps, check light count per area.

Return to [[research/README|Research Index]].
