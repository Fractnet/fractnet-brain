---
title: Roblox Game Design - Level and Narrative Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Game Design - Level and Narrative Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Combat Arena and Encounter Layout
- Avoid: Telegraph bigger than the escape distance -> `R <= speed * (warning - 0.25)` or add a dash
- Avoid: Arena too large -> Keep the edge within about 3 telegraph radii
- Avoid: Chest-high clutter -> Low cover or full cover, little in between
- Combat numbers table written: speeds, dash, reach, telegraphs.
- Every telegraph passes the dodge test or is a deliberate damage check.
- Arena radius leaves dodge room but keeps the fight on one screen.

## Dialogue System End to End
- Avoid: Tree in `ReplicatedStorage` -> Server-only data, one screen at a time
- Avoid: Generic greeting listed before the specific one -> Order start entries from specific to general
- Avoid: Paying effect without a flag -> Set a flag in the same choice; validator warns
- Trees in `ServerStorage`; only `DialogueShared` replicates.
- Every line and choice is a key plus an English default; CSV generated from trees.
- Start entries ordered from specific to general.

## Instanced Interiors - Pooled House and Room Copies for Many Players
- Avoid: Slots too close together -> Spacing above streaming radius plus interior size
- Avoid: Slots below `FallenPartsDestroyHeight` -> Slots above the map
- Avoid: Slots very far from origin -> Keep within a few thousand studs
- Instancing model chosen (slots, client-only, separate place) with a reason.
- Slot spacing and origin distance checked; slots visually isolated.
- Shell pool with lazy close; per-owner furniture loaded and cleared.

## Kill Planes, Map Boundaries and Out-of-Bounds Recovery
- Avoid: Invisible wall blocks raycasts -> Exclude boundary folder or use raycast collision group
- Avoid: Thin invisible walls -> Thick walls, vehicle collision group
- Avoid: Only `Touched` on the kill plane -> Server bounds sweep
- Every edge has a diegetic boundary; invisible walls only where players can jump past it.
- Boundary walls in their own collision group; combat raycasts ignore them.
- Server bounds sweep with server-tracked, filtered last-safe positions.

## Level Design Principles - Flow Sightlines and Landmarks
- Avoid: The brightest object is decoration -> Lower decoration brightness; light the objective
- Avoid: Guidance by text only -> Add light, motion or an opening
- Avoid: Landmarks too small -> Raise them, move them closer, or add a far stand-in
- Each space audited for light, motion, skyline and openings; all four point the same way.
- Critical path marked in the blockout; most first-time testers find it without UI.
- Optional content branches off and rejoins the critical path.

## Lobby and Hub Design
- Avoid: Built for the impressive jobs first -> Rank the jobs; build spawn and exits first
- Avoid: Loiter node on the spawn line -> Move boards and benches off the spawn axis
- Avoid: Shop off the return flow -> Put the core spend station on the way out
- Hub jobs ranked; spawn and exits designed first.
- First-time, return and loiter flows drawn; no crossings at chokes.
- Time budgets met: first station under 15 s, exit under 20 s for veterans.

## Localization-Ready Writing
- Avoid: Sentences built from fragments -> One key per sentence, named placeholders
- Avoid: English plural logic in code -> Label pattern or count-neutral wording
- Avoid: Gendered player address -> Describe actions, use other subjects
- Every translatable string is a complete sentence or label, one key each.
- Placeholders are named and say what they hold.
- No English plural logic in code; counts use labels or neutral wording.

## Lore Delivery Without Walls of Text
- Avoid: Opening lore crawl -> Show the world; put history in optional layers
- Avoid: NPC explains the world unprompted -> Move to "What is this place?" style optional choices
- Avoid: Disconnected flavour text -> Plan connections in the bible
- Each zone has a surface identity (name, landmark, one line) that works with no reading.
- Curious layer: item one-liners, optional NPC lines, a few notes per zone.
- Obsessed layer: deliberate gaps, rare events, collectible sets (only if the game suits it).

## Multiplayer Cutscene Sync - Server Clock, Late Joiners and Skip Votes
- Avoid: One-shot remote to start the scene -> Replicated state with `StartAt`
- Avoid: Tween chains for camera moves -> Sample a timeline by `t`
- Avoid: Client says "done" to unfreeze the boss -> Server timeline owns gameplay
- Server publishes id, `StartAt`, duration and participants as replicated attributes.
- Every element of the scene can be rendered from an arbitrary `t`.
- Gameplay freezes and unfreezes on the server timeline only.

## Naming Items Zones and Abilities
- Avoid: Names that do not signal tier -> Name shape per tier band
- Avoid: Near-duplicate names -> Edit distance check, different first syllables
- Avoid: Saves keyed by display name -> Ids in saves; names from config
- Naming pattern chosen per category and tier band.
- Rarity tiers ordered and visible in UI; invented tier names tested on players.
- Zones have a name, a short form, a number if progression is linear, and matching art.

## Obby and Platforming Level Design
- Avoid: Designed for JumpHeight, place uses JumpPower (or the reverse) -> Check `CharacterUseJumpPower`; redo the reach table
- Avoid: Raised a platform for looks -> Lower it or shorten the gap
- Avoid: Long chains with no rest -> Mid-stage checkpoint or split the chain
- Jump mode (height or power) written down; reach table computed and calibrated.
- Every stage raises one dial; difficulty attribute set.
- Chains longer than 5 or 6 jumps split by a checkpoint.

## Objective Mode Maps - Capture the Flag, King of the Hill and Control Points
- Avoid: Hill on high ground -> Lower the zone; height on approaches
- Avoid: Unequal route timing -> Measure and record per version
- Avoid: Uncapped capture rate -> Cap counted players
- Three lanes per objective; objective visible from each spawn exit.
- Route times per team measured and within about 1 s.
- Zone radius checked against crossing time at default walk speed.

## Playtest Heatmaps - Position and Death Maps
- Avoid: No map version tag -> Version string, bumped per change
- Avoid: `SetAsync` from every server -> `UpdateAsync` merge
- Avoid: Flushing per event -> Batch, flush every few minutes
- Server-side capture of positions, deaths (with cause and attacker cell) and quits.
- Cells quantised; map version and new/veteran split on every record.
- Per-server counters merged with `UpdateAsync`, batched, sharded if large.

## Puzzle Dependency Charts and Hint Systems
- Avoid: Chart only on paper -> One data module drives both
- Avoid: No soft-lock check -> Validator simulates consumables
- Avoid: Hints by puzzle order -> Frontier-based hint selection
- Rooms authored as dependency charts in data with AND/OR nodes.
- Validator checks reachability, cycles, consumables, areas and hint completeness in CI.
- Interactables check requirements on the server; answers server-only.

## Quest Writing and Hooks
- Avoid: Witty objective lines -> Verb, count, target, place
- Avoid: Names that do not match the world -> Same name on tracker, nameplate and sign
- Avoid: Verb mismatch -> Verb matches the counting rule
- Every quest has a distinct 2 to 4 word title.
- Hook names one primary motivation and matches the task.
- Objective line follows verb, count, target, place, under 40 characters.

## Spawn Points Safe Zones and Respawn Flow
- Avoid: Auto-load plus a move -> Own loading, or hide the first frame
- Avoid: Context read at load time -> Record the context at death
- Avoid: Spawns in the killer's view -> Occupancy check at respawn; alcoves
- Respawn pipeline written down with a time budget per step.
- Respawn time chosen for the genre, not left at the default by accident.
- Contexts defined; context recorded at death on the server.

## Story State Flags and Chapter Saves
- Avoid: Free-string flags -> Registry; unknown names error
- Avoid: Renaming shipped flags -> Deprecate and migrate
- Avoid: Choice stored as index -> Store string values
- Flag registry with chapter ownership, kind and persistence; validator in the pipeline.
- Facts saved; derived state in one module.
- Save has version, chapter, checkpoint, flags, completions and chapter-start snapshots.

## Teaching Through Level Design
- Avoid: Danger cue used as decoration -> Audit script; one cue, one meaning
- Avoid: Try space with a way around -> Close the try space so only the mechanic exits
- Avoid: Death in the try space -> Soft floor, instant retry
- Visual language written down: one cue per meaning; audit scripts run after art passes.
- Each new mechanic has show, try, test and combine spaces.
- Demonstrations framed in the direction of travel, triggered on arrival.

## Writing Dialogue for Roblox Players
- Avoid: Wall of text on first meeting -> Split, cut the opener, move backstory to optional choices
- Avoid: Critical instruction only in dialogue -> Repeat it in the tracker and waypoint
- Avoid: Every NPC sounds the same -> Voice cards with one trait each
- Every screen is 18 words or fewer; no more than 3 screens before the player acts.
- First conversation with any NPC is under about 50 words.
- Every critical instruction is also in the tracker or world guidance.
