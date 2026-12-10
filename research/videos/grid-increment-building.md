---
title: The BIGGEST MISTAKE new builders make in Roblox Studio...
tags: [research/video]
---
# Build on the grid: snap increments over free placement
- Source: Kaiwala, https://www.youtube.com/watch?v=osm09GiXG6U
- Date: 2025-09-03 · Length: 29:13 · Studied: 2026-12-10 (full auto transcript; low views, judged on content)
- TL;DR: Turning Move/Rotate snapping off ("zero-stud increments") creates builder's tech debt; build with the biggest increment that fits the job (1 stud structure, 0.5 stairs, 0.1 trim, 0.05 only to re-align) and keep sizes round so pieces snap like Lego. Rated 6/10: a clear, practical level-building discipline from a working map maker (Trade Town maps, name uncertain from captions).

## Increment ladder
- Structure: 1 stud. Stairs: 0.5 step for shallow, comfortable stairs; long runs: duplicate a whole flight and snap it with a matching increment (5 along, 2.5 down in his example).
- Trim and detail: 0.1. Never below 0.05; 0.05 exists only to undo the half-step offset after rotating something.
- Moving big groups out of the way: 500-stud increment, then snap back exactly.
- Rotation snapping on too (45 for diagonal slats).
- Off-grid positions are fine for organic layouts as long as sizes stay standard.

## Round-number layout
- Corridor/room lengths divisible by the things they hold; avoid primes (29), prefer 28/26/12.
- Worked example: 3 doors of 4 studs, 2-stud trim each end, gaps solved by shrinking the corridor by 1 so the remainder halves.
- Even-sized doors and windows allow symmetric detail.
- Cut a window by duplicating a centred wall four times and scaling inward: no CSG.
- Reuse the same colour values everywhere for cohesion.

## Detailing on the grid
- Depth: push trims, boards and beams out or in by a small step so flat walls read in grayscale.
- Deliberately offset overlapping slats to dodge z-fighting instead of making a union.
- Glass hides transparent objects behind it; he swaps to Metal/other materials, then a material override for footstep sounds.
- Ctrl+L toggles local vs world move axes; Alt-click selects inside groups (Alt+Shift to add).
- Tiny increments plus free rotation build floating-point drift into the map even near the origin.

## Collision
- Thin walls (even 1 stud) let fast players clip through; use thick invisible blockers outside the playable space.
- Name all blockers "AAA bound" so a search selects them all to show, hide or shove 500 studs away while building.

## New vs the brain
- New: the increment ladder, round-number layout, "AAA" naming for blocker search.
- Already covered by [[skills/Gameplay/roblox-building/Roblox Building - Extended Reference|Building Extended]]: simple invisible colliders, audit off-grid pivots. Grid greybox also in [[research/sources/environmental-art-curriculum|environmental-art-curriculum]] (5-stud grid).
- Unverified: "thicker walls are exponentially harder to clip"; tunnelling depends on speed and physics step.

## Mistakes to avoid
- Snapping off for whole builds.
- Prime or fractional room sizes.
- Glass panes in front of transparent props.
- Unions for small overlap fixes.

## Apply to Fractnet (our application, not the source's claims)
- Map standard: 1 / 0.5 / 0.1 increments, 0.05 only to re-align; rotation snap on.
- Collision blockers in one named folder or tag (cleaner than "AAA" names) and hidden by a Studio toggle.
- Add a check to our world audit: part sizes with more than 2 decimals flagged.

Return to [[research/README|Research Index]].
