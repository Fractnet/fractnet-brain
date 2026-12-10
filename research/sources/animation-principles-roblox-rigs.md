---
title: Jespone's guide to animations
tags: [research/source]
---
# The 12 animation principles on Roblox rigs
- Source: Jespone, https://devforum.roblox.com/t/jespones-guide-to-animations/225752
- Date: 2019 (exact day unconfirmed) · Type: DevForum community tutorial · Studied: 2026-12-10
- TL;DR: Beginner walk-through of Disney's 12 principles, easing directions and practice habits, shown on R15 clips. Rated 4/10: sound basics but generic, video-dependent, 2019 tooling; the brain already has sharper numbers.

## Principles as applied to rigs
- Squash and stretch + anticipation: crouch the whole body before a jump, re-crouch on landing before standing.
- Pose to pose: block the key "goal" poses first, then add the in-betweens that decide how the body gets there.
- Follow-through / overlap: delay child parts (head, arms, capes) after the root stops; apply to every part except the root; too much reads as rubbery.
- Arcs: limbs and head should travel in arcs; straight paths read as robotic.
- Secondary action: add a supporting motion (hands rubbing before a lift) for life and extra anticipation.
- Timing: keyframe spacing sets speed; exaggeration sells strength (bigger wind-up, impossible jump height).
- "Solid drawing" in 3D = avoid twinning: keys stacked in one column with no passing poses; offset parts in time.
- Appeal: idle expresses personality (confident = chest out, head level to target).

## Easing
- Directions In / Out / InOut; ease in-to-out for natural motion. Example combo: Sine In then Quad Out.
- Custom easing via extra linear keys spaced unevenly, only after mastering built-in styles.
- Tools named (2019): Roblox Animation Editor, Moon Animator, Blender importer. Moon Animator info likely stale.

## Practice loop
- Redo old animations, study film/game animation for keyframe use, copy reference clips, polish every clip, vary genres, try a short cinematic.

## New vs the brain
- Already covered, more precisely: [[skills/Gameplay/roblox-animation-vfx/Roblox Animation and VFX - Animation Reference|Animation Reference]] gives anticipation frame counts (2-6 light, 6-15 heavy) and "weight reads through anticipation, impact, follow-through"; the Symptoms reference flags linear spans and missing settle.
- New-ish: the explicit "no twinning, offset parts in time" check and "follow-through on everything but the root".

## Mistakes to avoid
- All parts keyed on the same frames (twinning); linear-only clips; overlap so strong the rig turns to rubber.

## Apply to Fractnet (our application, not the source's claims)
- Add a 4-item review pass to animation QA: arcs, offset timing per limb, anticipation present, settle after impact.

Return to [[research/README|Research Index]].
