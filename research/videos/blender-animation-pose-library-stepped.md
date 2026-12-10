---
title: "Roblox Animation in Blender: Advanced Guide (2026)"
tags: [research/video]
---
# Blender animation for Roblox: pose library, stepped look, import fixes
- Source: Nisky, https://www.youtube.com/watch?v=EM9u4gIHoRg
- Date: 2026-07-06 · Length: 31:26 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: Workflow upgrades for animating an R6 IK rig in Blender: Pose Library assets for instant cycles, cyclic F-curves, a Stepped modifier for "on twos" style, safe rig duplication, and the clipboard import path into Studio. Rated 5/10: three genuinely useful Blender habits, padded with a paid pose-pack pitch and beginner troubleshooting.

## Speed habits
- Pose assets: select all bones (no keys selected) > Create Pose Asset > save to User Library so every .blend sees it. Thumbnails are not automatic: Asset settings > Preview > capture screenshot. A star icon = unsaved asset.
- Idle cycle in seconds: frame 0 pose A, frame 30 pose B, frame 60 pose A; select all keys, Shift+E > Make Cyclic; then delay head and both arms 2-3 frames for overlap.
- Scale timing: select the Summary row, S to scale the whole clip (e.g. a kick squeezed to 24 frames).
- Reset a pose: A, then Alt+G and Alt+R.
- His paid pose pack ($5, Gumroad) is promo; the method works with our own poses.

## Style and frame rate
- Animate at 24 fps (Output > Format). Creator claims 60 looks "too CG". Unproven for gameplay: Roblox stores seconds, so this changes key density, not playback.
- Stepped look (Spider-Verse style): Graph Editor > Modifiers > Stepped Interpolation, then Copy F-Modifiers to all curves. Step size 2 = on twos, 3 = on threes. Reads well one-shot, looks silly when looped.

## Rig hygiene
- Two characters: right-click the rig collection > Duplicate Collection, then re-hide the bone shapes that become visible. Never Ctrl+C/V the armature.
- Large moves: move the rig in Object mode at frame 0; use the root bone only when travel is part of the clip.
- With auto-keying on, any Object-mode move off frame 0 silently creates keys.
- Avatar texture: export the character as OBJ from Studio, point the rig's shader image nodes at the exported `_diff` texture; import accessory OBJ, origin to geometry, zero location, rotate 180 on Z, Ctrl+P > Bone to the head bone.
- Purple rig = textures not extracted next to the .blend.

## Studio import path
- RBX Animations add-on: Export animation copies baked data to the clipboard; Studio plugin "Import animation from clipboard".
- Import fails until the rig's PrimaryPart (HumanoidRootPart) is anchored; Moon Animator's inserter anchors it, free "Load Character Lite" does not.
- Set priority (e.g. Idle) before upload; Moon Animator is not required.

## New vs the brain
- New: Pose Library assets, Make Cyclic + offset idle recipe, Stepped modifier, Duplicate Collection, clipboard import and the anchor requirement.
- Already covered by [[skills/Gameplay/roblox-animation-vfx/Roblox Animation and VFX - Animation Reference|Animation Reference]]: frame-rate assumptions ("Roblox stores seconds"), only the root anchored, overlap offsets.
- Consistent with the brain's "neutral at frame 0, offset 0 on import" rule; his auto-key warning is the Blender-side cause of breaking it.

## Mistakes to avoid
- Copy-pasting armatures to make a second character.
- Moving rigs off frame 0 with auto-key on.
- Looping a stepped clip (judder reads as a bug).

## Apply to Fractnet (our application, not the source's claims)
- Build a studio pose library (idle A/B, guard, hit, victory, thumbnail poses) in the User Library; reuse across games.
- Use the stepped style only for emotes, ultimates or cutscenes, not locomotion.
- Add "anchor HumanoidRootPart before import" to our animation import checklist.

Return to [[research/README|Research Index]].
