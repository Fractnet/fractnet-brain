---
title: "Make Your Roblox Animations Feel REAL | Roblox Animation Tips 2026"
tags: [research/video]
---
# Combat animation polish: anticipation, drag, follow-through
- Source: Devgrams (animator introduces himself as "Jaco", caption reading), https://www.youtube.com/watch?v=AH30avEEC9A
- Date: 2026-06-07 · Length: 8:53 · Studied: 2026-12-10 (full auto transcript; visual)
- TL;DR: Applies anticipation, drag and follow-through to a single arm raise, then to a sword M1, using Blender motion paths to clean arcs; improve by rotoscoping and keeping clips simple. Rated 4/10: correct but thin; the brain already has sharper frame numbers.

## Layering a simple move
- Base: arm A to B is readable but flat.
- Anticipation: ~10 frames in, swing the arm back first so the direction reads.
- Drag: lag and bend the forearm as the arm rises.
- Follow-through: impact pose, overshoot past it, then settle back; more rotation = more jiggle, tune by timing.

## Sword M1 recipe (game clip)
- ~30 frames total for the first M1 of a string; next hits are separate clips chained in game.
- Torso first: lean in on the windup, lean out on the strike, overshoot and settle; then key the arm on top.
- Blender: right-click > Calculate Motion Paths ("around frame" is less cluttered than range) and fix the arcs.
- Arms slightly off the torso timing for overlap.

## Practice advice
- Rotoscope references (Elden Ring, Sekiro, film, a baseball-throw GIF) limb for limb to learn posing and timing; don't post copies as portfolio work.
- Keep animations simple and master posing before complex pieces.

## New vs the brain
- Mostly already covered by [[skills/Gameplay/roblox-animation-vfx/Roblox Animation and VFX - Animation Reference|Animation Reference]]: anticipation 2-6 / 6-15 frames, strike 1-3 frames, arrive at speed, overlap offsets.
- New: motion-path arc check as a QA step; rotoscoping as a training method. Basics also in [[research/sources/animation-principles-roblox-rigs|animation-principles-roblox-rigs]].

## Mistakes to avoid
- One-step A-to-B arm moves with no windup.
- Torso and arm keyed on the same frames.
- Rotoscoped clips shipped or shown as original work.

## Apply to Fractnet (our application, not the source's claims)
- Combat clips: block torso first, check arcs with motion paths before polishing hands.
- Keep each M1 its own short clip; chain in code.
- For reference capture, rotoscope for timing, then re-pose to our rig's proportions.

Return to [[research/README|Research Index]].
