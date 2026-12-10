---
title: Roblox Modeling - Blender Export Reference
source: fwjelaa vault 0.1.0 plugin, skills/the blender-modeling procedure (SKILL.md, references/quality-research.md) by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); compiled 2026-10-28, Blender 5.2; condensed
---

# Roblox Modeling - Blender Export Reference

Hard limits, export settings, budgets and QA for Blender -> Roblox meshes. [Docs] Roblox docs, [Meas] measured in Blender 5.2, [RoT] rule of thumb, [Prop] proposed default.

## Hard limits
- 20,000 tris per MeshPart [Docs] (10k and 21k figures are outdated or wrong). Vertex limit undocumented.
- Watertight, no exposed holes, backfaces or zero-thickness; prefer quads, no n-gons (an n-gon costs n-2 tris). [Docs]
- Rigs: max 4 bone influences per vertex; bones frozen (scale 1, rotation 0, root at origin, no root influence); one animation track per exported model. [Docs]
- Rigid accessory <= 4,000 tris, single mesh, textures <= 2048 (non-albedo <= 256). Layered clothing <= 4k tris, inner + outer cage, <= 8x8x8 studs. Avatar body total 10,742 tris over 15 meshes. Avatar items: Material Plastic, Transparency 0. [Docs]

## Textures
- Max 4096 (8192 imports are transcoded); treat 1024 as the practical default; memory scales with pixels (1024 = 4x of 512). Keep most at <= 512, minor at <= 256. [Docs]
- SurfaceAppearance maps: ColorMap (+alpha), NormalMap (OpenGL, Y+, tangent space), separate 8-bit grayscale Roughness, Metalness, Emissive; never channel-packed ORM. Single UV set, all in 0-1 (overlaps allowed). One material per mesh. [Docs]
- Size by object: ~5 studs -> 256, ~10 -> 512, ~20 -> 1024; implied density 51.2 px/stud. `SurfaceAppearance.Color` tints at no cost, so one grayscale map serves many tints. Hard cutouts: Transparency 0; soft translucency >= 0.02. [Docs/Der]
- Vertex colours are multiplied by `MeshPart.Color`: set it to white (255,255,255) or colours look dirty. They show through SurfaceAppearance only in transparent Overlay areas. [Docs/staff]

## Units, axes, export
- Treat Blender units as studs (2 m = 2 studs); Scene Units None. Export Forward Z, Up Y, selected only. [Docs]
- **Prefer GLB for static meshes** (writes metres directly, no node scale). [Meas]
- FBX default `FBX_SCALE_NONE` imports 100x too big: use Apply Scalings `FBX_SCALE_UNITS`, `add_leaf_bones=False`, `bake_anim=False` (static), `path_mode='COPY'`, `embed_textures=True`. [Docs/Meas]
- glTF: `export_apply=True` or bevels, weighted normals and mirrors are lost; vertex colours export only if wired into the material (or `export_vertex_color='ACTIVE'`); keep Draco off; image format AUTO (PNG), avoid WEBP. [Meas]
- Importer defaults: Set Pivot to Scene Origin on, Use Imported Pivot on, Anchored off, Merge Meshes off. Suffixes convert: `_Att` -> Attachment, `_OuterCage`/`_InnerCage` -> cages. Each Blender object becomes a MeshPart under a Model. [Docs]
- Pivots: bottom-centre for floor props, back for wall props, a consistent snap corner for modular kits. [Docs]
- The importer does not de-duplicate: upload each unique mesh once and duplicate in Studio (re-importing makes new mesh ids and breaks batching). [Docs]

## Collision, LOD, draw calls
- CollisionFidelity: Box for small or non-colliding props; Hull for most props (Box on wall trim can catch jumps); PreciseConvexDecomposition only where exact edges matter. Big complex objects: invisible Box parts. Non-colliding: CanCollide, CanTouch, CanQuery off. [Docs]
- Roblox generates cloud LODs (mesh streaming, 2026) and is removing `RenderFidelity`: do not author manual LODs; make one clean mesh whose silhouette survives simplification. [Docs]
- Identical MeshContent + identical SurfaceAppearance/texture/material share a draw call. Kitbash a tree from ~4 reused meshes varied by colour, rotation and scale (~2 draws). DoubleSided doubles cost: foliage cards only. Scene rule of thumb ~500k tris, ~500 draws, client memory < 1.3 GB on 2 GB phones. [Docs/RoT]
- Shading: Roblox AO darkens creases sharper than ~30 deg; use bevels or Smooth by Angle 30 deg. Whether custom split normals survive import is unverified: test once in Studio. [RoT]

## Triangle budgets (target / ceiling) [Prop]
| Class | Target | Ceiling |
|---|---|---|
| Tiny prop (cup, coin) | 20-150 | 300 |
| Small prop (crate, chair) | 100-600 | 1,500 |
| Medium prop (table, statue) | 400-2,000 | 4,000 |
| Rock | 50-400 | 1,000 |
| Tree | 300-2,000 | 5,000 |
| Hand weapon / tool | 300-2,500 | 4,000 |
| Building module | 50-800 | 2,000 |
| Small building | 1,500-6,000 | split into modules above 10,000 |
| NPC / creature | 1,000-5,000 | 10,742 |
| Hero asset | up to 10,000 | 20,000 |
A budget miss needs a reason; under-budget is fine only if silhouette and bevels still pass.

## Automated gate (reject on any fail)
A1 tris <= 20k and <= class budget · A2 watertight (no boundary or non-manifold edges, except foliage cards) · A3 consistent normals, positive signed volume · A4 no n-gons after modifiers · A5 no loose verts/edges, no degenerate faces · A6 scale and rotation applied · A7 bounding box sane for the class, <= 2048 per axis · A8 one UV map, all in 0-1 (no overlaps if unique-baked) · A9 texel density within +-25% of 51.2 px/stud · A10 <= 1 material per object · A11 power-of-two textures, <= 1024 default, OpenGL normals · A12 pivot at the documented point · A13 export settings as above · A14 unique descriptive names, no `.001`, no accidental `_Att`/`_Cage`.
Checks come from bmesh: `is_boundary`, `is_manifold`, `is_contiguous` (flipped faces), `calc_volume(signed=True)`, UV bounds and area.

## Visual rubric (0-2 each, accept >= 14/18, no zeros)
Render front, 3/4, top and a silhouette pass. V1 silhouette reads at 32-64 px from all angles · V2 clear big/medium/small shape hierarchy · V3 confident stylised proportions · V4 consistent small/medium/large bevels that catch light · V5 clean shading · V6 2-3 dominant colours with value contrast · V7 geometry only where silhouette or shading needs it · V8 matches the kit's texel, bevel and palette · V9 correct scale, pivot, collision and flags in Studio.

## Common AI and beginner mistakes
- Default FBX scale (100x) -> GLB or `FBX_SCALE_UNITS`. glTF without `export_apply` -> lost bevels and normals.
- Grey mesh: vertex colours dropped or `MeshPart.Color` left grey.
- Flipped normals, holes, n-gons, unapplied transforms -> recalc normals, fill, triangulate, apply transforms.
- Smooth shading on hard surfaces without support -> bevel + Weighted Normal, or Smooth by Angle 30 deg.
- Over-dense AI or scan meshes -> decimate/retopo and rebake. Detail that never changes the silhouette -> remove or bake to normal.
- Over-beveling (3-4 segments) costs 9-25x tris on boxes -> 1 segment + weighted normals.
- Several materials per object -> atlas or separate deliberately (each becomes its own MeshPart).
- Huge unique textures, DirectX normals, packed ORM maps, whole map imported as one file, Precise collision everywhere, DoubleSided on closed meshes, random origins.
- Baking AO with other objects nearby -> isolate the object. Pre-4.1 `mesh.use_auto_smooth` scripts fail -> `shade_auto_smooth()`.
