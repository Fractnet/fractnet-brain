---
title: How to Make High CTR Thumbnails in Roblox Studio
tags: [research/video]
---
# "CTR-style" thumbnails made in Studio + Photoshop
- Source: gfxrhino, https://www.youtube.com/watch?v=ca9xDFPv4a0
- Date: 2025-12-21 · Length: 15:10 · Studied: 2026-12-10
- TL;DR: The current Roblox "CTR GFX" look (simple studded scene, bacon-hair R15, Comic Sans Bold with stroke) built without Blender, with a 4K Studio capture trick. Rated 6/10: fast, cheap, and the capture method is new to us; no CTR data shown.

## Studio scene
- Studio Settings > Rendering > Editor Quality Level 21 before capturing.
- Load Character Lite, spawn R15 (more joints than R6 for posing). A bacon-hair avatar fits the style.
- Keep the scene minimal; place the camera early. Saturated base plate for grass.
- Studded look: a Texture on each face with a stud decal id in ColorMap; one face per Texture, so duplicate it per side. Transparency controls strength.
- Pose with the Animation Editor (Add All Body; IK available), then select the rig and Anchor to freeze the pose.
- Workspace.Camera FieldOfView ~40-50; rename the rig to a space to hide the name tag; GlobalShadows off and paint a soft ellipse shadow later.

## 4K capture
- Add a toolbar tab with Device Emulator and Screenshot.
- Manage Devices > custom device "4K": 3840x2160, DPI 300. Set view to "actual resolution", then Screenshot.

## Photoshop finish
- Select subjects (Object Selection, Polygonal Lasso), Ctrl+J to own layer.
- Very low-opacity drop shadow; optional inner shadow; blurred black ellipse under feet.
- Mask out sky, drop in a cartoon sky, blue Solid Color layer in Overlay. Keep it slightly desaturated; use Vibrance more than Saturation.
- Hue/Saturation on selected areas (grass); duplicate the face in Overlay to make it bolder.
- Text: Comic Sans Bold, white, stroke; work at 4K, output 1920x1080.

## New vs the brain
- Already covered: one focal subject, simple background, contrast, 1920x1080 ([[skills/Design/roblox-growth-design/Roblox Growth Design - Positioning and Packaging Reference|Positioning and Packaging]]; Marketing Reference "Thumbnail Composition").
- New: Device Emulator custom-device 4K capture, Editor Quality 21, Anchor-to-freeze pose, stud texture method, the Comic Sans "CTR style" dialect.

## Mistakes to avoid
- Sloppy subject selections (his most common viewer mistake).
- Heavy drop shadows and oversaturation for this style.
- Name tags or UI left in the capture.

## Apply to Fractnet (our application, not the source's claims)
- Add the 4K Device Emulator capture to our thumbnail SOP; it replaces Blender for stylized games.
- Treat the Comic Sans studded look as one test variant per game, not a house style; judge it on PTR and bounce.
- Volume testing per [[research/videos/100-ccu-ai-game-2m-robux|Tap's 100-thumbnail method]].

Return to [[research/README|Research Index]].
