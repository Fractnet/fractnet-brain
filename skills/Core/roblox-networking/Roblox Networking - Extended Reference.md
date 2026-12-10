---
title: Roblox Networking - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Networking - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Client Prediction and Reconciliation for Combat
- Own animations, sounds and VFX start on input, never after a round trip.
- Every predicted action carries a sequence number; the server answers with the last processed one.
- Displayed resources = server value + unconfirmed predictions, recomputed on each answer.
- Server cooldowns have a small tolerance; cooldown ends are sent in server time.
- Rejections roll back quietly; rejection rates are measured.
- Rules (costs, cooldowns, shapes) live in one shared module.

## Client-Server Model
- Avoid: Client changes `leaderstats` or an attribute and expects the server to see it (Works for the player, reverts on rejoin, other players see old values) -> Send a request; the server changes it
- Avoid: Server reads a value the client wrote locally -> Keep authoritative values on the server only
- Avoid: Client computes damage and sends it -> Server computes damage from server-side stats
- Every value that grants power or currency is computed and stored on the server.
- No secrets in ReplicatedStorage, ReplicatedFirst, Workspace, StarterGui or StarterPlayer.
- Every remote handler validates type, value, context and rate before acting.

## Cross-Server Messaging
- Avoid: Using MessagingService as a database -> Store state; message to notify
- Avoid: One topic per player or item -> Few topics, route in payload
- Avoid: Publishing on every small change -> Aggregate per server every 30 to 60 s
- Message dropped
- Message duplicated
- Message late

## Instance Streaming
- Avoid: Turning streaming off "to fix bugs" -> Fix the client code; non-streamed big worlds crash phones
- Avoid: Persistent on many models -> Atomic for most; Persistent only for tiny essentials
- Avoid: Expecting Atomic in ReplicatedStorage -> Streaming settings apply to Workspace only
- Streaming on; properties chosen deliberately (radius, StreamOutBehavior, integrity mode, Improved behaviour).
- Interactable models set to Atomic; Persistent only where justified.
- No LocalScript indexes Workspace parts directly without a wait or a tag.

## Interest Management and Per-Player Replication
- Entities flicker in and out at range: Single radius -> Enter/leave hysteresis
- Ghost entities that never disappear: Despawn sent unreliably, or lost on teleport -> Reliable enter/leave; recompute after teleports
- Bandwidth grows with players squared: Broadcast inside a per-player loop -> Per-player batches of relevant entities only
- Each data kind has a channel chosen deliberately: streaming, owner-only, remote per player, or broadcast.
- Bandwidth estimated as entities x rate x bytes per relevant player, against a low tens of kbps target.
- Relevance sets use hysteresis; enter carries a snapshot; enter/leave are reliable.

## Network Ownership
- Avoid: Leaving boss NPCs on automatic ownership -> `SetNetworkOwner(nil)` after spawn
- Avoid: Prompts and ClickDetectors on unanchored parts -> Anchor them or server-own them; server distance check
- Avoid: `SetNetworkOwner` on anchored parts, or no way back to automatic -> Anchored parts are always server-owned…
- Every gameplay-critical unanchored object has a deliberate owner.
- No valuable interaction relies on client-owned Touched or prompt position alone.
- Vehicles assign the driver on sit and reset on exit, and ownership changes nowhere else (switches cause jitter).

## RemoteEvents RemoteFunctions and Unreliable Remotes
- Avoid: Budgeting remote traffic per remote instead of per client (About 500 client-to-server calls per second per client are shared by every remote of one type; a 30 Hz aim stream on a RemoteEvent delays that client's hit reports and purchases) -> Loss-tolerant streams on an UnreliableRemoteEvent (its own pool); hits, purchases and state on reliable RemoteEvents
- Avoid: `InvokeClient` for anything -> Event plus reply event with timeout
- Avoid: Identity, price or balance taken from the payload (Anyone pays as, or harms, another player; items for free) -> The caller is `OnServerEvent`'s first argument; the server reads price and balance
- Client send rates budgeted per client: about 500 calls per second shared by all remotes of one type (reliable and unreliable…
- All remotes created by the server, in one folder, from one list.
- No `InvokeClient` anywhere.

## Replication Rules
- Avoid: Client sets an attribute expecting the server to read it -> Remote request; server sets it
- Avoid: "Send current state on join" code duplicated per system -> Use attributes; late joiners get them automatically
- Avoid: Per-frame attribute writes -> Write on change, quantise, or use an unreliable remote
- Every client-to-server path is one of the exceptions above, and each has validation.
- Each piece of shared state has exactly one channel.
- Late joiners see correct state with no extra code (attributes, not one-off remotes, for persistent state).

## Snapshot Interpolation for Custom Replication
- Avoid: Setting position on receipt -> Interpolate at a delayed render time
- Avoid: Delay of one interval -> 2 to 3 intervals
- Avoid: Reliable remotes for snapshots -> Unreliable for state, reliable for events
- Server sends packed snapshots at a fixed rate with server timestamps.
- Snapshot `buffer` layout fixed per version (fresh buffers are zero-filled, offsets are 0-based bytes); the receiver decodes…
- Spawns, despawns and critical state on a reliable channel.

## Teleporting and Multi-Place Games
- Avoid: Client-side `Teleport()` -> Remote, validate, `TeleportAsync` on the server
- Avoid: `ReserveServerAsync` + `ReservedServerAccessCode` or… -> `TeleportOptions.ReservedServerId =…
- Avoid: Currency or rewards in teleport data -> Stores; teleport data for hints only
- All teleports are server-initiated through one `safeTeleport` helper.
- Reserved servers use `TeleportOptions.ReservedServerId` (a server-generated GUID); no `ReserveServerAsync` or…
- Teleport data contains no value; tickets live in MemoryStore or DataStore.
