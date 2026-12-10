---
title: Roblox NPC AI - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox NPC AI - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## AI Difficulty Tuning - Reaction Time, Aim Error and Fair Misses
- Avoid: Aiming at the live position -> Tracking lag from a history buffer
- Avoid: Fixed random spread -> Converging error with disturbances
- Avoid: Instant reaction -> 0.2 s minimum, distance-scaled detection
- Perception uses detection time, reaction time and tracking lag.
- Aim error converges, resets on disturbance and has a floor.
- First-shot misses and low-health mercy on easy and normal.

## Behaviour Trees Utility AI and State Machines for NPCs
- Avoid: Interrupts duplicated in every state -> Global transitions in a parent
- Avoid: No `exit` / `halt` clean-up -> Release everything acquired, on every exit path
- Avoid: `task.wait` inside a state or leaf -> Timestamps and per-tick checks
- Each NPC type mapped to the cheapest technique that expresses its design.
- Global interrupts (death, stagger, leash, zone change) handled once, above states.
- Every state or action releases what it acquired on exit, halt, death and despawn.

## Enemy Archetype Kit - Fodder, Tank, Ranged, Support and Exploder
- Avoid: Variety only in stats and meshes -> Five archetypes asking different questions
- Avoid: Tanks with health and nothing else -> Shield, stagger or weak point
- Avoid: Unidentifiable supports -> Silhouette, link beam, aura

## NPC AI and Behaviour
- Avoid: Brains every frame for all enemies -> 10 Hz, distance gating, staggering
- Avoid: No zone or leash rule -> Same-zone and leash checks
- Avoid: No attack tokens -> 2 attackers per target
- Perception ranges in config, with zone and leash rules.
- State machine with explicit return-home.
- Tokens limit simultaneous attackers and are always returned.

## Pathfinding
- Avoid: Default agent size for big NPCs -> Real radius and height per size class
- Avoid: Waiting on `MoveToFinished` forever -> Per-waypoint timeout
- Avoid: Ignoring `Blocked`, or recomputing for any block -> Recompute only if blocked index >= current waypoint
- Agent parameters match each NPC size class.
- Costs table includes danger labels and link labels.
- Follower has per-waypoint timeouts, stuck handling and blocked recompute.

## Pathfinding Edge Cases and Fallbacks
- Avoid: Pathing to the player's root position -> Goal resolver: project down, last grounded position, ring samples
- Avoid: Agent radius equal to the body -> Widest collidable part plus 0.5 to 1 stud
- Avoid: Velocity-only stuck detection -> Progress over a window
- Goals and starts resolved onto the floor; airborne targets use last grounded position.
- Agent parameters measured from the widest collidable part, with margin, per size class.
- Doors have `PassThrough` modifiers; spawned barriers trigger delayed recomputes.

## Ranged Enemy Tactics - Cover Points, Line of Sight and Peeking
- Avoid: Omniscient threat positions -> Score against perception memory
- Avoid: Cover that blocks gameplay raycasts -> `CanQuery`, `CanCollide`, `CanTouch` off
- Avoid: Evaluating every point every tick -> Spatial grid, few candidates, 1 to 2 s cadence
- Cover points authored with facing, height, peek sides and capacity.
- Points in a spatial grid; scoring uses perceived threats and raycasts with budget.
- Influence map adds danger from players and recent NPC deaths.

## Spawn Director - Credit Budgets and Player-Count Scaling
- Avoid: Per-pad timers -> One director with credits
- Avoid: Linear scaling with players -> Sub-linear earn rate, flat alive cap
- Avoid: Counting all players in the server -> Count active participants
- Roster priced in credits; earn rate, cap and alive cap in live config.
- Intensity tracked; build, peak and relax phases implemented.
- Scaling uses active participants, sub-linear, smoothed.

## Squad AI - Attack Tokens, Flanking and Attacker Limits
- Avoid: Flat token count -> Weighted costs and priority
- Avoid: Stealing after the telegraph -> Steal only uncommitted holders
- Avoid: Leaked tokens -> Release on every exit path, plus sweep
- Token budget per target with costs per attack type and context modifiers.
- Priority includes wait time; stealing limited to uncommitted holders.
- Coordinator assigns pinner, flanker, suppressor and waiter roles with hysteresis.

## Visual AI Debugging - State Labels, Path Lines and Perception Gizmos
- Avoid: Server-side neon debug parts -> Client adornments from a debug stream
- Avoid: Debug for all NPCs -> Nearest plus selected only
- Avoid: Records built for unwatched NPCs -> `isWatched` check first
- Debug records defined; brains publish only when watched.
- Unreliable channel, 4 to 5 Hz, size-capped records.
- Pooled adornments with a fixed colour language and legend.

## Wildlife and Ambient Creature AI - Passive, Neutral and Hostile
- Avoid: Server-owned birds and butterflies -> Client-only ambient tier
- Avoid: Humanoid per small animal -> CFrame movers and AnimationController
- Avoid: Whole map populated at all times -> Spawn by player proximity with caps
- Every creature assigned a tier; only gameplay-relevant ones are server-owned.
- Temperament data with alert tells and perception per species.
- Herd leader, contagious fear, pack tokens and territory leash.
