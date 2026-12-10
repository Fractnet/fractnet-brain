---
title: Roblox Server Data - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Server Data - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Global State and Live Config
- Avoid: Every server polling a data store config key every few seconds
- Avoid: Relying on MessagingService alone (Servers that miss a message stay wrong forever)
- Avoid: `SetAsync` for global records several servers write (Lost updates (two boosts bought, one counted))
- Tuning and flags in configs, with defaults in code and type checks.
- Kill switches for risky systems.
- Refresh policy decided per value (immediate vs boundary).

## HttpService and External APIs
- Avoid: Keys or webhook URLs in scripts (Leaked with the place file or any shared model)
- Avoid: One request per player event (500/min external limit hit fast (Open Cloud: separate 2500/min))
- Avoid: `GetAsync`/`PostAsync` without `pcall` (Script errors on any failure)
- Limits: 500 external requests/min per server; Open Cloud calls a separate 2500/min; Open Cloud `x-api-key` from `GetSecret`.
- HTTP enabled only where needed; all requests server-side.
- Secrets in the secrets store with tight domains; local secrets for Studio.

## Matchmaking Queues with MemoryStore
- Avoid: `ReserveServerAsync` + `ReservedServerAccessCode` per match (deprecated Oct 2026) (Old flow, extra yielding call) -> `HttpService:GenerateGUID(false)` as `TeleportOptions.ReservedServerId`
- Avoid: Every lobby runs the matcher -> Lease election
- Avoid: Cancel by trying to delete from the queue -> State in a hash map, validate on read
- Decided between built-in custom matchmaking and a queue, and wrote down why.
- Party is one ticket; party rating rule chosen.
- One leader per queue via a lease; ownership re-checked before reserving.

## MemoryStore Service
- Avoid: Treating it as durable (Data vanishes at TTL or on flush)
- Avoid: Long TTLs "just in case"
- Avoid: Reading big ranges often from every server (Request quota gone in seconds)
- Every write has the shortest sensible expiration.
- Processed items are explicitly removed.
- Reads are cached per server and staggered.

## Open Cloud APIs
- Avoid: Web panel publishing with no throttle (Open Cloud `publishMessage` shares the game's MessagingService limits)
- Avoid: One all-powerful key used everywhere (A leak exposes every game and permission)
- Avoid: Unthrottled scripts (Live saves throttled; 429s)
- Live announcements via `publishMessage` (best effort, ~1 KB); grants stored as pending data-store entries applied on join.
- Separate, minimal-scope keys per tool, experience-restricted, stored in a secret manager.
- Rate limiter in every script; 429 and `retry-after` handled.

## Parties and Group Teleports
- Avoid: `ReserveServerAsync` + `ReservedServerAccessCode`… -> One server-generated GUID as `TeleportOptions.ReservedServerId`…
- Avoid: Assuming one `TeleportAsync` moves the whole party -> It moves only players in this server; gather the rest
- Avoid: Two servers teleporting the same party to a public place without… -> Reserve, or reunite first then teleport once
- `PartyId` read on the server; changes handled between rounds.
- One `ReservedServerId` (server-generated GUID) per gather, stored server-side only.
- Gather record with short TTL; message plus manual rejoin for reliability.

## Reserved and Private Servers in Practice
- Avoid: `ReserveServerAsync` + `ReservedServerAccessCode` or `ShouldReserveServer` in new code (Deprecated flow (still works)) -> `TeleportOptions.ReservedServerId = HttpService:GenerateGUID(false)` + `TeleportAsync`
- Avoid: Treating `PrivateServerId ~= ""` as "player-owned" -> Check `PrivateServerOwnerId` too
- Avoid: Owner check on the client -> Server check every call
- Reserved servers created with a server-generated GUID in `TeleportOptions.ReservedServerId`.
- One `ServerKind` module; no ad-hoc checks.
- Private server price chosen with "permanent" in mind; free option considered.

## Server Browsers and Server Lists
- Avoid: Every server lists the registry -> One builder, everyone else reads a snapshot
- Avoid: Trusting a client-supplied `JobId` -> Join only what the server listed
- Avoid: Player names in the public listing -> Friends-only presence, counts not names
- A written reason for having a browser at all; Quick Join stays primary.
- Registry entries small, TTL 90 s, heartbeat 30 s, early write near full.
- One snapshot builder under a lease; compact rows under 30 KB; copies for hot reads.

## Server Shutdowns Soft Updates and Migration
- Avoid: No schema number in profiles -> Schema number plus guard
- Avoid: Rename a field in one release -> Expand then contract
- Avoid: Restarting the lobby before the match place -> Receiving side first; versioned contracts
- Every persisted record and cross-place payload has a version.
- Profile loader runs the schema guard; old builds never save newer data.
- Schema changes ship as expand, then contract.

## Session State Across Places
- Avoid: Carrying rewards or currency in teleport data -> Write them to the profile before leaving
- Avoid: Teleporting before the save committed -> `saveAndRelease` must succeed first
- Avoid: No reclaim path -> A failed teleport leaves the player with no profile loaded
- Every piece of carried state assigned to durable, transit or hint, in writing.
- Teleport data carries only a nonce and harmless hints.
- Source writes the envelope, saves and releases, then teleports.
