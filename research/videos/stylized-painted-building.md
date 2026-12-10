---
title: the ULTIMATE stylized tutorial for ROBLOX studio
tags: [research/video]
---
# Stylized painted buildings: grayscale textures, light last
- Source: DatBoiEle, https://www.youtube.com/watch?v=YG-IZoKAaQI
- Date: 2025-12-13 · Length: 12:27 · Studied: 2026-12-10 (full auto transcript; mostly speed-build footage)
- TL;DR: Copy a Pinterest reference, paint grayscale brush-stroke textures outside Studio, tint them in Studio, model only the detailed bits in Blender, build under default lighting, then light last with darker shadows, coloured fill lights and glowing shadow edges. Rated 6/10: several concrete, cheap tricks for a painterly look; one bad sourcing habit.

## Texture pipeline
- Paint vertical up/down strokes in several values (Clip Studio Paint), then desaturate fully (Ctrl+U) and raise contrast. No need to tile seamlessly.
- Material Manager: new MaterialVariant from that image; turn off Organic pattern, raise the scale. Part Color then tints it: one texture serves every wall colour.
- Layer Texture objects on top (StudsPerTile larger, tinted orange) for colour variation.
- Trim from the same texture: rotate it, push with OffsetStudsU/V and shrink StudsPerTile so a big stroke becomes a thin edge accent.
- Detailed assets (windows, shutters) modelled and hand-textured in Blender; simple ones stay as parts using the base MaterialVariant.
- Add a rough-edge texture on every edge so it reads as brushwork.

## Lighting last
- Build with default lighting so the build carries itself, then light.
- Darker shadows: lower EnvironmentDiffuseScale a little; tint Ambient toward the palette (slightly orange here).
- Brighter, yellower key: raise Brightness, set ColorShift_Top yellow.
- Coloured shadows: hidden PointLights inside shadowed areas (blue) to fake bounce light.
- Shadow-edge glow: a SurfaceGui with a white soft-glow image along the shadow boundary, LightInfluence 1 so it shows in light and fades in shadow, tinted red/orange.
- Jagged shadow edges are an engine limitation he couldn't fix.

## New vs the brain
- New: grayscale-texture-plus-Color tinting for MaterialVariants, Texture-offset trim trick, LightInfluence glow strips, fill PointLights for coloured shadows.
- Already covered by [[skills/Gameplay/roblox-modeling/Roblox Modeling - Extended Reference|Modeling Extended]] (stylized texturing, check values in grayscale) and [[skills/Gameplay/roblox-building/Roblox Building - Extended Reference|Building Extended]] (MaterialVariants, dark colours kill textures).
- Related: [[research/sources/environmental-art-curriculum|environmental-art-curriculum]] (trim sheets).

## Mistakes to avoid
- He sources brick textures by screenshotting Valorant: copyright risk, don't copy this.
- Letting lighting "carry" a weak build.
- Many stacked Texture objects per part: he admits a better method exists (memory and draw cost).
- Too many hidden PointLights: each costs; keep Shadows off on fill lights.

## Apply to Fractnet (our application, not the source's claims)
- Make one in-house grayscale brush-stroke MaterialVariant set (wall, wood, roof) tinted by Color for stylised games.
- Add "build under default lighting, light last" to our map checklist.
- Test the LightInfluence glow-strip and fill-light tricks on one hero building, then measure light count on mobile.

Return to [[research/README|Research Index]].
