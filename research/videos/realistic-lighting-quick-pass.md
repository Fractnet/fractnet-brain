---
title: "How to Make Realistic Lighting in Roblox Studio"
tags: [research/video]
---
# Realistic lighting quick pass (HDRI sky first)
- Source: Ice Guy (presenter Blackeyes), https://www.youtube.com/watch?v=adgCWET34rU
- Date: 2026-06-27 · Length: 5:18 · Studied: 2026-12-12 (full auto transcript)
- TL;DR: A 10-minute lighting pass on a toolbox city: HDRI sky, rotate it to aim the sun, light atmosphere, blue ambient vs warm ColorShift_Top, mild color correction, near-invisible bloom, gentle DoF. Rated 4/10: standard pass already in the brain; two small tricks are new.

## Order he uses
1. Sky first: "HDRI Insert" plugin inserts an HDRI skybox and sets lighting from it. Rotate it with Sky.SkyboxOrientation (he used -45) to put the sun where shadows look dramatic.
2. Atmosphere with density turned well down.
3. Ambient with a slight blue tint (tints shadows); Brightness up (~4.5) for contrast with shadows.
4. ColorShift_Top warm and bright (sunlit faces); ColorShift_Bottom ignored.
5. EnvironmentDiffuseScale down quite a bit; EnvironmentSpecularScale down slightly. LightingStyle Realistic, ShadowSoftness default. OutdoorAmbient a little bluer.
6. ColorCorrection: Brightness 0, Contrast up a little, Saturation down a little, Tint barely warm.
7. Bloom "glow trick": Threshold very low, Size and Intensity very low, for a faint overall glow.
8. DepthOfField over Blur (Blur is uniform); lower NearIntensity, raise FocusDistance, keep it subtle.
- His caveat: every map differs, don't copy values; building materials and textures drive most of the result.

## New vs the brain
- Already covered: the whole property pass ([[skills/Gameplay/roblox-lighting/Roblox Lighting Reference|Lighting Reference]], [[research/videos/lighting-preset-retro-variation|lighting-preset-retro-variation]], [[research/videos/map-lighting-texture-balance|map-lighting-texture-balance]]).
- New: HDRI sky as the starting point, aimed with SkyboxOrientation; blue-shadow / warm-sun split via Ambient vs ColorShift_Top.
- Conflict: the low-threshold bloom trick goes against the brain's "Threshold > 0.7" rule. It only works because Intensity and Size are near zero; it will wash out Neon and VFX glow. Treat as a showcase/thumbnail trick, not a game default.

## Mistakes to avoid
- Copying his numbers onto a different map.
- Strong DoF in gameplay; it smudges and costs on low-end.

## Apply to Fractnet (our application, not the source's claims)
- For showcase scenes and thumbnail captures: start from an HDRI sky, rotate it for the sun angle, then tune ambient blue / ColorShift_Top warm.
- Keep the in-game default bloom threshold high; allow the low-threshold faint bloom only in capture setups.
- Vet any HDRI's license before shipping it in a game.

Return to [[research/README|Research Index]].
