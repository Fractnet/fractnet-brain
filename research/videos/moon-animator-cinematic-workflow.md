---
title: "How I Animate: An Unofficial Moon Animator 2 Tutorial"
tags: [research/video]
---
# Moon Animator 2 cinematic workflow
- Source: Tycoon (creator says "Tycoon0377", caption reading), https://www.youtube.com/watch?v=Yzf3iGZis7A
- Date: 2025-10-10 · Length: 45:46 · Studied: 2026-12-10 (full auto transcript; visual tutorial)
- TL;DR: Full Moon Animator 2 tour aimed at machinima/showcase clips: items, rigs, camera, lighting tracks, EasyWeld props, face plates, impact frames, keyframe offsetting. Rated 5/10: a few reusable rig and cinematic tricks, but mostly tool UI for cutscene-style shorts, not game clips.

## Tool basics worth keeping
- Moon Animator 2 by xSIXx is now a paid plugin (~$30); creator warns a look-alike listing may be a scam.
- Anything can be a track: part CFrame, Size, Color, decal Texture, Lighting (ClockTime, Brightness, Ambient, OutdoorAmbient, fog), Atmosphere, Bloom, DoF, effect Enabled.
- Keys: + add key, 7 edit key (easing / value), M split a sharp key into two smoother keys, B onion-skin ghost of last pose, G reset to start pose, C rule-of-thirds overlay, Ctrl+G group keys, Shift+Space toggle all tracks, Ctrl+H hide GUI.
- Tracks bind by instance path: moving an animated object into a folder or model breaks the track; move it back to restore.
- Camera track: FOV 70 default; creator uses ~35 for a cinematic look, ~50 when pulling back.
- Export: "export rigs" (key 5) then Save to Roblox; Import > Roblox with Paste or Replace keyframes. Clips only transfer between rigs of the same type.

## Rig setups
- EasyWeld "clean" flattens a Toolbox model into one part and strips scripts (useful for free-model hygiene). Join = Weld; "join in place" with Animatable on = Motor6D, which makes the prop keyable.
- Openable props: weld parts to a named Base, Motor6D the lid, and it shows up as a rig track.
- "R7" rig: custom R6 with an extra lower-torso joint so the upper body twists without dragging the legs. Less leg drift in walks. Built from another creator's tutorial, not shown.
- Face plates: 4 thin parts (eyes, brows, mouth, spare) ~1 stud wide, 0.001 thick, just in front of the head, Transparency 1, decals on the correct Face, Motor6D to head. Key decal Texture to swap expressions, key part Size to stretch the mouth.

## Cinematic effects
- Rim light: invisible part behind the rig with a SurfaceLight (Shadows on, Angle 0, Range ~5-6), welded to the root, LightingStyle Realistic. Welding to the R6 torso makes the beam swing onto the floor.
- Impact frame: Highlight on the character (fill solid colour) + a ColorCorrection with Brightness 1, Contrast -1 and a tint; the Highlight shows through, giving a silhouette flash. Toggle both per key.
- Easing tour: Quad InOut as default; Sine gentler; Expo/Quint too robotic for characters; Back Out for overshoot; Bounce/Elastic only useful with Out.
- Keyframe offsetting: shift rows so the leading limb moves first, then torso, then off-arm/head (~5 frames later).

## New vs the brain
- New: the Highlight + ColorCorrection impact frame, face-plate decal swapping, EasyWeld Motor6D "join in place", track-path breakage.
- Already covered by [[skills/Gameplay/roblox-animation-vfx/Roblox Animation and VFX - Animation Reference|Animation Reference]]: overlap offsets, easing on the leaving key, Moon writing legacy Cubic (convert to CubicV2). Easing basics also in [[research/sources/animation-principles-roblox-rigs|animation-principles-roblox-rigs]].

## Mistakes to avoid
- Reparenting animated instances after keying.
- Pasting a clip onto a different rig type.
- Using Expo/Quint/Elastic In on characters.
- Full-screen ColorCorrection flash in live gameplay without a photosensitivity check (our caution).

## Apply to Fractnet (our application, not the source's claims)
- Trailer and thumbnail shots: use the Highlight + ColorCorrection silhouette flash and FOV ~35 cameras.
- Stylised NPCs that need expressions: decal face plates on a Motor6D are cheaper than a FACS head.
- Only buy Moon Animator if we do in-Studio cutscenes; gameplay clips go through Blender (see [[research/videos/blender-animation-pose-library-stepped|blender-animation-pose-library-stepped]]).

Return to [[research/README|Research Index]].
