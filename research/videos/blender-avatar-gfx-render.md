---
title: How to Make Roblox GFX in 2026
tags: [research/video]
---
# Roblox avatar GFX: Studio export to Blender render
- Source: gfxrhino, https://www.youtube.com/watch?v=wqtbhRFM_P8
- Date: 2026-01-31 · Length: 13:19 · Studied: 2026-12-10
- TL;DR: Beginner pipeline: Load Character Lite, OBJ export, Roblox Starter Rigs add-on, parent accessories to bones, pose, Poly Haven HDRI, Cycles transparent render; Photoshop finish is paywalled. Rated 5/10: a usable recipe for hero renders; no thumbnail strategy.

## Studio side
- Plugin "Load Character Lite" (name as heard) loads any username's avatar; place it at (0, 3, 0) standing on the ground.
- Right-click > Save/Export > Export as OBJ into its own folder (shared folders cause texture mix-ups).

## Blender side (5.0.1)
- Add-on "Roblox Starter Rigs" (free, pay-what-you-want; V2 announced) plus an HD faces pack. Install from disk, enable, pick the matching rig (blocky here).
- Import OBJ with "Split by group" on. Delete the imported body parts, keep accessories.
- Parent accessories: select them, shift-select the armature last, Pose Mode, pick the bone, Ctrl+P > Bone. Head items to the neck/head bone, chains and backpacks to UpperTorso.
- Shader editor: replace the rig's main texture with the exported one; swap the face texture from the HD pack.
- Camera first: walk navigation to frame, 1080x1080 or 16:9, focal length 30-40 mm. Pose every bone slightly to avoid stiffness.
- Lighting: soft-shadow HDRI from Poly Haven (1-2K is enough), Mapping + Texture Coordinate nodes to rotate it on Z for front light or a rim.
- Render: Cycles, GPU compute, max samples 256 (default 4096 is overkill), Film > Transparent on, F12, save PNG.

## New vs the brain
- Already covered at concept level: key/rim/fill, posing, PhotoStudio set ([[skills/Design/roblox-growth-design/Roblox Growth Design - Marketing Reference|Marketing Reference]] "Making Thumbnails in Studio and Blender").
- New: the concrete Starter Rigs workflow, accessory-to-bone parenting, transparent Cycles settings. The brain has no avatar-render recipe.

## Mistakes to avoid
- Exporting several avatars into one folder.
- HDRIs with harsh shadows on a cartoon avatar.
- Leaving samples at default and waiting hours.

## Apply to Fractnet (our application, not the source's claims)
- Keep a Blender "GFX rig" file with Starter Rigs, our HDRI and camera presets; render transparent heroes for thumbnails and icons.
- Pair with [[research/videos/cinematic-thumbnail-composition|cinematic composition]] for camera and colour choices.

Return to [[research/README|Research Index]].
