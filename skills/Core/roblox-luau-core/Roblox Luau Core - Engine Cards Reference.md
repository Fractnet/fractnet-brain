---
title: Roblox Luau Core - Engine Cards Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Luau Core - Engine Cards Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Animator - Engine Reference Card
- Avoid: calling `LoadAnimation` every time an attack plays.
- Avoid: loading before the rig is in Workspace.
- Avoid: reading `Length` right after loading.
- One Animator per rig, created on the server, under the Humanoid or AnimationController.
- Tracks loaded once and reused; cleanup hooked to `Ended`.
- Priorities set deliberately so attacks override locomotion.

## BadgeService - Engine Reference Card
- Avoid: awarding from a LocalScript. Symptom: the award fails; fire a validated remote and award on the server.
- Avoid: calling `UserHasBadgeAsync` once per badge for a big achievement list.
- Avoid: awarding without `pcall`. Symptom: a network failure errors the script and the reward logic after it never runs.
- Awards happen on the server, after the triggering action is validated, inside `pcall` with a retry.
- Ownership read once per player join in a batch call, then cached for the session.
- Achievement progress saved in a data store; badges mirror it.

## BasePart - Engine Reference Card
- Avoid: expecting Touched when a script sets CFrame into another part.
- Avoid: two anchored parts as a trigger pair.
- Avoid: setting velocity from a LocalScript on a server-owned part.
- Decide anchored versus simulated, then set network ownership for player-driven assemblies.
- Use spatial queries (GetPartsInPart) for precise overlap checks.
- Keep sizes within 0.001-2048 studs.

## BillboardGui - Engine Reference Card
- Avoid: sizing a nametag with Offset only.
- Avoid: leaving `MaxDistance` infinite on hundreds of labels.
- Avoid: buttons on a SurfaceGui parented in Workspace.
- `Adornee`, `Size` (scale for stud size), and `StudsOffset` chosen deliberately.
- Finite `MaxDistance` on every repeated world label.
- Interactive world UI lives in StarterGui with `Adornee`, `Active` true and `CanQuery` true on the part.

## Camera - Engine Reference Card
- Avoid: setting `camera.CFrame` while CameraType is still Custom.
- Avoid: forgetting Focus on a Scriptable camera.
- Avoid: placing GUI with WorldToViewportPoint.
- Get the camera from Workspace.CurrentCamera, never a child named Camera.
- Set CameraType to Scriptable before scripting CFrame, and restore Custom plus CameraSubject afterwards.
- Pick the Screen or Viewport variant to match your GUI inset setting.

## CollectionService - Engine Reference Card
- Avoid: connecting only `GetInstanceAddedSignal`.
- Avoid: skipping cleanup on removal. Symptom: connections and tables leak after tagged objects are destroyed; disconnect in the…
- Avoid: mixing client and server tagging on one instance.
- Each tag system handles existing instances, new instances and removed instances.
- Per-instance state is keyed by the instance and cleared on removal.
- Gameplay-relevant tags are applied on the server.

## ContextActionService - Engine Reference Card
- Avoid: handlers that end without a return value when other systems share the key.
- Avoid: naming actions after keys ("KeyH").
- Avoid: binding without a matching `UnbindAction` on context exit.
- Bind on context enter, unbind on context exit (LocalToolEquipped / LocalToolUnequipped pair).
- Explicit `Sink` or `Pass` returned from every handler.
- Touch buttons customised through GetButton, SetTitle, SetImage, SetPosition.

## DataStoreService - Engine Reference Card
- Avoid: `SetAsync` for data that several servers may touch.
- Avoid: yielding or doing side effects inside the `UpdateAsync` callback.
- Avoid: confirming a save with a plain `GetAsync`.
- Every read and write wrapped in `pcall`, retried with backoff, and checked against `GetRequestBudgetForRequestType` in hot paths.
- Player data saved with `UpdateAsync` plus a session lock, on leave and in `game:BindToClose`.
- Keys, names and scopes 50 characters or less; values sized with `#HttpService:JSONEncode(v)`.

## GuiService - Engine Reference Card
- Avoid: building new gamepad groups with `AddSelectionParent`.
- Avoid: opening a menu on gamepad without setting `SelectedObject`.
- Avoid: placing HUD buttons under the top bar by hand-tuned offsets.
- Every modal menu sets `SelectedObject` on open and clears it on close.
- HUD layout respects `TopbarInset` or `ScreenInsets`.
- Text size, transparency and motion read from the player preference properties.

## HttpService - Engine Reference Card
- Avoid: putting API keys in script source.
- Avoid: one request per player per event.
- Avoid: `GetAsync` when you need status codes.
- Every request in `pcall` with backoff, using `RequestAsync` and checking `StatusCode`.
- Credentials kept in the secrets store; nothing secret printed or sent to clients.
- External and Open Cloud request rates budgeted separately per server.

## Humanoid - Engine Reference Card
- Avoid: freezing players with WalkSpeed = 0 as a security gate.
- Avoid: TakeDamage when you mean to bypass shields.
- Avoid: Humanoid:LoadAnimation in new code.
- Apply damage and health changes on the server.
- Use Animator:LoadAnimation and ApplyDescriptionAsync.
- Set BreakJointsOnDeath false for ragdolls.

## Instance - Engine Reference Card
- Avoid: indexing children directly in LocalScripts.
- Avoid: keeping references after Destroy.
- Avoid: parenting first, then setting many properties.
- Parent new instances last.
- Use WaitForChild with a timeout where absence is possible.
- Clean up with Destroy and clear references; hook Destroying for teardown.

## MarketplaceService - Engine Reference Card
- Avoid: granting developer products from `PromptProductPurchaseFinished`.
- Avoid: setting `ProcessReceipt` in more than one script.
- Avoid: leaving `ProcessReceipt` unset while selling products.
- One receipt path: `ProcessReceipt` or `BindReceiptHandler`, keyed by `PurchaseId` for idempotent grants.
- Persist the grant (UpdateAsync) before returning Processed / PurchaseGranted.
- Every `...Async` call wrapped in `pcall`.

## MemoryStoreService - Engine Reference Card
- Avoid: treating a memory store as permanent storage.
- Avoid: reading a queue without calling `RemoveAsync`.
- Avoid: `ReadAsync` with the default `waitTimeout` in a loop you need to stop.
- Every call in `pcall` with backoff; throttling and quota errors are expected under load.
- Expirations set as short as possible on every write.
- Queue consumers remove items with the read id after finishing the work.

## MessagingService - Engine Reference Card
- Avoid: one global topic that every server publishes to.
- Avoid: sending whole tables of player data.
- Avoid: features that break when a message never arrives.
- Every publish and subscribe in `pcall`, with retry for subscriptions at server start.
- Payloads encoded and measured; under 1 kB, with an id or `Sent` check to drop duplicates and stale messages.
- Per-minute send and receive budget estimated at peak server count.

## Model - Engine Reference Card
- Avoid: SetPrimaryPartCFrame in new code.
- Avoid: Model:MoveTo when exact placement matters.
- Avoid: MoveTo without a PrimaryPart. Symptom: an unpredictable root part is used; set PrimaryPart first.
- Set PrimaryPart (or WorldPivot) deliberately for every movable model.
- Move with PivotTo and read with GetPivot.
- Scale with ScaleTo rather than resizing parts by hand.

## ParticleEmitter - Engine Reference Card
- Avoid: copying Studio-tuned values into `Instance.new` emitters without setting `LightInfluence`.
- Avoid: `Rate` above 400 or `Lifetime` above 20.
- Avoid: toggling `Enabled` for a one-shot hit.
- Bursts via `Emit`, sustained effects via `Rate`; budgets stay under 400/s per emitter.
- `LightInfluence`, `LightEmission` and `Brightness` set explicitly in scripts.
- Emitters cleaned up after `Lifetime.Max` with `Debris` or a delayed `Destroy`.

## PathfindingService - Engine Reference Card
- Avoid: computing a path without pcall. Symptom: a thrown error stops the NPC script; wrap `ComputeAsync` and check `Status`.
- Avoid: calling `MoveTo` on the final waypoint only.
- Avoid: ignoring `Blocked`. Symptom: NPCs walk into doors or debris that appeared after the compute; recompute when the blocked…
- One Path per agent, created with parameters that match the rig size.
- Waypoint loop handles Jump and custom Label actions.
- Blocked handling, timeout fallback and a give-up rule are in place.

## PhysicsService - Engine Reference Card
- Avoid: calling `CollisionGroupSetCollidable` before the group exists.
- Avoid: unregistering a group that still has parts.
- Avoid: renaming a group and expecting parts to follow.
- Groups defined in the Studio editor, with names kept in one shared constants module.
- New scripts call the `workspace:` (WorldRoot) versions.
- Collision rules set from server Scripts only.

## Player - Engine Reference Card
- Avoid: reading `player.Character` once at the top of a LocalScript.
- Avoid: keying saves by Name or DisplayName.
- Avoid: calling LoadCharacter or IsInGroup in new code.
- Connect CharacterAdded first, then handle a character that already exists.
- Use UserId for saves, bans and lookups.
- Wrap yielding group calls in pcall and cache them per session.

## Players - Engine Reference Card
- Avoid: using LocalPlayer in a server Script.
- Avoid: calling name and ID lookups without pcall.
- Avoid: connecting PlayerAdded only after slow setup.
- Connect PlayerAdded, then run the handler for everyone already in GetPlayers().
- Look up purchasers with GetPlayerByUserId and handle nil.
- Wrap every Async lookup in pcall and cache results.

## ProximityPrompt - Engine Reference Card
- Avoid: granting items straight from `Triggered` with no checks.
- Avoid: parenting a prompt to a Model with no PrimaryPart.
- Avoid: several AlwaysShow prompts on one key.
- ActionText and ObjectText read clearly and are localized.
- Server-side handler validates distance, state and cooldown.
- HoldDuration used for anything costly or destructive.

## RemoteEvent - Engine Reference Card
- Avoid: trusting arguments from `FireServer`.
- Avoid: `InvokeClient` for anything important.
- Avoid: full state over an `UnreliableRemoteEvent`.
- One server handler per remote, validating type, range and rate for each argument.
- `RemoteEvent` for state changes, `UnreliableRemoteEvent` for replaceable cosmetic or positional updates, `RemoteFunction` only for client-to-server requests that need an answer.
- Per-player rate limiting on every client-to-server remote.

## RunService - Engine Reference Card
- Avoid: heavy work inside PreRender or BindToRenderStep.
- Avoid: writing new code against RenderStepped or Stepped.
- Avoid: passing `Enum.RenderPriority.Camera` without `.Value`.
- Each per-frame job sits in the right phase: visuals in PreRender, forces in PreSimulation, game logic in Heartbeat.
- Every connection and render-step name is stored and cleaned up.
- Frame-rate independent math multiplies by the passed delta time.

## ScrollingFrame - Engine Reference Card
- Avoid: leaving the default `CanvasSize` scale on the automatic axis.
- Avoid: `ScrollingDirection` left on `XY` for a vertical list.
- Avoid: thousands of rows each as a live instance.
- One axis per list: `ScrollingDirection` and `AutomaticCanvasSize` both set to that axis.
- `CanvasSize` zeroed on automatic axes, or computed on manual ones.
- Long lists virtualised; padding via `UIPadding` so the first and last rows are not flush.

## SoundService - Engine Reference Card
- Avoid: reading `Sound.TimeLength` right after setting `SoundId`.
- Avoid: setting `MinDistance`, `MaxDistance` or `Pitch` in new code.
- Avoid: `AudioPlayer.AssetId` in new code.
- Global mood set once: `AmbientReverb`, `RolloffScale`, `RespectFilteringEnabled` left on.
- UI clicks through `PlayLocalSound`; world sounds parented to parts or attachments.
- Every `AudioPlayer` wired to an `AudioEmitter` or `AudioDeviceOutput`, and listeners placed deliberately.

## TeleportService - Engine Reference Card
- Avoid: calling `TeleportAsync` from a LocalScript.
- Avoid: new code built on `ReserveServerAsync` access codes.
- Avoid: setting both `ReservedServerId` and `ServerInstanceId`.
- Server owns every teleport; clients only request through a validated RemoteEvent.
- `TeleportAsync` wrapped in `pcall`, plus a `TeleportInitFailed` retry with backoff.
- Reserved servers keyed by a stored GUID in `ReservedServerId`.

## Terrain - Engine Reference Card
- Avoid: passing a resolution other than 4.
- Avoid: unaligned `Region3` boxes for `ReadVoxels` or `ReplaceMaterial`.
- Avoid: one giant `WriteVoxels` over a whole map.
- All voxel work uses resolution 4 and grid-aligned regions.
- Large generation split into chunks under the voxel limit.
- Gameplay edits happen on the server; cosmetic client edits are clearly local.

## TextChatService - Engine Reference Card
- Avoid: binding `OnIncomingMessage` in several scripts.
- Avoid: sending server announcements with `SendAsync`.
- Avoid: metadata strings over 200 characters.
- One client module owns `OnIncomingMessage`, `OnChatWindowAdded` and `OnBubbleAdded`.
- Team or proximity filtering done server-side with `ShouldDeliverCallback`.
- Custom channels populated with `AddUserAsync` after an eligibility check.

## TweenService - Engine Reference Card
- Avoid: two tweens writing the same property at once.
- Avoid: expecting `Cancel` to snap back to the start.
- Avoid: pausing a tween during its delay.
- Each animated property has a single owner tween at a time.
- TweenInfo values are stated explicitly where the defaults are not the intent.
- `Completed` handlers branch on the PlaybackState they receive.

## UserInputService - Engine Reference Card
- Avoid: ignoring `gameProcessedEvent`. Symptom: typing in chat or a TextBox triggers gameplay actions.
- Avoid: choosing UI from `TouchEnabled` alone.
- Avoid: hard-coding key labels like "E". Symptom: wrong glyphs on gamepad or other keyboard layouts; use `GetStringForKeyCode`…
- Every input handler returns early when `gameProcessedEvent` is true.
- Button prompts update on `LastInputTypeChanged` or `PreferredInput` changes.
- Rebindable actions use the Input Action System where available.

## Workspace - Engine Reference Card
- Avoid: a raycast with a unit-length direction.
- Avoid: Blockcast or Spherecast to find what is already overlapping.
- Avoid: trusting GetPartBoundsInBox for precise hits.
- Reuse RaycastParams and OverlapParams objects instead of rebuilding them per call.
- Keep ray lengths at or below 15,000 studs.
- Set streaming radii in Studio and test with streaming on.
