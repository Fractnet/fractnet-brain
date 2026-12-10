---
title: How to Make CINEMATIC Thumbnails
tags: [research/video]
---
# Cinematic thumbnails: camera, colour, light, grade
- Source: Ice Guy, https://www.youtube.com/watch?v=228C57p8Kis
- Date: 2026-11-03 · Length: 12:53 · Studied: 2026-12-10
- TL;DR: Start from the emotion, block out, lock the camera before detailed posing, then colour scheme, three-point plus "cheat" lights, Blender Cycles settings and a Photopea grade; keep 2-4 focus points. Rated 5/10: good craft checklist, no CTR evidence.

## Plan and block out
- Pick the emotion first (curiosity converts). Platform matters: YouTube and game thumbnails differ.
- Gather references; block out with parts/terrain (Studio) or Shift+A shapes (Blender). Detail only what the camera sees. Pose after the camera is set.

## Camera
- High over-shoulder looking down = dominance; low looking up = threat.
- Rule of thirds grid: Moon Animator camera settings, or Blender camera > Viewport Display guides.
- Focal length: 40-50 mm feels natural; 60-100+ flattens and isolates (he caps at 60); 20-30 shows environment or unsettles. Roblox FieldOfView is the equivalent.
- Slight dutch tilt = speed, fear; perfectly level = eerie order.

## Colour and light
- Complementary (blue/orange, yellow/purple, red/green) for punch; analogous for cohesion, then vary value/saturation and add one pop colour.
- Key + rim/back + dim fill. Light order: sun/moon, then practicals (street lights, windows), then unmotivated "cheat" lights on the subject.
- Studio: SpotLights for precise, PointLights for general indoor.

## Blender render and grade
- Cycles; viewport noise 0.5, 100 samples, denoise. Render noise threshold 0.2, 1024 samples, GPU denoise, light paths 3-6, tile 512, persistent data, Filmic medium-high contrast.
- Compositor: Glare (fog glow, size ~9) and Lens Distortion (distortion ~0.025, dispersion ~0.04).
- Photopea at 1920x1080: Camera Raw (watch histogram clipping), vibrance, curves, overlay film grain, vignette, faint LUT, final curves.
- His best thumbnail: hero plus a second focus point with inner shadow and outer glow, god rays, lens dirt, simple text with 3D effect.

## New vs the brain
- Already covered: thirds, focal subject, key/rim/fill, clutter warnings ([[skills/Design/roblox-growth-design/Roblox Growth Design - Marketing Reference|Marketing Reference]] composition and Studio/Blender sections).
- New: camera-angle emotion mapping, focal-length ranges, render/compositor numbers, grade order.
- Flag: Filmic is the older Blender view transform; recent Blender defaults to AgX. Check before copying.

## Mistakes to avoid
- More than 4 focus points; props that compete with the hero.
- Crushed highlights in the grade.

## Apply to Fractnet (our application, not the source's claims)
- Use the angle/focal table when briefing AI or artists on thumbnails.
- Render settings go into our Blender GFX file next to [[research/videos/blender-avatar-gfx-render|the avatar GFX recipe]].

Return to [[research/README|Research Index]].
