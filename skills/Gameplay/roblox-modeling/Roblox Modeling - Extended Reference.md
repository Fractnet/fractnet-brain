---
title: Roblox Modeling - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Modeling - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Art-Direction Nitpicks - The Principles Behind Them
- Avoid: Fixing the named spot only, instead of the principle across the whole model.
- Avoid: Decorating a borrowed primary mass instead of rebuilding it in the identity's shape vocabulary.
- Avoid: A count or placement of protrusions near a face that reads as ears or a mohawk.
- Each nitpick mapped to a principle and fixed model-wide.
- The primary mass alone reads as the intended identity.
- Protrusions near a face read as the intended features (or as one ring, not as features).

## Avatar Body Types and Scale in Gameplay
- Avoid: Hardcoding 5-stud heights -> Measure; cache per character
- Avoid: Using `GetExtentsSize` for body height -> Use head and hip maths
- Avoid: Raycasts hitting accessories -> Filter accessories or use hurtbox parts
- Policy chosen per game type; Avatar Settings set and written down.
- Collision mode chosen; touch detection target decided for Single Collider.
- Character metrics measured on spawn, cached, used by camera and UI.

## AvatarEditorService and In-Game Avatar Editors
- Avoid: Sending a `HumanoidDescription` through a remote -> Send ids; build on server
- Avoid: No asset-type check -> `GetProductInfoAsync` allow-list
- Avoid: Overlapping applies -> Latest-wins queue
- Browse, try-on, save and buy are separate flows with separate UI states.
- Every `Async` getter is in `pcall`; every prompt waits on its `*Completed` event.
- Inventory permission requested only when needed; declined handled gracefully.

## Baking Lighting and Detail into Textures
- Avoid: Full-strength AO in albedo -> 0.2 to 0.5 strength with a floor
- Avoid: Baking with Direct ticked for a dynamic scene -> Color only, or Indirect only
- Avoid: Grey Blender world for bounce -> Same HDRI as the game sky
- Each baked asset lists what was baked: AO, curvature, gradient, indirect, or full.
- AO strength chosen per target lighting with a minimum floor.
- Directional light baked only in fully controlled scenes.

## Bevels Chamfers and Edge Highlights Without Textures
- Bevels visible in Blender, invisible in game: Width under 2 pixels at play distance -> Size from the distance table; double for landmarks
- Gradients across big flat faces: Smooth shading without normal fix -> Weighted Normal or Harden Normals (see Hard-Surface Modeling)
- Stepped strips on a faceted model: 3-segment round bevel with flat shading -> 1-segment chamfer
- Bevel width taken as the larger of the size rule and the distance rule.
- Segment count matches the shading style (chamfer for faceted, 2 for smooth).
- Bevel widths match the style bible's size bands.

## Bezier Curves and Splines for Modellers
- Avoid: Stepping `t` evenly -> Resample by arc length
- Avoid: Uniform Catmull-Rom on uneven points -> Centripetal (`alpha = 0.5`)
- Avoid: Catmull-Rom for a hero sweep -> B-spline (C2), or more evenly spaced points
- Each main silhouette line has a planned number of inflections (0 or 1 for props).
- The tightest curvature sits where the eye should go.
- Hero curves are G2 (B-spline or G2 blends); pipes and mechanical parts may stay G1 arcs.

## Blender 5 Python Gotchas for Headless Builds
- Avoid: Setting a socket that no longer exists. Symptom: `KeyError: 'bpy_prop_collection[key]: key "Emission" not found'`.
- Avoid: Relying on operator context in `-b` mode.
- Avoid: Leaving a bmesh unflushed. Symptom: the script runs but the mesh is empty or unchanged on export.

## Blender Workflow for Roblox Creators
- Avoid: Mixing FBX scale methods -> One method: FBX Unit Scale, or use GLB
- Avoid: Front modelled toward +Y -> Front toward -Y
- Avoid: GLB exported with Apply Modifiers off (the glTF default) (Half a mirrored mesh, sharp edges where bevels were) -> Turn on Apply Modifiers: it skips Armature, so skinning survives, but shape keys are not exported
- Units set (None, or Metric with 1 m = 1 stud) and never changed mid-project.
- Character proxy and 1-stud grid in the scene.
- Front toward -Y; origin placed per asset type.

## Bundles Animation Packs and Emotes for Sale
- Avoid: Travelling emote -> Keep root near start
- Avoid: Root pops between frames -> Spread snaps over frames
- Avoid: Uploading a KeyframeSequence -> Convert first
- Product type chosen with eligibility checked (packs need pilot access to sell).
- Emote: under 10 s, root near origin, no frame pops, CurveAnimation, standard R15.
- Emote tested on several bodies and with bulky layered clothing.

## Chibi Character Rules in Practice
- Avoid: Eyes above centre. Symptom: the character looks like a regular adult animal with big eyes.
- Avoid: Solid black eyes with no highlight. Symptom: the pet reads as a stuffed toy with buttons.
- Avoid: Anything pointing up. Symptom: combs, ears or tail plumes read as horns, so the pet looks aggressive.
- Smooth stylised, round shape language, no neck.
- Eyes below the middle, big, with iris depth and two catchlights.
- Bottom-heavy silhouette; one exaggerated feature (the face).

## Clean Stylised Shading - Weighted and Custom Normals
- Flat faces darken toward edges ("inflated" look): Smooth shading averaging across bevels -> Harden Normals or Weighted Normal (Face Area)
- Shading fine in Blender, smeared in Studio: Modifiers not applied, or FBX Smoothing set to Face/Edge -> Apply modifiers; FBX Smoothing Normals Only
- Lumpy, popcorn tree canopy: Each blob shades as its own sphere -> Data Transfer custom normals from a proxy sphere
- Smooth by Angle at 30 to 40 degrees, or deliberate sharp edges.
- Bevels sized to at least 2 to 3 px at the usual viewing distance; Harden Normals on.
- Weighted Normal last in the stack, Face Area, Keep Sharp, Threshold 0.01.

## Colour Scripts and Value Structure for Untextured Art
- Zone looks muddy though each colour is pretty: No value structure; everything mid-value -> Plan 3 to 5 value bands; check in greyscale
- Players cannot find the chest or the exit: Interactables share a value band with scenery -> Reserve the lightest band or a saturation spike for interactables
- Second zone feels like more of the first: Neighbouring zones share hue, value key and saturation -> Change at least two of the three; check the colour script row
- Colour script row made: one thumbnail per zone, in play order, with key light, shadow hue, dominant, accent, value key.
- Neighbouring zones differ in at least two of hue, value key, saturation; the hub is distinct.
- Each zone has 3 to 5 value bands with roles assigned; about 60/30/10 by area.

## Critiquing a Model - Paintovers and Iteration
- Same problems come back every round: Feedback on detail before silhouette -> Critique in the fixed order; stop at the first failing level
- Modeller unsure what to change: Vague notes ("looks off") -> What, where, why, how much; paintover attached
- Changes look too timid: Fix applied at half strength -> Exaggerate the paintover slightly
- Context screenshots: real camera, phone aspect, beside neighbours, real lighting.
- Critique in order: purpose, silhouette, proportion, value, colour, edges, detail, technical.
- Three to five must-fix notes, each with what, where, why and how much.

## Curve-Based Modelling in Blender for Roblox
- Avoid: High Resolution U on long straights -> Split segments or resample adaptively
- Avoid: Bevel Resolution 4 "for smoothness" -> 0 to 1 for distant tubes, 2 for hand-held
- Avoid: Frenet or Z-Up twist on a 3D path -> Minimum twist / rotation-minimising frames
- The path is checked with `fairness()`: no unplanned kinks, jumps or extra inflections.
- Profile point count matches viewing distance (6 / 8 / 12 / 16).
- Rings follow curvature; straights carry one ring at each end.

## Dash VFX Presentation on an R15 Rig
- Avoid: Empty renders after opening a rig file. Cause: the collection is excluded or unlinked.
- Avoid: Ghosts in the wrong place. Cause: offsetting a world-space bake by the absolute path position.
- Avoid: Dark shapes under the effects. Cause: FX casting shadows.
- Rig collection linked and un-excluded; old lights and cameras removed
- Anticipation, short action, long follow-through
- One additive material type; fades keyed on a Value node

## Dramatic Showcase Renders in Eevee
- Avoid: Everything glows. Symptom: the image is a bright haze with no focal point.
- Avoid: Fog density too high. Symptom: pink or purple wash over the whole frame.
- Avoid: Visible volume box edges. Symptom: straight vertical walls in the gas.

## Exporting and Validating Models for Roblox
- Avoid: Unapplied scale -> Apply transforms
- Avoid: Scaling in Studio to fix units -> Fix at export
- Avoid: Origin left at world centre for every piece -> Set origins on purpose
- Transforms applied; 1 unit = 1 stud; origin placed.
- Normals outward; no internal faces; triangles within limit.
- One UV map, one material; textures embedded or uploaded.

## Faceted Low-Poly - Flat Normals and Facet Size
- Faceted rock looks smooth and blobby in Studio: Normals not exported or recalculated -> FBX Smoothing "Normals Only" or glTF Normals on; Shade Flat before export
- Rocks look like random noise blobs: Facets too small for the viewing distance, all the same size -> Size facets by on-screen pixels; big planes plus small edge facets
- Mountains look like fine static: Same facet size in studs as small props -> Scale facets with object size and distance
- Distance players usually see each asset class written down, and target facet size in studs derived from it.
- 5 to 12 facets across the silhouette; bigger on planes, smaller on curvature.
- Shade Flat (or deliberate sharp edges), triangulated, modifiers applied, normals exported.

## Flat Colour vs Gradient Atlas vs Vertex Colour
- Vertex-coloured kit looks dark and muddy in Studio: `Color` left at default grey, which multiplies -> Set `Color` to white on import
- Imported mesh is plain grey though it was coloured in Blender: glTF exporter did not write the colour attribute -> Set the exporter's vertex colour option to write the active attribute, or use FBX
- Patchy triangle streaks that no `Color` or `Material` change removes: Unwanted generator vertex colours multiplying -> Ignore Vertex Colors on import, or paint white in Blender
- One colouring method chosen per kit, written in the style sheet, with the reason.
- Colour regions per prop counted and instance totals estimated before modelling.
- Recolour needs (zones, seasons, teams) known, and the method supports them.

## Hand-Painted and Stylized Texturing
- Avoid: Strong painted directional light -> Subtle painting, let engine light
- Avoid: Low roughness on painted assets -> Roughness near 1 for painted non-metals
- Avoid: Metalness on hand-painted metal -> Metalness 0, paint the shine, or go stylised PBR properly
- Style chosen and documented; values checked in grayscale.
- Painted lighting subtle; AO allowed, directional light minimal.
- Roughness and metalness set to stop the engine fighting the paint.

## Hard-Surface Modeling
- Avoid: Bevels on unapplied scale -> Apply scale first
- Avoid: Bevelling every edge with 3+ segments -> Limit by angle or weight; 1-2 segments
- Avoid: Smooth shading a low poly with no normal fix -> Weighted Normal / Harden Normals
- Workflow chosen (A, B or C) for a reason written in the brief.
- Scale applied before bevelling; bevel width 1-6 percent of form size.
- Bevel segments 1-2 except silhouette curves.

## HumanoidDescription and Outfit Systems
- Avoid: Starting from `Instance.new("HumanoidDescription")` -> Start from `GetAppliedDescription()`
- Avoid: Mixing manual accessory edits with diff applies -> One owner, or `ApplyDescriptionResetAsync`
- Avoid: `SetAccessories(layered, true)` -> Read all, modify, write back
- One system owns appearance; others are additive or go through it.
- Edits start from `GetAppliedDescription()`.
- Reset variant used after other systems touched the character.

## Keeping a Mixed Asset Library Consistent
- Scene looks like an asset flip: Mixed shading, bevel widths and palettes across sources -> Normalise in priority order: scale, shading, edges, palette, material
- Store assets never fit: Textures with baked lighting -> Strip and recolour, or skip
- Studio-built parts look harsher than meshes: Sharp Part edges next to bevelled meshes -> Bevelled mesh primitives for visible architecture
- House rules written as numbers: scale, bevel, shading, facet size, colour method, palette, material, detail minimum.
- Shared Blender template with palette, modifier presets, measuring cube and export preset.
- Per-source normalisation steps applied (Parts, Blender, CC0, store, voxel, AI).

## Layered Clothing Creation Workflow
- Avoid: Rebuilding cages from scratch -> Start from official templates
- Avoid: Outer cage identical to inner -> Move outer cage where the garment is
- Avoid: Decimate or merge on cage -> Only move vertices
- Template cages and mannequin from the official resources.
- Outer cage duplicated from inner at the start; inner locked.
- Garment under 4,000 triangles, watertight, clear of the body.

## Lighting Untextured Art in Roblox
- Everything looks like flat cut-outs: Ambient too bright relative to the sun -> Lower ambient or raise `Brightness`; target lit faces 1.5 to 2.5 times shadow faces
- Dark props vanish on phones: Ambient too dark, dark palette colours -> Lift ambient, colourful (not grey) shadows, avoid near-black colours
- Shadows look grey and lifeless: No hue difference between lit and shadow light -> Warm `ColorShift_Top`, cool ambient
- SmoothPlastic as default material; Neon budgeted; patterned materials only by rule.
- Sun 30 to 50 degrees up at the chosen time; lit faces about 1.5 to 2.5 times shadow faces.
- Warm top tint and cool ambient (or the zone's equivalent) set.

## Low-Poly Creature From a Flat Reference Sheet
- Avoid: Colouring by face index range after a join.
- Avoid: Linear texture interpolation on a palette.
- Avoid: Degenerate UVs. Symptom: importer warnings or broken tangents.

## Low-Poly Tree Set Worked Example
- Avoid: Canopy left collidable. Symptom: players get stuck on invisible bumps when jumping near trees, and pathfinding agents route…
- Avoid: Origin at the canopy centre. Symptom: scattered trees float or sink because the scatter tool places pivots on the ground.
- Avoid: Washed-out greens. Symptom: in-game greens look grey compared with the reference render.

## Low-Poly and Stylized Modeling
- Avoid: Timid proportions -> Exaggerate scale contrast and one feature
- Avoid: Straight parallel lines everywhere -> Tapers, bulges, tilts
- Avoid: Too many segments "to be safe" -> Segment by on-screen size
- Dominant shape language chosen per asset (round, square, triangle).
- One focal feature; exaggerated proportions; tapers and tilts.
- Segment counts chosen by on-screen size.

## MagicaVoxel Goxel and Blockbench Workflows Compared
- Blockbench pixel art looks blurry in game: Bilinear filtering on `TextureID` -> SurfaceAppearance ColorMap with `ResampleMode = Pixelated`
- Voxel model colours shift at a distance: Mipmaps averaging adjacent 1-pixel palette swatches -> Expand swatches to 8 x 8 blocks, or split by colour
- MagicaVoxel glow voxels are dull in Studio: Emit material does not export -> Separate the glow colour group; give it Neon or an emissive SurfaceAppearance
- Colour route chosen (palette texture, per-colour meshes, vertex colours or painted texture) before picking the tool.
- Project palette loaded in every tool; role slots fixed.
- Reference cube scale tested for each tool's exporter.

## Matching a Concept Sheet - Boss Creature Case Study
- Avoid: Assembling from primitives. Symptom: the model looks like a collection of parts rather than a creature.
- Avoid: Many small repeated parts first. Symptom: hours spent on feathers while the silhouette is still wrong.
- Avoid: Glow marks as meshes. Symptom: marks at different sizes, hidden behind other geometry, extra triangles.
- Brief written: style, shape language, exaggerated feature, budget, size, facing.
- Main mass is one box-modelled surface, not stacked primitives.
- Appendages grown out of the mass (extrusion), not floated next to it.

## MaterialService and Custom Materials
- Avoid: Script sets `MaterialVariant` without setting `Material` -> Set both (registry `apply`)
- Avoid: Renaming a variant after use -> Rename via script that also rewrites parts; or never rename
- Avoid: Variant parked outside `MaterialService` -> Keep live variants under `MaterialService`, themes elsewhere
- Naming scheme written down; base material first; no zone names.
- Every variant's base chosen for physics and sound behaviour.
- Maps downscaled: 1024 for part variants, 512 for terrain; unused maps left blank.

## Mesh Gates for Generated Models - Symmetry, Seating and Caps
- Avoid: Eyeballing a centred emblem.
- Avoid: Sweeping an accent separately along the parent's curve.
- Avoid: Insetting an outline that is already rounded.
- Symmetric objects built half + mirror; A15 <= 1 %
- Centred features within 2 %; seated features touch (A16)
- Accents built from parent vertices, nudged 0.02

## Mesh Optimization for Mobile
- FPS dies looking at foliage: Overlapping alpha cards, `DoubleSided` transparency -> Geometry clumps, opaque styles, fewer overlaps
- Phones crash or textures go blurry: Too many unique large textures -> Shared trim sheets and palettes; 512 and under
- Low triangles, still slow: Draw calls from unique meshes and textures -> Reuse meshes and SurfaceAppearances; clone, do not re-import
- Budget per asset class written down, phone first.
- Repeated props are one mesh, cloned in Studio, sharing textures.
- Unique detail merged per object; large world pieces split for culling.

## Mesh VFX Packs Built in Blender
- Avoid: Merge Meshes left on at import. Symptom: every layer arrives as one mesh, so layers cannot fade or scale separately.
- Avoid: Meshes collidable or queryable. Symptom: slashes block players, trip hitbox raycasts or shift physics.
- Avoid: Destroying and recreating per hit. Symptom: frame spikes during busy fights and growing memory.

## Meshing Voxels for Roblox - Greedy Meshing and Export
- Thousands of triangles on a simple prop: Culled faces only, no merging -> Greedy meshing
- Sparkling dots along seams at a distance: T-junctions from greedy merging -> Watertight greedy mode, split long edges, or cap rectangle size
- Voxel edges look rounded and dark: Smooth shading or smoothed normals exported -> Shade Flat; export normals; no smoothing modifier
- Greedy meshing on everything shipped; triangle counts checked in Blender.
- Faces merge only when colour, material and baked values match.
- T-junction strategy chosen for large or grazing-angle meshes.

## Modeling Characters for R15 and Custom Rigs
- Avoid: No R15 proxy while modelling -> Build the proxy; model on its pivots
- Avoid: Shoulder geometry centred on the arm's centre -> Cap centred on the inner-top shoulder pivot
- Avoid: Modelling 15 parts separately -> Model one body, then cut and cap
- Route chosen: A (avatar body), B (R15-compatible), or C (custom rig).
- R15 proxy in the scene at the right scale; character faces -Y.
- Joint geometry centred on R15 pivots (inner-top shoulder, hips, knees, elbows).

## Modeling Fundamentals for Games
- Avoid: Budgeting faces instead of triangles -> Read the triangle count
- Avoid: One mesh over 20,000 triangles -> Split by material or body part, or decimate
- Avoid: Unapplied scale -> Apply rotation and scale before export
- Brief written: camera distance, count on screen, animated or not, triangle budget.
- Blockout at final scale beside a character proxy, checked in Studio.
- Silhouette readable as a filled black shape.

## Modeling Weapons and Props
- Avoid: Origin at the pommel or bounding-box centre -> Origin at the grip centre
- Avoid: Blade modelled along Y or X in Blender -> Blade along +Z
- Avoid: Edge facing an undefined side -> Edge toward -Y, documented
- Origin at the grip centre; blade along +Z; edge toward -Y; scale applied.
- Proportions checked against the character proxy; pommel clears the body.
- Parts split by role (Handle, Guard, Blade, Glow) and by motion (one object per moving piece).

## Modelling to the Roblox Camera and Player Scale
- Model great in Blender, tiny in game: Judged from a close viewport with a wide lens -> Use the matched 70-degree vertical camera at real distances
- Unfinished sides visible on phones: Framing tested on 16:9 only -> Test at 2.17 aspect; finish sides within the wider view
- Camera keeps clipping indoors: Real-world ceiling heights -> 2 to 3 avatar heights indoors
- Avatar proxies (5 and 6.5 studs) in every modelling file.
- Blender camera at 70 degrees vertical, phone aspect, real distances.
- Key features checked against `d / 260` studs at their usual distance.

## Modular Environment Kits
- Avoid: No fixed grid -> Grid chosen and documented first
- Avoid: Mixed pivot rules -> One pivot rule per kit, validated
- Avoid: Bevels on contact edges -> Flat contact faces; detail inside the footprint
- Grid, wall height, thickness and door size written down.
- One pivot rule; origins on the ground; fronts toward -Y in Blender.
- Piece list with variants; seams hidden by pillars, trims or overlaps.

## Normal Maps and Detail Baking
- Avoid: Baking in DirectX (Painter default in some templates) -> OpenGL everywhere
- Avoid: Changing smoothing after baking -> Lock smoothing, rebake
- Avoid: Quads exported untriangulated -> Triangulate first
- OpenGL convention, tangent space.
- Hard edges are UV seams; triangulated low-poly; smoothing final.
- Exploded bake for close parts; cage when one extrusion cannot fit all.

## Organic and Creature Modeling
- Avoid: Choosing skinned vs segmented after modelling -> Decide first, in the brief
- Avoid: Flat cuts between rigid pieces -> Ball-and-socket or overlapping sleeves
- Avoid: Modelling in a relaxed, arms-down pose -> A-pose or T-pose
- Skinned, segmented or mixed decided before modelling.
- Modelled at final stud size, facing -Y, root at the origin.
- One exaggerated feature; silhouette reads as a filled shape.

## Other Modeling Tools - Maya Max ZBrush MagicaVoxel
- Avoid: Trusting each tool's default units -> Reference cube per tool
- Avoid: Shipping a ZBrush or scan mesh directly -> Retopo or decimate to budget
- Avoid: Blockbench ASCII FBX into Blender -> Use glTF/GLB or OBJ
- Tool chosen for what it is uniquely good at.
- Reference cube and arrow imported into Studio from each tool's preset.
- Units, axes and pivots normalised (often via Blender) before the final export.

## Procedural Creatures - Fused Shells, Quad Cages and Faceting
- Avoid: Stacking many shells for a creature that should read as one body.
- Avoid: Raising the triangle count to cure faceting.
- Avoid: Treating decimation output as final topology.
- Reference sheet (front + side) locked before modelling
- One fused shell; quad cage + one subdivision level planned
- Colour borders on edge loops or level-set cuts, faired

## Procedural Materials and Skies - Lessons
- Avoid: Judging tiling by eye on one tile.
- Avoid: Baking light direction into the Color map.
- Avoid: Channel-packing roughness and metalness.
- Wrap-diff <= 1.25 and half-tile re-bake difference <= 0.004
- Separate 1024 maps; normal OpenGL; no baked light
- Material names itself at game distance

## Procedural Model Kits - Lessons
- Avoid: One radial resolution for the whole object.
- Avoid: Realistic weapon proportions in a stylised kit.
- Avoid: Razor facets with no chamfer.
- Small round parts have their own lathe steps (or are deliberately faceted)
- Hafts 0.18-0.23 studs, head ~1/3 of length
- Gems: angle-limited bevel + weighted normals + triangulate

## Proportion Exaggeration and Gameplay Distance
- Trims vanish or flicker at distance: Real-world thickness -> Size from the distance table; at least `d / 170` studs
- World looks inconsistent: Different multipliers per artist -> Write multipliers into the style bible; use a scale reference set
- Big avatars stuck in doors: Door sized for the classic 5-stud figure -> Size for the largest allowed avatar plus margin
- Asset assigned to a distance band; band written in the brief.
- Smallest feature checked against the distance table.
- Exaggeration done in pairs (one feature up, a neighbour down).

## Retopology and Decimation
- Avoid: Decimating a character that must deform -> Retopologise
- Avoid: Remeshing a UV-mapped model -> Decimate, or redo UVs
- Avoid: Decimate without symmetry -> Symmetry on
- Method picked by whether the mesh deforms and whether UVs exist.
- Source kept hidden; work on a duplicate.
- Merge by distance before decimating; symmetry on.

## Shape Language and Silhouette Testing
- Model reads in Blender, vanishes in game: Tested at full viewport size and side view only -> Test at real pixel height and from the high three-quarter view
- Two enemy types get confused by players: Same primary shape, different colour only -> Change one primary or one large secondary; keep colour as a second cue
- Character looks like a lump in idle: Arms close all negative space when lowered -> Widen the stance, add a gap at the waist, test in the idle pose
- Primary, secondary and tertiary shapes identified; tertiaries under about 10 to 15 percent of the silhouette.
- One dominant shape family plus one accent family.
- Straight against curve on the main masses.

## Spending Triangles Where the Camera Looks
- Budget met but model looks plain: Triangles spread evenly, none on silhouette or focal feature -> Move triangles to the top silhouette and one focal feature
- Same segment count everywhere: Style rule written as one number -> Scale segments by radius and distance (sagitta table)
- Spiky features vanish at range: Generated lower RenderFidelity levels dropped thin parts -> Thicken key features; check at 250 and 500 studs
- Viewing distance and most-seen angles noted for the asset.
- Cylinder and sphere segments chosen from radius and distance.
- Bottom, touching, interior and against-wall faces deleted where safe.

## Style Bibles for Consistent Models
- Bible exists, assets still drift: Rules are adjectives, not numbers -> Rewrite each rule with a number or range
- Nobody reads it: 30-plus pages of prose -> 4 to 8 pages, tables and do/don't pairs
- Reviews turn into taste arguments: No golden assets -> Pick 3 to 5 golden assets; review side by side

## Stylised Log Cabin Worked Example
- Avoid: Bevelled fan caps left as n-gons. Symptom: the gate fails on n-gons after `finish("soft")`.
- Avoid: Icicles, firewood and small fittings placed by eye.
- Avoid: One origin per module. Symptom: modules do not line up when imported together.
- Log rows from one course spacing; gable logs cut by the roof slope
- Snow from a rounded outline with a lip; icicles seated just inside it
- Every module's origin at the cabin's bottom centre

## Stylised Shop Stand Worked Example
- Avoid: Hand-typed awning angle. Symptom: the awning floats or cuts through posts when a post height changes.
- Avoid: Diagonal braces sized by eye. Symptom: ends poke through the side panels.
- Avoid: Hex colours used as linear values. Symptom: washed-out wood and fabric.
- Seed set; all sizes in studs; faces -Y
- Every hard part bevelled with an angle limit
- Repeats varied in width and tone; small tilts everywhere

## Stylised Weapons From a Concept
- Avoid: Tubes and balls for crafted parts. Symptom: guards look like wire, grips look like springs.
- Avoid: Glow outlines instead of glow bevels. Symptom: the blade reads as a lightsaber outline.
- Avoid: Black that is not black. Symptom: a "void" blade renders lavender.
- Blade from a cross-section loop, with the bevel as its own material band.
- Point shape from the profile curves.
- Guard and pommel from extruded, bevelled silhouettes; ornament as relief, not floating tubes.

## Stylised vs Realistic Material Pipelines
- Avoid: Direction set by the first imported asset -> Write the pipeline down before importing
- Avoid: Realistic metal with environment specular 0 -> Configure environment lighting
- Avoid: Realistic scene judged on desktop only -> Test on low-end devices early
- Pipeline chosen and written down: flat, stylised PBR or realistic, with the reason.
- Maps per asset class, texel density band and metal rules defined.
- Lighting settings (style, ambient, environment scales) part of the material spec.

## Stylized Creatures - Soft Forms, Painted Gradients and Light Rigs
- Avoid: Thin median fins on a ball body: they read as ears, and thin fins fold during remeshing.
- Avoid: Paired fins hidden behind the head in the front view, which leaves a featureless disc at 64 px.
- Avoid: Decimating a dense shell instead of remeshing to quads: star highlights and faceting.
- Front, side, top and three-quarter silhouettes read at 64 px; paired fins or limbs show from the front
- One fused shell, quads, mirrored; symmetry error 0; gate passes (A2 watertight, A17 no self-intersections)
- 2-4k tris, one material, one UV set, mirrored UVs with 0 overlaps

## Substance Painter and Texturing Tools
- Painter project: metallic-roughness, OpenGL normals, no UDIMs.
- One texture set per Roblox MeshPart.
- Export template with separate gray roughness and metalness, alpha matched to the intended `AlphaMode`.
- Dilation padding on; PNG 8-bit; size by texel density.
- Untinted RGB preserved under alpha 0 for TintMask.
- Final judgement under Studio lighting, not in Painter's viewport.

## SurfaceAppearance PBR Workflow
- Avoid: Re-importing a mesh per scene -> Import once; copy MeshParts; clone templates
- Avoid: Mesh exported without tangents -> Re-export with tangents
- Avoid: Judging assets in an unlit or default room -> Look-dev room with game lighting
- Texel budget and map list decided per asset class before painting.
- One suffix scheme; normal maps OpenGL; meshes exported with tangents.
- Import checked: every SurfaceAppearance has the expected maps.

## Terrain Materials and Painting
- Avoid: Too many materials per view -> Three to five per view
- Avoid: Hard straight material borders -> Wobble edges, interleave dabs
- Avoid: Brick or WoodPlanks on slopes -> Smooth materials on slopes
- Ground roles defined: path, play space, edges, hazards, landmarks.
- Three to five materials per view; path lighter than surroundings in grayscale.
- Natural terrain uses a TerrainDetail override (top and side) where possible.

## Texturing and PBR Baking
- Avoid: Baking colour with lighting contributions -> Color only
- Avoid: Data maps in sRGB -> Non-Color everywhere
- Avoid: Image node not active before bake -> Select and activate the node in each material
- Metalness workflow; spec/gloss converted.
- Colour map sRGB, all other maps Non-Color, verified pixel values.
- Metalness binary except transitions; dielectric albedo within range.

## The Gradient Palette Texture Workflow
- Faint lines of a neighbour's colour on distant faces: Strips too narrow for the mip in use -> 16 px strips for far assets; order strips so neighbours are similar
- Hard colour seam on one face: UVs placed on a strip border -> Keep UVs 2 px inside the strip
- Every mesh broke after a palette update: A strip was moved or resized -> Fixed layout, reserved strips, version the layout
- One strip direction for the whole image; strips 8 px minimum, 16 px for distant assets.
- Each strip has contact shadow, body ramp and highlight, with hue shift.
- Flat accent strips, a grey ramp and reserved empty strips included.

## Tiling Trim Sheets and Decal Tricks
- Avoid: Seamless colour, non-seamless normal -> Make every map tile
- Avoid: Brightness drift across the tile -> Equalise large-scale brightness
- Avoid: Breakup overlay at a multiple of the base tile -> Use a non-multiple (37 versus 8)
- Every map of a tiling set is seamless; tested 4 x 4.
- Repetition handled at micro, meso and macro scale.
- Floor and wall parts snapped to tile sizes or offsets aligned by script.

## Topology and Edge Flow
- Avoid: Obsessing over topology on static props -> Shading and triangle count are what matter there
- Avoid: Even density everywhere -> Dense at bends, sparse on flats
- Avoid: Poles on joints and face corners -> Move poles to flat, rigid areas
- Purpose decided: static, rigid segmented, or skinned.
- Skinned: 3+ loops at hinges, 5+ at shoulders and hips, rings around eyes and mouth.
- Poles on flat, rigid areas.

## Trim Sheets Atlases and Vertex Colors
- Avoid: Saturated base colour in tinted trim rows -> Near-white or grey tinted rows
- Avoid: RGB cleared under alpha 0 in a TintMask map -> Export without premultiply; keep RGB
- Avoid: Trim rows without horizontal tiling -> Make each row tile left-right
- Technique chosen per kit (trim, palette, vertex, unique) before modelling.
- Trim rows tile horizontally with padding; tinted rows near-white; untinted rows alpha 0 with real RGB.
- TintMask maps exported without premultiplied alpha.

## UGC Avatar Items and Accessories
- Avoid: Modelling to the Classic box only -> Check all three scales from blockout
- Avoid: Open-bottom hats, single-sided capes -> Close and give thickness
- Avoid: 4K textures -> 2048 max
- Account: ID verification, 2-step verification, Plus or Premium 1000/2200 (as of October 2026).
- Budget: upload fee (80, or 500 emissive) plus the publishing advance for the type.
- Triangles at most 4,000; one mesh; watertight.

## UGC Pricing Limiteds and Marketplace Rules
- Avoid: Pricing at the floor by default -> Start at 1.5x to 2x
- Avoid: No Do Not Price Below -> Set a minimum
- Avoid: Enabling resale casually -> Decide before publishing
- Price set as floor offset plus a Do Not Price Below minimum.
- Revenue-share tier chosen deliberately (1.5x to 2x for unknown items).
- Advance break-even sales count written down and believable.

## UV Unwrapping
- Avoid: Tiling by scaling UVs past 1 -> Tile with materials, MaterialVariants or Textures
- Avoid: Relying on a second UV channel -> One UV map
- Avoid: Smart UV Project on a character -> Hand-marked seams
- One UV map per mesh, all UVs inside 0 to 1.
- Seams on hard edges, hidden sides, material boundaries.
- No visible stretch (Display Stretch overlay).

## Voxel Characters - Proportions Joints and Rigging
- Visible slit opens at the shoulder when the arm raises: Rigid blocks with no joint shape -> Sleeve or cap joint; or accept a styled gap joint
- Forearm pokes through the upper arm: Elbow bent past what rigid blocks allow -> Cap joint, shorter lower arm, or keep elbows under about 100 degrees in clips
- Left and right arms swing differently: Pivots placed by eye, not mirrored numerically -> Mirror pivot coordinates exactly
- Proportion type chosen (chibi, toy, heroic, classic) and silhouette tested at 40 pixels.
- Face at least 6, ideally 8 or more cells across; limbs 2 or more cells thick.
- Joint shape chosen per joint; rotation limits noted for animators.

## Voxel Chibi Heroes - Class Roster and Rarity Ladder
- Avoid: Head smaller than the shoulders. Symptom: heroes read as generic blocky humans, not chibi collectibles.
- Avoid: Every class in the same mid-tone colours.
- Avoid: Escalating rarity by size alone. Symptom: Mythic looks like a scaled-up Common; add trim, glow points and one extra…
- Head 40-45 % of height, face plate 8-10 voxels wide, eyes 2x2-3 with a white highlight pixel.
- One dominant hue per class plus the shared gold trim accent.
- Silhouette hook above the head or past the shoulders; prop 1.2-1.6x hero height, held to the side.

## Voxel Palettes - Ramps Hue Shifting and Limits
- Shadows look grey and dirty: Ramp mixed straight towards black -> Rotate shadow hue towards blue or violet; keep or raise saturation
- Highlights look chalky: Mixed straight towards white -> Rotate towards yellow; drop saturation only slightly
- Shadows look purple in game: Palette shift doubled by a blue ambient or sky -> Smaller shift (about 10 degrees) for that lighting
- Game value plan written: ground, characters, interactables, sky, glow.
- Three steps per material by default; four only on large close surfaces.
- Hue shift tuned to each zone's lighting; tested at low and high quality on a phone.

## Voxel Props Environments and Modular Tiles
- Visible seams or half-flowers at tile boundaries: Decoration on edge cells -> Keep decoration one cell inside the footprint
- Auto-placed tiles offset by half a cell: Odd cell counts with centre pivots, or overhanging voxels changing the bounding box -> Even cell counts, decoration inside the footprint, pivots at bottom centre
- Some corners always face the wrong way: Canonical piece modelled in the wrong orientation -> Rotate the source piece once to match the canonical table
- Tile size agrees with terrain and the environment voxel grain; even cell counts.
- Edge profile table written before building pieces.
- Decoration one cell inside the footprint; AO self-only.

## Voxel Scale Grids and Stud Alignment
- One-pixel cracks of sky between floor tiles that grow worse across the map: Decimal cell size (0.3, 0.2) and positions accumulated by repeated addition -> Use 0.25 or 0.5; compute positions as `index * cell`, not by adding
- Flicker where two tiles meet: Coplanar faces overlapping by a tiny amount (z-fighting) -> Snap to exact multiples; delete the hidden face in the mesh
- Pet hovers or sinks by a fraction of a stud on every floor: Character grain does not divide the environment grain -> Make every grain divide the largest one (0.5 and 0.25, not 0.5 and 0.3)
- Cell size per asset class chosen from the pixels-per-cell table at real viewing distance.
- All cell sizes are binary fractions (1, 0.5, 0.25, 0.125) and each divides the largest.
- Module size decided (4 studs if the game uses terrain).

## Voxel Shading - Baked AO Edges and Lighting
- Diamond-shaped dark patches on faces: Wrong triangulation diagonal for the AO values -> Split along the diagonal joining the darker pair; triangulate yourself
- Inside corners only partly dark: Missing the "both sides filled" rule -> AO level 0 when both side cells are filled
- Baked AO blotchy on big faces: AO baked to vertex colours on greedy rectangles -> Texture AO for greedy meshes, or per-cell quads near occluders
- Decided per asset: vertex AO, texture AO, or none.
- AO computed with the both-sides rule and triangulated along the correct diagonal.
- Merging limited to faces with matching AO, or AO moved to a texture.

## Voxel and Blocky Modeling
- Avoid: Mixed grains -> One grid per model
- Avoid: Smooth primitives in a voxel model -> Voxelise every curve
- Avoid: Too much neon -> Respect the glow band for the tier
- Style chosen (glow-trim showpiece, outlined studded, soft pastel) for what the object means to the player.
- One grid; cell size set; smallest details 1/40-1/60 of the longest dimension.
- Three tones per material; one main hue; one glow colour.

## Procedure: asset import

### Procedure
1. Check the hard limits (Roblox docs, as of October 2026):
   - 20,000 triangles per mesh. Split or decimate anything larger.
   - Avatar accessories: 4,000 triangles, one mesh.
   - One UV set (0 to 1), one material per mesh.
   - Formats: `.fbx`, `.obj`, `.gltf` or `.glb`. Textures: `.png`, `.jpg`, `.tga`, `.bmp`.
   - Rigged meshes: bones frozen, scale 1, rotation 0, root at origin.
   - Geometry closed where possible; open meshes import but cause collision and shadow artefacts.

2. Fix scale at the source. The vault convention is 1 Blender unit = 1 stud, with the importer's Scale Unit set to Studs. A stud is about 0.28 m in Roblox's real-world conversion, but do not convert: think in studs.
   - GLB/glTF is metres by spec and comes in 1 unit = 1 stud with Scale Unit Studs.
   - FBX is centimetre-based: export with Apply Scalings = FBX Unit Scale and every other scale at 1.0. Do not mix this with the Scale 0.01 workarounds.
   - Apply transforms in Blender. Scaling in Studio to fix units leaves texture density, pivots and offsets wrong.
   - Normals outward, no internal faces, origins set on purpose (bottom centre for props that sit on the ground).

3. Hold the budgets (rules of thumb for mid-range phones, from the vault):
   | Asset | Triangles | Textures |
   |---|---|---|
   | Small repeated prop | 100 to 800 | shared trim or palette |
   | Medium prop | 800 to 3,000 | shared atlas |
   | Hero piece | 5,000 to 10,000 | one set, at most 1024 |
   | Tree | 1,000 to 5,000 | shared bark and leaf |
   | Held weapon | 1,000 to 5,000 | 256 to 512 |
   | Enemy (several on screen) | 3,000 to 10,000 | 512 |
   | Boss | 10,000 to 30,000 total, each mesh under 20,000 | 1024 |
   Draw calls matter more than triangles: reuse meshes and textures. Outline hulls double triangles; avoid them in game meshes.

4. Import with the right settings (File, Import 3D):
   - Set the Name (GLBs otherwise arrive as a Model named `Scene`).
   - Upload to Roblox off while iterating, on for the final import.
   - Creator: the user or group that owns the experience, or assets may not load in a group game.
   - Use Imported Pivot on; Set Pivot to Scene Origin on for kits modelled around the origin; Merge Meshes off for kits.
   - Scale Unit: Studs. For R6 or R15 characters, set the matching rig type.
   - Read the importer's warnings panel every time.

5. Reset pivots. Upload add-ons can leave a rotated `PivotOffset` (measured); reset each uploaded part with `part.PivotOffset = CFrame.new()`. Give each model a bottom-centre pivot. If the model has a `PrimaryPart`, set `PrimaryPart.PivotOffset`, because `WorldPivot` writes are ignored. `PivotTo` with a mirrored CFrame does not mirror a model; mirror in Blender.

6. Set collision deliberately.
   - Decoration: `CanCollide`, `CanTouch` and `CanQuery` off.
   - Where collision is needed: Box for small things, Hull for convex shapes, PreciseConvexDecomposition only where walkable detail matters.
   - Better: keep visual meshes non-colliding and add simple invisible Part colliders for floors and walls, moved with the art as one model.
   - `CollisionFidelity` cannot be changed by a script on a loaded part; set it in Studio or use `CreateMeshPartAsync`.
   - Audit transparent parts that still collide (invisible walls).
   - `RenderFidelity` Automatic; small props do not cast shadows.

7. Textures and materials.
   - Size textures to on-screen use: about 256 for a 5 x 5 stud object, 512 for 10 x 10, 1024 for 20 x 20 (Roblox docs). Most props at 512 or below. A 1024 texture costs four times a 512.
   - PBR sets map onto `SurfaceAppearance`: ColorMap, NormalMap (OpenGL style), RoughnessMap, MetalnessMap. Metalness is 0 or 1 for plausible results. AO, ARM and displacement maps are not used directly; bake AO into the colour map in Blender.
   - For parts and terrain, use a `MaterialVariant` in `MaterialService` with a stable naming convention.
   - Clone `SurfaceAppearance`s and meshes from one source; re-imported copies break instancing.

8. Use the fwjelaa libraries.
   - Section 18 has nine skeleton rigs (R6, R15, quadruped, bird, spider, serpent, sword, bow, flail) built at 1 unit = 1 stud. Characters face -Y in Blender, which is forward in Roblox. Keep bone names: the R15 rig must keep exact R15 names for the importer's Humanoid setup. Weapons use `Handle` as root and grip. These rigs were exported and checked by name and size but not yet test-imported into Studio, so test one first.
   - The fwjelaa Asset Pack (optional download, see `<base directory>/../../assets/README.md` (resolve to an absolute path)) holds original fwjelaa models, kits, materials and skies. Check it before importing from elsewhere.
   - Outside texture sets and HDRIs (for example CC0 libraries the user downloads): downscale 2K sets to 1024 before upload. An HDRI becomes a sky by converting it to six 1024 px cube faces for the `Sky` object.
   - Outside environment kits: prefer the GLB version when a kit ships several formats, import with Merge Meshes off, and keep the kit's licence file and source URL next to the source files.

9. Audit after import. Run a Studio audit: triangle and unique mesh counts, texture sizes, collision flags, transparent colliders, pivots. Do a ray-grid before and after test on every art pass and walk every gate and doorway.

### Hard rules
- Never scale in Studio to fix a unit error; re-export.
- Never leave decoration colliding by default.
- Never upload test iterations; keep Upload off until final.
- Never re-import copies of the same mesh; clone in Studio.
- Keep credit and licence files for third-party assets; CC0 does not require credit, but record the source.

### Checks before finishing
- [ ] Transforms applied; 1 unit = 1 stud; origin placed; normals outward.
- [ ] Triangles within limit and budget; one UV map, one material.
- [ ] Importer: name, Upload, Creator, pivots, Merge Meshes, Scale Unit.
- [ ] `PivotOffset` reset; bottom-centre model pivots.
- [ ] Collision off for decoration; fidelity chosen; doorways walked.
- [ ] Textures sized; SurfaceAppearances shared; normal maps OpenGL.
- [ ] Audit run and numbers recorded.
