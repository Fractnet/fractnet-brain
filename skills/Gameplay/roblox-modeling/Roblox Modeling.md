---
name: roblox-modeling
last_reviewed: 2026-12-10
---

# Roblox Modeling

> Reference: [[skills/Gameplay/roblox-modeling/Roblox Modeling - Blender Export Reference|Blender export, budgets and QA]]
> More: [[skills/Gameplay/roblox-modeling/Roblox Modeling - Extended Reference|Extended]]
## Quick Reference

Blender and other DCC work for Roblox: props, weapons, buildings, creatures, voxel and untextured stylised styles, UGC, materials.

**Export**: Blender units = studs. Prefer **GLB** for static meshes (`export_apply=True`). FBX only with Apply Scalings `FBX_SCALE_UNITS`, no leaf bones, no baked animation, textures embedded. Forward Z, Up Y.

**Hard limits**: 20,000 tris per MeshPart; one material and one UV set (0-1) per mesh; watertight, no n-gons; 4 bone influences per vertex; rigid accessory <= 4,000 tris.

**Textures**: 1024 practical max (4096 hard), most <= 512, minor <= 256; ~51.2 px/stud. Separate grayscale roughness, metalness, emissive maps; OpenGL normals. `MeshPart.Color` white when using vertex colours or MaterialVariants.

**Studio side**: Box collision for small or non-colliding props, Hull for most, Precise only where edges matter (set in Studio; scripts cannot change it). Decor: CanCollide, CanTouch, CanQuery off. Upload each unique mesh once and duplicate in Studio so draw calls batch. No manual LODs (cloud LODs; RenderFidelity is being removed).

**Readability**: silhouette reads at 32-64 px; big/medium/small shape hierarchy; consistent bevels (1 segment + weighted normals); 2-3 dominant colours with value contrast; model to the 5-stud player and the default camera.

**Pitfalls**: default FBX scale (100x), lost modifiers in glTF, grey vertex-colour meshes, over-beveling, multi-material objects, huge unique textures, Precise collision everywhere, DoubleSided on closed meshes.

See the fwjelaa reference for 3D modelling, voxel, untextured stylised, readability, materials, procedural Blender assets, avatars/UGC and the asset-import procedure.
