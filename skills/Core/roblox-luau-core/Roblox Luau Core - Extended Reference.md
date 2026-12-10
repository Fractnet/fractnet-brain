---
title: Roblox Luau Core - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Luau Core - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Advanced Types - Generics and Type Functions
- "Type is too wide" after filling an empty table: Unannotated `{}` literal -> Annotate at creation
- `{ Sword }` rejected where `{ Item }` expected: Mutable containers are invariant -> Generic parameter plus projection, or read-only contract
- Generic result is `unknown`: Nothing to infer `T` from -> Annotate the argument, or pass an explicit typed value
- Empty tables that will be filled are annotated at creation.
- Generic helpers take capabilities (callbacks) instead of needing bounds.
- Generic containers have a public method type and a private field type, with one audited cast.

## Big Numbers Precision and Formatting
- Daily bonus does nothing for late-game players: Fixed reward added below precision -> Scale rewards with progress
- Balance becomes NaN, profile will not save: Overflow to `inf`, then `inf - inf` -> Clamp and `isfinite` checks before save
- Conveyor stops far from spawn: Per-frame step below float32 gap -> Position from start plus velocity times time; stay near origin
- Every stored number has a known container type and that container's limit is above its design maximum.
- No timestamps, IDs or big values pass through `Vector3`, `CFrame` or other float32 containers.
- Moving things far from the origin compute position from time, not per-frame steps.

## Buffers and Binary Data
- Edits to a buffer after sending it never show on the other side: A buffer passed through a remote or bindable arrives as a copy; identity is not kept -> Treat each received buffer as a new value; send again after changes
- "out of bounds" errors: Offsets start at 0; wrong size; writer did not grow -> Growable writer; size checks
- Values garbled after a format change: No version byte -> Version first; branch on read
- Layout written down against the buffer rules: fixed size, created zero-filled, 0-based byte offsets, out-of-range reads and…
- Every format starts with a version byte and has a round-trip test.
- Writer and reader live together and mirror each other.

## Building a Signal Library
- Handler runs after `Disconnect`: Deferred call queued before disconnect, not re-checked -> Check `Connected` when the deferred call runs
- New listener fires in the same event that created it: In-place append during iteration -> Copy-on-write or snapshot
- One erroring handler stops all others: Inline dispatch -> Runner thread or `task.spawn`
- Handler order is guaranteed and documented.
- Disconnect and connect during fire have defined, tested behaviour.
- Handlers run isolated from each other's errors and yields without allocating per call in the common case.

## CollectionService Patterns
- Pre-placed objects do nothing: Only connected to the added signal -> Iterate `GetTagged` too
- Behaviour runs twice on one object: Non-idempotent setup -> Track active instances
- Memory grows as player explores: Streaming cycles leak per-instance state -> Complete cleanup on removed
- Each tag has one module that binds it, on the side that owns the behaviour.
- Removed-signal connected, `GetTagged` iterated, setup idempotent.
- Cleanup releases connections, effects and table entries.

## Cookbook - Data and Saving
- Avoid: `SetAsync` for player saves.
- Avoid: Treating `nil` from `GetAsync` as a load failure, or a thrown error as a new player.
- Avoid: Saving after a failed load.
- Every DataStore call is in `pcall` with bounded retries.
- Data carries a `version` and a migration chain.
- Saves use `UpdateAsync` and respect ownership.

## Cookbook - Math CFrame and Vectors
- Avoid: `.Unit` on a zero vector, `acos` without clamping: NaN that spreads.
- Avoid: Positive Z used as forward.
- Avoid: Fixed lerp alphas per frame.
- Every function guards zero-length vectors.
- Smoothing uses `1 - exp(-k * dt)` or a spring.
- Field of view checks compare against a precomputed cosine.

## Cookbook - Players and Characters
- Avoid: Assuming a character, humanoid or root part exists without waiting for it.
- Avoid: Caching character parts across respawns.
- Avoid: Trusting client-side character properties (`WalkSpeed`, `Health` set locally) as server truth.
- Every `PlayerAdded` handler also loops `GetPlayers()`.
- Every `CharacterAdded` handler also handles an existing character.
- Every `WaitForChild` that may never resolve has a timeout.

## Cookbook - Remotes and Networking
- Avoid: Typing remote parameters as concrete types and skipping runtime checks.
- Avoid: Sending prices, damage, rewards or durations from the client.
- Avoid: Using `InvokeClient` for gameplay.
- All remotes listed in one server script.
- Every handler: rate limit, type checks, range checks, then logic.
- No client-supplied numbers that change economy or combat outcomes.

## Cookbook - Tables Strings and Time
- Avoid: Assignment instead of copy; shallow copy where a deep copy was needed.
- Avoid: Random comparators in `table.sort`.
- Avoid: Forward iteration with `table.remove`.
- Config tables are deep-frozen.
- Random picks run on the server with `Random` objects.
- Number formatting truncates near tier boundaries.

## Cookbook - UI
- Avoid: `ResetOnSpawn` left on for menus.
- Avoid: `MouseButton1Click` instead of `Activated`.
- Avoid: Tweens that are never cancelled, fighting each other.
- One `LocalScript` boots the UI from `StarterPlayerScripts`.
- All buttons use `Activated` and work with gamepad selection.
- Panels open and close through one manager.

## Curves in Luau - Paths Beams and Motion
- Avoid: Uniform Catmull-Rom on uneven points -> Centripetal (`ALPHA = 0.5`)
- Avoid: One piece per `t` step -> `sampleEven` by arc length
- Avoid: `CFrame.lookAt` with world up on a 3D track -> Rotation-minimising up vectors
- Designer paths use centripetal Catmull-Rom converted to Bezier segments.
- Anything placed along a path is spaced by arc length.
- Orientations along 3D paths come from rotation-minimising frames, banking added on purpose.

## Custom Schedulers and Coroutine Patterns
- All timers stall for seconds: A callback yielded inside the inline `pcall` -> Callbacks never yield; spawn their slow work
- Job runs twice through the same code, or skips: An engine-yielded thread was resumed manually -> Yield token check; never resume engine-yielded threads
- Server freezes under load: Fixed-step loop without a step cap -> Clamp steps per frame, drop backlog
- There is a written reason (count, pause, ordering, tests) for each custom scheduler.
- One engine connection drives each scheduler.
- Callbacks run by your scheduler must not yield, and the module says so.

## Dot and Cross Products in Gameplay
- Backstabs register as side hits on slopes or jumps: Vertical component in the offset -> Flatten before the dot
- NPC shivers when facing its target: Turning by sign only, overshooting -> `atan2(cross, dot)` and clamp the step
- Missile circles the target forever: Turning circle larger than the miss distance -> Stop steering when range rate turns positive, or raise turn rate
- Facing tests are done from the victim's frame and flattened for ground combat.
- Angle thresholds are precomputed cosines; no `acos` in hot paths.
- Signed angles use `atan2(cross, dot)`.

## Error Handling - pcall xpcall and Promise Patterns
- `pcall` returned true but an error printed: Error in a spawned thread or handler -> Report back from the thread
- Tracebacks point at the logging code: Trace taken after unwinding -> `xpcall` with a trace handler
- Messages with stacked `Script:line:` prefixes: Rethrow with default level -> `error(err, 0)` or wrap in a structured error
- Errors from spawned threads are reported back, not assumed caught.
- `xpcall` with a small, non-yielding trace handler at every catching boundary.
- Rethrows use level 0 or structured errors with `cause`.

## Error Handling and Retries
- Player data wiped after an outage: Load failure treated as "new player" -> Distinguish failure from empty; kick or retry
- Bugs never appear in logs: Broad `pcall` around logic -> Wrap only fallible calls; log failures
- DataStore throttling cascades: Immediate retries in a loop -> Backoff with jitter; attempt cap
- Every web-backed call is wrapped and its failure has a defined outcome.
- Retries: capped, exponential, jittered, idempotent, re-validated after waits.
- No broad `pcall` around game logic; bugs fail loudly.

## Events Signals and Connections
- Memory grows per round or per spawn: Short-lived object connected to a long-lived signal -> Disconnect on teardown; cleanup bag
- Handler runs for a destroyed object: Deferred events queued before destroy -> Validate at the top of handlers
- One-shot logic runs twice: `Connect` + self-disconnect under Deferred -> `Once`
- Per-character `Heartbeat` connections disconnected on death or `CharacterRemoving`; per-player tables cleared on `PlayerRemoving`.
- The place runs with `SignalBehavior = Deferred` during development.
- Every connection to a signal that outlives its owner is stored and disconnected.

## Functions Closures and Upvalues
- Recursive function errors "attempt to call a nil value (global ...)": `local f = function` used for recursion -> `local function f`
- Every button prints the same name: Shared outer variable captured -> Per-iteration local
- Input handler does nothing after respawn: Captured old character -> Read `player.Character` at call time
- Recursive functions use `local function`.
- Handlers read current state, not state captured at script start.
- No closures or threads created per object per frame.

## Instances Attributes and Tags
- A system silently stops working after content is added: Name collision found the wrong child -> Separate folders; `IsA` checks; reserved-name list
- `Size is not a valid member` style confusion: Child named like a property -> `FindFirstChild`
- "Infinite yield possible" on client: Wrong name, never created, or streamed out -> Fix the path; timeout; streaming-aware design
- Configure, then parent.
- `Destroy` objects you are done with; pools use `Parent = nil` intentionally.
- Lookups that expect a class check `IsA`.

## Interpolation Easing and Curves Math
- Damage negative past max range: Unclamped remap -> Clamp `t` before shaping
- Button press feels laggy: In or InOut easing on a response -> Out easing for player-triggered motion
- Long slides overshoot badly: Back overshoot scales with distance -> Smaller overshoot or a spring
- Every tunable curve is `invLerp, clamp, shape, lerp`, with its shape named in config.
- Engine easing is sampled with `TweenService:GetValue` before you rely on its exact shape.
- Out easing for responses, In for exits, InOut only for unchained moves.

## Intersection and Collision Math
- Zone does not notice a player who stood still: `Touched` for zones -> Poll point-in-shape tests
- Cursor flies to the horizon: Ray almost parallel to the plane -> Cap distance; ignore near-parallel rays
- Rays through box faces miss randomly: `0 * inf` NaN in the slab test -> Explicit parallel branch
- Each collision check names its shape (point, sphere, cylinder, box, capsule, polygon) and uses the matching test.
- Zones are polled with containment tests, not `Touched`.
- Ray tests handle parallel rays and origins inside the shape.

## Luau Garbage Collection and the Memory Model
- Memory bottoms rise each round: References held after objects end -> Remove entries on end-of-life events
- Weak cache never empties: Value references key (no ephemerons) -> Store ids, pass keys in
- Leak disappears after a fixed delay: Timers or delayed threads holding closures -> Owner-scoped cancellation
- Hot loops avoid creating tables, closures, strings and CFrames per item.
- Every module-level table keyed by players or instances has a removal path.
- No weak-table value references its key.

## Luau Language Essentials
- `attempt to call a nil value (global 'x')` on a rare path: Local function used above its declaration -> Reorder or forward-declare; run a use-before-definition scan
- Script refuses to compile after adding one line: 200 active locals in the main chunk -> Split into modules; group in tables; wrap new code in a function
- `if count then` always true: `0` is truthy -> Compare explicitly
- Every file starts with `--!strict` (new code) or at least `--!nonstrict`.
- No globals except intentional `_G`/`shared` (and prefer neither).
- No deprecated `wait`/`spawn`/`delay`/`tick`.

## Luau Performance Patterns with Benchmarks
- Benchmark shows 0 ns/op: Work optimised away -> Store results in a sink; use the index as input
- Results flip between runs: Noise; single run -> Median of several rounds; alternate order
- "Optimised" code slower in game than in bench: Bench ignored GC; ran on desktop -> Check heap delta; profile on device
- Hot spot found in the MicroProfiler before touching code.
- Benchmarks use warm-up, several rounds, a median, a sink and a heap delta.
- Per-frame cost computed as cost x count x rate, on the target device.

## Luau Performance and Native Codegen
- Steady frame cost grows with object count: Connection per object -> One shared loop
- Periodic hitches: GC from per-frame allocations -> Reuse tables; fewer closures/threads
- Whole codebase slower than expected: `getfenv`/`setfenv`/`loadstring` disable imports/inlining -> Remove them
- Hot spots identified in the MicroProfiler/Script Profiler before optimizing.
- Per-frame code: no new tables, closures, threads or strings per object.
- Systems run at the lowest frequency that feels right, staggered.

## Luau Type System and Strict Mode
- Avoid: Trusting typed remote handlers. Symptom: server errors or exploits from wrong argument types despite "typed" code.
- Avoid: Casting to silence errors. Symptom: a renamed child breaks at runtime with no warning.
- Avoid: Strict modules on top of untyped foundations.
- `--!strict` on every new file; team agrees on the solver per place.
- Remote handlers take `unknown` and narrow; no trust in annotations.
- `IsA` before `::`; no `:: any ::` chains.

## Math Vectors and CFrames
- Part disappears / huge coordinates: NaN from `.Unit` of zero or divide by zero -> Guard magnitude; validate inputs
- Rotation off by a lot: Degrees passed where radians expected -> `math.rad`
- Object spins around the wrong axis: Multiplication order (local vs world) -> `cf * rot` local; rebuild for world
- Angles in radians in code; degrees only at the UI/config boundary.
- Every normalization guards against zero length.
- Per-frame smoothing uses `dt`.

## Metatables and OOP - When and When Not
- Methods missing after a save/load, remote or Bindable: Arguments copied, metatable dropped -> Plain data at boundaries; rebuild objects
- Subclass explosion: Inheritance for variation -> Composition + data rows
- Change events miss nested writes: `__newindex` proxy only sees top level -> Explicit mutation functions
- Shared objects live in required ModuleScripts; requires are one-way (cyclic require hangs), and no bindable crossings.
- Saved and networked state is plain data, not class instances.
- Singletons are modules, not classes.

## Module Design and Dependency Injection
- Tests need Play mode and real DataStores: Services reach out for engine services -> Inject narrow adapters
- Daily reward bugs only appear at midnight: `os.time()` called directly -> Inject `now`
- "Requested module was required recursively" or a hang: Top-level require cycle -> Container with cycle report, events, or extraction
- Utilities and config are required directly; services get dependencies injected.
- Each consumer depends on a narrow type with only the functions it calls.
- Time, randomness and engine services are injected where logic depends on them.

## Module Scripts and Requiring
- Edits to a module have no effect in a test: Cached require in the same VM or a separate command-bar VM -> Clone-require; restart the test
- Server and client "share" a module table but values differ: Each side runs its own copy -> Use remotes or attributes
- Boot hangs on the client: Module top level yields on a missing instance -> No yields at load; `start()` phase
- One entry Script per side; modules with `init`/`start`.
- No yields at module top level.
- No cycles; shared dependencies extracted.

## Parallel Luau and Actors
- No speed-up: All scripts in one Actor, or no `desynchronize` -> Many Actors; `ConnectParallel`
- "not safe in parallel" errors: Writing instances in a parallel phase -> `task.synchronize()` first
- Registry empty inside workers: Per-Actor module copies -> DataModel lookups, SharedTable, or messages
- Profiled first; the hot spot is compute or queries, not instance writes.
- Work split by logical unit across many Actors.
- Requires at load time; no requires in parallel.

## Rotations Angles and Quaternions
- Turret spins the long way round: Raw difference of angles -> `deltaAngle` with wrapping
- Turret flickers between limits: Target on the wrap boundary -> Hysteresis at limits
- Camera flips looking straight up: Pitch reaching 90 degrees, readback from CFrame -> Scalar yaw and pitch, clamp under 90
- Angles stored as scalars are wrapped on write; differences use `deltaAngle`.
- Camera state is scalar yaw and pitch; pitch is clamped below 90 degrees.
- Rate-limited turning uses axis-angle with the correct world or local order.

## Script Types and Run Context
- LocalScript does nothing: In Workspace or ReplicatedStorage -> Starter containers, or a Client-context Script in ReplicatedStorage
- Client code runs twice: Client-context `Script` in a Starter container -> LocalScript there, or move to ReplicatedStorage
- Input handlers multiply after respawns: Character/GUI scripts re-run; old connections leaked -> Disconnect on removal; `ResetOnSpawn = false` for persistent UI
- One server entry Script, one client entry; everything else in modules.
- No scripts inside Workspace models unless they are distributed assets with explicit `RunContext`.
- Starter containers contain only LocalScripts.

## Serialization Formats for Saves and Networking
- Items in slot 3 vanish after rejoin: Sparse numeric keys changed shape through JSON -> String keys or dense arrays only
- Dictionary keyed by UserId loses entries: Numeric keys on a boundary -> `tostring(userId)` keys
- Balance stops increasing at a large value: `f32` or a value past 2^53 -> `f64`, or a big-number representation
- Every table crossing a boundary is either a dense array or a string-keyed record.
- No NaN, infinity, functions, metatables or Instances reach a serializer; a validation pass runs before saving.
- Numeric dictionary keys are converted to strings.

## Strings Patterns and Formatting
- Search fails on names with `.` or `-`: Pattern magic -> `find(s, text, 1, true)`
- Garbled last character: `sub` cut a multi-byte character -> `utf8.offset`
- `0.30000000000000004` on screen: Raw `tostring` -> `string.format` / formatter
- Literal searches use plain mode.
- Length limits count code points, not bytes, where users see them.
- Numbers shown to players go through formatters.

## Tables Metatables and OOP
- `#list` wrong after removal: `list[i] = nil` created a hole -> `table.remove` or swap-remove
- `invalid order function for sorting` live only: Comparator uses `<=` or no tie-break -> Strict comparator with tie-breaker
- Config values change mid-game: Shared table mutated through a reference -> Freeze config; clone before modifying
- Arrays have no holes; dictionaries are iterated, not measured.
- Sort comparators are strict with explicit tie-breaks.
- Shared config is deep-frozen.

## Task Library Coroutines and Yielding
- Client freezes on an action: Unbounded loop without yield -> Cap attempts; yield; check targets exist
- Errors vanish: `coroutine.resume` result ignored -> Use `task.spawn`, or check `ok, err`
- Timer drifts or fires late: Deprecated `wait`/`delay` throttling -> `task.*`
- No `wait`, `spawn`, `delay`, `tick` in the codebase.
- Every loop is bounded or yields each iteration.
- Per-frame work uses the correct RunService event and is disconnectable.

## Text Filtering - TextService for Names, Signs and Messages
- Avoid: showing the raw string when the filter call errors.
- Avoid: filtering on the client or trusting text the client says it already filtered.
- Avoid: using `GetNonChatStringForUserAsync` for text the whole server sees.
- Every player-written string another player can see goes through `TextService:FilterStringAsync` on the server.
- Public text uses `Enum.TextFilterContext.PublicChat` and `GetNonChatStringForBroadcastAsync`.
- Single-viewer text uses `GetNonChatStringForUserAsync(viewerUserId)` and is shown only to that viewer.
