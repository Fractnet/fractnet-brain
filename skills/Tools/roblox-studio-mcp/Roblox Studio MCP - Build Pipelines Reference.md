---
title: Roblox Studio MCP - Build Pipelines Reference
source: fwjelaa vault 0.1.0 plugin, skills/make-map, make-anim, make-model (CLAUDE.md, qa.md) by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); measured in Studio 2026-10; condensed
---

# Roblox Studio MCP - Build Pipelines Reference

Measured Studio and Blender gotchas plus QA loops for agents that build maps, animations and models. Their kits are not included: these are the facts and checks that carry over.

## Map building: Studio gotchas (measured 2026-10)
- `Lighting.Technology` is not script-readable or writable (deprecated): use `LightingStyle` + `PrioritizeLightingQuality`. `Terrain.Decoration` (grass) is not scriptable: tell the user where to tick it.
- `MeshPart.MeshId` and `MeshPart.CollisionFidelity` are not settable from scripts (fidelity is silently ignored); load meshes as uploaded Models via `InsertService:LoadAsset`, rebuild collision with `CreateMeshPartAsync` + `ApplyMesh`.
- WedgePart is high at its +Z end; Part cylinders run along local X (stand up with `CFrame.Angles(0, 0, math.pi/2)`).
- Pathfinding works in Edit mode (reachability checks need no Play). Free-standing furniture mid-room can fail a whole route while each leg passes: put big pieces against walls.
- A build step that errors keeps what it built before the error (undo Cancel does not roll back over MCP): make steps clear their own layer and rerun.
- Screenshots time out and assets never load while Studio is minimised, in the background or the display sleeps; bring it to the front (Windows: `ShowWindow(h, 9)` + `SetForegroundWindow` on RobloxStudioBeta, tap Alt first). Textures stream in after a wake: capture again before judging.
- `screen_capture` with a camera argument shows lit rooms dark (frame grabbed before lights resolve): park the real camera (`workspace.CurrentCamera.CFrame`), then capture with no camera arguments. One capture at a time (parallel calls collide). Captures are ~2.8:1 wide: edges look bigger.
- `ContentProvider:PreloadAsync` on an asset that cannot load can hang `execute_luau` until the MCP drops: preload only inside `task.spawn` with a timeout. Its callback reports Failure for raw image ids that load fine: use `GetAssetFetchStatus` or a screenshot.
- Uploads must be owned by the place's owner (a group image renders blank in a user-owned place). Sky faces must be 512x512 (1024 faces never render as a skybox).
- `SceneAnalysisService` reports only in Play, from the Client datamodel.
- Terrain water is the draw-call hog: thousands of instanced parts ~11 draws, a 2000-stud terrain sea ~350 per view. Keep water to ~700 studs around play and finish the horizon with one flat part. Water under ~2.5 studs deep does not render: streams >= 10 wide and 2.8 deep.
- Raycasts miss terrain water written moments ago (`Terrain:ReadVoxels` sees it): build water before scattering and check voxels at hits.
- MaterialVariant textures are multiplied by `Part.Color` (default grey is ~1/3 darker): set white. Scanned meshes ignore `Part.Color`: tint via `SurfaceAppearance.Color`. MaterialService overrides are global: clear with `SetBaseMaterialOverride(material, "")` when switching maps.
- Terrain grass grows through floors (use Mud or Ground under buildings) and costs 180-310k tris per view.
- A light inside a lamp model is shadowed by the lamp: lamp props `CastShadow = false`. Turn shadows back on for small parts whose shadow shapes the look.
- Judge terrain maps in Play: Edit can keep stale water meshes after rewrites. Some scans render as white blobs: identical re-uploads reuse the failed asset, so re-encode the textures or swap the asset.
- A low sun behind hills shades a whole valley: lift the shade instead of raising the sun. Keep the first ~60 studs in front of spawn clear of beams so the landmark sightline holds. One map per place (maps built around the origin overlap); stash, never delete.

## Map QA loop (done when all four pass)
1. **Shots**: spawn view (eye ~5 studs above spawn), hero three-quarter (thumbnail), one eye-level shot per zone from its entrance, top-down, the landmark from below.
2. **Rubric** (fix the biggest failure first): focal point visible from spawn · readable at phone size (paths contrast in hue and value; signs >= 1.5 studs close, >= 3 from 40+ studs) · clusters of 3-5 props with quiet gaps (even scatter is the top "AI-made" tell) · at least two sizes and two tints per repeated prop · nothing floats or sinks · one hue family per zone, brightest accent only on interactables, Neon only on pads/gates/crystals/lava · scale reads against a 5-stud character · critical path and exits are the brightest, most contrasted things in frame.
3. **Validator + walk**: no unanchored parts, nothing below the floor, no default-grey parts, every point of interest reachable from spawn; no required jump over 6 studs (phones); >= 10 studs headroom indoors; walk to the landmark and a far point in Play; try every edge for out-of-bounds.
4. **Budget** per view (shadows excluded): PC 800k tris / 600 draws, phones 500k / 500, measured in Play on the Client.

## Animation: timing cheat sheet (frames at 60 fps; snappy / weighty)
| Move | Numbers |
|---|---|
| Idle loop | 90-150 / 180-300 f; torso bob 0.06-0.12 / 0.03-0.06 studs; arms lag 4-8 / 10-20 f |
| Walk cycle | 40-48 / 56-64 f (2 steps); legs +-25-35 / +-20-28 deg; arms +-20-35 opposite |
| Run / sprint | 26-30 / 32-40 f, sprint 20-24 / 26-32; lean -12..-20 deg (sprint to -35); legs +-50-70; bob 0.2-0.35 |
| Jump | takeoff 3-5 / 6-10 f, apex ~f15, fall loop 30-60, land 2-3 / 3-5, recover 8-12 / 14-24 |
| Dash | total 18-28 / 26-36: lean 1-3, travel 8-14, brake 4-6, recover 6-10 |
| M1 hits 1-3 | wind-up 3-5 / 10-16, strike 2 / 3-4, hold 3 / 4, recover 10-16 / 18-28 -> clip 20-30 / 38-55 |
| M1 finisher | wind-up 8-12 (+2-3 hold) / 18-28 (+4-8), strike 2-3 / 4-6, recover 20-30 / 30-45 -> 45-60 / 65-95 |
| Contact to contact | 18-24 f between M1s (>= 16 or hits blur), 26-30 into the finisher |
| Hit-stop | light 4-6 / 3-5, finisher 8-14 / 6-10, ultimate 15-30 / 12-20 f; freeze both fighters |
| Hit reaction | no anticipation: pain pose in 1-3 / 2-4 f, settle 8-14 / 14-24 |
| Sword light / heavy | wind-up 6-10 / 14-22, swing 3-5 / 4-6 (120-180 deg arc), follow-through 6-10 / 10-14, total 30-40 / 50-70 |
| Block / parry | block in 3-5 / 6-10 f, hold loop 60-120; parry snap 2-3 f, whole parry <= 12-18 |
| Ultimate | activation 15-30, charge 30-90, release 3-6, impact hold 15-30, rush hits 6-10 f apart, recover 20-45 (2-5 s) |
| Overshoot / settle | 8-15% of the move over 2-3 f, settle 4-8 f |
| Overlap behind driver | torso +1, arm +2, hand/weapon +3, head +2-4 f (double for weighty) |

## Animation craft rules
- Accelerate into contact, stop hard, ease only on the way out (biggest step on the last frame before contact; linear 2 f overshoot; cubic-out settle). Anticipation:recovery ~1:3-4 snappy, ~1:2 weighty.
- No freeze longer than 6 f (snappy) / 10 f (weighty): use moving holds. Key poses differ by 30+ deg on the main limb; limbs 20-30 deg off the body.
- Players see their own character from behind: twist the torso 25-30+ deg at contact; also check the front three-quarter (what opponents see).
- R6 has no knees or elbows: split legs drop the torso; counter-turn legs against torso lean/twist or feet skate. R15 overshoots can bend joints backwards: key them explicitly or use IK.
- Animations never move the HumanoidRootPart: travel (dash, lunge, knockback) is physics in the game script, timed by markers.
- Every clip starts and ends on the same stance; loops divide evenly; key spins at least every 90-120 deg (interpolation takes the short way round). Upper-body attacks can leave legs unkeyed so the walk shows through.
- Quality bar: reads in one frame from behind and front three-quarter · timing fits the preset · body commits weight · clean contact (feet planted, no clipping or pops) · arcs (>= 3 keys across a swing) · chains without seams.

## Animation: Studio gotchas (measured 2026-10)
- A pose's easing shapes the move from it to the next pose. Constant + In jumps to the next pose; Constant + Out holds. Legacy `Cubic` has In and Out swapped: use `CubicV2`. Pose Elastic is not TweenService's.
- Weight-0 placeholder poses are ignored; each joint interpolates on its own track. Roblox does not slerp exactly between keys (3.5 deg off on a 58 deg step): bake steps over 30 deg.
- Script-made KeyframeSequences default to Loop = true and Priority = Action: always set both.
- Preview without publishing: `AnimationClipProvider:RegisterAnimationClip(kfs)` + `Animator:StepAnimations(0)` in Edit with the rig in Workspace (fails in Server Authority mode). In Edit, `track:Stop()` applies on the next step, and a one-shot scrubbed to its last frame can stick: use a fresh dummy.
- R15 characters use AnimationConstraints instead of Motor6Ds by default since May 2026 (same KeyframeSequence gives the same transforms within 0.04 deg). Roblox's FBX import was reported broken for R6 since April 2026.
- Weapons need a Motor6D (not the Tool's RightGrip weld) named and offset as in the animation. The default R6 Animate script plays only `walk` (put a run in the walk slot or play your own tracks).
- Markers can fire late on the server's first play: detect hits on the client playing the track. Big `RBX_ANIMSAVES` folders make Studio stutter.

## Model building (Blender, picture -> model) gotchas
- Read `matrix_world` only after `view_layer.update()`. Never scale a torus into an oval (the tube flattens).
- Thin colour lines narrower than ~2x the mesh spacing vanish (stored per vertex): subdivide first. Many tiny parts each keep a minimum triangle count: join repeated small pieces.
- Fur and skin roughness 0.7-0.85; keep gloss for eyes, noses, shoes. Metal bakes black: bake metals as base colour and get shine from coat and low roughness. Material node setups over ~15 layers fail to compile: keep under ~8.
- Moderation: cartoon props only, no real weapons, hand signs or offensive content.
