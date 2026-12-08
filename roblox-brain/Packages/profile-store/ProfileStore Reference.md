---
title: ProfileStore Reference
last_reviewed: 2026-11-12
sources:
  - https://github.com/MadStudioRoblox/ProfileStore
  - https://madstudioroblox.github.io/ProfileStore/
  - https://madstudioroblox.github.io/ProfileStore/api/
  - https://madstudioroblox.github.io/ProfileStore/tutorial/
  - https://madstudioroblox.github.io/ProfileStore/datause/
tags:
  - roblox/packages
  - profile-store
  - reference
---

# ProfileStore Reference

> Navigation: [[roblox-brain/Packages/Packages|Packages]] | [[roblox-brain/Packages/profile-store/ProfileStore|Quick note]]

Read only the section needed for the current task.

## Fit and boundaries

ProfileStore is the supported successor to ProfileService. It provides cached profile data, periodic auto-saving, session locking, conflict resolution through DataStoreService and MessagingService, mock stores, and critical profile messaging.

It is primarily designed for one long-lived profile session per player. It is not designed for ordered leaderboards, rapidly written global state, or many servers repeatedly opening the same key for short writes.

## Core invariants

- A profile key has one active session owner.
- Start the same key only once on a server until its session ends.
- The server owns profile mutation and validation.
- Mutations save only while `Profile:IsActive()` is true and before `OnSessionEnd`.
- Critical mutations occur immediately after the active check without yielding.
- Profile data remains DataStore-serializable.
- Failed session starts do not become temporary writable profiles.
- Store names, keys, and schemas are durable contracts.

## Session lifecycle

Use this order:

1. Build the canonical key from the user ID.
2. Call `StartSessionAsync` once with a cancellation predicate.
3. Fail closed when it returns `nil`.
4. Call `AddUserId` for GDPR association.
5. Apply ordered schema migrations.
6. Call `Reconcile` for missing defaults.
7. Connect `OnSessionEnd` before exposing the profile.
8. Confirm the player remains in `Players` and the profile is active.
9. Store the profile in the service-owned map.
10. Call `EndSession` when the player leaves or ownership ends.

`OnSessionEnd` fires after the session is no longer writable. Clear local references and stop all mutations from that signal. Use `OnLastSave`, not `OnSessionEnd`, when a final-save transformation is genuinely required.

## Strict lifecycle example

```luau
--!strict

local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")

local ProfileStore = require(ServerScriptService.Packages.ProfileStore)

export type PlayerData = {
    schemaVersion: number,
    currency: number,
    inventory: { string },
}

local PROFILE_TEMPLATE: PlayerData = {
    schemaVersion = 1,
    currency = 0,
    inventory = {},
}

local playerStore = ProfileStore.New("PlayerData", PROFILE_TEMPLATE)
type Profile = typeof(playerStore:StartSessionAsync(`Player_0`))

local profiles: { [Player]: Profile } = {}

local function _loadProfile(player: Player): ()
    local profile = playerStore:StartSessionAsync(`Player_{player.UserId}`, {
        Cancel = function(): boolean
            return not player:IsDescendantOf(Players)
        end,
    })

    if not profile then
        player:Kick("Your data could not be loaded. Please rejoin.")
        return
    end

    profile:AddUserId(player.UserId)
    profile:Reconcile()

    profile.OnSessionEnd:Connect(function()
        profiles[player] = nil
        if player:IsDescendantOf(Players) then
            player:Kick("Your data session ended. Please rejoin.")
        end
    end)

    if not player:IsDescendantOf(Players) then
        profile:EndSession()
        return
    end

    if not profile:IsActive() then
        return
    end

    profiles[player] = profile
end

local function _endProfile(player: Player): ()
    local profile = profiles[player]
    profiles[player] = nil

    if profile then
        profile:EndSession()
    end
end

for _, player in Players:GetPlayers() do
    task.spawn(_loadProfile, player)
end

Players.PlayerAdded:Connect(_loadProfile)
Players.PlayerRemoving:Connect(_endProfile)
```

Adapt the require path, data type, key, and store name to the repository. Keep this lifecycle inside one server-owned persistence service.

## Start cancellation and conflict handling

`StartSessionAsync(key, params)` retries transient DataStore failures and resolves session conflicts. Use `params.Cancel` to stop when the session is no longer needed. Providing a cancel function makes the project responsible for deciding when to stop the request.

`{ Steal = true }` immediately overrides another session without allowing its final save. It bypasses dupe protection and is for controlled debugging only.

Starting a key already active on the same server is an error. A `nil` result means the session did not start and must be handled explicitly.

## Data safety and migrations

`Reconcile` recursively copies missing string-keyed values from the template. It ignores number keys and does not rename, remove, transform, validate, or version existing data.

Keep a schema version in `Profile.Data`. Apply ordered, idempotent migrations before exposing the profile, then reconcile defaults. Validate corrupted or legacy shapes explicitly.

Do not change a live store name or key format merely to deploy a schema update. That creates a new data namespace rather than migrating existing profiles.

## Saving and session end

Active profiles auto-save and save when `EndSession()` is called. Always end sessions when ownership ends; leaving them active causes unnecessary DataStore traffic and delays future owners.

`Profile:Save()` immediately spends an `UpdateAsync` request. Reserve it for justified critical moments such as durable developer-product state. It is not needed after ordinary currency, inventory, or settings mutations.

Check `ProfileStore.IsClosing` before beginning new operations during shutdown. Do not build a second periodic save loop around ProfileStore.

## Signals

- `OnSessionEnd` means the profile is no longer writable.
- `OnLastSave` runs during the final save and is the appropriate final-transformation boundary.
- `OnSave` and `OnAfterSave` support save-pipeline behavior and observation.
- `LastSavedData` represents the latest data confirmed saved and replaces ProfileService MetaTags verification patterns.

Do not place ordinary gameplay mutations inside save signals.

## Mock testing

`ProfileStore.Mock` uses an isolated in-memory store that is forgotten when the server ends. A live and mock store can independently use the same key.

- Select mock mode explicitly in the test environment.
- End every mock session.
- Never assume Studio automatically selects mock data.
- Test duplicate starts, cancellation while loading, session end, rejoin, migration, reconciliation, save failure, and shutdown.
- Keep production store names and keys out of tests that enable live Studio API access.

## Profile messaging

`MessageAsync(key, message)` durably queues a table for a profile whether or not its session is active. Delivery uses DataStore writes and MessagingService acceleration.

Use it only for critical information such as paid gifting. Each message consumes an `UpdateAsync` on the sender and another on the active receiver. Use MessagingService or MemoryStoreService for non-durable cross-server communication.

Handlers must be idempotent because durable operations can be retried. Persist receipt or message identifiers when duplicate application would grant value twice.

## Migration from ProfileService

ProfileStore can load ProfileService data when the same DataStore names and keys are preserved. Treat migration as a dedicated compatibility change:

1. Inventory the installed ProfileService version, wrappers, stores, scopes, keys, templates, MetaTags, GlobalUpdates, and mocks.
2. Preserve the existing DataStore namespace and key format.
3. Map `LoadProfileAsync` to `StartSessionAsync`, release listeners to `OnSessionEnd`, and `Release` to `EndSession`.
4. Replace MetaTags verification with `LastSavedData` where required.
5. Replace GlobalUpdates intentionally with profile messaging; do not dual-write casually.
6. Test existing production-shaped data in Studio with API access before release.
7. Roll out with monitoring and a recovery plan.

After ProfileStore messaging writes to a profile, returning to ProfileService may not remain compatible. Do not treat rollback as automatic.

## Review checklist

- The pinned ProfileStore source and repository wrapper were inspected.
- Store names, key formats, templates, and schemas are intentional.
- Each key has one session start and one active owner.
- Session starts have a cancellation policy and failures fail closed.
- User ID association, migrations, reconciliation, and `OnSessionEnd` are ordered correctly.
- Profiles are exposed only after player and activity checks.
- Critical mutations check activity and do not yield before writing.
- Every ownership exit calls `EndSession`.
- `Steal`, `Save`, and `MessageAsync` are used only for their documented exceptional cases.
- Mock tests cannot touch production data.
- Leaderboards and fast global state use a more appropriate Roblox service.
