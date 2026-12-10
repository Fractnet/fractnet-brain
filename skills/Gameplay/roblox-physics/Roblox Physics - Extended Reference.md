---
title: Roblox Physics - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Physics - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Aircraft and Flight Models
- Avoid: Realistic model with no assists -> Assists, mouse-aim, auto-throttle on touch
- Avoid: Lift at the centre of mass only -> Tail force or weathervane torque
- Avoid: Lift sign wrong -> Debug arrows, flip cross product
- Tier chosen for the design (travel versus core flight).
- Arcade: bank, speed-pitch trade, auto-level.
- Tier 2: `K` from cruise speed, stall speed computed, tail stability, damping, assists.

## Boats Buoyancy and Water
- Avoid: Light hull in terrain water plus float points -> Make the hull sink on its own, or drop the float points
- Avoid: Same drag in all directions -> Side drag 10 to 20 times forward drag
- Avoid: No depth clamp -> `maxDepth` clamp
- Chosen engine buoyancy or float points per boat type, with a reason.
- `k` computed from mass, gravity, point count and draft; bob frequency checked.
- Damping ratio 0.5 to 0.7; depth clamp set.

## Cars with Constraints - Suspension Steering and Drive
- Avoid: Mesh tyre with Hull collision -> Plain cylinder collider, mesh as massless visual
- Avoid: Body panels with mass -> `Massless = true` on all visuals, mass in a low root
- Avoid: Spring numbers guessed -> Compute from frequency and damping ratio (section 3)
- Chosen family (constraint or raycast) for a stated reason.
- One corner built and mirrored; constraint axes checked with visualisation.
- Spring stiffness, damping and free length computed from mass, frequency and damping ratio.

## Centre of Mass, Anti-Flip and Self-Righting
- Avoid: Raising friction to stop sliding -> Cap lateral grip at high slip; widen track
- Avoid: Always-on strong AlignOrientation -> Gentle on ground, stronger only in air
- Avoid: Airborne helper left on at landing -> Disable once two wheels are grounded
- CoM debug sphere checked after every model change.
- Anti-roll per axle, stiffness tuned below spring rate.
- Airborne stabiliser only while no wheels are grounded; air control on input.

## Choosing a Car Chassis - Raycast Suspension vs Constraint Builds vs Community Kits
- Avoid: Shipping the legacy hinge-surface car -> Constraint or raycast car
- Avoid: Constraint wheels for a 200 studs/s racer -> Raycast
- Avoid: Raycast car root with default friction -> Friction 0 on the root collider
- Chassis type chosen with the decision guide and the reason written down.
- Raycast car: root friction 0, rounded collider, chosen mass, massless visuals.
- Spring numbers derived from frequency and damping ratio.

## Custom Character Controllers
- Avoid: Asking the server before moving -> Act on client, validate on server
- Avoid: Forked PlayerModule -> Layer on top
- Avoid: Direct WalkSpeed writes from many systems -> Multiplier stack
- Controller states explicit; `Locked` absorbs external control.
- Stamina has regen delay and exhausted lockout; bar always readable.
- Coyote time and jump buffer present.

## Destruction and Fracture
- Avoid: Server-side debris for cosmetic breaks -> Client-only debris (technique A)
- Avoid: One welded assembly for the whole building -> Anchored chunks + adjacency graph
- Avoid: Default explosion joint breaking -> `DestroyJointRadiusPercent = 0`, server damage
- Each breakable classified: cosmetic, structural, terrain or sandbox.
- Cosmetic breaks are client-only with pooled debris.
- Structural breaks: server-owned, pre-fractured or queued runtime fracture, connectivity checked.

## Engine, Gearbox and Torque Curve Model for Arcade Cars
- Avoid: Engine integrates its own RPM and drives the wheels -> Derive RPM from road speed, clamp at idle
- Avoid: No shift hysteresis -> Downshift threshold well below upshift
- Avoid: `MotorMaxTorque` set to a huge number -> Torque from the curve, scaled per chassis mass
- Engine spec is a data module per car; top speed of top gear equals design top speed.
- RPM derived from forward speed and clamped to idle and redline.
- Auto gearbox has hysteresis and a short torque cut on shift.

## Grabs, Carries and Throws - Moving Players Safely
- Avoid: Weld without ownership change -> Root priority plus `SetNetworkOwner(grabber)`
- Avoid: Victim still controlling movement -> PlatformStand, input off, massless
- Avoid: Release misses an exit path -> Single guarded release on every path
- Server validates range, states, zones, immunity and team rules before grabbing.
- Victim neutralised, massless, non-colliding with the grabber; grabber is assembly root and owner.
- Release restores everything, returns ownership, runs once, with a max duration.

## Mover Constraints and Physics Controllers
- Avoid: No force limit -> `ForceLimitsEnabled` + mass-scaled `MaxForce`
- Avoid: Vector-mode dash -> Plane mode, Y free
- Avoid: Mover without attachment -> Assert `Attachment0` exists and is parented
- Every mover has an attachment, a force limit and a guaranteed cleanup path (timer, death, unequip).
- Player movers run on the player's client; NPC movers on the server with server ownership.
- Dashes use Plane mode and agree with the Humanoid.

## Multi-Seat Vehicles - Driver, Passenger and Gunner Roles
- Avoid: Two VehicleSeats -> One VehicleSeat, all others Seat
- Avoid: Ownership by auto-assignment -> Explicit ownership to driver, server when empty
- Avoid: Server drives the turret servo -> Client-side visual aim, server-side hits
- One VehicleSeat; seats carry `Role`, `ExitAttachment`, optional `Locked`.
- Ownership changes only on driver-seat occupancy.
- Entry via prompt with server validation.

## Physics Assemblies and Constraints
- Avoid: Anchoring two parts of a welded prop -> Anchor only the root
- Avoid: Large welded prop on a character -> `Massless = true` on the prop or raise `RootPriority` on the root
- Avoid: Setting `Position` on welded children -> `PivotTo` the model
- Every moving gameplay object has a known owner, and the owner is the server when the outcome matters.
- Props welded to characters are Massless.
- Collision groups registered once at startup, under 32 per world, with a written group matrix.

## Projectiles and Ballistics
- Avoid: Unanchored part plus `Touched` for bullets -> Simulated point with swept casts
- Avoid: Client tells the server who it hit, no checks -> Validate origin, time, line of sight, plausibility
- Avoid: Server-only hit decision for fast bullets -> Lag compensation with a cap, or checked client claims
- Fast projectiles are simulated points with swept casts.
- Closed-form motion from launch data; one shared module for client and server.
- Shooter predicts; server validates and decides damage; others replay cosmetically.

## Racing AI on a Racing Line - Spline Following and Rubber-Banding
- Avoid: Evaluating the spline every frame -> Bake samples once
- Avoid: Global nearest-point search -> Windowed search around last index
- Avoid: Fixed lookahead -> Lookahead scales with speed
- Racing line authored on the ideal line, baked with distance, curvature and half-width.
- Windowed progress tracking; global reset after respawn.
- Pure-pursuit steering with speed-scaled lookahead.

## Rides and Attractions - Roller Coasters, Ziplines, Elevators and Cable Cars
- Avoid: Tweening an anchored platform on the server -> Server-owned physics mover
- Avoid: Replicating the coaster pose every frame -> Shared clock, local pose
- Avoid: Using `os.time()` or `tick()` for ride time -> `workspace:GetServerTimeNow()`
- Each ride's driver chosen: clock, server physics, or rider client.
- Schedules stored as `DepartAt` server time; speed profile is a shared pure function.
- Standing rides are unanchored, server-owned, with limits and sized force.

## Ropes Chains and Soft Bodies
- Avoid: Expecting RopeConstraint to collide or wrap -> Accept it, or visual verlet with collision
- Avoid: Negative WinchSpeed to reel out -> Positive speed, change `WinchTarget` (Docs)
- Avoid: Winch force below weight -> `WinchForce > mass * g` with headroom
- Each rope or soft thing classified: physics (carries load) or visual (client only).
- RopeConstraint uses: restitution chosen, winch force above weight, explicit ownership.
- Physical chains: few fat links, matched masses, no self-collision, limits on.

## Standing on Moving Vehicles and Platforms - Keeping Players Glued
- Avoid: Tweening an anchored platform players stand on -> Constraint-driven unanchored platform, or relative carry
- Avoid: Elevator on automatic ownership -> `SetNetworkOwner(nil)`
- Avoid: Fast descent -> Cap speed and ramp; keep acceleration well below gravity
- Each platform classified by speed and built with the matching mover.
- No anchored CFrame-animated surfaces under walking players (or relative carry is in place).
- Platforms server-owned; servo force sized for a full load.

## Steering Geometry and Arcade Drifting - Ackermann, Slip and Grip Tuning
- Avoid: Same angle on both front wheels in a constraint car -> Ackermann with `amount` 0.6 to 1
- Avoid: Full lock at all speeds -> Speed-sensitive lock plus steering rate limit
- Avoid: Lateral grip as `-sideVelocity * k` with no cap -> Slip-angle curve capped by `mu * load`
- Ackermann (or deliberate parallel) chosen per car type.
- Lock falls with speed; steering angle rate-limited.
- Tyre curve with peak and slide segments, scaled by load.

## Vehicle Controls on Phone and Gamepad - Input Actions for Throttle and Steer
- Avoid: Throttle and brake on one stick axis on gamepad -> Separate `Direction1D` actions on R2 and L2
- Avoid: Default thumbstick and jump visible while driving -> Hide touch controls on sit, restore on exit
- Avoid: Reading actions only in `StateChanged` -> Poll `GetState()` every frame
- Decided: default `VehicleSeat` floats, or a Driving `InputContext`.
- Throttle, brake, steer, handbrake, exit bound for keyboard, gamepad and touch.
- Context enabled on sit and disabled on exit and death.

## Vehicle Damage, Repair and Wreck States
- Avoid: Damage from client Touched -> Server delta-v sampling
- Avoid: No immunity after server teleports -> `DamageImmuneUntil` attribute
- Avoid: Unlimited detached parts -> Per-car and global debris caps
- Health, State and zones are server-written attributes; clients render effects from them.
- Collision damage from server-side velocity deltas, with immunity after server moves.
- Panel detachment capped and cleaned up.

## Vehicle Ownership and Anti-Exploit - Server-Checked Driving
- Avoid: Parked cars on automatic ownership -> Server-owned or anchored
- Avoid: Kicking on one bad sample -> Strike counter, revoke ownership first
- Avoid: Server boost pads flag the driver -> Call `allow` before any server-caused acceleration
- Parked and spawned-empty cars are server-owned or anchored.
- Ownership re-set after every unanchor.
- Validator tracks every driven car with strikes and server-granted allowances.

## Vehicle Spawner and Garage - Spawn, Ownership, Despawn and Limits
- Avoid: Templates in ReplicatedStorage -> ServerStorage, clone on spawn
- Avoid: Client sends spawn position -> Server picks a clear pad
- Avoid: Spawning inside the ground or another car -> Bounding box offset and overlap check
- Remote takes a short string id; rate-limited; validated against the profile.
- One active car per player and a server-wide cap.
- Clear-pad check with `GetPartBoundsInBox`; spawn offset above the pad.

## Vehicles and StreamingEnabled - Atomic Models and Streaming Ahead of the Driver
- Avoid: Car models left Nonatomic -> `Atomic`; driver's car `PersistentPerPlayer`
- Avoid: Every car Persistent -> Persistent per driver only
- Avoid: Default radii for a 200 studs/s racer -> Size min radius from speed; persistent road collider
- All vehicle templates `Atomic`; driver added as persistent player on sit, removed on exit.
- `StreamingMinRadius` sized against top speed and tested on a low-end phone.
- Main road network has a guaranteed collider.
