---
title: Environmental art curriculum
tags: [research/source]
---
# Environmental art: greybox to optimized laser-tag map
- Source: Roblox Creator Hub, https://create.roblox.com/docs/tutorials/curriculums/environmental-art (5 chapter pages)
- Date: unconfirmed (living doc) · Type: official docs curriculum · Studied: 2026-12-10
- TL;DR: Greybox a 3-lane arena on a 5-stud grid, build a modular kit with one trim sheet, package everything, set physics/render flags per part, then merge and cut late. Rated 7/10: concrete numbers and a repeatable pipeline; little on budgets.

## Greybox (ch. 1)
- Snap 5 studs / 90°. Doorways and halls ≥ 10 studs wide (two players pass); walls ≥ 10 studs tall (default jump is 5); also stops camera clipping.
- Layout: one spawn per team at opposite ends, each with 2 exits (1 = bottleneck, 3 adds little). 3 primary lanes (interior, middle, exterior), 5 sparse cross lanes, combat pockets where cross lanes meet the middle lane, ~3 exits per pocket.
- Elevation (mezzanine, sunken exterior, wedges) controls sight lines and engagement distance. Symmetric around center.
- Placeholder colors per side (red/blue floors, yellow walls, green exterior) for orientation. Anchor as you go.
- Playtest almost every step: team advantage, orientation, too many choices, bypassable areas, intended feeling. Test (F5), Test Here, Run (F8) to fly.

## Modular kit and textures (ch. 2)
- Consistent pivots (forward lower corner or logical snap point); pieces ≥ 5 studs; max dimensions divisible by the smallest piece (15x5 over 5x5).
- Split big pieces into a Model of MeshParts (UpperTrim/LowerTrim/Wall) so material, collision and render settings differ per part.
- One square trim sheet (≤ 1024², six rows, albedo/normal/roughness/metalness) across kit and props; no object-specific detail. Tileables ≤ 1024², evenly distributed, use Organic tiling or decals to hide repeats. UV-unwrap before SurfaceAppearance.

## Library and per-part flags (ch. 3)
- MaterialVariants from the nearest base material with 4 maps; Set as Override for terrain; Organic tiling.
- SurfaceAppearance as a package (AutoUpdate optional), duplicated onto every MeshPart with matching UVs; convert every asset to a package.
- CanCollide off for foliage; CanTouch only where Touched is needed; CanQuery off unless raycasts need it (keep on for walls lasers must hit); CastShadow off on hidden geometry; DoubleSided only on planar cards.
- CollisionFidelity: Box for wall bodies, Hull for trim (Box snags jumpers), PreciseConvexDecomposition for doorway edges. RenderFidelity Performance for foliage.

## World and optimization (ch. 4-5)
- Order: floors, spawns, pockets, hallways, doors, exterior, roof, terrain (boundary material first, then playable). Boundary barrier: tall parts, Transparency 1, Anchored; check gaps or players fall to FallenPartsDestroyHeight. (Doc also lists CanCollide off, which contradicts its purpose: unverified, test it.)
- Team color on pocket/hallway outer walls; neutral back perimeter; distinct indoor/outdoor floor materials. Realistic lighting; neon + SurfaceLight/SpotLight for wayfinding.
- Delete greybox and baseplate. Same asset id for every copy (packages); merge one component's meshes late (tower 8 draw calls to 1); limit stacked transparency; MicroProfiler + Scene Analysis.

## New vs the brain
- Already covered: blockout before art ([[skills/Gameplay/roblox-building/Roblox Building - Extended Reference|Building Extended]]), CollisionFidelity/CanQuery/overdraw/draw calls (World Budgets, Performance).
- New: the 10-stud wall/door minimums, 2-exit spawn rule, lanes/cross-lanes/pockets vocabulary, Hull-for-trim, divisible kit dimensions, trim-sheet packages.
- Ch. 4 lighting gives no numeric values; ch. 5 has no memory budgets.

## Mistakes to avoid
- Box collision on trim; CanQuery off on walls that must block shots; DoubleSided on solid meshes.
- Importing duplicate copies (new asset ids, extra calls); merging meshes early.
- Single-exit spawns; cross lanes with so much cover they invite camping.

## Apply to Fractnet (our application, not the source's claims)
- Adopt 5-stud grid + 10-stud minimum clearance as our default arena greybox spec.
- Per-part flag pass (Collide/Touch/Query/Shadow/Fidelity) as a pre-ship checklist item.
- One trim-sheet package per kit; every reused prop a package.

Return to [[research/README|Research Index]].
