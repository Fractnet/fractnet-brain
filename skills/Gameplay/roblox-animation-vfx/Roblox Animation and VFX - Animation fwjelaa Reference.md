---
title: Roblox Animation and VFX - Animation fwjelaa Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Animation and VFX - Animation fwjelaa Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## 3D Importer Settings Reference
- Meshes should meet the modeling specifications first (20,000 triangles per mesh, watertight, frozen transforms; see Rigging in Blender).
- Dimensions and polycount shown under File Geometry are read-only information.
- The importer page above does not list animation options.
- When a mesh object has the same name as a bone in the connected armature, the importer turns that bone into a Motor6D joining…

## Ability Kits Architecture
- Move names checked against the reserved list.
- Clips installed, each with markers that survived the bake (`Hit` or beat names, `Open` and a climax marker on ultimates).
- Upper copies for non-cinematic moves, tagged.
- Server hit table with `t = marker - 0.06`; guard wired (three lines: create, origin clamp, cast check).
- Registry entry (moves, labels, cooldowns) and Info descriptions; icons.
- Beat table entries for non-standard marker names; travel list.

## Accessories and Armor That Follow Animation
- Avoid: Re-rigging the character to add gear (new joints, moved attachments) -> Weld gear; never touch joints
- Avoid: A rigid plate spanning a joint -> Split at the joint; overlap shapes
- Avoid: Gear with mass or collision -> Massless, no collide, query or touch

## Animating Creatures and Monsters
- Avoid: Making big creatures slow by playing clips slowly -> author slow; never play below 1x
- Avoid: Lift on the top-level root -> key the first child bone
- Avoid: Imported clips not axis-fixed -> apply the 180-degree data fix
- Weight reads through anticipation, impact settle and follow-through, not slow playback
- Cycle speed matches scale (about 1 / sqrt(scale) for scaled copies)
- Every attack has a unique telegraph of 0.45 s or more (0.5 s for bosses), with `Tele` and `Hit` markers

## Animation Asset Permissions and Groups
- Avoid: Staging universe with no grants. Symptom: everything frozen in staging while production works.
- Avoid: Uploading clips the morning of a release.
- Avoid: Personal uploads by contractors. Symptom: clips stop being fixable when the contract ends.
- Every clip id in the manifest is owned by the experience owner or explicitly granted.
- No temporary (registered) ids anywhere in scripts or data.
- No ids copied from free models without a grant.

## Animation Capture and Mocap
- Avoid: Shipping capture output unedited: floaty, slow anticipation, mushy contacts.
- Avoid: Smoothing through the hit frame.
- Avoid: Leaving tiny translations on every limb after retargeting.
- Source shot meets the capture requirements (one person, one shot, under 15 s, stable camera)
- Skeleton errors and flips fixed
- Jitter filtered, contacts protected

## Animation Data Hygiene - Euler Wrap Joint Holes and Easing
- One-frame forearm spin mid-swing: Euler lerp across the 180-degree boundary -> Wrapped delta, or convert to CFrame and `Lerp`
- Torso hitch on certain keys: Joint missing from a key, player falls back to rest -> Fill holes at load
- Big swing "teleports": Cubic ease-in on a short, large arc -> Gentler curve or a mid key
- Rotations blended as CFrames, or Euler channels use a wrapped delta.
- Every key complete after a load-time hole fill.
- Large short arcs avoid cubic ease-in or have a mid key.

## Animation Data from Blender to Roblox
- Avoid: Reading `matrix_basis` when constraints drive the rig -> Use evaluated `pose_bone.matrix` as in the exporter
- Avoid: Root travel keyed on the top pose -> Key the first child
- Avoid: Axis map applied twice, or not at all -> Calibration clip; one conversion in one place

## Animation Editor Advanced
- Avoid: Converting to curves when a downstream tool needs KeyframeSequences.
- Avoid: Converting with Euler rotation type on a shoulder-heavy clip and getting gimbal wobble that cannot be undone.
- Avoid: Running Optimize Keyframes and not re-checking contacts and big turns.

## Animation Editor Workflow
- Avoid: Keys inserted off by a frame -> insert at the scrubber position you want, check with frame stepping
- Avoid: Legacy Cubic easing in an old clip -> convert to CubicV2 with the direction flipped
- Avoid: Only some tracks keyed on a key pose -> key all tracks on key poses during blocking
- Rig: correct assembly root, only the root anchored, game proportions, weapon on a Motor6D
- Planned beats with times; gameplay hit time known
- Blocked in Constant; poses read in silhouette from the game camera

## Animation LOD
- Avoid: Skipping the whole update for far rigs, including time and events.
- Avoid: Updating every Nth frame but advancing by one frame's dt (slow motion at range).
- Avoid: All rigs re-tiering on the same frame (periodic spike).
- Time and gameplay events advance for every rig every frame.
- Skipped frames accumulate dt.
- Tiers re-evaluated on a staggered schedule, with hysteresis.

## Animation Objects
- Avoid: `Humanoid:LoadAnimation` in new code -> `humanoid:FindFirstChildOfClass("Animator"):LoadAnimation(anim)`
- Avoid: Creating an Animator on the client for a character -> Use the server-created Animator
- Avoid: Loading the same Animation every time you play it -> Cache one track per Animator per clip

## Animation Quality Standard
- Arms behind the body: sprint, surf and "load" poses.
- Sprint into thrust or cross-cut lead-ins drive the forearm into the torso; use a flat wind-up.
- Backhand winds and two-handed low guards put the forearm across the chest.
- R15, scaled 1.6x, about 9 studs tall.

## Animation Review Checklist
- Watch it in context first. On the real character, with the real weapon, at the real speed and priority, over the real idle and…
- Hit frames land when design says. `Hit` markers sit on the contact frame; data tables (server hit times) match the markers.
- Something moves on the input frame for player actions.
- Secondary motion on dangling parts and the free hand.

## AnimationConstraint and Physically Simulated Characters
- Avoid: Testing only in a baseplate with an old dummy.
- Avoid: Leaving `IsKinematic = false` after a get-up.
- Avoid: Ramping `MaxTorque` on the server for a player's character.
- Every joint lookup accepts AnimationConstraint and Motor6D.
- No per-frame C0 writes on characters; procedural layers write `Transform` in `PreSimulation` and skip throttled frames.
- No server-side pose writes; inputs replicate, clients compute.

## AnimationTrack Reference
- Avoid: `Play()` every frame -> Check `IsPlaying`
- Avoid: Setting `TimePosition` before `Play` -> Play first
- Avoid: Using `Length` right after loading -> Wait, preload, or use data

## Animator Deep Dive
- Joints are matched by name. A Pose (or curve folder) binds to the joint whose `Part1` has that name (for Bones, the bone's name).
- The top-level pose is never applied. The first Pose under each Keyframe (`HumanoidRootPart`, or a bone rig's `Root`) does nothing.
- Translation offsets scale with `Model:GetScale()`.
- `track.Length` stays 0: the asset never loaded.

## Arm Baker Internals
- One shared set of key times per arm (all three joints of a side keyed together: each key costs 3 Poses, and separate times would multiply keyframes).
- Tolerance: shoulder 1.0, elbow 1.2, wrist 1.5 deg, times a tolerance scale.
- Spans are at most 0.4 s long and must turn less than 120 deg (the Animator's interpolation becomes ambiguous for big turns).
- Sometimes the best fix is to steer the solve: edit arm CFrames over time windows in a copy of the clip dump, then bake with `--src <folder>`.

## Arm QA Metrics Reference
- A verifier samples the baker's own after-dump through the offline Animator model at the truth rate and compares it, joint by joint, with the real Animator's playback of the test clip (the last truth frame is dropped: it is past the end, where the track has stopped).
- "Does this swing look right?" does not scale to several hundred clips.
- Note the deliberate gap: the baker clamps wrists to 70 / 30 / 85 deg while QA flags at 75 / 40 / 95.
- Every issue has a severity clamped to 0..1, a worst time, and a human-readable detail.

## Arm Twist and Grip Roll - Lessons from Baked Sword Clips
- Avoid: Measuring roll with swing-twist angles.
- Avoid: Solving each key independently and trusting interpolation.
- Avoid: Windups that roll against the strike.
- Roll measured as angular velocity about the bone axis
- Per-frame pronation and swivel plan after baking; one direction per segment
- Windup posed so the strike rolls one way

## Authoring Clips in Code
- Avoid: Easing written on the wrong key -> convert "into" to "leaving" on write
- Avoid: Legacy Cubic -> CubicV2
- Avoid: Root keyed on HumanoidRootPart -> key LowerTorso; HRP weight 0

## Baked Clip Stubs and Archiving
- All consumers of the clips read through the Lua player (or only read markers / names / length).
- No `RegisterKeyframeSequence` on these clips anywhere.
- Archive server running; `Ping` ok.
- `Run({ dry = true })` first: skipped list reviewed (duplicates, errors over 0.25).
- `Run`, then `Verify`: zero bad.
- Instance counts before and after recorded.

## Blade Grip and Wrist Limits
- Avoid: Solving the hand as the minimal rotation from rest to target: wrist flips, blades through the head.
- Avoid: Using a fixed "+-50 degree cone from perpendicular" (the old fwjelaa rule).
- Avoid: Asking for a blade in line with the forearm (thrust or contact keys).
- Sword modelled with the blade on Handle +Y and the true edge on Handle -Z; `Tool.Grip = CFrame.Angles(math.rad(30), 0, 0)`
- Keys authored with `skey` (hand target + blade), never a raw hand rotation
- `qa.wrist.blade_err_max_deg` under 5; breakdown keys reviewed

## Blender Armature and Bone Roll Conventions
- Avoid: Roll recalculated with different options on different limbs -> One scripted rule for the whole rig
- Avoid: Editing the rest pose after clips exist (Every clip shifts by the rest change) -> Re-bake clips from world-space targets, or never touch rest after animating
- Avoid: Assuming glTF +Z front means Roblox +Z front -> Know the measured importer turn; test with the calibration clip

## Bones and Skinned Meshes
- Avoid: Root motion on the `Root` bone -> Key the root's child
- Avoid: Using `Bone.WorldCFrame` for animated position -> `TransformedWorldCFrame`
- Avoid: Relying on MeshPart collision for animated limbs -> Hitbox parts on bones, or data-driven hits

## Boss Animation and Phases
- Intro once per player, skippable after 2 s, untouchable, restores on every exit.
- Phase shift clips untouchable, their hits still land; hazards start after the clip.
- `(Hit - Tele) / speed >= 0.5` for every attack in every phase.
- Following markers lock 0.45 s before the blow; fast shot markers last until arrival.
- Only the last combo link gold.
- Root motion on a child joint; orbit pieces in code.

## Case Study - Abilities That Only Worked in Studio
- Avoid: No live private server in the release process.
- Avoid: Telemetry only for errors. Symptom: silent failures never show up on dashboards.
- Avoid: Testing with the developer's own account only.
- No `RegisterKeyframeSequence` in any shipped script (lint).
- Every clip either has a published id or plays through a Lua player.
- Studio and live share one playback path.

## Case Study - Cutting a Million Instances
- Avoid: Deleting before measuring by folder. Symptom: weeks of work on small folders while one huge folder remains.
- Avoid: Cleaning without a reader audit. Symptom: features silently break because a script walked the deleted Poses.
- Avoid: Assuming streaming solves ReplicatedStorage bloat.

## Case Study - Fixing Hundreds of Attack Clips
- Per-key IK with no memory. A spec-driven baker solved each key independently with a numeric IK.
- Targets inside the body. Specs placed the sword hand where the blade had to be at the hit, regardless of where the torso was…
- The wrist aiming the blade. Where the arm could not reach the required blade direction, the solver bent the wrist.
- The request was short: "arms in weird positions, especially in the Moves preview." The Moves preview plays each ability on a dummy in a slow, well-lit turntable view, so it showed everything the fast in-game camera hid:

## Cinematic Ultimates
- Explosion next to the enemies: Damage, VFX and enemy position use different centres -> One anchor, shared compute
- Enemies die during the drag: Damage before pull -> Pull-only first hit
- Impact a few frames off the cut: Enemy snap on server time -> Local climax for the caster

## Clip Archive Server
- Avoid: Deleting originals after a `saved` reply without reading back.
- Avoid: Running the server from a terminal that gets closed.
- Avoid: Archive folder outside the backup set. Symptom: a disk failure loses every original.

## Clip Buffer Format
- Avoid: Bumping the format without bumping the version byte.
- Avoid: Decoding on every play. Symptom: hitches on first play of each move, repeated.
- Avoid: Base64 decoding with a hand-written Luau function.

## Combat Animation Craft
- Avoid: Strike eases into contact -> arrive at speed, decelerate after contact
- Avoid: Hit-stop baked into the clip -> runtime hit-stop only on confirmed hits
- Avoid: No input buffer -> buffer during startup/active; execute at the cancel window
- Something moves on the input frame
- Anticipation 2 to 6 frames (light) / 6 to 15 (heavy); direction obvious
- Strike 1 to 3 frames with dense in-betweens and a trail window

## Combat Combo Systems
- Clicks get "eaten": Early presses dropped -> One-press buffer of 0.1 to 0.2 s
- Two swings blur together: Fading the new swing over a still-playing old one -> Stop the old (0.06), start the new from the link pose (0.04)
- Snap when the player stops clicking: End pose not the class rest -> Re-key the last frame to the rest
- Hit times stored per step (from markers), divided by playback speed.
- Min gap per class; later-hit rule applied.
- One-press buffer; combo window resets the step.

## Creature Rig Conventions
- Avoid: A member's roll differs from the family -> Rebuild roll by the family script
- Avoid: Deleting unused family bones -> Keep them unweighted; Keep Zero Influence Bones on import
- Avoid: Root translation not retargeted -> Scale translation by the height ratio
- Build the family armature at its reference height with the names above; save one rig file with a proxy mesh.
- Author the shared clips on the proxy (12-13 clips, markers included); export a test GLB, import it into a scratch place, and check Animator playback and that the runtime classifies every bone (log the roles).
- For each enemy: duplicate the armature, edit rest bone lengths only, model at true stud height, bind, paint the atlas, retarget the shared clips (root translation x height ratio).

## CurveAnimation and Curve Channels
- Avoid: Calling `X()` on a read-only inspection pass (Creates empty FloatCurves inside clips you meant only to read)
- Avoid: Setting `RightTangent` on a Linear key (Runtime error)
- Avoid: Assuming tangents are per frame (Overshoot 30x or 60x too large or small; test the unit)

## Custom Characters and StarterCharacter
- Avoid: Non-R15 StarterCharacter with the default Animate -> Own `Animate` in StarterCharacterScripts
- Avoid: Wrong HipHeight -> Compute from the rest model
- Avoid: Anchored or unjoined parts -> Joint everything to the root; nothing anchored

## Custom Locomotion Controller Design
- Legs reset to frame 0 after every ability: Controller stopped locomotion for an overrider instead of keeping…
- Gait flickers on slopes: Raw speed, no smoothing or hysteresis
- Brief T-pose on seat: `decide` returns Idle for `Seated` instead of handing back
- `decide` is pure and unit tested with a speed/state table.
- Gait data lives with the clips; load-time validation of bands vs clamps.
- Speed smoothed, hysteresis on downshift.

## Custom Rigs - Weapons and Props
- Avoid: Clips on a weapon with no Motor6Ds -> Build hinges; check every keyed Part1 has a joint
- Avoid: `RegisterKeyframeSequence` ids in shipped code -> Publish ids or play in Lua
- Avoid: Weapon parts with mass or collision -> `Massless`, no collisions, no queries
- Every moving piece has a Motor6D named after it; static pieces welded.
- Joint frames from a manifest (world- or body-aligned), not from mesh orientation.
- Weapon parts massless, non-colliding, unanchored (template root anchored only in storage).

## Debugging Animation Problems
- Observation sentence written with rig, mode, viewer, clip, symptom, time.
- Track id printed; `Length > 0` confirmed.
- `GetPlayingAnimationTracks` report captured at the moment of the bug.
- Clip soloed (other tracks and Animate off).
- Clip tried on a known-good rig.
- Owner, other client and server compared.

## Elbow Poles Swivel and Joint Limits
- Elbow flips sides between frames: per-frame best candidate -> continuity cost, search near last frame, Viterbi offline
- Wrist flips 170 degrees in one frame: twist wrapped at +-180 then clamped -> unwrap twist against last frame before clamping
- Thrust looks like a broken wrist: wrist asked to aim the blade -> aim with the arm; wrist limits force it

## Emotes and Social Animation
- Wheel opens but emotes do nothing: `Animate` removed or replaced -> Keep Animate, or play emotes yourself and disable the menu
- Only arms move during an emote: Locomotion at higher priority than the emote asset -> Play emotes at Action yourself
- Emote survives into combat: No cancel hooks -> Central `stop()` from every gameplay action

## Enemy Animation State Protocol
- Same attack twice in a row plays once: Listening to `Anim` only -> Always rewrite and listen to `AnimT`
- Wrong speed on first frames: Client read `Anim` before `AnimSpeed` -> Write `AnimT` last, react to it
- Late joiners see attacks restart: No offset -> `TimePosition = offset * speed`

## Enemy Import Axis Fix
- body faces backwards but hits land in front
- body faces backwards and hits land behind
- root never rises, leaps happen in place
- forward travel mirrored on one rig
- one limb occasionally swings the long way

## Enemy and NPC Animation
- Enemy attacks from behind: Imported clips play turned 180 degrees -> Axis fix every imported clip
- Root motion missing: Root keyed at the top-level pose -> Key a child joint
- Floating or sinking: Clips not ground-fitted; wrong HipHeight -> Fit per clip; set HipHeight; runtime slope clamp

## Engine Gotchas
- Avoid: Treating "works in Studio" as "works". It means "works with Studio-only ids and Studio-only timing".
- Avoid: Calling `LoadAnimation` per use.
- Avoid: Using `Stopped` for cleanup of things that are still visible.

## Equip Draw and Flourish Systems
- Flourish cancelled immediately on equip: A carry or other non-action layer at Action2+ -> Keep non-actions below Action2
- Wrist snaps at the end: Flourish end pose differs from the hold -> One shared end pose (blade over shoulder)
- Toss looks too heavy: `workspace.Gravity` used -> Gravity scaled to character height

## Exporting FBX vs GLB
- Avoid: Default FBX export, or two scale fixes stacked (Model about 100x too big in Studio) -> Apply Scalings: FBX Unit Scale, other scales 1.0; or GLB, which needs no scale setting
- Avoid: GLB with Apply Modifiers off (default) (Mirror, Bevel, Solidify missing) -> Turn it on (Armature is skipped; shape keys then do not export) or apply by hand
- Avoid: Leaf bones left on (FBX) -> Add Leaf Bones off
- Transforms applied (scale 1, rotation 0) on armature and meshes; root at the origin.
- Faces -Y, final stud height, feet on Z = 0.
- Weights limited to 4 and normalised; no zero-weight vertices.

## Facial Animation and Dynamic Heads
- Avoid: Frame 0 not neutral, or Animation Offset not 0 on import -> Neutral at frame 0; offset 0
- Avoid: Same FACS name on two frames -> One frame per pose
- Avoid: Corrective with 4 names -> At most 3 names

## Flight Flocks and Path Animation
- Creature turns flat like a cursor: no bank -> `atan(v * yawRate / g)`, lagged and clamped
- Bank snaps at every control point: C1 curve (Catmull-Rom, arcs) -> uniform cubic B-spline
- Speeds up and slows down for no reason: moving `u` at a constant rate -> arc-length table

## Foot Placement and Ground IK
- Feet glued to the ground during a jump: no contact weight, or IK not disabled in air -> weight by animated foot height; disable on air states
- Whole body floats on slopes: hips never lowered -> drop the pelvis by the lowest foot's deficit
- Body bobs up and down climbing stairs: pelvis offset unsmoothed -> asymmetric rates or a spring

## Frame Order and RunService Timing
- Avoid: Procedural `Transform` write in `PreRender` / `RenderStepped` -> PreSimulation
- Avoid: Writing in `Heartbeat` -> PreSimulation
- Avoid: Composing onto unkeyed joints -> Assign from your own base

## Free Mocap and Mixamo Licensing for Roblox
- Avoid: Downloading a "free CMU FBX pack" with a non-commercial licence and shipping it in a paid game.
- Avoid: Publishing Mixamo or CMU animations as free models or Creator Store packages.
- Avoid: Selling raw mocap as emote items without checking the licence.
- Licence read at the source (Adobe, CMU, vendor), snapshot saved.
- Converted packs checked for their own licence; prefer converting originals yourself.
- Use is inside your game, not redistribution of the data.

## Ground Fitting Pipeline
- Avoid: Lifting the whole body to fix one limb. The body floats by exactly the limb's depth.
- Avoid: Deciding fold direction per frame. A leg folds one way, then the other: a pop.
- Avoid: Fixing poses without smoothing the corrections.

## Held Weapons on Motor6D - Locking the Grip During Attacks
- Blade twists inside the hand during swings: Correction spring active on the grip joint during attacks -> Lock the grip during attack clips
- Blade keeps a slight tilt after an attack: Last correction value left in `Transform` -> Write identity explicitly while locked; reset the spring
- Snap of a few degrees when attacking from idle: Different hold tilt per state -> One constant hold tilt in `C0`
- Exactly one controller writes the grip joint.
- Clearance and sway corrections disabled from attack accept to recovery end.
- Locked frames write identity, or deliberately defer to clips that key the grip.

## Hit Reactions Stagger and Hit-Stop
- Sword arrives after its sparks in flurries: Plain freeze hit-stop with clock-timed VFX -> Catch-up hit-stop
- Enemy twitches while held or stunned: Flinch not skipped in higher states -> Ladder skip rules
- Stagger feels like lag: Attack clips slowed -> Only slow the stagger clip

## How the Animator Really Behaves
- Per joint, only Poses with `Weight > 0` are keys.
- The top-level Pose of each Keyframe (HumanoidRootPart on characters, the `Root` bone on bone rigs) is never applied.
- Keys bind by name to joints (Part1 name, or Bone name).
- CurveAnimation playback against `RotationCurve` / `FloatCurve` sampling.

## Human Swing Biomechanics
- Avoid: Solving each key's wrist and elbow independently.
- Avoid: Measuring "twist" with swing-twist decomposition.
- Avoid: Putting all the rotation into the arm with the hips square.
- Hips lead the chest by ~1 frame and the arm by ~2 frames
- 35-60 deg hip-shoulder separation at the top of the windup
- `Clip.cut()` declared for every swing

## Humanoid States and Animation
- Avoid: Treating `Jumping(false)` as landing -> `StateChanged` to Landed
- Avoid: Choosing walk vs idle by state -> Speed thresholds with hysteresis
- Avoid: `SetStateEnabled` on the server for a player -> Run it on the client

## IKControl Reference
- Nothing happens: one of Type / EndEffector / Target / ChainRoot unset, or not under a Humanoid/AnimationController with an Animator -> check `GetChainCount() > 0`
- Whole character slides or tilts: `ChainRoot` set to the HumanoidRootPart or LowerTorso -> start the chain at the limb
- Limb pops on start and stop: toggling `Enabled` -> fade `Weight`

## Idle Breathing and Secondary Motion
- Avoid: Statue idle -> breathing and weight shift; no dead holds over 0.3 s
- Avoid: Panting idle -> 1 to 3 degrees, 3 to 5 s cycle
- Avoid: Idle pose far from attack start poses (snaps on every attack) -> keep the idle near the class rest; re-check clip entries if the idle changes

## Importing Models and Rigs
- Import preset chosen for the asset kind; Upload off while testing.
- Import found by content, not by name or selection.
- Validation table passes (names, hierarchy, scale, facing, pivot, colours, clips).
- Prepare run; Status shows nothing missing; run it twice to prove idempotency.
- Imported clips renamed, moved, axis-fixed, markers added.
- Pristine import kept somewhere outside the live hierarchy until verified, then removed.

## Inverse Kinematics
- Elbow snaps from down to up between frames: pole direction nearly parallel to the shoulder-target line -> fall back to a secondary pole, or blend poles by angle
- Arm fully straight then "pops": target beyond reach; `acos` of a value > 1 -> clamp the distance to `[abs(a-b)+e, a+b-e]`
- Hand is exactly on target but the arm looks broken: elbow solved as a ball joint -> solve the elbow as a hinge about its own axis

## KeyframeSequence Keyframe and Pose Reference
- Top-level pose is `HumanoidRootPart` (or the rig's root) at Weight 0; motion starts on its child.
- Every Pose name matches a Part1 (or Bone) name on the target rig.
- Placeholders are Weight 0; real keys are Weight 1.
- Easing written on the key that starts each segment; no legacy `Cubic`.
- No key-to-key turn near 180 degrees; ideally under 120.
- Markers carry gameplay events; Keyframe names left as "Keyframe" unless a legacy listener needs them.

## Keyframes, Easing and Interpolation
- Avoid: Easing set on the arriving key -> Put it on the leaving key
- Avoid: Legacy `Cubic` -> `CubicV2`
- Avoid: Key-to-key turns near 180 deg -> Mid keys; stay under 120

## Layered Clothing Cages and Animation
- Avoid: Unskinned garment with `AutoSkin` Disabled -> Skin it, or EnabledPreserve
- Avoid: Deleted or re-UV'd cage vertices -> Start from the cage templates; edit positions only
- Avoid: Only an inner cage -> Both cages, outer adjusted

## Locomotion Clip Lessons - Jump, Sprint, Idle
- Score flat after several tweak rounds: Global flaw treated as local -> Re-author the key poses
- Jump looks stiff: Arms swing with the legs -> Arms lead: back f2, down f3, forward f4, forward-up at take-off
- Jump arms read as T-pose or cheer: Wide or overhead air arms -> Forward, then forward-down, hands outside the knees
- Flaw classified as local (port a fix) or global (re-author) before fixing
- Jump arms lead the push-off by a frame; no wide, overhead or bent-elbow air arms
- Pelvis held up until contact; landing recovery about 13 frames

## Locomotion Readability - Lessons from Blind Panels
- Avoid: Authoring a walk for WalkSpeed 16.
- Avoid: Sine-wave bobs and even spacing.
- Avoid: Leaning the pelvis instead of the chest.
- Walk at native speed with an AdjustSpeed plan; 16 studs/s = run
- Contact / down / passing / up with uneven spacing and flat holds
- Hip shift + drop; chest roll toward the swing side; head lateral < pelvis lateral

## Locomotion Systems
- Feet skate at top speed: Rate clamp below `speed / GroundSpeed` -> Author a gait for that speed, or widen the band check above
- Legs scissor on walk to run: Gaits start at time 0, or authored with different lead foot -> Phase-preserving swap, one foot-order convention
- Stumble on every bunny-hop: Land plays while moving -> Land only standing
- Each gait's authored GroundSpeed stored as data, read by the controller.
- The most common movement speed has a clip authored at that speed.
- For every gait, `[threshold_low, threshold_high]` is inside `[clamp_min, clamp_max] * GroundSpeed`.

## Locomotion and Melee Reference Numbers
- Avoid: Authoring the default-speed locomotion as a walk: it slides at 16 studs/s.
- Avoid: Copying real running knee angles onto R15 boxes: the shin enters the pelvis.
- Avoid: Light attacks shorter than 8 f of startup in PvP: nobody can react to them.
- Ground speed in the clip JSON matches the `WalkSpeed` it's played at (foot slide 0)
- Run lift 0.3-0.45 studs; pelvis pitch 8° or less; lean in the chest
- Light attack: hit on f6-8, ComboWindow ~f15 of 24

## Look-At Aim and Head Tracking
- Head rolls when looking up and sideways: `CFrame.Angles(pitch, yaw, 0)` (X then Y) -> `CFrame.fromEulerAnglesYXZ(pitch, yaw, 0)`
- Head whips shoulder to shoulder: target crossing directly behind -> lose interest behind; hysteresis; unwrap
- Head jitters while the character runs: measuring in last frame's part CFrames -> FK this frame, or measure in the root's frame

## Lua Keyframe Player
- It is not free. You take on correctness (every Animator behaviour you rely on must be re-implemented and tested), CPU cost scales with rig count, and features built on the real Animator pipeline (published asset playback, `IKControl`) still need the Animator.
- Enemies and other non-player rigs first (the initial goal: no published ids for 1,500 enemy clips).
- AnimationTrack-compatible tracks. Tracks expose `Play(fade, weight, speed)`, `Stop(fade)`, `AdjustSpeed`…
- Measured in Edit against `Animator:StepAnimations` (details and numbers in How the Animator Really Behaves and Lua Keyframe Player Internals):

## Lua Keyframe Player Internals
- Rotations are stored as rotation vectors (`axis * angle`, from `CFrame:ToAxisAngle()`), not quaternions or CFrames, because…
- `CubicV2`: code `4 + direction` (In 0, Out 1, InOut 2): TweenService directions.
- `SampleCFrame(clip, joint, t, scale)` wraps this and returns a CFrame; it is how tools and procedural systems read clips without tracks.
- Track state: `TimePosition`, `Speed`, `Length`, `Looped`, `Priority` (and a numeric rank), `IsPlaying`, `WeightCurrent`, `WeightTarget`, a fade rate, flags `fresh` and `stoppedEarly`.

## Markers and Events
- Avoid: Parry window built from client markers. Symptom: parry feels inconsistent across devices and is exploitable.
- Avoid: Footstep markers on every far character.
- Avoid: Renamed marker in one clip. Symptom: one weapon's hits have no sparks.
- Every gameplay marker also exists in a generated data table; the server reads the table.
- Listeners connect once per track and disconnect on `Ended`.
- Upper-body copies are marked so cosmetic listeners skip them.

## Moon Animator and Third-Party Tools
- Avoid: A tool writes legacy `Cubic` with TweenService meanings -> rewrite to CubicV2 (keep the intended direction)
- Avoid: Frame rate assumptions (24 vs 30 vs 60) -> Roblox stores seconds; check key times after import
- Avoid: Curves the enum cannot represent -> thin with a tolerance

## Motor6D Math and CFrame Composition
- Avoid: Server `C0` writes for aiming. Symptom: high network traffic and laggy aim seen by others.
- Avoid: Assuming R15 axes on R6 or imported rigs.
- Avoid: World-space joint math in huge maps. Symptom: limb jitter far from the origin.

## Mounts and Rideable Creatures
- Avoid: Mount parts with mass welded to rider -> `Massless`, no collision on mount parts
- Avoid: Mount Animator created on client -> Create or clone it on the server
- Avoid: Design B mount tracks played on rider client -> Server plays, or replicated gait attribute
- Architecture picked for a stated reason (A, B or C).
- Mount parts massless and non-colliding in Design A; ownership handoff in Design B.
- Animators created server-side; replication path matches the design.

## Multi-Bone IK - FABRIK and CCD
- Tail corkscrews when it passes vertical: `CFrame.lookAt` with a world up vector per segment -> minimal rotation from the rest direction, root first
- Chain slowly stretches: lengths taken from the current pose, or drift from float error -> lengths from the rig, re-measured on scale change
- Chain jitters on a still target: not enough iterations, tight cone limits fighting the passes -> more iterations, looser limits, early-out

## Performance and Memory
- No `RBX_ANIMSAVES`, `AnimSaves` or backup clip folders shipped.
- Kit folders under budget (2,500 used); per-move instance counts known.
- Keys thinned; placeholders pruned; marker keyframes kept.
- Clips that are not edited this week are stubbed or published.
- Tracks cached per Animator; marker connections bounded.
- One shared update loop for Lua players and procedural motion.

## Pipeline - Arm IK Baking and QA
- These came out of reading hundreds of failing strips.
- At most two baker processes per worker, single-threaded math libraries; no background simulations in Studio (a pile-up of about 18 multi-threaded bakers froze Studio for about 25 minutes).
- Studio calls under 1.5 s: two moves per write call, four clips per play call.
- `--all` on kits with an appended shared move that has no clip stops at that slot; bake per move instead.

## Pipeline - Importing Animated Enemies
- Blender conventions met (units, -Y facing, Root bone, influences, bone budget, names).
- Clips table exported with durations, loop flags and marker times.
- Imported without moving it; identified by content.
- `Prepare` report: clips all found, markers added, no Humanoid.
- `SetIds` (with or without ids): model stored, clip sources moved out, definition patched, Tele / Hit present on every attack.
- Axis fix applied (clip attribute shows fixed or wrapped); facing checked against the root's LookVector in a test spawn.

## Pipeline - New Animated Weapon
- Import by a human: Merge Meshes OFF, Rig none; found by name.
- Rig built: Handle root, one Motor6D per hinge, chain links welded, clips thinned, Animator present.
- FX module compiles and runs on the rig.
- Config, voice, sheath inserted through the safe-edit helper.
- Kit sources pass size, reserved-name, forbidden-id and order checks.
- Each move STAGED; kit installed; folder under 2,500.

## Playback, Priorities and Blending
- Priority works per joint. A track only competes on the joints it keys (Poses with Weight > 0).
- The docs say equal priorities "blend by weight".
- `Play(fadeTime)`: weight ramps linearly from its current value to the target over `fadeTime`.
- `Play(_, _, speed)` or `AdjustSpeed(s)`: duration becomes `Length / speed`.

## Posing and Silhouettes
- Avoid: Posing only in the side view -> check every key pose from the gameplay camera
- Avoid: Symmetric arms and legs -> break symmetry everywhere
- Avoid: Weapon inside the silhouette -> move the weapon outside the body outline
- Clear line of action in every key pose
- Centre of mass over the base of support (unless falling)
- No twinning

## Principles of Animation for Games
- These do not appear in the classic twelve but decide whether game animation works.
- Responsiveness: the time from the player's input to the result.
- Film: volumes deform to show speed, impact and flexibility.
- Film: a preparatory move tells the audience something is coming.

## Procedural Animation
- Procedural head turn does nothing on a character: write happens in `PreRender` or `Heartbeat` -> move it to `PreSimulation`
- Works on an R6/old rig, does nothing on new avatars: code searches for `Motor6D` -> accept `AnimationConstraint` too
- Head slowly spins away, worse when far from camera: compounding `Transform = Transform * R` on a joint nothing rewrites -> restore in `PreAnimation`, or compute from a stored base
- Joint lookup accepts `Motor6D`, `AnimationConstraint` and `Bone`.
- Writes to animated joints happen in `PreSimulation`.
- Overlays compose with the animated value (`R * A` or `A * R`) and cannot compound.

## Procedural Death Knockdown and Hit Reactions
- Hits feel weightless: no hit-stop, no flash -> 40-90 ms freeze and a 0.1 s flash
- Every hit looks identical: one flinch clip -> directional clips, or springs with noise
- Reactions stack into jitter: flinches during stuns and knockups -> skip the flinch while a stronger reaction owns the body

## Procedural Gait and Footstep Planning
- Feet slide at top speed: rate clamp on the run clip -> foot-plant layer, or a faster clip, or accept and hide with dust
- Feet pedal frantically: cadence tied linearly to speed -> cap the cadence; lengthen the stride instead
- Legs pop when walk blends to run: clips out of phase -> shared phase, same contact timing in all cycles

## Procedural Weapon Motion
- Blade spins about its own centre, not the grip: rotation applied without the pivot sandwich -> `CFrame.new(P) * R * CFrame.new(-P) * B`
- Spin ends with the edge backwards: turns not an integer or ramps ignored -> solve `W` so the integral is whole turns
- Toss rockets up and slams down: `workspace.Gravity` -> gravity scaled to the avatar

## Publishing Animations
- Avoid: Publishing to your account for a group game -> publish under the group, or grant the experience permission
- Avoid: Shipping Studio-only ids -> publish, or a Lua player
- Avoid: Ids hard-coded in many scripts -> one data table or attributes
- No shipped code path uses `RegisterKeyframeSequence` / `RegisterActiveKeyframeSequence`
- Every clip slot has a published id (scan for empty `*Id` attributes and placeholder ids)
- Assets owned by the experience's owner (user or group), or permission granted

## R15 Rig Anatomy and Attachments
- Avoid: Code looks for Motor6D only -> Accept AnimationConstraint too
- Avoid: IK uses part centres or vertical arm length -> Use RigAttachment positions (slanted upper arm)
- Avoid: Root motion keyed on HumanoidRootPart -> Key LowerTorso

## R15 Run Cycle Key Poses
- Avoid: Lean put in `LowerTorso` -> Pelvis 8° or less; lean the `UpperTorso`
- Avoid: No head counter-rotation -> Head `rx` about equal and opposite to the chest lean
- Avoid: Hip height set by eye -> Solve `LowerTorso` py per key so the planted foot touches the ground
- Two steps per cycle, each with contact, down, push-off and flight.
- Chest leans, pelvis stays within 8°, head counter-rotates.
- Hip bob solved per key for foot contact.

## Ragdolls and Physics-Based Animation
- Living player dies the instant the ragdoll starts: neck joint disabled with `RequiresNeck = true` -> set it false first
- Body falls apart into loose parts on death: `BreakJointsOnDeath = true` -> set false before death and build sockets
- Ragdoll stands back up or slides around: Humanoid still in a normal state -> `Physics` state on the owner, or `EvaluateStateMachine = false`

## Reference - Purple Anime Settings UI (Claude + Figma)
- Avoid: Pixel-perfect Offset sizes from Figma. Symptom: menu overflows on phones, tiny on 4K.
- Avoid: Treating the AI design as the spec. Symptom: widgets that look right but have no hover, pressed, disabled or gamepad-selected…
- Avoid: Tweening slider fill while dragging. Symptom: fill lags behind the knob.

## Replication and Ownership
- All replication of playing tracks goes through the Animator.
- If the Animator is a descendant of a player's character (under its Humanoid or an AnimationController in it), tracks started…
- If the Animator is not under a player's character, tracks must be loaded and started on the server to replicate.
- Remote viewers see the same clip a little later, by roughly the owner-to-server-to-viewer latency.

## Retargeting Animations Between Rigs
- Avoid: Copying clips between rigs with different roll -> Conjugate by the frame difference
- Avoid: Delta retarget across different rest poses -> Absolute retarget, or pose-match the rests
- Avoid: Root translation unscaled -> Scale by height or hip-height ratio

## Rigging in Blender
- Avoid: Unapplied object scale -> Ctrl+A > All Transforms on mesh and armature; re-export
- Avoid: Root motion on the root bone -> Move translation to the first child bone
- Avoid: Inconsistent bone roll (One arm lifts forward, the other twists; shared clips break on some members) -> Recalculate roll with one rule for the whole rig; never hand-roll single bones
- All transforms applied on meshes and armature (scale 1, rotation 0).
- Character faces -Y, feet on Z = 0, final stud height.
- Root bone at origin, no weights on it, motion on its first child.

## Rigs and Joints
- Avoid: Pose named after the joint (`RightShoulder`) -> Name after Part1 (`RightUpperArm`)
- Avoid: `IsA("Motor6D")` only -> Accept AnimationConstraint
- Avoid: Animating `C0` every frame -> Write `Transform` in PreSimulation

## Scale and Animation
- Avoid: Hard-coded hip height. Symptom: custom avatars float or sink after a ground-fit or IK pass.
- Avoid: Camera offsets tuned on one avatar. Symptom: tall avatars get the camera inside their head in cinematics.
- Avoid: Growth mechanic with cached locomotion rate.
- Know whether your characters are body-scaled or `ScaleTo`-scaled; author translations to match.
- Root drops and lifts tested at the real in-game size.
- Locomotion rate divides by authored ground speed times scale.

## Snippets - Animation Controller Module
- Avoid: Several scripts calling `Play`/`Stop` on the same tracks.
- Avoid: Choosing gaits without hysteresis.
- Avoid: `AdjustSpeed` every frame on a replicated character (network noise).

## Snippets - Building and Sampling Clips
- Avoid: Sampling with `CFrame:Lerp` and trusting it on big turns.
- Avoid: Putting easing on the destination key.
- Avoid: Keying the top-level root pose.

## Snippets - Enemy Client Animator
- Avoid: The server also playing tracks on the same enemy (double playback, server cost).
- Avoid: Using `os.clock()` instead of `workspace:GetServerTimeNow()` for start times.
- Avoid: Writing the serial before the other attributes (the client reads a half-updated state).

## Snippets - IK
- Avoid: Reading `Part.CFrame` in `PreSimulation` for the chain parent (one frame behind).
- Avoid: Targets past full reach (snaps and flips at the singular straight pose).
- Avoid: A pole on the limb line (undefined bend plane).

## Snippets - Lua Keyframe Player Core
- Avoid: Writing `Transform` from `RenderStepped`.
- Avoid: Firing markers inside the mixer loop. Symptom: a handler that starts a track corrupts the iteration, random missing poses.
- Avoid: No cleanup when a rig is destroyed. Symptom: memory climbs per respawn, errors on parented-nil joints.
- A/B against `Animator:StepAnimations` on a few clips: uneven and evenly keyed, Linear and eased, big turns far from rest, two…
- Markers: every marker fires exactly once per pass, including at time 0 and at the clip's end, and on loop wrap.
- Stop during a fade, Play during a fade, Play while playing (restart), AdjustWeight while fading.

## Snippets - Playing Animations
- Avoid: `animator:LoadAnimation(anim):Play()` per click (new track each time; 256-track warning).
- Avoid: Setting `Priority` after `Play`.
- Avoid: Computing speed from `Length` before the clip has loaded (speed 0, frozen clip).

## Snippets - Procedural Motion
- Avoid: Writing joints in `PreRender`/`Heartbeat` (overwritten by the next animation step).
- Avoid: Compounding `Transform = Transform * offset` (winds up on throttled or unkeyed frames).
- Avoid: Per-frame smoothing with a constant factor (`x += (t - x) * 0.2`), which changes with frame rate.

## Snippets - Ragdoll
- Avoid: Changing a player character's Humanoid state from the server.
- Avoid: Leaving the Animator playing locomotion during the ragdoll (limbs fight physics or the body slides).
- Avoid: Editing the R15 rig attachments to set socket axes (create your own).

## Spec-Driven Move Authoring
- Avoid: Easing written as "into" -> the key's easing shapes the segment leaving it
- Avoid: Overhead straight to drive -> chop key
- Avoid: Deep root drops -> y >= -1.0 at scale 1

## Spin and Whole-Body Rotation Moves
- Spin reverses or skips a turn: Rotation keyed sparsely; interpolation takes the short way -> Key the Root joint every frame
- Character over-spins in game: Game code also rotates the HRP -> AutoRotate off during the clip; no HRP turns
- Spin reads as a loop: Equal frames per turn -> Accelerate (8, 7, 6 frames per turn)
- Whole-body rotation on the Root joint, every frame, fixed composition order
- Gameplay code does not rotate the HRP during the clip
- Turns accelerate; hips over the support foot; weapon arm extended

## Springs Damping and Smoothing
- Smoothing feels faster on high-refresh monitors: `lerp` by a constant per frame -> `1 - exp(-k dt)`
- Spring explodes after a lag spike: explicit or semi-implicit step with a large `dt` -> clamp `dt`, substep, or exact update
- Spring "dies" at 30 fps, lively at 144: implicit Euler's numerical damping -> exact update

## Stance and Charge Moves
- Strike plays seconds late the first time: Clip not loaded -> Preload on kit load; cast at once without a clip
- Dash fires off the visual cut: Clips retimed, marker table stale -> Regenerate the table from clips
- Sheath inside the thigh: Sheath fitted to the idle -> Fit to the stance pose

## Studio Tooling Architecture
- Studio side does only dump, play or write.
- Every loop has a time budget and returns a resume index.
- One POST per batch; HttpService budget respected.
- Shared modules read with clone-require.
- Writes are idempotent, size-checked, compiled, scanned, verified by clone-require, with one safety copy.
- Writes derived from a dump verify a fingerprint.

## Testing Animations in Studio
- Clip stepped in Edit on a correctly scaled dummy with real joints (Motor6D and AnimationConstraint variants).
- Lua models A/B'd against the Animator on originals, not stubs.
- Filmstrip and marker contact sheet reviewed.
- Static lint clean; dynamic QA within thresholds.
- Two-client test with late join and simulated lag.
- Published test place run for any clip or system that could use Studio-only ids.

## The Default Animate Script
- Avoid: Setting ids before `CharacterAppearanceLoaded` -> Set after appearance loads
- Avoid: Not stopping playing tracks after swapping ids -> `Stop(0)` the playing tracks
- Avoid: Stopping all tracks every frame -> Stop only your own tracks, by reference

## Timing Spacing and Frame Charts
- Between two keys the Animator computes `alpha = easing(u)` where `u` runs 0 to 1 over the segment, then blends the two poses by alpha. The easing comes from the first pose of the segment (Roblox docs: "the easing style to use to reach the next Pose's value"). See Keyframes, Easing and Interpolation.
- Mark the gameplay frames first (hit, cancel window, end).
- Mark which segments must be fast (strike) and which slow (anticipation build, settle).
- Note where in-betweens should be denser (fast arcs need more samples; the reference project's baker sampled strike segments…

## Tween and CFrame Animation of Objects
- Model's parts fly apart during a tween: tweening `Position` on a welded root -> tween `CFrame`
- Door stops halfway: a second tween on the same property cancelled the first -> one controller per property; check `Completed` state
- Lid clips into the base on close: Back / Elastic overshoot not checked -> sample `GetValue` over the curve, check the range against geometry

## Two-Bone IK Math
- Rig parts vanish (NaN): `acos` of a value outside [-1, 1] -> clamp the distance and the cosine
- Forearm rolls as the arm bends: bones treated as straight sticks on slanted R15 bones -> solve the hinge in the elbow's own frame (section 4)
- Elbow bends backwards: wrong branch sign, or a ball-joint solve -> pick `s` per joint, clamp to the hinge range

## UI and GUI Animation
- Pop grows from a corner: Default AnchorPoint -> Scale about the centre
- List jiggles during a pop: Tweening `Size` in a layout -> `UIScale`
- Phone gets hot in menus: Per-frame loops while hidden -> Loops only while visible

## VFX Timing with Animation
- Sparks before the blade arrives after hit-stops: Plain freeze plus wall-clock effects -> Catch-up hit-stop
- Sheet of trail under the blade: Trail on through the wind-up -> Trail window on markers, or crescents
- Streak across the body when a trail enables: Trail not cleared -> `Trail:Clear()` before enabling

## Weapon Design Rig Builder
- The grip part is named `Grip` or `Handle`; a long pommel stays behind the hand.
- A default rule placed the grip 28% from the butt; a model attribute `GripExact = true` skips it for weapons whose grip is already exact.
- A name scan for blade "bits" matched `Orbit_*` parts and moved the grip to 18% from the butt on 11 weapons.
- Design frame recovered from reference markers; `Scale` stored.
- Importer joints destroyed; materials restored.
- One Motor6D per hinge with C0 and C1 describing the same world frame.

## Weapon Rig Player
- Avoid: Root pose not named after Part0 -> name the weight-0 root pose `Handle` (the motors' Part0)
- Avoid: Chained hinge pose not nested -> nest poses like the joint tree
- Avoid: FX module spins a motor that a clip also keys -> one owner per motor: clip or code

## Weapon Swing Design
- Avoid: Wrist aims the blade -> aim with the arm; wrist within 70/30/85
- Avoid: Flat leads the cut -> edge = plane axis x blade direction
- Avoid: Overhead straight to drive -> add a chop key over the front

## Weapon and Combat Animation
- Weapon clip has no effect: Weld grip, or keys for joints with no Motor6D -> Motor6D grip; check joint names
- Weapon parts animate in Studio only: Runtime-registered clip ids -> Publish, or play through a Lua player
- Arm sticks straight out over custom poses: Animate's tool-hold -> Fade it to 0.001

## Weight Painting and Skinning for Roblox
- Avoid: More than 4 influences -> Limit Total 4, Normalize All, re-export
- Avoid: Unnormalised weights -> Normalize All; paint with Auto Normalize
- Avoid: Weights on the root bone -> Move influence to the hips or body bone
- ROM action covers every joint's extremes.
- Preserve Volume off while judging.
- Clean, Limit Total 4, Normalize All.

## fwjelaa R15 Keyframe Pipeline
- Avoid: Linear interpolation or every key on the same ease: robotic timing.
- Avoid: Keying every joint on the same frame: no overlap, so the motion looks stiff.
- Avoid: Animating feet with FK: foot sliding.
- Clip built from strong key poses with mixed eases
- Overlap offsets on head, off-arm and forearm
- Feet on `FootTrack`; slide under 0.02 studs
