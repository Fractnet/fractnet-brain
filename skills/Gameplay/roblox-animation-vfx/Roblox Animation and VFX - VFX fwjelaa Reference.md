---
title: Roblox Animation and VFX - VFX fwjelaa Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Animation and VFX - VFX fwjelaa Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## AoE Telegraphs - Readable Ground Warnings
- Warning vanishes on bright floors: Only a bright rim -> Dark outline under the shape
- Warning vanishes on dark floors: Only a dark outline -> Bright rim inside the edge
- Players "dodged but got hit": Pop and damage on different frames, or different shape numbers -> One shared shape table; damage at the pop
- Four layers: dark outline, base fill, progress fill with a hot edge, bright rim.
- Duration covers 0.25 s reaction plus escape at walk speed; longer for bosses and touch.
- Fill eases in; pop flashes on the damage frame and fades in about 0.22 s.

## Auras, Shields and Status Effects
- Character tinted by its own aura: Highlight fill or a big translucent shell over the body -> `FillTransparency` 1; rims and wisps around the body
- Shins glow in the aura colour: Effect light at foot height -> Light off, or above and behind at low power
- Auras cost frame time across the map: Streams never sleep -> Sleep beyond 160 studs, wake inside 136
- Persistent layers at 3-8 per second; about 15 particles alive per aura.
- Everything on Attachments or adornments; nothing welded to the body.
- Rim with an outline-only Highlight; no fill, no wash; light off unless asked.

## Beams and Trails
- Solid coloured slab instead of the texture: Texture not loaded (or invalid id) -> Preload; new uploads need about a minute.
- Beam missing: One attachment missing, same attachment twice, or not in Workspace -> Two distinct attachments in Workspace.
- Gradient looks stepped: Too few segments for the keypoints -> Segments at least keypoints - 1, more for curves.
- All beam and trail textures preloaded with the owning item.
- Arcs built with 4/3 r handles and enough segments.
- VFX ribbons at LightInfluence 0 with appropriate LightEmission.

## Collectible Pickup FX - Idle Glint, Magnet Pull and Collect Pop
- Avoid: Server-side `Touched` coins. Exploitable and expensive.
- Avoid: One tween per coin. Hundreds of tweens; one shared loop is cheaper.
- Avoid: Constant-fraction lerp magnet. Feels sticky at the end.
- Server owns records and validates batched requests by distance and rate.
- Per-player pickups are never server instances.
- One shared animation loop with phase offsets; glint via occasional `Emit`.

## Designing VFX Textures and Flipbooks in Figma
- Avoid: Painting textures in their final colours, then fighting the emitter's `Color`.
- Avoid: Gradients that fade to transparent *black*, giving grey or dark edge rings.
- Avoid: Flipbook sheets that are not 1024 x 1024, or exported with trim on.
- Art is white and grey with alpha; colour comes from the palette roles (main, hot, dark, glow, spark, debris, deep).
- Flipbooks are 1024 x 1024 frames with a 2x2, 4x4 or 8x8 grid, one clipped frame per cell, in play order.
- Every cell keeps a transparent margin (16 / 12 / 8 px for 512 / 256 / 128 cells); edges fade before it.

## Escalation and Grandeur Without Clutter
- Move looks busy, not grand: Identical layer copied per beat -> Each beat distinct and escalating; later layers shorter
- Score drops after adding "grandeur": Vortex, rune circle, smoke and rings added together bury the silhouette -> Escalate a few layers; cut or shrink one for each added; check silhouette at game distance
- Weak ending: Finisher no bigger than the spins, blade low or pointing down -> One bigger, brighter forward arc on the contact frame, blade high, edge leading
- Every repeat bigger, brighter, faster and visibly different from the last
- Each added layer paid for by cutting or shrinking another; silhouette checked at game distance after each
- At most one growing environmental element (vortex, sigil, cracks, aura), first to cut

## Highlights and Selection Effects
- New highlights do not appear: Slot limit reached, often by disabled highlights -> Destroy unused highlights.
- Outline stopped showing after a hit flash: A leftover Highlight on the same model -> One arbiter per object, or destroy flashes.
- Frame spike on every flash: Creating and destroying Highlights -> Animate transparency of a persistent one.
- Every Highlight sets fill, outline and depth mode explicitly.
- One owner per highlighted object (arbiter) or one container Highlight per class.
- Flashes animate a persistent Highlight; unused Highlights destroyed, not disabled.

## Ice Ball Cast to Explosion - Approved Recipe
- Avoid: Wide, static camera for a hand-scale effect: the charge becomes invisible.
- Avoid: Flash on the impact frame hiding the landing.
- Avoid: Thin shard spikes and flat disc rings: they read as glass and water, not ice.
- Markers `ChargeStart`, `Release`, `Impact` on the clip
- Charge readable at game camera distance (test zoomed out too)
- Projectile and explosion stay in front of the caster

## Impact Decals and Material-Aware Hit Sparks
- Avoid: Expecting `MaterialVariant` names from `RaycastResult.Material`.
- Avoid: Creating a part and decal per shot, never cleaning up.
- Avoid: Decals on unanchored parts left in world space.
- Resolution order: attribute, variant, material, default.
- Profile table in config; every common map material covered.
- Sparks oriented by normal plus reflection; one pooled emitter per profile.

## Particle Emitters In Depth
- Effect dark in caves, grey in shade: `LightInfluence` 1 (Studio insert default) -> Set 0 explicitly.
- Emitter built in code looks different from the Studio template: Different `LightInfluence` defaults between insert paths -> Set every property explicitly in code or clone the template.
- Sphere/Cylinder shape looks wrong: Emitter on an Attachment -> Put it on a part.
- `LightInfluence` set explicitly on every VFX emitter (usually 0).
- Brightness chosen by screen area; one dark contrast layer per bright stack.
- Bursts via `Emit` with your own quality scaling; streams capped.

## Projectile VFX - Muzzle, Travel and Impact
- Shot reads as a dot: Trail too short for its speed -> Lifetime so that speed x lifetime is 12-30 studs
- Shot reads as a laser: Trail too long, or no taper -> `WidthScale` 1 to 0, transparency rising to 1
- Flat, one-colour core: No hot centre or dark layer -> Hot inner ball plus a dark wake
- Muzzle 1-2 studs ahead of the hand, flash about 0.6x the impact flash, sparks forward.
- Core has a hot centre and a body colour; dark elements use a rim shell.
- Trail streak is 12-30 studs (speed x lifetime) and tapers.

## Rain - Camera-Local Particles, Splashes and Wet Surfaces
- Avoid: One emitter covering the whole map -> Camera-local slab
- Avoid: `LockedToPart = true` -> Leave unlocked
- Avoid: Host lerped to the camera -> Snap to camera each frame
- Rain host is client-only, anchored, non-colliding, snapped above the camera.
- `Rate`, sound volume and wetness all driven by one intensity value.
- Near and far layers; streaks use `VelocityParallel` and `Squash`.

## Replicating VFX - Server Validates, Clients Render
- Abilities feel laggy for the caster: Caster waits for the server echo -> Play on input; the server skips the caster
- Caster sees every effect twice: Echo not skipped -> Skip the caster on the server; ignore own client-castable presets on the client
- Network spikes in big fights: Effects built on the server, or tables of options in each payload -> Ids and numbers only; clients build
- Caster plays on input; the server never echoes to the caster.
- Payload is `(caster, presetId, cf, elementIndex, seed, aux)`; lists are append-only.
- Server checks shape, allowed list, finite values, alive, range (clamp), per-preset cooldown and a token bucket.

## Slash VFX Recipes - Crescent and Ring
- The ring reads as a flat glowing plate: Hold with no motion; extra concentric ground rings -> Keep it drifting (about 110 deg over the erode); one faint ground disc only
- Dark smear invisible: The smear sits inside the body's inner edge or under the body, so it is dark on a dark floor -> Overlap it with the body's inner half (scale about 1.0) and draw it over the body
- Hot edge disappears after the sweep: The edge ribbon sits below a mesh with a raised outer lip -> Lift the ribbon onto the lip (about 0.15 x radius for a dished ring)
- Slash arcs stay in front (+-100 deg of the LookVector); no rings or spins
- Three tones present in every frame: white edge, element body, dark smear
- Sweep 3 to 5 frames, hold 1 to 2, erode 10 to 15 (at 30 fps)

## Snow, Sandstorm, Blizzard and Ash Recipes
- Avoid: Storm sold only by particles -> Push Atmosphere, clouds and grade first
- Avoid: Sand colour with low Haze -> Raise Haze so `Color` shows
- Avoid: Snow host too small -> Wider box, offset upwind
- Each storm has Atmosphere, clouds, wind, grade, particles and sound in one look table.
- Air values chosen so the storm reads with particles off.
- Hosts sized for lifetime times wind drift; offset upwind.

## VFX Design Playbook
- Effect is a white blob: All additive, no dark layer, big sprites too bright -> Dark contrast layer; brightness by area.
- Effect feels slow or floaty: Phases too long -> Cut every phase; hot frame under 0.1 s.
- Sparks look random: Radial sparks on a directional hit -> Sparks along the swing direction.
- Layer table written before building; six phases considered.
- White core, colour edge, dark rim; one dark layer per bright stack.
- Tier ladder written and audited.

## VFX Performance Budgets and Culling
- Fine alone, lags with a full server: No onlooker share or global cap -> Governor with a global cap; onlookers at half or less
- Hitch every few seconds in long fights: Cloning and destroying per hit -> Pools with a cap
- Phones lag only when an effect is near the camera: Overdraw from big transparent pieces -> Shrink, raise transparency on the camera line, fewer stacked layers
- Budgets written per cast, per caster window and per client, with onlooker share and distances.
- Cost estimation script run on every template; worst offenders listed.
- Gameplay effects flagged; never skipped, only simplified.

## VFX Previews in Blender for Roblox - Colour and Framing
- Avoid: Feeding Roblox `Color3` sRGB numbers into Blender as linear values.
- Avoid: Rendering with the AgX or Filmic view transform.
- Avoid: Close-up cinematic framing instead of the game camera.
- sRGB -> linear conversion on every colour input
- View transform set to Standard
- Camera at game distance; floor at ground height; neutral stage

## VFX Readability and Value - Lessons from Blind Reviews
- Effect looks muddy: Grey or desaturated dark layer -> Saturated blue-black / deep element ink, never grey
- Effect looks flat or monochrome: No dark value layer, one hue only -> Deep ink layer + thin white-hot core + one accent hue
- Effect looks washed out or white: Wide white body, many additive layers -> White only as a thin core; fewer bright layers
- Every frame has dark ink, element body, thin white core and at most one accent hue
- Dark ink saturated (no grey)
- No two repeats identical; later layers shorter; stack thin

## Weather System Architecture - State Machine, Transitions and Replication
- Avoid: Server tweens `Lighting` -> Server writes attributes, client interpolates
- Avoid: `math.random` per server -> Seeded walk from a fixed epoch
- Avoid: `WeatherStart = now` -> Use the slot boundary time
- Weather decided only on the server; clients only render.
- Four attributes, `WeatherState` written last as the commit.
- Alpha computed from `GetServerTimeNow()`; late joiners land mid-blend correctly.

## Procedure: vfx

### Rules
- Slashes play only in front of the character. No 360 rings or spins. An arc stays within about +-100 deg of the LookVector
  (120 to 200 deg long), starting on the weapon side and ending across the front; debris and ground marks are biased forward.
  The module enforces it: every crescent unit is clamped to 90 +- 100 deg in its own plane and its drift may carry the head
  only 10 deg further (`FRONT_LIMIT`, `FRONT_DRIFT`). Explosions, auras and dashes may be radial or path-shaped.
  The rubric scores it as X6 "reads as a frontal attack".
- Three tones in every frame: white (rim, glints), element colour (body), dark (ink, debris, ground pool). Dark only reads
  over something bright or as a deep tint of the element, never as near-black on a dark floor.
- No weapon Trail across sweeps over ~120 deg or on stabs (`trail = false` presets, `NoTrailClips`): it draws a wedge or a
  streak behind the back. The arc or cone already shows the path.
- Erosion: cross-fade baked stages (`smoothErode`) with soft-edged textures (`strip_body_soft*`, `strip_ink_wide*`); flipbook
  cards with hairline erosion band a large arc (`cards = false`).
- Client only. One Heartbeat connection for every effect, disconnected when idle; each effect is a Model destroyed at its
  life end, Debris as a safety net, and a step error cleans up. Bursts use `ParticleEmitter:Emit()`; nothing stays enabled.
  Every part: Anchored, CanCollide/CanQuery/CanTouch false, CastShadow false.
- Recolour with `Elements` or `palette = {...}`; textures stay white/greyscale. Roles: main, hot, dark, glow, spark, debris, deep.

### General rules (any element, weapon or style; from blind reviews 2026-10-29)
Apply these to every new effect, not only the presets above. Detail: vault notes "VFX Readability and Value - Lessons from
Blind Reviews" and "Escalation and Grandeur Without Clutter".
- Value: saturated dark ink (blue-black thinning to blue, never grey = "muddy"), element body, white only as a thin
  core, at most one contrasting accent hue. White bits on a pale floor get a thin dark outline or tint.
- No clutter: never repeat an identical layer per beat; each repeat bigger, brighter, faster and different; later
  layers shorter; ground rings expand while fading (no stamps); sparks short, draggy, directional, in frame.
- Smoke: textured puffs, lighter tops, darker cores, rolling motion; never flat soft blobs.
- Character stays clean: large translucent layers spawn ahead of the body; rims, not washes; glow parts and effect
  lights off the character (lights above/behind, low power; one per effect).
- Flash: small (~0.6x body), 1-2 frames, 1 frame after contact, at the blade or crescent head ahead of the body.
- Beams: hairline streaks need low Brightness (bloom fattens them); ribbons read thicker with lower body brightness and
  a thin white core. Light shafts only as additive tapered textures (falloff along and across), radial from the source; else cut.
- Dark elements (void): near-black body, rim only at the silhouette (shell scale ~1.02, transparency ~0.45).
- Direction: release bursts biased forward, away from the caster's torso. Slashes frontal; only an explicit spin move
  may wrap round the body, and its finisher still goes forward.
- Grandeur = escalate a FEW layers, cut or shrink others as you add. Spin attack v2.1 added vortex + rune circle +
  smoke + rings and dropped 8.1 -> 7.7: spins 2-3 cluttered and buried the silhouette (particles were only ~150; the
  limit is the screen, not the 900 PC / 360 mobile caps). Re-check the character silhouette at game distance after every
  added layer. At most one growing element (vortex or sigil). The finisher is the clear payoff: one bigger, brighter forward
  arc than the spins, on the contact frame, blade high and edge leading. Smoke puffs vary in size/drift and fade fast.
- Previews match the game: fix the effect, never hide a flaw with a preview-only pass; emulate effect lights.
- Scoring: 3 blind reviewers, median per criterion, bar 8.5; one-shot requests are fine but still panel-scored if scored.

### Budgets (quality 1, per cast; touch devices start at 0.6, live cap 360, PC 900)
| Preset | Particles | SpecialMesh parts | Beams | Lights |
|---|---|---|---|---|
| SlashSweep | 51 | 9 | 4 | 1 |
| CrescentDouble | 54 | 5 | 4 | 1 |
| ThrustPierce | 27 | 3 | 5 | 1 |
| OverheadCleave | 49 | 6 | 2 | 1 |
| DashTrail | 28 | 1 + 4 ghosts x up to 24 parts | 4 | 1 |
| HitSpark | 33 | 0 | 0 | 1 |
| ChargeUp | 69 | 2 | 0 | 1 |
| IceExplosion | 54 | 12 | 0 | 1 |

Above 75 % of the live cap or beyond 160 studs counts halve and decoration (glints, mist, ink cards, small spikes, ghosts)
drops; beyond 220 studs nothing plays; at most 8 effects (`important` casts bypass).

### Budgets (quality 1; touch 0.6)
| Preset | Particles counted | Beams / Trails | Adornments / Neon parts | Highlights | Lights |
|---|---|---|---|---|---|
| Projectile | 9 muzzle + ~19 wake alive + 25 impact | 0 / 1 | 2 / 2 | 0 | 1 (travels, pulses at impact) |
| Aura | ~15 alive | 0 / 2 | 2 / 0 | 1 | 0 (opt-in 1, above and behind) |
| Telegraph | 0 | 0 / 0 | 5 circle, 7 cone or line / 0 | 0 | 0 |
| Shield | ~3 alive, 10 per hit, 34 at break | 0 / 0 | up to 4 ripples + 1 / 0 (ForceField shell) | 1 | 1 at break only |
| BeamLaser | 15 charge + ~9 alive + 16 end | 3 (2 below quality 0.55) / 0 | 0 / 2 | 0 | 1 at the endpoint |
| Heal / Buff | 39 / 48 | 0 / 0 | 2 / 0 | 0 | 0 |
| Teleport | 49 (dust 6 needs `smoke_puff`) | 0 / 0 | 3 / 2 | 0 | 1 at the destination |
| LevelUp | 76 | 0 / 0 | 3 / 2 | 0 | 1 above the head |
