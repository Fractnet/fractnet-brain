---
title: Roblox Data - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Data - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Data Loss Prevention and Recovery
- Avoid: Assuming every write is a version (Only the first write per key per UTC hour is kept as a backup)
- Avoid: Restoring with `SetAsync` while the player is online
- Avoid: Restoring ordered stores from version history (They have none; rebuild from profiles)
- Outside tools use an Open Cloud key scoped to this experience and store (entry list/read/update), ideally IP-restricted.
- Failed load never leads to a save; "new" only when the read succeeded and returned nil.
- Studio access is off on the live game or fully guarded (test key, simulator, side systems obey).

## Data Schema Design and Migrations
- Avoid: Sharing one `DEFAULT` table between players (Every new player edits the same table; data bleeds between players)
- Avoid: Array holes or mixed keys (Fields silently dropped or turned into strings)
- Avoid: Saving `Vector3`/`CFrame` directly (Write fails with 104 every time)
- `Schema` integer on every profile, `CURRENT_SCHEMA` in code.
- Ordered, deterministic, non-yielding steps; never edited after release.
- Newer schema refused on load.

## DataStore Fundamentals
- Avoid: Key name over 50 characters, or a value over 4 MB serialized (The write errors every time for that key) -> Short keys like `Player_{UserId}`; measure `#HttpService:JSONEncode(data)`
- Avoid: `GetAsync` then `SetAsync` for player data -> `UpdateAsync` plus session locking
- Avoid: Treating a `nil` load result after an error as "new player" (A player's whole save replaced by defaults) -> Distinguish "no data" from "call failed" (Data Loss Prevention and Recovery)
- Transform handles `nil` (new key), never yields, may run more than once, returns `nil` to cancel; keys at most 50 characters.
- Every data store call is in `pcall`, with transient-error retry and backoff.
- Player data is written only through one module, with `UpdateAsync` and a session lock.

## Moving Data Out of a Play Session
- Runtime GUI "saved" but gone after Stop: Edited inside the Client model -> Export through a bridge, rebuild in Edit
- `HttpService` errors on the client: Requests are server-only -> Remote to the server, server posts
- Export silently truncated: Large single payload -> Chunk and reassemble
- Know which data model each tool call runs in.
- Studio-only export remote with an `IsStudio` guard.
- Payloads chunked; receiver reassembles and validates labels.

## OrderedDataStores and Leaderboards
- Avoid: Writing on every score change. Symptom: throttling warnings and dropped writes at peak.
- Avoid: Using the board as the source of truth. Symptom: scores cannot be corrected after an exploit or rollback.
- Avoid: Storing huge numbers directly. Symptom: errors or wrong ordering for big values.
- Ordered stores are indexes; the profile is the truth.
- Writes on an interval and on leave, only for loaded profiles, only when changed.
- Reads cached per server, staggered, with a fallback display.

## Player Privacy and Data Deletion
- Avoid: No templates and nobody reads the daily message (Requests pile up unprocessed; compliance risk)
- Avoid: Templates for the main store only (Leaderboards, settings, old `_vN` stores still hold the data)
- Avoid: Webhook without a secret (Anyone can trigger deletions)
- Inventory of every store, key pattern and external system that holds user ids.
- Deletion templates for every standard and ordered key pattern, including old stores.
- Templates tested end to end with a dummy account.

## Resetting One Player's Data Safely
- Reset did nothing: Player was online; session save wrote the old data back -> Kick, wait for lock release, then remove
- Some progress survived: A second store or key format missed -> Find every store and key format in code
- Old data came back on next join: Legacy migration read an old store -> Check the load path for legacy reads
- Stores and key formats listed from code, including legacy reads.
- Player kicked from all servers; session lock released.
- Current values dumped to disk before removal.

## Saving Correctly - Autosave and BindToClose
- Avoid: No `BindToClose`
- Avoid: Saving players one by one in `BindToClose` (Large servers time out; the last players lose data)
- Avoid: Not waiting for `PlayerRemoving` saves in `BindToClose` (Last player in an emptying server loses progress)
- Save on: autosave (staggered), leave (with release), shutdown (parallel, with a deadline), purchases.
- Autosave interval below the lease.
- No save path exists for a profile that failed to load.

## Schema Migrations - Worked Case Studies
- Avoid: Step reads a nested field without checking the parent exists -> `MigrateUtil.tbl` everywhere; fixture profiles with missing fields
- Avoid: Date-based condition inside a step -> Gate on schema only
- Avoid: Delete before copy when splitting keys -> Copy first, delete in a later release
- Every step pure, non-yielding, total over all historical shapes.
- Anything taken away leaves a `MigrationLog` entry.
- Paid value never shrinks in a migration.

## Serial-Numbered Limited Items - Atomic Counters
- Avoid: `GetAsync` then `SetAsync` for the counter -> `UpdateAsync` transform
- Avoid: MemoryStore as the counter -> DataStore authority; MemoryStore mirror only
- Avoid: No idempotency id -> `PurchaseId` or deterministic mint id
- Counter in a DataStore key updated only with `UpdateAsync`; supply enforced inside the transform.
- Every mint has a stable idempotency id; recent ids stored with the counter.
- Serial record per serial with owner and history; inventory agrees.

## Session Locking and Profile Libraries
- Items duplicated after teleports: No lease, or saves not fenced -> Search for `SetAsync` / unfenced `UpdateAsync` on player keys
- "Progress saved on another server" messages in normal play: Two servers both loaded the key (version-only guard) -> Add a lease
- Players cannot rejoin for ~1 to 5 minutes after a server crash: Lease length -> Expected; shorten the lease or show a countdown
- Lease written and checked inside the same `UpdateAsync` as the data.
- Every save is fenced by a per-session token; "lost" stops all writes.
- Autosave interval is shorter than the lease and renews it.

## Trading Systems Without Duplication
- Avoid: Client sends the offer list at confirm -> Server-owned offers, intents only
- Avoid: No version counter -> Version on every edit; ready and confirm carry it
- Avoid: Trade lock not checked by fusion or sell -> One inventory consume function checks the lock
- Scope chosen; premium currency not tradeable.
- Server-owned offers; edits bump a version; ready and confirm carry it.
- Countdown before confirm; any edit cancels it.

## Procedure: datastore safety

### Procedure
1. Find every writer. Grep for `GetDataStore`, `SetAsync`, `UpdateAsync`, `IncrementAsync`, `RemoveAsync`. Player data must be written by exactly one module. Every other writer (admin tools, support tools, trading, gifts) is a finding unless it goes through that module and respects the lock.

2. Wrap every call. Every data store call runs in `pcall` with bounded retries, exponential backoff with jitter, and no retry on permanent errors. Never retry throttled calls in a tight loop. Check `GetRequestBudgetForRequestType` before non-urgent bursts.

3. Use `UpdateAsync` with a lease. Not `GetAsync` then `SetAsync`. Inside the same `UpdateAsync` transform:
   - read the lease (owner job id, session token, `ExpiresAt` from `os.time()`),
   - refuse if another live session owns it,
   - write the data and renew the lease.
   Fence every save with the per-session token so a server that lost its lease stops writing. Leases shorter than about 30 seconds are unsafe because of clock skew. The reference project used a 90 second lease renewed every 30 seconds, with 6 claim attempts over 7.5 seconds before giving up (measured). Never yield inside the transform: compute first, then call. Pass `keyInfo:GetUserIds()` and `keyInfo:GetMetadata()` through, or they vanish.

4. Separate the three load outcomes. Load returns `ready`, `locked` or `failed`. "New player" means the read succeeded and returned nil. A thrown error is never a new player. A profile that did not reach `ready` has no save path at all: kick with a clear message (the reference project's choice) or play on defaults that never save (the docs sample). Never save defaults over real data.

5. Autosave correctly.
   - Interval shorter than the lease; clamp it to at most a third of the lease. The vault's example uses 120 seconds clamped to `lease / 3`.
   - Stagger per player so every server does not write in the same second.
   - Gate on a dirty flag; never save on every coin pickup.
   - Budget: each save costs from the server budget (60 + 40 per player per minute) and the experience budget, and a key has a write throughput cap of about 4 MB per minute (Roblox docs, as of October 2026). Values are capped at 4,194,304 characters per key.

6. Save on leave and shutdown.
   - `PlayerRemoving`: save immediately with lease release; do not yield before the save.
   - `BindToClose`: save all players in parallel with a deadline, and wait for in-flight leave-saves. The server waits at most 30 seconds (Roblox docs). In Studio, do not hold `BindToClose` open (every Stop then takes about 25 seconds); Studio stop is not a test of shutdown saving.

7. Version the schema.
   - A `Schema` integer on every profile and `CURRENT_SCHEMA` in code.
   - Ordered, deterministic, non-yielding migration steps that are never edited after release.
   - Refuse to load a newer schema than the server knows (rolling updates and rollbacks otherwise destroy new fields).
   - Reconcile additive defaults from a template copied per player (never one shared `DEFAULT` table).
   - Convert engine types at the boundary (`Vector3` and `CFrame` cannot be saved); keep arrays dense; store enums by name; never store NaN or infinity.
   - Give every item a stable unique id; never equip by array index.
   - Measure size with `#HttpService:JSONEncode(profile)` and cap growing lists.

8. Make purchases idempotent.
   - Exactly one `ProcessReceipt` assignment in the codebase.
   - Wait for the profile; return `NotProcessedYet` if it cannot be saved.
   - Record the grant and the `PurchaseId` together, in the same key, in the same write.
   - Return `PurchaseGranted` only after a confirmed save.
   - Keep the receipt list bounded and keep it across resets. Run one-off side effects (announcements, analytics) only after the durable save, once.
   - Gifts and cross-profile grants go through a ledger claimed with `UpdateAsync`.

9. Protect live data from Studio. Either keep Studio API access off on the live experience, or route Studio to a test key or test store. Fuzzers and migration tests never touch live keys.

10. Plan recovery. Take a snapshot before any release that touches data code. Know that per-key version history exists but versions older than 30 days after being superseded are gone. Never restore with `SetAsync` while the player is online; restores respect leases. Verify saves with an uncached read (`UseCache = false`).

### Hard rules
- No `SetAsync` for player profiles.
- No save path for a profile that failed to load.
- No yield inside an `UpdateAsync` transform.
- No grant without recording the `PurchaseId` in the same write.
- No shared default tables between players.

### Checks before finishing
- [ ] One module writes player data; all writers respect the lock.
- [ ] Lease checked and renewed inside the data's `UpdateAsync`; saves fenced.
- [ ] `ready` / `locked` / `failed` are distinct; failed never saves.
- [ ] Autosave staggered, dirty-gated, shorter than the lease.
- [ ] Leave save releases the lease; `BindToClose` saves in parallel with a deadline.
- [ ] Schema versioned; newer schema refused; migrations unit-tested on real historical shapes.
- [ ] Receipts idempotent; `PurchaseGranted` only after a confirmed save.
- [ ] Studio cannot reach live keys.
- [ ] Snapshot step in the release plan.
