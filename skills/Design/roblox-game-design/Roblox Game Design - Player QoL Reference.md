---
title: Roblox Game Design - Player QoL Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Game Design - Player QoL Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## AFK Detection Idle Kicks and AFK Reward Rules
- Server full of idle avatars: Big AFK rewards, no caps -> Lower, capped AFK income
- Reading players kicked: Movement-only detection -> Combine signals; menu interaction counts
- Friends kicked from private server: Global idle kick -> Exempt private/reserved servers
- Server-side activity model from observable actions.
- Warning before any game-side idle kick; friendly kick message.
- Private and reserved servers exempt by default.

## Accessibility Cross-Links for QoL Settings
- Same feature built twice: QoL and accessibility owned by different people -> One settings schema, mapped here
- Settings only after tutorial: Menu gated by progression -> Settings from the first second
- Accessibility toggles hidden in a separate tab no one opens: Siloed -> Put them in the groups players look in (Audio, Camera, Interface)
- Each QoL setting mapped to its accessibility need and implemented once.
- Platform preferences read and respected.
- Settings reachable from the loading screen.

## Aim Assist and Generous Hitboxes
- Touch players cannot hit anything: No assist or tolerance -> Friction, small bend cone, generous server checks
- Mouse players dominate or complain: Assist for all inputs -> Scale by active input
- Assist locks through walls: No line-of-sight check -> Raycast before assisting
- Assist scaled by active input; Off/Low/Standard setting.
- Friction first; magnetism and bend only where needed.
- Line of sight required; teammates excluded; search throttled.

## Audio Mixer Settings with SoundGroups
- Music slider leaves some music audible: Track has no `SoundGroup` -> Assign groups at creation; audit script
- Slider "does nothing" below half: Linear mapping -> Squared curve
- Dialogue lost under music: No ducking -> Sidechain compressor or scripted duck
- Master, Music, SFX, UI (and Voice) SoundGroups, nested under Master.
- Every sound, including runtime ones, has a `SoundGroup`.
- Sliders use a perceptual curve; mute-music toggle exists.

## Block and Mute Respecting Platform Rules
- Blocked player keeps sending trades: Custom system ignores blocks -> Server `canInteract` check
- Block list empty at start: `GetCore` not ready -> Retry with backoff
- Custom block button does nothing outside game: Game-only list -> Use `PromptBlockPlayer`
- Roblox prompts used for block/unblock; report reachable in-game.
- Every custom interaction honours blocks in both directions on the server.
- Block list cached on the client with retries and live updates.

## Colourblind Palettes Text Size and Tooltips
- Colour-blind mode misses half the UI: Hard-coded colours -> Role tokens resolved at runtime
- Teams still confusable: Only colour differs -> Add icons/shapes
- Large text clipped: Fixed container size -> `AutomaticSize`, wrapping
- Colours named by role; palettes swap live, including world-space cues.
- Every colour signal has a non-colour partner.
- Text size follows `PreferredTextSize` with a game override; containers grow.

## Comfort Toggles - Flashes Damage Numbers and Hit-Stop
- Some effects ignore the toggle: Each effect checks settings itself -> One `Comfort` gate module
- Flashes off removes damage feedback: Feedback was only the flash -> Vignette and direction indicator
- Strobing rarity reveals: No flash limiter -> Three per second cap
- Reduced motion: Follow / On / Off.
- Flash toggle with replacement feedback and a 3-per-second limiter.
- Damage numbers: All / Mine only / Off, merged, capped, pooled.

## Confirmation and Undo Patterns for Destructive and Paid Actions
- Players confirm without reading: Confirms on everything -> Tiered friction; undo for cheap actions
- "Sell, buy, undo" dupes coins: Undo ignores spent proceeds -> Refuse undo when balance is short
- Undo restores wrong stats: Restores by item type -> Keep exact records for the window
- Each destructive action assigned a tier.
- Confirms state numbers, show the most valuable loss, use verbs.
- Server undo window for sells; latest only; refused if proceeds spent.

## Feedback - Autosave Indicator Ping Display and Error Toasts
- "Saved" shown during outage: Client-side timer -> Server-reported status
- Players lose purchases during save failures: Spending allowed while failing -> Freeze premium actions when failing
- Clicks silently ignored: No error feedback -> Typed results mapped to messages
- Save indicator driven by server results, with retrying and failing states.
- Premium and trade actions frozen while saves fail.
- Ping display with rolling average and Off / When high / Always setting.

## Graphics and Performance Toggles for Low-End Devices
- Low mode still stutters in fights: Ability VFX emit fixed counts -> Route every `Emit` through the scale helper
- Players on Low cannot dodge attacks: Telegraphs disabled with decoration -> Exempt gameplay VFX
- "Render distance" slider does nothing: Streaming radius is place-wide -> Rename to "Hide distant decoration" or drop it
- Auto, Low, Medium, High presets, with an Advanced fold.
- All VFX counts pass through one density scale.
- Decorative shadows and post effects toggleable; gameplay VFX exempt.

## Hold vs Toggle Auto-Sprint Auto-Equip and Quick Slots
- Respawn still sprinting: Toggle state not cleared -> Force-off on death, menu, focus loss
- Hand fatigue complaints: Hold-only sprint/aim -> Hold/Toggle option
- Speed exploit via sprint remote: Client sets WalkSpeed or server trusts value -> Server picks speed from its own state
- Hold/Toggle for every sustained action, with force-off paths.
- Auto-sprint option; touch defaults sensible.
- Server decides speed; client prediction corrected.

## Inventory QoL - Sort Filter Search Stack and Lock
- Items jump around on refresh: Comparator without tiebreak -> Unique id tiebreak
- Search crashes on "[": Pattern search -> Plain `string.find`
- Scroll resets after each sell: List rebuilt from scratch -> Preserve canvas position
- Sort with stable tiebreak; filter chips; plain-text debounced search.
- Scroll position preserved across changes.
- Stackables stored as counts; uniques grouped.

## Joining Friends Parties and Private Servers
- Match server trusts coins or loadout sent as teleport data: Exploiters edit join data -> Load coins and loadout from data stores on arrival
- Join does nothing: Teleport failure ignored -> Handle failures, show reason
- Friends split across servers: Teleported one by one -> One `TeleportAsync` with the whole group
- Private match: `ReservedServerId = HttpService:GenerateGUID(false)`, one `TeleportAsync` per party in `pcall`, retry on failure.
- In-game friends panel filtered to this experience, cached.
- Server-side Join with friend check, cooldown and failure messages.

## Loading Screen Skip and First-Session Goals
- Long loading for no visible reason: Preloading the whole game -> Preload only first-screen assets
- Player stuck behind loading screen: Waits on a signal that never fires -> Hard timeout
- Skip reveals broken state: Systems assume data loaded -> Handle late data with placeholders
- Custom loading screen removes the default and closes on a ready signal or timeout.
- Skip appears after a few seconds; returning players skip on ready.
- Preload limited to first-screen assets.

## Notification Queues and Limits
- Toasts arrive long after the event: Unbounded queue -> Cap and drop stale
- "Inventory full" missed: Same channel as spam -> Critical channel, sticky
- Ten identical "Quest updated": No merge key -> Merge by key with a counter
- One notifier; channels and priorities defined.
- Visible caps per channel; queue capped around 8; stale dropped.
- Merge by key; critical sticky and unmutable.

## Purchase Receipts and Purchase History in UI
- "I paid and got nothing" tickets: No feedback until grant -> Processing state, then receipt
- Item granted from the client event: Using `PromptProductPurchaseFinished` -> Grant only in `ProcessReceipt`
- Paid item lost on crash: Acknowledged before save -> Save, then `PurchaseGranted`
- Processing, granted and delayed UI states.
- Grant and save in `ProcessReceipt`, then notify the client.
- Receipt shows what, where, and a use button; no upsell.

## QoL Audit Checklist
- Audit passes, players still complain: Only tested on PC -> Four devices minimum
- Onboarding fine in tests: Testers are veterans -> Fresh account every audit
- Social bugs missed: Single account -> Second account for section 10
- Four devices, fresh and veteran accounts, recorded.
- Every section marked; fails ticketed with device and steps.
- Fix order: progress/money, arrival, primary-platform controls, rest.

## Quick Respawn and Spawn Protection
- Players killed instantly at spawn: No protection -> ForceField or server flag
- Protected players attacking freely: Protection does not end on attack -> End on first offensive action
- ForceField ignored: Damage sets `Health` directly -> Check in the damage function
- Respawn delay matches genre; server-controlled with `LoadCharacterAsync`.
- Respawn-now after a minimum delay; dead check on the server.
- Death recap and countdown; no frustration monetisation.

## Server Hop Rejoin and Server Lists with Ping
- Rejoin loads with "data locked": Destination loads before release -> Loader retries; save first
- "New server" lands in the same one: Matchmaking picks it -> Hop to a listed target
- Dead servers in the list: No expiry -> Short TTL entries, refreshed
- Rejoin same server and new server, with cooldown and failure fallback.
- Data saved and session released before teleports; loader retries.
- Server registry with TTL, build version, player counts; private servers excluded.

## Settings Menu Essentials and Persistence
- Settings reset every join: Saved in a client-only table -> Store in the server profile
- DataStore throttling warnings: One write per slider tick -> Profile autosave; client debounce
- Exploiter sets FOV to 9e9 or NaN: No server validation -> Shared schema `sanitize` on the server
- Audio, graphics, camera, comfort, interface and controls groups exist.
- One shared schema with type, range, step and default.
- Server sanitises every key and caps patch size and rate.

## Skippable Tutorials and Replayable Tips
- Skippers stuck without starter items: Skip only hides UI -> Server skip applies all step grants
- Double starter rewards: Non-idempotent grants -> Grant keyed by source id
- New tutorial step never shown to anyone: Single done flag -> Per-step completion
- Tutorial modelled as saved steps.
- Skip available (immediately for returning accounts), applied on the server with grants.
- Grants idempotent; completion detected server-side.

## Top 25 QoL Wins by Effort
- Weeks spent on a rebinding UI nobody uses: Ranked by developer interest -> Rank by player frequency and pain
- Quick wins never shipped: Waiting for a "QoL update" -> Ship small items as they land
- QoL features shipped silently: No communication -> Patch notes and an in-game "What's new"
- Ranking adjusted for platform mix and genre.
- Small wins scheduled immediately.
- Foundations (settings schema, locks, purchase states) done before dependent items.

## UI Scale HUD Hide and Compact Mode
- Slider makes UI overflow on phones: Range too wide or no clamp -> 0.8-1.3, clamp final scale
- UI scale lost after respawn: Tag applied after cloning -> Tag inside the template
- Corner widgets drift off screen: Wrong `AnchorPoint` -> Anchor at the corner they hug
- One `UIScale` per root, product of responsive and player values.
- Live preview, clamped range, safe areas rechecked.
- Hide HUD with critical elements exempt and a restore path on every device.

## QoL overview

### The notes in this section
**Settings**
- Settings Menu Essentials and Persistence: what to expose, one schema, overrides-only saves, reset.
- Graphics and Performance Toggles for Low-End Devices: presets, VFX density, shadows, what scripts cannot change.
- Camera Settings - FOV Shake Sensitivity and Shift-Lock: one FOV owner, shake slider, respecting Roblox sensitivity and invert.
- Audio Mixer Settings with SoundGroups: group layout, perceptual curves, ducking.
- Comfort Toggles - Flashes Damage Numbers and Hit-Stop: one comfort gate, flash limiter, damage-number clutter.

**Interface**
- UI Scale HUD Hide and Compact Mode: player scale on top of responsive scale, hide HUD safely, compact layouts.
- Colourblind Palettes Text Size and Tooltips: role tokens, `PreferredTextSize`, tooltips for touch and gamepad.
- Notification Queues and Limits: channels, caps, merge, server-side throttles.

**Controls**
- Rebinding Controls with the Input Action System: capture flow, conflicts, saving, glyphs.
- Mobile Button Layout Editor: drag, resize, safe areas, scale-based storage.
- Controller Support QoL: selection, glyphs, haptics, deadzones, console traps.
- Hold vs Toggle Auto-Sprint Auto-Equip and Quick Slots: sustained actions, server-decided speed, slots by item type.

**Onboarding**
- Skippable Tutorials and Replayable Tips: per-step saves, server-side skip with grants, tips page.
- Loading Screen Skip and First-Session Goals: ready signal, timeout, preload discipline, first goals.
- Onboarding and FTUE - Tutorials That Keep Players: ranked principles and target numbers for tutorials that keep players.
- Tutorial Step Design Patterns - Teach by Doing: nine step patterns and which guidance tool to use.

**Respawn and idle**
- Quick Respawn and Spawn Protection: server-controlled respawn, death recap, abuse-proof protection.
- AFK Detection Idle Kicks and AFK Reward Rules: engine idle behaviour, server activity model, reward caps.

**Inventory and destructive actions**
- Inventory QoL - Sort Filter Search Stack and Lock: stable sort, plain search, stacking, server-enforced locks.
- Confirmation and Undo Patterns for Destructive and Paid Actions: tiered friction, non-dupable undo, bulk sell rules.

**Social**
- Joining Friends Parties and Private Servers: join a friend, party teleports, private-server owner tools.
- Server Hop Rejoin and Server Lists with Ping: rejoin, hop, MemoryStore registry, honest ping.
- Block and Mute Respecting Platform Rules: platform blocks in custom systems, in-game ignore layer.

**Feedback**
- Feedback - Autosave Indicator Ping Display and Error Toasts: honest save status, ping readout, error codes to plain text.
- Purchase Receipts and Purchase History in UI: processing, granted, delayed; capped history.

**Game tweaks**
- Making Numbers Feel Good - Cooldowns Buffering and Coyote Time: timestamp cooldowns, buffering, coyote time.
- Aim Assist and Generous Hitboxes: assist by input type, generous but bounded server checks.

**Cross-links and audits**
- Accessibility Cross-Links for QoL Settings: each QoL setting mapped to section 42.
- QoL Audit Checklist: the full pass.
- Top 25 QoL Wins by Effort: ranked by effort and impact.

### Common mistakes
| Symptom | Cause | Fix |
|---|---|---|
| Features built twice (QoL and accessibility) | Separate owners | Accessibility Cross-Links for QoL Settings |
| Settings lost or exploited | Client-only or unvalidated | Shared schema, server sanitise |
| QoL work never prioritised | No ranking | Top 25 QoL Wins by Effort |
| Works on PC, fails on phones | Single-device testing | QoL Audit Checklist on four devices |

### Checklist
- [ ] Settings foundation in place before individual settings.
- [ ] Quick wins from the top-25 list shipped.
- [ ] Audit run on four devices with fresh and veteran accounts.
- [ ] Platform-owned settings respected, not duplicated.
- [ ] QoL changes announced to players.
