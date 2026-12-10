---
title: Roblox Building - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Building - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Art Budgets - Triangles Draw Calls Memory
- Avoid: Optimising triangles while draw calls explode -> Reduce unique meshes/materials first
- Avoid: Unique textures per prop -> Trim sheets, atlases, tints
- Avoid: Everything casts shadows -> Small parts and neon off
- Target device chosen and tested regularly.
- Budgets written per prop, zone and hub.
- Unique mesh count tracked; copies are clones.

## Collision and Physics Geometry
- Avoid: Collision groups set up through `PhysicsService` in new code (Deprecation warnings since September 2026 (calls still forward to Workspace)) -> Same methods on `workspace` (WorldRoot); parts join a group via `BasePart.CollisionGroup`
- Avoid: Visual mesh used as floor -> Primitive colliders
- Avoid: PCD on every mesh -> PCD only where walkable detail matters
- Collision groups registered on `workspace` (WorldRoot), at most 32 per world; character parts assigned on spawn and on…
- Visual art non-colliding; colliders are simple invisible Parts.
- Decoration CanTouch / CanQuery off.

## Dungeon and Room Generation
- Avoid: Tree-only layouts -> Add 10 to 20 percent loop edges
- Avoid: Placing content by room index -> Place by BFS depth
- Avoid: Key behind its own lock -> Remove edge, BFS, place key in the before region
- Method chosen for the content (graph first if progression matters).
- Description generated separately from building.
- Loops added; critical path measured and within targets.

## Environment Art Styles
- Avoid: Mixing Toolbox assets of different styles -> One style guide, own kit
- Avoid: Picking colours in a picker -> Sample under game lighting
- Avoid: Too much glow -> Keep glow coverage in budget
- Style guide written (core rules, slots, palette, ladder, QA).
- Palette derived systematically; sampled under game lighting.
- Silhouette test passed for key assets at 30 to 40 px.

## Foliage Props and Scatter
- Avoid: Uniform random placement -> Poisson disk
- Avoid: One scale for all trees -> Long-tail scale
- Avoid: Grounding with a ray that hits props -> Ground-only raycast
- Foliage approach chosen (modelled vs cards) and consistent.
- Tree pivots at trunk base; canopies non-colliding.
- Scatter seeded, Poisson-spaced, long-tail scaled, layered.

## Grid Placement and Player Building Systems
- Avoid: Storing world positions -> Plot-local cells
- Avoid: Anchor corner follows the cursor -> Centre the footprint on the cursor
- Avoid: Footprint not swapped on rotation -> `rotatedSize` everywhere
- Studio kits audited for off-grid pivots and yaw.
- Placements stored as (itemId, x, y, z, r) in plot-local cells with a format version.
- Footprints rotate correctly; centre follows the cursor.

## House Construction Method - Modular Kit Workflow
- Avoid: Heights typed by hand for gable courses, chimney and icicles -> One `Gable` function; derive every height from it
- Avoid: One origin per module -> Shared bottom-centre origin for every module (`lh.recentre`)
- Avoid: Trusting the per-module gate for small parts -> `lh.floating_shells` on the whole house, 0 required
- Brief written: avatar proxies, door 3.6-4 x 7.5-8, storey, wall thickness, pitch, palette, seed
- Modules split by collision, material, swap and budget; one material each
- One Gable function drives the courses, roof, chimney and icicles

## Infinite and Streamed Worlds
- Avoid: Truncating instead of flooring chunk coords -> `math.floor`
- Avoid: No hysteresis -> Unload radius larger than load radius
- Avoid: FIFO generation -> Priority by distance and travel direction
- Infinite justified over a large bounded world.
- Chunk size a multiple of 4; floored coords; integer keys.
- Load and unload radii with hysteresis; union over players.

## Level Design for Roblox
- Avoid: Building art before the blockout is fun -> Blockout and playtest first
- Avoid: Spawn facing a wall -> Spawn facing the centrepiece
- Avoid: Long empty walks -> Time walks; add content or shorten
- Measurement table (character, jump, speed, camera) written down.
- Blockout playtested on PC and phone before art.
- Walk times measured and compared with a space players like.

## Level of Detail and Model Streaming
- Avoid: Huge streaming radius -> Defaults or smaller; Opportunistic
- Avoid: Moving players without streaming ahead -> `RequestStreamAroundAsync` before moving
- Avoid: Nonatomic buildings -> Atomic
- Streaming settings chosen deliberately and documented.
- Every server move streams the destination first.
- Buildings Atomic; essentials Persistent; nothing else Persistent.

## Materials MaterialVariants and SurfaceAppearance
- TextureID wins over Material. A MeshPart with a TextureID ignores Material changes until the TextureID is cleared (measured).
- Overrides are global, and so are terrain colours.
- Dark colours kill textures. Keep albedo colours above about 0.06 to 0.085 luminance if the texture must read.
- `Use2022Materials` confirmed for the place; colours matched under that set.
- Override slots planned and documented; terrain materials chosen with global colours in mind.
- MaterialVariants live in MaterialService with a stable naming convention.

## Modeling in Blender for Roblox
- Avoid: Scene in metres -> 1 unit = 1 stud; Apply Scalings at export
- Avoid: Unapplied transforms -> Apply rotation and scale before export
- Avoid: Several material slots on one object -> Plan splits deliberately
- 1 unit = 1 stud, a 5-stud reference in the file.
- Transforms applied; origin where the Studio pivot should be.
- Under 20,000 triangles per object; hidden faces removed.

## Noise Functions and Terrain Generation
- Avoid: Thresholds on raw noise values -> Calibrate thresholds by percentile
- Avoid: Huge seed offsets -> Hash to moderate offsets
- Avoid: Per-biome height functions with no blending -> Shared base, border fade or weighted blend
- Noise sampled off-lattice with hashed, moderate offsets.
- Thresholds expressed as percentages and calibrated.
- Height shaped by a designer-editable curve.

## Parts Unions and MeshParts
- Avoid: Unions for repeated props -> Model once, import, clone
- Avoid: Rebuilding a union instead of duplicating it -> Duplicate finished unions
- Avoid: Setting `RenderFidelity = Precise` everywhere -> `Automatic`
- Blockout in Parts with names and pivots that the final meshes can map onto.
- Repeated objects are one mesh asset, cloned.
- No mesh over 20,000 triangles; heavy objects split.

## Procedural Loot and Item Generation
- Avoid: Storing seeds instead of values -> Store rolled values plus data version
- Avoid: No affix groups -> Mutual exclusion groups
- Avoid: Independent rolls with wide ranges -> Power budgets or narrower ranges
- Light generation considered first (base plus quality).
- Affix defs with tags, groups, ilvl gates, quantised ranges.
- Generator is pure; simulated at scale; perfect-roll odds converted to hours.

## Procedural World Generation
- Avoid: `math.random` in generators -> `Random.new(seed)` per purpose
- Avoid: Noise sampled at integer coordinates -> Scale by non-integer frequency, offset by seed
- Avoid: Regenerating everything to fix one corner -> Regional regeneration, snapshots
- Seeded, per-purpose Random; chunk sub-seeds from coordinates.
- Noise layered and masked; gameplay areas flat enough.
- Materials from rules; global terrain colours respected.

## Roads, Rivers and Paths Carved Along Curves in Terrain
- Avoid: Sampling by `t`, not distance -> Even arc-length resampling
- Avoid: Carving without filling below -> Solid slab under every sample
- Avoid: No clear above -> Air block above the bed
- Control points ordered; spline evaluated and resampled by arc length.
- Grade smoothed and slope clamped for vehicles.
- Clear-above, fill-below, surface and shoulder passes with overlap.

## Seeds Determinism and Reproducible Worlds
- Avoid: Linear sub-seed formula -> Hash-combine coordinates
- Avoid: One `Random` for everything -> Purpose-named streams
- Avoid: Draw order depends on dictionary iteration -> Sort keys
- Every stochastic decision names its purpose and its coordinates.
- Coordinates are hash-combined, not added.
- `Random` streams are bounded to one job and seeded from a hash.

## Terrain Deep Dive - Materials Water and Performance
- Avoid: Recolouring or overriding a base material for one zone -> Different material, or an Expanded Terrain slot
- Avoid: Deleting a custom material still in use -> Replace first, then delete
- Avoid: Shoreline upgrade without backup -> Back up the place, upgrade, review shores
- Terrain versus meshes decided per area and written down.
- Material list per zone; no base material recoloured or overridden for a single zone.
- Expanded Terrain decision made before heavy painting (it restarts the place).

## Terrain Tools and Terrain API
- Avoid: Recolouring a material for one area -> Use a different material
- Avoid: Using Studio undo to recover terrain -> Snapshot with CopyRegion first
- Avoid: Regenerating a whole area to fix a corner -> Edit the smallest region; snapshot
- Floor material list per zone documented; no shared material recoloured.
- Snapshot (CopyRegion) taken and named before every edit.
- Writes chunked, read back, verified.

## Textures Decals and Texture Memory
- Avoid: Uploading 1024 (or larger) for everything "to be safe".
- Avoid: A unique texture per prop instead of an atlas or trim sheet.
- Avoid: Decals for dirt and wear on every wall: more draw calls and overdraw than a baked map.
- Most props at 512 or below; 1024 only for shared sheets and hero surfaces.
- PBR sets trimmed to the maps that matter.
- Kits share trim sheets or atlases; tints instead of duplicate textures.

## Voxel Art - Studs Outlines and Style Kits
- Avoid: One Part per cell -> Greedy merge per colour; bake to meshes
- Avoid: Near-identical colours -> Quantise to a palette
- Avoid: A smooth sphere or cylinder slipped in -> Voxelise everything
- Kit chosen per asset class; style guide written.
- One grain per model; cells at or above about 0.3 studs.
- Palette quantised; merged per colour; colliders separate.

## Water Sky and Atmosphere Art
- Avoid: A terrain ocean -> Flat part water
- Avoid: Water planes stacked five deep -> Two layers max
- Avoid: Waterfall as one flat card -> Stepped sheet + streak beams + foam + mist
- Terrain water only where players swim.
- Fake water: depth gradient, scrolling ripples, foam, buried edges.
- Waterfalls: sheet mesh, streak beams, foam, mist, distance sleep.

## Wave Function Collapse on Roblox
- Avoid: Missing filler tile for a socket -> Add a straight-through or filler tile
- Avoid: Duplicate rotations kept -> Dedupe rotations by socket signature
- Avoid: Asymmetric sockets matched as equal -> Directed socket pairs
- Sockets named by what crosses the edge; asymmetric ones directed.
- Every socket has a filler tile; tile count fits the solver.
- Rotations generated and deduplicated.

## World Composition and Set Dressing - Designed, Not Scattered
- Avoid: Dressing before the layout and primary forms read.
- Avoid: Even scatter over every surface, including paths and plazas.
- Avoid: Every prop the same scale, or the same mesh repeated in a grid.
- Passes done in order: layout, primary forms, composition, medium props, small detail.
- One hero per zone, framed from the spawn and gates, brightest and tallest in view.
- Focal order clear: hero, primary, secondary, tertiary.

## Zone and Biome Art Direction
- Avoid: Zone soup: every zone uses the full palette -> One accent hue per zone; "not this" list
- Avoid: Recolour-only zones -> Vary scale, tilt and shape bias per zone
- Avoid: Global lighting for all zones -> Client-side profiles per zone
- One-page brief per zone with identity sentence, three reads, landmark and "not this" list.
- Silhouette, colour and light tests pass against neighbouring zones.
- Chain strip reviewed: one accent per zone, warm and cool alternate, value range widens.

## Procedure: worldbuilding

### 0. Rules
- Original assets only: the fwjelaa Asset Pack, models made with the blender-modeling procedure, or parts built here. No
  scraped, Toolbox or third-party packs. Never invent asset ids: leave `rbxassetid://REPLACE_ME` and list uploads.
- Inspect before building, verify after every pass. Never guess a coordinate you can measure.
- Every number below is a starting point with a label in `budgets.md`; measured project numbers beat them.

### 1. Brief and world pillars (before placing anything)
Fill `references/world-brief-template.md`: fantasy, play pattern, target device, scale vs R15, one style family, one
mood preset, palette of 3-5 base colours plus 1-2 accents, the hero landmark, districts, paths, a "not this" list,
2-3 story moments, the budget. Then do the quality-score pre-flight (recipes and ledger, 3-6 line plan).

Palette discipline: each zone has one dominant hue plus neutrals and one accent no other zone uses; saturation goes on
the hero, interactables and rewards, never on the ground; pickups use one game-wide colour. Sample colours under the
game's lighting, not in a picker.

### 3. Build macro to micro (one folder per pass: `01_Layout`, `02_Primary`, `03_Medium`, `04_Detail`)
1. Layout / blockout in grey parts: ground, paths, gameplay spaces, spawn, hero stand-in, district blocks.
   - Main path 20-34 studs wide (measured), side lanes narrower; paths lighter and smoother than the play space.
   - Spawn faces the hero; spawn area 12-20 studs per simultaneous spawn; hub plaza radius ~40-70.
   - Hero: >= 1.5x taller than anything else, >= 3-5 deg of view where players need it (50 studs tall reads
     at ~500 studs); visible from the spawn and every gate; within ~1000 studs or `Persistent`.
   - Time the walk at 16 studs/s: hub first station < 15 s, station to station < 10 s, encounters every 150-300 studs.
   - Compression then release before a reveal (tight space < 5 s, ceiling >= 3 character heights).
   - Door 3.6-4 x 7.5-8; storey 10-12; interiors 2-3 avatar heights tall; clear arena height >= 30.
   - Tag walkable ground `LF_Ground` and paths, plazas, door fronts and prompt approaches `LF_NoScatter`.
   Gate: walk spawn to goal (`character_navigation` or play mode); the route is obvious with no UI.
2. Primary forms: buildings (via the blender-modeling procedure and `../the blender-modeling procedure/scripts/fwjelaa_house.py`, kit pieces on a
   2-stud grid), cliffs, big trees, the real hero. Place with `placeOnGround`; buildings on flat pads, never tilted.
3. Composition pass from the player camera at close (~10 studs), mid (~50) and far (spawn and max zoom), in
   16:9 and phone aspect. Move masses, not props. Check:
   - focal hierarchy: one hero, 2-4 primary forms framing it, secondary story groups, quiet tertiary detail;
   - leading lines (paths, fences, lantern rows, roof lines) point at the hero or the next goal;
   - height variation in steps; skyline broken by the hero; edges (cliffs, walls, water) contain the space;
   - negative space on paths, plazas, door fronts and around interactables;
   - three reads: silhouette, colour (blurred), light (props hidden); at least two work.
4. Medium props in story groups of odd numbers (one big, two mid, a few small), placed on the path or at nodes.
   Made things align to walls and paths (90-deg steps plus a few degrees, `faceToward` for use direction); natural
   things vary. Each group answers "what happened here?" (a cold fire, one bedroll, an unfinished note).
5. Small detail last, with `scatter`: clumps (`clusters`) not sprinkle, denser at edges and seams, long-tail scale,
   `alignToNormal` and `sink` 0.1-0.3 for plants and rocks, `materials` to keep flowers on grass. Always seed.

Prop density guide (rule of thumb): play spaces mostly clear; path edges one story group per node or bend; edges and
corners densest; ground cover hides seams and tiling, not the floor. A dressed zone stays within 3k-10k instances.

### 5. Performance and streaming
- Static scenery `Anchored`; decor `CanCollide`, `CanTouch`, `CanQuery` off; `CastShadow` off on small, distant and
  Neon parts; `CollisionFidelity` Box for small props, Hull for medium (set in Studio).
- Reuse 3-5 base meshes per prop type and vary transforms; clone in Studio so meshes batch.
- `StreamingEnabled` with Opportunistic stream-out, Improved model streaming, PauseOutsideLoadedArea; Atomic for
  props that must arrive whole, `LevelOfDetail` StreamingMesh for far models, Persistent only for far landmarks.
- Budgets: phone 300k-600k visible triangles, PC 1M+, 20k per mesh; leave 20-30% headroom for VFX and UI
  (`references/budgets.md`). Run `budgetReport(root, "mobile")` after each pass.

### 7. Verify (mirrors the world rubric)
Run in Studio (`execute_luau`), then look (`screen_capture`) and walk (`character_navigation` / play mode):
- [ ] `auditWorld(root)`: 0 floating, 0 buried, 0 unintended overlaps; pivots at bottom centre, fronts facing use
      (exceptions carry `LF_AllowFloat`, `LF_AllowBury`, `LF_AllowOverlap` and are deliberate)
- [ ] main path walkable spawn to goal with no invisible blockers or steps over 1 stud; spawn safe
- [ ] `budgetReport(root, "mobile")`: no warnings, or each one justified; static parts anchored; decor non-colliding
- [ ] scale against an R15 dummy at doors, stairs, props and the hero
- [ ] composition from the spawn, the main path and an overview shot, at close, mid and far distance and phone aspect:
      one clear focal point, readable path, landmarks visible
- [ ] no clutter: paths and interactables clear, story groups instead of sprinkle, one style and palette
- [ ] lighting tuned to the brief's mood; greyscale and no-shadow checks pass

Score with `quality-score` (`rubrics/world.md`): evidence = spawn, path and overview captures plus the audit and
budget output. Three blind reviewers for the pass decision, median per criterion, bar 8.5; fix the lowest
high-weight criterion first (W1 composition, W2 navigation weigh 3), max 3 rounds, log to the ledger.

## Procedure: world brief template

Fill this in before placing anything (5-15 lines is enough). Every later choice is checked against it.
A world with a filled brief and a blockout that passes the walk test scores far better than one dressed first.

```
WORLD BRIEF: <zone or map name, 6-16 chars; the art matches the name>

Fantasy      one sentence: who the player is here and what they feel ("a lantern-lit market at dusk after the harvest")
Play pattern what players do, in order: spawn -> <goal 1> -> <goal 2>; session length; solo or how many together
Target       mobile first | PC first; max players in this space; StreamingEnabled yes/no
Scale        R15 default (5 studs) | custom <n> studs; WalkSpeed <n>; jump mode
Style        one family: flat stylised | low-poly faceted | voxel/studs | hand-painted | PBR semi-real | neon sci-fi
Mood         one lighting preset (bright cartoon | toon arena | golden hour | readable night | fog horror | neon city) + time of day
Palette      3-5 base colours (RGB) with roles: ground, structure, foliage, sky/fog, trim
Accents      1-2 accent hues spent only on the hero, interactables and rewards (one game-wide pickup colour)
Hero         the landmark: what it is, where, height (>= 1.5x anything else), seen from where
Districts    nodes and areas with one purpose each (spawn, plaza, shop row, arena, exit)
Paths        main path width, side path width, what marks them (material, light, edges)
Not this     3-5 things this place must never look like ("no toolbox pine trees", "no grey concrete", "no neon in the forest")
Story        2-3 environmental hints ("a cart abandoned mid-unload", "lanterns lit only on the way to the shrine")
Budget       instance / light / shadowed-light caps for this folder (see budgets.md)
Assets       which fwjelaa kits, materials and skies (fwjelaa-assets), which buildings to model (fwjelaa-blender-modeling)
```

### Example

```
WORLD BRIEF: Lanternfall Square

Fantasy      a village square at dusk, lanterns being lit for a harvest night; warm, safe, a little busy
Play pattern spawn -> quest board at the well -> market stalls -> north road to the fields; 3-8 players
Target       mobile first; 12 players; StreamingEnabled on
Scale        R15 default; WalkSpeed 16; JumpHeight 7.2
Style        flat stylised (Color-only props, a few MaterialVariants on ground and stone)
Mood         golden hour, ClockTime 17.6
Palette      cobble 178,164,140 | timber 120,84,60 | plaster 232,220,196 | grass 104,140,78 | dusk sky 255,200,160
Accents      lantern amber 255,176,64 (lights, quest board); pickups use teal 64,200,190 only
Hero         the stone well with a lantern arch, 22 studs, centre of the square, framed by the north road
Districts    spawn (south), square (centre), market corner (NE), road to fields (north), lane to the mill (east)
Paths        square radius 40; north road 20 wide, east lane 12 wide; paths lighter Ground, edges darker LeafyGrass
Not this     no evenly sprinkled props; no random-yaw crates; no bright lights in dead ends; no realistic PBR metal
Story        crates stacked by one stall half unpacked; a ladder against the lamp post nearest the well
Budget       <= 4k instances, <= 10 lights, 2 shadowed (well arch + market)
Assets       fwjelaa village kit (houses via fwjelaa_house.py), cobble MaterialVariant, dusk sky
```
