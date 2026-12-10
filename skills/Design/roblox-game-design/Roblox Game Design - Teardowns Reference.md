---
title: Roblox Game Design - Teardowns Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Game Design - Teardowns Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Case Study - 99 Nights in the Forest
- Can your mascot be recognised at 50 pixels?
- Does the first memorable moment happen within five minutes?
- Do threats have counters players can learn?
- Is there a visible progress object in the world (a fire, a base, a tower) that grows?
- Do co-op roles give friends a reason to play together?
- Is premium currency also earnable in play?

## Case Study - Adopt Me
- First need scripted to succeed within 20 seconds, with the required item handed over.
- First random roll has only good outcomes.
- Duplicates feed a fusion or upgrade ladder.
- Progress is visible on the item itself (age, stage, glow).
- Event currency is event-only; any multiplier pass is cheap and expires with the event.
- Retired items or passes are announced before they leave.

## Case Study - Blox Fruits
- Faction or identity choice in the first 10 seconds.
- First quest and first level up within two minutes.
- Stat points let players make a build choice early.
- Each island has a level band, quests and a boss.
- A rare power item chase sits on top of levels.
- One shared, timed stock rotation for all servers, with a countdown.

## Case Study - Brookhaven RP
- A new player owns a house or vehicle within 30 seconds, with no tutorial gate.
- One menu, phone friendly, covers houses, vehicles, avatar and settings.
- Every building implies a role and a scene.
- Passes sell scale, control and expression; nothing sold is power.
- Props and vehicles are capped per player and per server.
- Private servers have real admin tools.

## Case Study - Dead Rails
- Avoid: Physics-heavy vehicles that throw players off.
- Avoid: No streaming or cleanup plan for the route.
- Avoid: Stops with no clock, so there is no tension.
- Premise fits in one paragraph and one thumbnail.
- Moving base doubles as progress display.
- Stops forced by resources, with a clock.

## Case Study - Doors
- Every death shows a one-line cause and counter.
- Lobby place with parties, separate small run servers.
- Runs have fixed anchors and randomised filler.
- Each threat has one tell and one counter, testable on a ten-year-old.
- Store has at most a handful of products, each tied to one moment.
- Free revives exist and are easy to get.

## Case Study - Dress to Impress
- Every round has a theme and a visible timer.
- The full loop is shown within the first round (under 8 minutes).
- Every participant gets a payout; the top three get a podium.
- Votes are validated, weighted and rate limited on the server.
- A no-timer Freeplay mode exists.
- Item browsing is virtualised and fast on phones.

## Case Study - Enemy Roster Rebuild
- Avoid: Building new features into a script at the size limit.
- Avoid: A big-bang swap from old to new AI.
- Avoid: Scaling every enemy by the same factor regardless of design.
- Roles and telegraph language defined before modelling.
- Enemy data, models and clips independent of level geometry.
- Zone-by-zone ownership flags; old path intact until the new one is play-tested.

## Case Study - Fast Join and Deferred Loading
- Avoid: Putting every model the client might ever need in ReplicatedStorage.
- Avoid: Building a fancy loading screen and calling the join fixed.
- Avoid: Waiting for `WaitForChild` on a large deferred folder and assuming its contents are complete.
- Join telemetry: loaded, ready, play, by device.
- ReplicatedStorage instance count tracked; top folders known.
- Dense data baked to compact forms.

## Case Study - Fisch
- First catch (first reward) in under a minute.
- Minigame adds skill to a luck-based reward.
- Each zone has a finite collection goal.
- Some rewards depend on time, weather or season.
- How-to-play lines in the store description.
- Passes sell convenience ("anywhere") before power.

## Case Study - Forsaken
- Avoid: Killer abilities with no counterplay.
- Avoid: No scaling when Survivors leave or die.
- Avoid: Long waits between rounds with nothing to do.
- Clear win conditions and a round timer.
- Every Killer ability paired with a Survivor counter.
- Killer power or objectives scale with living Survivors.

## Case Study - Grow a Garden
- Can a new player complete buy, plant, collect, upgrade within two minutes with no tutorial screen?
- Does leaving the game earn the player something they will see on return?
- Is there a shared, visible timer that creates moments players gather for?
- Is randomness layered on top of a dependable base loop, with multipliers shown in game?
- Are status items visible to other players?
- Is anything you sell allowed to harm another player?

## Case Study - Instance Cleanup and Place Size
- Avoid: Keeping imported sources and editor saves in the place.
- Avoid: "Set aside" folders that nobody ever empties.
- Avoid: Deleting on a full-name grep only.
- Per-folder instance counts recorded weekly, client-replicated folders separately.
- No backup folders in the place; originals as attributes, copies on disk.
- A written deletion policy with the reference-proof procedure.

## Case Study - Jailbreak
- Avoid: Team imbalance with no cap or rebalance.
- Avoid: Robberies completed by a single client event.
- Avoid: No streaming plan for high-speed driving.
- Two sides with different verbs in one space.
- Timed, server-wide objectives that bring players together.
- Visible possession as progression; store sells flavour and capacity, not wins.

## Case Study - Murder Mystery 2
- Avoid: Role data replicated through teams, attributes or visible tools.
- Avoid: No grace period at round start.
- Avoid: Cosmetics that change hitboxes or reach.
- Three-line rules; rounds of a few minutes; 8 to 12 players.
- Private role delivery; grace period; full role reveal at round end.
- Hero mechanic for the weakest role.

## Case Study - Pet Simulator 99
- The core verb pays out in the first ten seconds; first hatch within two minutes.
- One long-term currency, plus per-world soft currencies if you have worlds.
- Rebirths unlock features rather than only resetting numbers.
- Trading opens only after a progress milestone.
- Title skeleton fixed; one bracketed tag rotates per update.
- Release slot fixed and announced.

## Case Study - Phone UI Overhaul
- Avoid: Testing on one mock viewport only.
- Avoid: Pixel offsets inside scale-sized frames.
- Avoid: Forgetting the top bar inset.
- One phone definition (touch plus short side) and one scale rule.
- Every screen has a phone arrangement or an explicit "fits as is" mark.
- Desktop values stored and restored exactly.

## Case Study - Rivals
- Avoid: Client-authoritative hits.
- Avoid: Long queues instead of instant pads.
- Avoid: No rematch flow.
- Duel starts within seconds of stepping on a pad.
- First-to-N rounds; rematch button; spectating.
- Server-validated hits; ping shown; abuse-tested.

## Case Study - Steal a Brainrot
- Does your title contain the core verb?
- Is the main shop visible to every player at once, so rare items create races?
- Do you show income as a rate?
- Is there a risk mechanic with a clear, visible timer and counterplay?
- Are new players protected from much richer players for their first sessions?
- Are all steals and purchases validated on the server?

## Case Study - The Strongest Battlegrounds
- Avoid: Client-side hit detection with no server validation.
- Avoid: Ultimates available on a timer instead of earned in combat.
- Avoid: Movesets that look different but play the same.
- Same baseline stats for all; kits differ.
- Four to five moves plus an earned ultimate per kit.
- Evasive or escape option against combos.

## Case Study - Tower Defense Simulator
- Avoid: Humanoid enemies at scale without simulation shortcuts.
- Avoid: Tower placement validated on the client.
- Avoid: Paid units with no free counterpart at similar power.
- Lobby place and match places with group teleports.
- Units with upgrade paths; free roster can clear standard content.
- Paid units are side-grades or niche; sandbox and cosmetics for whales.

## Cross-Game Patterns - Thumbnails Icons and Titles That Get Clicks
- Avoid: Changing the brand part of the title for each update, so returning players no longer recognise the game.
- Avoid: Long text on art that becomes unreadable at phone size, or sits under the player-count overlay at the bottom.
- Illustrated art that promises a look the game does not have; allowed for images, not for video thumbnails, and costly in first-session bounce.
- Title has a fixed brand and exactly one changing slot, with a dated change log.
- Icon is a face, readable at 50 pixels.
- Thumbnails share one template; key text is clear of the bottom edge.

## Post-Mortem - Building a Melee Action Game
- Obtain weapons of rising rarity, with luck multipliers stacking from several sources.
- Week 1: a vertical slice and a play-test cadence.
- The reference project shipped an enormous amount of content quickly because its pipelines were good and its verification was numeric. It lost time to scope churn, to verification debt, and to treating the place as its own backup system. The transferable lesson is that speed of building is no longer the bottleneck on Roblox; deciding, testing and releasing are. Plan those with the same care as the code.

## Teardown - +1 Speed Keyboard Escape
- Avoid: Client reports its own speed -> credit speed on the server from movement
- Avoid: Thin parts at high speed -> thicker collision, simpler geometry
- Avoid: Every cosmetic is expensive -> a ladder from tiny to premium
- Does the speed counter visibly grow in the first five seconds?
- Does higher speed change how the course plays?
- Is speed credited by the server from real movement?

## Teardown - Anime Vanguards
- Avoid: Summons without numeric odds -> show every outcome's odds before purchase, including modifiers.
- Avoid: A luck pass that hides its effect -> show the resulting odds while it is active.
- Avoid: Physics-driven enemies -> path interpolation is cheaper and deterministic.
- Odds shown for every paid random roll, with modifiers applied.
- Restricted players get non-random alternatives.
- Enemies move along data paths.

## Teardown - Apocalypse Rising 2
- Avoid: No loss on death -> survival loot means nothing without risk.
- Avoid: Big map without streaming -> phones run out of memory; stream from day one.
- Avoid: Zombies everywhere at once -> spawn them around players with a budget.
- Inventory drops on death and is server-owned.
- Gunfire and vehicles are audible at long range.
- Streaming on, with persistent landmarks.

## Teardown - Arsenal
- Avoid: Letting avatars change hitbox size -> morph to a fixed rig or use fixed hit volumes.
- Avoid: A rotation that gets weaker at the end -> the final weapon should be hard to use but satisfying.
- Avoid: No spawn protection in small maps -> new arrivals quit if they die instantly.
- Weapon ladder defined as data and advanced on validated kills.
- Fixed hitboxes for all players.
- Spawn protection and smart spawns.

## Teardown - BedWars
- Avoid: Selling abilities with no earn path -> add earn paths and a free rotation.
- Avoid: Laggy block placement -> place a ghost block instantly, confirm on the server.
- Avoid: One mode only -> reuse the ruleset across team sizes.
- Respawn gated by a defendable objective.
- Block placement predicted on client, owned by server.
- Melee has knockback, sound and flash.

## Teardown - Bee Swarm Simulator
- Avoid: Simulating every bee on the server -> server tracks outputs, clients animate bees
- Avoid: Depth shown all at once -> staged unlocks, quest arrows
- Avoid: Odds only on community wikis -> in-game odds panel
- Does the first gather-convert-spend loop finish inside a minute?
- Are bee or pet visuals client-side with server-owned outputs?
- Are random eggs and paid luck disclosed in game with odds summing to 100%?

## Teardown - Blade Ball
- Avoid: Server-time-only parry checks -> high-ping players never parry; accept timestamped input within a capped rewind.
- Avoid: No miss cooldown -> spam clicking beats timing; add a short lockout after a whiff.
- Avoid: Paid abilities with a slow free earn rate -> raise earn rates or rotate free abilities.
- Ball path owned by the server; clients interpolate.
- Parry uses timestamps with a capped rewind.
- Miss cooldown and autoclick checks in place.

## Teardown - Build A Boat For Treasure
- Avoid: Client-placed parts trusted -> server placement with budgets
- Avoid: Saving instances instead of data -> compact block lists
- Avoid: Ownership left to defaults -> set network ownership deliberately
- Can a new player launch something in the first minute?
- Is placement validated on the server with per-player budgets?
- Are builds saved as compact data with session locking?

## Teardown - Dandy's World
- Avoid: Many characters, many art styles -> one owner of style, one base shape, one trait each.
- Avoid: Characters with only stat differences -> each needs an ability that changes how you play the floor.
- Avoid: Skill checks that punish only the player who failed -> make the cost shared (noise), so the team cares and helps.
- One base character design with a trait system.
- Every playable character has a distinct ability.
- Skill check failure has a readable, shared cost.

## Teardown - Deepwoken
- Avoid: Permadeath with unreadable deaths -> every death needs a visible cause.
- Avoid: Wipes triggered from the client or by a crash -> wipe only after a server-confirmed death, saved atomically.
- Avoid: No combat-log rule -> players escape death by leaving; add a combat tag.
- Every attack has a readable wind-up and a punishable recovery.
- Parry, dodge and block windows validated on the server.
- Death cause shown clearly.

## Teardown - Driving Empire
- Avoid: Real car brands without a licence -> design original cars or secure the licence.
- Avoid: Streaming that cannot keep up -> stream ahead of fast vehicles.
- Avoid: Server-owned vehicle physics -> laggy steering; give the driver ownership and check on the server.
- Starter car feels good on the first corner on touch and gamepad.
- Driver owns physics; server checks speed and position.
- Streaming ahead of the driver.

## Teardown - Escape Tsunami for Brainrots
- Avoid: Client decides if the wave hit -> resolve the hit on the server
- Avoid: Waves with no warning -> countdown, sound, edge flash
- Avoid: Lucky blocks sold without odds -> odds panel from the same table
- Is the wave schedule derived from server time and identical across clients?
- Are carried and placed units clearly different in risk and in UI?
- Is every paid random source disclosed with odds summing to 100%?

## Teardown - Evade
- Avoid: Momentum that only works with a keyboard -> give touch players at least one top-tier technique.
- Avoid: Rubber-banding fast players -> measure legit top speed and log before you punish.
- Avoid: Smart enemies, flat movement -> invert it: simple chasers, deep movement.
- Movement has at least three stackable techniques.
- One top technique is easy on touch.
- Exploit thresholds come from measured legit speeds.

## Teardown - Fish It
- Avoid: Luck pass sold without numeric effect -> state the multiplier and show boosted odds
- Avoid: Client decides the catch -> roll on the server
- Avoid: AFK fishing with no limit -> diminishing AFK rate, idle checks
- First catch inside 30 seconds with no reading?
- Are all catch, mutation and luck rolls server-side?
- Does each luck product state its effect numerically and update displayed odds while active?

## Teardown - Fling Things and People
- Avoid: Unclamped velocities -> clamp and reset
- Avoid: No prop limits -> per-player caps, cleanup
- Avoid: Grabbing validated only on the client -> server distance checks
- Does the first grab happen within ten seconds?
- Are grabs and throws validated on the server for distance and rate?
- Are velocities clamped and props capped per player?

## Teardown - Funky Friday
- Avoid: Notes timed by frame deltas -> they drift; always read the song position.
- Avoid: No offset setting -> Bluetooth and phone players miss everything; add calibration.
- Avoid: Server judging every note -> latency ruins timing; judge on the client, validate results.
- Note scheduler reads the song's playback position.
- Audio preloaded before the countdown.
- Offset calibration available in settings.

## Teardown - Grace
- Avoid: Every entity uses the same counter -> give each a different verb so overlaps create choices.
- Avoid: Colour-only warnings -> add a shape, a sound and a screen position per threat.
- Avoid: One-frame checks for "don't look" -> use a cone and a short time window, or lag kills players unfairly.
- Each threat has one tell and one verb, and the verbs differ.
- At least one pair of threats interacts in a learnable way.
- Verb checks run on the server with latency tolerance.

## Teardown - Ink Game
- Avoid: Client decides who is eliminated -> server checks with tolerance
- Avoid: Heavy maps in 100-player servers -> simple arenas, streaming
- Avoid: Copying a show's logos or characters -> original visual identity
- Can a new player understand the first challenge from one sentence on screen?
- Are eliminations decided on the server with latency tolerance?
- Does the server hold frame rate with 100 players on mobile?

## Teardown - Jujutsu Shenanigans
- Avoid: VFX that never clear -> short lifetimes and value contrast; the next hit must be readable.
- Avoid: No hidden skill windows -> add one timing reward per character for the ceiling.
- Avoid: Server-only hit detection -> melee feels late; predict on the client.
- Every move has anticipation, impact and recovery frames.
- Heavy hits use hit-stop and scaled shake.
- One timing-based bonus per character.

## Teardown - Natural Disaster Survival
- Avoid: Unbounded physics debris -> batch, cap and clean up debris
- Avoid: Maps not fully cleaned up -> destroy the round folder each time
- Avoid: Client decides who survived -> server survival checks
- Is one round enough to learn the game?
- Are round state, disaster choice and survival decided on the server?
- Does memory stay flat across 50 rounds?

## Teardown - PLS DONATE
- Avoid: Unfiltered sign text -> filter every sign for every viewer
- Avoid: Counting the same donation twice -> idempotent records keyed by the platform's event id
- Avoid: Wheels or chance features tied to Robux -> no wagering; disclose any paid randomness
- Is every sign filtered before display?
- Is booth ownership server-side with cleanup on leave?
- Are donation records idempotent?

## Teardown - Phantom Forces
- Avoid: Default tools as guns -> build a viewmodel and camera system; feel is the product.
- Avoid: Server-only hit detection -> laggy players miss shots they clearly hit; detect on client, validate on server.
- Avoid: Client-only hit detection -> exploiters win; always validate distance, rate and line of sight.
- First five shots feel crisp: sound, recoil, hit marker.
- Weapon stats live in one data sheet.
- Hits are client-detected and server-validated.

## Teardown - Piggy
- Avoid: Big servers for an asymmetric horror game -> keep groups small so one hunter can matter.
- Avoid: Story only in the description -> put a short cutscene at each chapter start and end.
- Avoid: No bot hunter -> quiet servers never start a round; add one.
- Each map is an item-lock graph defined as data.
- One-slot (or tiny) inventory creates co-op routing.
- Bot fills the hunter role when needed.

## Teardown - Plants vs Brainrots
- Avoid: Parody of a famous brand in the title -> pick a distinct name from day one
- Avoid: Random packs without an odds panel -> disclose from the same table that rolls
- Avoid: Rebirth wipes everything -> keep a defence layer across resets
- Does the first enemy become the player's first unit inside 60 seconds?
- Is rebirth explained with a keep / reset panel?
- Do random packs or paid restocks show odds summing to 100%, gated by `PolicyService`?

## Teardown - Pressure
- Dark for its own sake -> keep the player's flashlight and the counter (locker, vent) readable; darkness should hide the threat, not the answer.
- Avoid: Warning sounds on the music bus -> put warnings on their own SoundGroup that the music slider cannot mute.
- Random rooms with no guaranteed hide spot -> validate every generated room for at least one reachable hide spot before the threat can spawn.
- Every threat has one audio tell and one counter, readable in the dark.
- Every generated room passes a hide-spot and route check on the server.
- Death screen explains the cause in-world.

## Teardown - Ride A Pet
- Avoid: Mount speed trusted from the client -> server-known max speed per pet
- Avoid: Eggs claimable by two players -> server claim with a lock
- Avoid: Heavy pet rigs -> light rigs, shared animations
- Does the first hatch change how fast you move?
- Are egg claims and hatches server-authoritative?
- Is mount speed checked against the server's record?

## Teardown - Sol's RNG
- Avoid: Client rolls -> server rolls only
- Avoid: Paid speed-ups treated as outside the rules -> disclose odds before any paid access to rolls
- Avoid: Display odds from a different table -> one table feeds both
- Is the first roll available within five seconds?
- Does every aura show its "1 in N" from the same table the server rolls from?
- Do modifiers update displayed odds live?

## Teardown - Steal An Egg
- Avoid: Speed trusted from the client -> store speed on the server; validate gates on grab
- Avoid: Theft with no counterplay -> grace window, lock timer, steal-back route
- Avoid: Separate display and roll tables for eggs -> one table feeds both
- Can a new player grab and hatch an egg inside 60 seconds without reading?
- Is speed a server-owned stat with sane per-second limits?
- Is every biome gate re-checked on the server when an egg is taken?

## Teardown - Tap Simulator REBORN
- Avoid: One remote per tap -> batch taps every interval
- Avoid: No server tap ceiling -> cap taps per second on the server
- Avoid: Luck passes without numbers -> state multipliers, live odds
- Does the first tap produce big, satisfying feedback?
- Are taps batched and capped on the server?
- Does every egg show odds, updated live while luck is active?

## Teardown - Tower of Hell
- Avoid: Sections with mismatched heights -> fixed height and attachments per section
- Avoid: Finish trusted from the client -> server height and time checks
- Avoid: One impossible section -> playtest each section alone and in sequence
- Is the first section easy enough to clear on the first try?
- Is every section a fixed-height module with defined entry and exit?
- Are finishes validated on the server?

## Teardown - Welcome to Bloxburg
- Avoid: A build tool without undo -> builders quit after one mistake; add undo and confirmations.
- Avoid: Furniture kits in mixed styles -> one palette and material set so any mix looks good.
- Avoid: Unversioned house saves -> every format change risks breaking old houses; version from day one.
- Build mode has snapping, previews, costs and undo.
- House data is compact, versioned and validated.
- Houses load progressively.

## Viral Game Anatomy - Hooks, Loops and Timing
- Avoid: Reskinning a hit with no twist -> one new verb or rule, visible in the thumbnail
- Avoid: A tutorial before the first action -> let the first tap, step or grab teach
- Avoid: Loss with no counterplay -> lock timers, grace periods, short rounds
- Can the core verb be understood from a 15-second clip?
- Is the twist one sentence and visible in the thumbnail?
- Does the first minute include the first reward and the first visible next goal?

## What Craft Looks Like on Roblox - Lessons from Top Studios
- Avoid: Copying the surface (theme, characters, names) -> copy the mechanism and invent your own world.
- Avoid: Adding polish before response -> fix input latency and feedback timing before adding effects.
- Avoid: Trusting the client to save time -> predict on the client, decide on the server, always.
- Every input has same-frame client feedback and a server decision.
- Every threat has one tell and one counter.
- Feedback scales with weight; comfort toggles exist.
