---
title: Roblox Game Design - Genre Playbooks Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Game Design - Genre Playbooks Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Genre Playbook - Battle Royale
- Avoid: Large lobby requirement at launch CCU.
- Avoid: Client-side zone damage.
- Avoid: Final circles in unreachable places.
- Lobby size and match length chosen for your real CCU.
- Lobby and match places; reserved servers; teleport failure handling.
- Server-owned zone with validated end points and timed damage checks.

## Genre Playbook - Battlegrounds and Arena Fighters
- Avoid: Server-only hit decision with no rewind -> Lag-compensated server checks, capped
- Avoid: Client-trusted hits -> Validate range, cooldown, state and target count
- Avoid: Infinite combos -> Hitstun decay, combo time cap, get-up invulnerability, breaker
- Every move defined in data with frame data, hitbox and damage.
- Two-client test with simulated latency (100 and 250 ms) for every character's combos.
- Hit validation and rate limits on every combat remote; fuzzed.

## Genre Playbook - Combat and RPG
- Avoid: Tuning damage without a TTK target -> TTK per enemy type per zone in the sheet
- Avoid: Health growth with no matching DPS source -> A visible DPS source per zone (gear, forge, upgrades)
- Avoid: Attacks without telegraphs -> 0.4 to 0.8 s telegraph, ground markers
- TTK targets per enemy type; health and DPS growth matched per zone.
- Every attack telegraphed; roles distinct in silhouette.
- Bosses short, open, retryable, with a recommended power number.

## Genre Playbook - Horror and Story
- Avoid: Constant jump scares -> Build, spike, release
- Avoid: Omniscient monster -> Senses, memory, search, give up
- Avoid: Unplayable darkness on phones -> Test at low quality; minimum light
- Structure chosen (chapter, round, roguelite, survival).
- Tension curve planned with explicit release beats.
- Monster rules learnable; signature sound; telegraphs.

## Genre Playbook - Naval and Open-Sea Adventure
- Avoid: Empty ocean. Long sails with nothing happening.
- Avoid: Physics waves that throw crew off decks.
- Avoid: Full buoyancy simulation for player ships.
- Something to stop for every 30 to 90 s of sailing.
- Arcade controller on a flat physics plane; visual waves on the client.
- Driver ownership with server speed and teleport checks.

## Genre Playbook - Obbies and Platformers
- Avoid: Hard jumps in the first 10 stages -> Comfortable band early; spikes later
- Avoid: Long stages without internal checkpoints -> Checkpoint before replaying more than about a minute
- Avoid: Kill bricks that look like platforms -> One consistent kill style
- Calibration course built; gaps designed in bands.
- Teach, test, twist for every new obstacle type.
- Sawtooth difficulty with breather stages.

## Genre Playbook - Open-World City and Crime Roleplay
- Avoid: Huge empty maps at low server sizes.
- Avoid: Client-reported robberies or arrests.
- Avoid: Police with no information or with perfect information.
- Server size and police cap chosen and tunable live.
- Wanted heat and alerts server-authoritative; markers show areas, not pinpoints, by default.
- Robberies are multi-step, timed and validated by position.

## Genre Playbook - Party and Minigame Collections
- Avoid: Long intermissions -> 10 to 20 s, with things to do
- Avoid: Eliminated players with nothing to do -> Spectator activities or ghost roles
- Avoid: Minigames hand-wired into the round loop -> One contract, one module per minigame
- Every minigame implements the contract; the manager handles teleports, rewards and saving.
- 10 or more minigames; recent-repeat avoidance in the picker.
- 100-round soak test in Studio: memory and connection count stable.

## Genre Playbook - Puzzle and Escape Rooms
- Avoid: Answers stored on the client -> Answers in server-only storage
- Avoid: No guess rate limit -> 5 attempts per 10 s per player
- Avoid: Pixel-hunting clues -> Interactables highlighted
- Every puzzle has three hint tiers and accepts all valid solutions.
- Answers and puzzle logic only on the server; guesses rate-limited and distance-checked.
- Group state synchronised; late joiners receive current state.

## Genre Playbook - RNG and Collection Games
- Avoid: Hand-typed "1 in N" that do not match the algorithm -> Derive displayed odds from the rolling code
- Avoid: Luck semantics undefined -> Document which tiers luck affects and how
- Avoid: No cap on rollable tier -> Progress-scaled caps
- Rolling algorithm chosen; real probabilities computed from it.
- Luck defined, stacked, capped and tested at maximum.
- Expected minutes per tier and p99 checked by simulation.

## Genre Playbook - Racing and Driving
- Avoid: Server-owned driven cars -> Driver owns the car; server owns idle cars
- Avoid: Detailed mesh collision on roads -> Simple, thick collision
- Avoid: Unlimited spawned cars -> One or two per player; despawn abandoned
- Driving feels good on keyboard, gamepad and touch; tested on a low-end phone at top speed.
- Network ownership set and reset on sit and leave.
- Speed, teleport and fly checks with reset responses; tuned against real physics glitches.

## Genre Playbook - Roleplay and Social Hangouts
- Avoid: A huge, empty map -> Dense story locations, vehicles, teleports
- Avoid: Goals forced on RP players -> Optional light systems
- Avoid: Client-side house locks -> Server enforcement and kick
- Map is a set of recognisable story locations within short travel.
- Expression tools: outfits, emotes, props, houses, vehicles, camera mode.
- Non-chat communication for everyone.

## Genre Playbook - Shooters FPS and TPS
- Avoid: Trusting the client's "I hit X" -> Server validation with capped rewind
- Avoid: Server-only raycasts at current positions -> Rewind by ping, capped
- Avoid: Damage computed on the client -> Server computes from weapon data
- TTK-by-range chart for every weapon; each class owns a range band.
- Hit validation with rewind, line of sight, fire rate and ammo on the server; abuse-tested.
- Two-client tests at 50, 150 and 250 ms simulated latency.

## Genre Playbook - Simulators
- Players stop at zone 3 to 5: Zone price outruns income; no new reason to push -> Re-price in minutes of income; add a visible reward per zone
- Late-game numbers meaningless: Uncapped multiplicative stacking -> Category caps; rebalance
- Inventory clutter on phones: No duplicate handling -> Fuse, salvage, auto-delete options
- Core verb feels good with no rewards attached.
- Collect/sell rhythm measured: seconds to fill, walk share of the cycle.
- Multipliers stacked by category with caps; breakdown visible to players.

## Genre Playbook - Social Deduction and Murder Mystery
- Avoid: Roles stored where clients can read them.
- Avoid: Role-specific effects replicated at round start.
- Avoid: No grace period: instant kills at spawn.
- Roles only sent privately; nothing role-revealing replicated.
- Round state in one server module with grace period and clear end reveal.
- Dead and spectator information separated.

## Genre Playbook - Sports
- Avoid: A plain unanchored ball, owned by whoever touched it last -> Possession model with server-decided flight
- Avoid: Replicating the ball's CFrame every frame -> One launch message per flight segment
- Avoid: 11v11 and 90-minute matches -> 3v3 to 6v6, 3 to 8 minutes
- Ball model chosen; contested touches decided on the server with fair grace windows.
- Two-client tests at 50, 150 and 250 ms for passing, shooting and stealing.
- Goal and out-of-bounds decisions server-side; no premature "GOAL" banners.

## Genre Playbook - Survival and Crafting
- Avoid: Persistent shared world as a first project -> Run-based or per-player bases first
- Avoid: World-space saved coordinates -> Plot-relative, grid-snapped, versioned
- Avoid: Loading a whole base in one frame -> Batched, nearest first
- Persistence model chosen and explained in-game ("your base saves; the world resets").
- Base save and load tested at the maximum piece count, including version migration.
- Load time and server memory measured with a full server of large bases.

## Genre Playbook - Tower Defense
- Avoid: Humanoid NPC enemies -> Data-driven enemies, client-rendered
- Avoid: One remote per enemy per frame -> Batched spawn/death events plus unreliable corrections
- Avoid: Scaling enemy *count* with players -> Scale *health*; keep count flat
- Match loop playable start to finish on a phone, with touch placement that is precise (snap, preview, confirm).
- Worst wave of the hardest mode measured: server frame time, bandwidth per player, client memory on a low-end device.
- Placement remote validates loadout, cash, caps, bounds, footprint and surface; fuzzed with bad inputs.

## Genre Playbook - Tycoons
- Avoid: Physical parts for every drop on the server -> Server income tick; client-only visual drops
- Avoid: Ten buttons visible at once -> One to three available, next to the last build
- Avoid: Payback rising sharply mid-chain -> Plot wait(k); smooth spikes with spectacle buttons
- First input is a free purchase that builds the first income source.
- Chain data in one module; prerequisites encode intended order.
- wait(k) plotted; early payback 10 to 60 s; spikes smoothed.

## Genre Playbook - Zombie and Wave Survival Co-op
- Avoid: Linear scaling with players. Four-player games become trivial or impossible.
- Avoid: All enemies spawned at once. Frame spikes and unfair deaths.
- Avoid: Instant death with long respawns. Players leave.
- Director with credit budget, enemy table, special waves and trickle release.
- Sublinear party scaling; global alive cap.
- Downed, revive, bleed-out, spectate.

## Onboarding by Genre - The First Five Minutes
- Avoid: Same tutorial template for every genre -> Start from the genre row above
- Avoid: Tutorial gate in a roleplay game -> Props and friends from second one
- Avoid: First combat at full strength -> A weak, owned first enemy
- The five-minute script table is written for this game.
- The genre's first-30-seconds action happens on time.
- The genre-specific risk has a named counter-measure.

## Simulator and RNG Genre Teardown
- Avoid: Copying features without measuring clocks -> Stopwatch log first, feature list second
- Avoid: Tearing down only on PC -> Phone first; most of the audience is there
- Avoid: Judging monetisation by price alone -> Map where each prompt sits in the loop and whether it interrupts
