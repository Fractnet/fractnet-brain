---
title: Roblox Gameplay Systems - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Gameplay Systems - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Character Select and Class Systems with Different Rigs
- Avoid: Class chosen on the client and applied there -> Server applies; client only requests
- Avoid: `ApplyDescription` without pcall -> pcall, fallback look
- Avoid: Rig missing Animate or Animator -> Complete template, copy character scripts
- Class definitions as data; class id as server-set attributes.
- Look applied by the right method per class, with pcall and fallbacks.
- Custom rigs complete; character scripts present; ownership and camera correct.

## Characters and Humanoids
- Avoid: `SetStateEnabled` on the server for a player -> Run it on the client
- Avoid: Long `MoveTo` -> Re-issue or use waypoints
- Avoid: Setting Health for damage -> `TakeDamage` or check shields yourself
- One damage function; Health written only by the server.
- Movement-state edits happen on the owning machine.
- Character scale decided before ranges are tuned.

## Clickable and Interactive Parts - ClickDetector, ProximityPrompt and Touched
- Avoid: granting rewards from a `Touched` handler with no debounce.
- Avoid: building "is in the area" on `TouchEnded`.
- Avoid: trusting `Triggered` or `MouseClick` without a server distance and state check.
- Player-chosen actions use `ProximityPrompt`; walk-into actions use `Touched`; areas use point tests or spatial queries.
- Every handler runs on the server and checks distance, state and a cooldown.
- `Touched` handlers map the part to a player, ignore non-characters, and debounce per player or per object.

## Combat Systems Architecture
- Avoid: Damage computed on the client -> Server computes from server stats
- Avoid: Several damage paths -> One core, one `hurt`
- Avoid: Multipliers applied in random order -> Fixed, tested order
- Intents in, results out; every remote validated and rate-limited.
- One damage core and one player-damage entry point.
- Reactions have immunity windows after hard control.

## Damage Formula Pipeline - Armor, Resistances, Crits and Order of Operations
- Avoid: All bonuses multiplicative -> One additive bucket, few "more" factors
- Avoid: Linear percent armour without cap -> Hyperbolic curve
- Avoid: Flat reduction without floor -> Floor at a fraction of the hit
- Order of operations written down and implemented in one pure function.
- Additive bucket and multiplicative factors labelled distinctly in UI.
- Hyperbolic armour with documented K; resistances capped, negatives allowed.

## Downed, Revive and Bleed-Out States
- Avoid: Letting Health hit 0 then trying to undo -> Intercept in the damage core
- Avoid: Damage paths outside the core -> Route everything through one function; handle explosions and void
- Avoid: Client-reported revives -> `ProximityPrompt.Triggered` with server checks
- `LifeState` attribute owned by the server; all damage routed through the core.
- Lethal damage downs instead of kills when downs remain; instant-kill sources defined.
- Bleed-out from server timestamps; pauses while revived; shortens on hits and repeat downs.

## Explosions - Radius Damage, Falloff and Cover Checks
- Avoid: Default `Explosion` on characters -> `DestroyJointRadiusPercent = 0`, own damage
- Avoid: Damage per `Hit` event -> Group by model, deduplicate
- Avoid: No cover check -> Raycasts to sample points, exposure fraction
- Built-in `Explosion` used, if at all, only for push, with joint breaking off.
- Custom pipeline: validate, query, group, distance, cover, falloff, damage core.
- Falloff curve and inner radius chosen; VFX matches the radius.

## Gun Feel - Recoil, Spread, Bloom and Headshot Multipliers
- Avoid: Viewmodel kicks, crosshair still -> Pattern applied to the view
- Avoid: Pure random recoil -> Authored pattern, small jitter
- Avoid: Bloom not shown -> Crosshair size equals real cone
- Recoil pattern per weapon with view recovery and index decay.
- Spread from stance, movement and bloom; crosshair matches the cone.
- Server validates shot direction against the maximum cone or a shared seed.

## Hitboxes and Hit Detection
- Avoid: `Touched` sword -> Query at hit time
- Avoid: Damage per part hit -> Dedupe by model per swing
- Avoid: Trusting client damage numbers -> Server computes damage from server stats
- Hit shapes defined in data and shared by server, client feedback and telegraphs.
- Server hit time derived from the animation markers, enforced by a test.
- Reach validation with logged distances and latency tolerance.

## Kill Credit, Assists, Kill Feed and Death Recaps
- Avoid: Credit from overkill damage -> Record damage removed from health only
- Avoid: No environmental attribution -> Last player attacker within a short window
- Avoid: Hazards with no owner -> Owner attribute on placed hazards
- Single ledger record point in the damage core; window and heal adjustment implemented.
- One kill rule chosen; environmental, owned-hazard, suicide and team-kill cases defined.
- Assist threshold and non-damage contributions; anti-farm caps.

## Map Voting and Rotation for Round Games
- Avoid: Ballot shows every map -> Ballot of 3 from a weighted pool
- Avoid: No recent-map exclusion -> Exclude last 2 to 3
- Avoid: Tie goes to the first option -> Weighted random among ties
- Maps tagged with player-count range and mode; ballot filters on both.
- Recent maps excluded; staleness weights; seasonal boost option.
- Votes validated against current ballot and phase; rate limited; leavers removed.

## Parkour Moves - Vault, Ledge Grab, Mantle and Wall-Run
- Avoid: Moving the root while the Humanoid is in Running -> Physics state or PlatformStand during moves
- Avoid: No clearance test -> Box query at the landing spot
- Avoid: Server unaware of moves -> Sanctioned move budgets
- Probe set with classification thresholds in config.
- Moves executed on the client with controlled Humanoid state and restored on every exit.
- Clips and curves share timing; hand contact markers aligned.

## Police Chases and Wanted Levels
- Avoid: Heat decays on a plain timer -> Decay only when unseen past a grace period
- Avoid: Client sends "arrest player X" -> Server checks team, heat, range, speed, hold time
- Avoid: Arrest at any heat -> Heat >= 1 required
- Heat, LastSeenAt and JailUntil are server-written attributes with a reason log.
- Heat only from server-detected events.
- Decay requires being unseen for a grace period; LOS budgeted.

## Progression Levels and Unlocks
- Avoid: Saving level instead of total XP -> Save totals
- Avoid: Prices as absolute numbers -> Minutes-of-income model
- Avoid: Incremental skill effects -> Recompute from owned nodes
- Each axis has a near goal and a far goal at every stage.
- Costs derived from a documented income model and checked with analytics.
- All unlocks enforced on the server from saved state.

## Quests and Objectives
- Avoid: Quest code inside combat code -> Signal bus
- Avoid: Rewards computed at claim -> Freeze at deal
- Avoid: Client time for resets -> Server UTC keys
- Definitions in data with permanent ids; kinds driven by a signal bus.
- Rewards frozen at deal; scale with progress.
- UTC period keys; rerolls and a weekly track.

## Raycasts Shapecasts and Spatial Queries
- Avoid: Unit direction vector -> `direction.Unit * distance`
- Avoid: Bounds query on big meshes -> `GetPartsInPart` for exactness
- Avoid: Exclude-list ground cast -> Include terrain/floor only
- One params object per query purpose, updated on world change.
- New code uses `ExcludeInstances`/`IncludeInstances`.
- Broad phase (bounds) then narrow phase (exact or distance).

## Spawning Teams and Rounds
- Avoid: Relying on random SpawnLocation choice -> Place in `CharacterAdded`
- Avoid: Countdown sent every second -> Publish end time, use server time
- Avoid: No late-join handling -> Explicit lobby/spectate state
- Respawn rules per context (realm, PvP, tutorial).
- Teams with unique colours; friendly fire in the damage core.
- Round loop is a server state machine publishing end times.

## Status Effects Buffs and Stacking Rules
- Avoid: Effects write `WalkSpeed` or `Health` directly -> Modifiers plus one owner that recomputes
- Avoid: Countdown timers in loops -> Absolute expiry in server time
- Avoid: `task.delay` per effect to remove it -> One update loop; compare against current expiry
- Every timed modifier uses one effect model with a named stacking policy.
- Stat formula order written down: flat, percent sum, independent multipliers, clamps.
- Movement speed and other contested properties have exactly one owner.

## Tools and Inventory Systems
- Avoid: Inventory as Tools in Backpack -> Data inventory, Tool only for equipped
- Avoid: Client sends stats or rewards -> Server catalogue
- Avoid: Yield between check and apply -> Plan then apply, no yields
- Tool used only for holding; inventory lives in the profile.
- Every action validated, rate-limited, idempotent, non-yielding during mutation.
- Protection rules shared by every bulk action.

## Weather That Changes Gameplay - Grip, Visibility and Hearing
- Avoid: Gameplay reads client-rendered fog -> Server multipliers; server-side reveal rules
- Avoid: Grip snaps on state change -> Blend gameplay at the visual blend rate
- Avoid: Shelter differs between server and client -> Same zone volumes for both
- One shared module returns blended grip, sight and hearing multipliers.
- Server decisions use server state; clients use it only for prediction and UI.
- Shelter factor from the same zone volumes as the rain renderer.

## Zone Detection - Area Enter and Exit for Music, Lighting and Ambience
- Avoid: `Touched`/`TouchEnded` on big zone parts -> Point-in-volume resolver with hysteresis
- Avoid: Zone parts in Workspace under streaming -> Zone data outside Workspace or in a table
- Avoid: No priority for nested zones -> Explicit `Priority`, distinct per zone
- Zones defined as data (CFrame, size, shape, priority, margin), not live Workspace triggers.
- Resolver tested with nested and overlapping zones; ties impossible.
- Hysteresis margin set; border walking does not toggle.
