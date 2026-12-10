---
title: Roblox Publish Checklist - Platform Rules Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Publish Checklist - Platform Rules Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## API Renames and Deprecations 2025-2026
- Avoid: `Chat` service or `LegacyChatService` fork -> `TextChatService` (legacy retired April 30, 2025; auto-migrated from May…
- Avoid: `BadgeService:AwardBadge(…)` -> `BadgeService:AwardBadgeAsync(…)` in `pcall`, on the server.
- Avoid: `TeleportService:ReserveServerAsync` + `ReservedServerAccessCode` or `ShouldReserveServer` ->…
- Reserved servers use a server-generated GUID in `TeleportOptions.ReservedServerId`; IDs never reach clients.
- Custom direct channels use `CanUsersDirectChatAsync` and `SetDirectChatRequester`; chat-compatible grouping uses…
- Subscription perks check `HasRobloxSubscription`; the Plus upsell uses `PromptRobloxSubscriptionPurchase`.

## Age Checks and Safety Features
- Avoid: Discord invites or social handles in game text -> links on the experience page only; `GetExternalLinkReference` is sunset.
- Avoid: Pairwise `CanUsersChatAsync` over a whole lobby to build teams -> `TextChatService:GetChatGroupsAsync(players)` once…
- Avoid: A custom whisper or party channel without `CanUsersDirectChatAsync` -> filter members with it and call…
- Chat assumes age checks: own and adjacent age groups by default, under-9s need parental consent; blocked messages just don't…
- All player-to-player text through `TextChatService` channels
- Private channels only for users allowed by `CanUsersDirectChatAsync`, with `SetDirectChatRequester` set

## Avatar Context Menus Profiles and Social Surfaces
- Avoid: ACM enabled in a combat game -> Enable only in social zones
- Avoid: Trusting the client that the target is nearby or in the zone -> Server re-checks zone, distance, cooldown
- Avoid: Ignoring blocks in custom systems -> Sync block list, filter both directions
- ACM enabled only where clicking players has no other meaning; custom options validated on the server
- ACM closed and options removed when leaving the zone
- Inspect menu mode chosen deliberately (profile, current outfit or disabled)

## Badges and Achievement Design
- Avoid: Awarding without first confirming the badge is enabled (`GetBadgeInfoAsync(badgeId).IsEnabled`) (Award quietly fails for disabled or retired event badges and retry loops keep calling) -> Fetch badge info once per server in `pcall`, cache it, skip and log disabled badges
- Avoid: `BadgeService:AwardBadge` or `UserHasBadge` in new code (Deprecation warning in Script Analysis (still works)) -> `BadgeService:AwardBadgeAsync` and `UserHasBadgeAsync`, in `pcall`, on the server
- Avoid: Awarding from a LocalScript -> Award on the server
- Before each award: badge info cached and `IsEnabled` is true, plus a per-player debounce or `UserHasBadgeAsync` check so…
- Award succeeds only if the player is in this server, owns it not yet, and the badge is enabled and belongs to this experience.
- Awards call `BadgeService:AwardBadgeAsync` (renamed from `AwardBadge` January 14, 2026) from a server Script

## Commerce and Physical Goods
- Avoid: Granting anything on `PromptCommerceProductPurchaseFinished` -> It only means the webview closed; benefits arrive by receipt or…
- Avoid: Showing the merch tab to every player -> Gate on `IsEligibleToPurchaseCommerceProduct`
- Avoid: Editing Shopify prices during a campaign -> Bundles go off sale until the bundling fee is processed again
- Eligibility confirmed for creator, game (public, maturity labels) and audience size
- Shopify products complete: description, returns, origin, metafield accordions
- Merch tab visible only to eligible players; prices from `DisplayPrice`

## Console and VR Release Checklists
- Avoid: Enabling console and VR because the toggles exist, with no test session.
- Avoid: Core flows that need the virtual cursor or a keyboard.
- Avoid: UI tuned on a monitor at arm's length, unreadable on a TV.
- Maturity questionnaire done; platform gaps listed.
- Console: full controller pass, 10-foot UI, safe areas, device button prompts, chat per guideline.
- VR: default or merged cameras, comfort respected, steady frame rate, controller-usable UI.

## Data and Cloud Changes 2025-2026
- Avoid: Treating every DataStore throttle as one error.
- Avoid: Expecting the storage cap to block writes.
- Quoting only per-server budgets. Budgets are per experience and shared with Open Cloud since July 29, 2026; per-server caps also apply. Nor the old "6 second" per-key rule.
- DataStore calls in `pcall` with backoff and jitter; throttle codes logged; per-server limits raised with…
- Budgets taken from the per-experience table; `UpdateAsync` counted as read plus write.
- Background jobs self-throttle with `GetRequestBudgetForRequestType` or HTTP-side limits.

## Discovery and Monetization Changes 2025-2026
- Avoid: Optimising thumbnails for qPTR, which no longer exists.
- Avoid: Leaving the default thumbnail on a live game (ineligible for Home since October 19, 2026).
- Avoid: Quoting $0.0035 per Robux, or one DevEx rate for all revenue.
- At least one honest custom 16:9 thumbnail uploaded.
- Analytics watched for first-play bounce and Day 8-28 retention.
- Prices shown via `GetProductInfoAsync`.

## Engine Limits, Quotas and Defaults - Cheat Sheet
- Avoid: assuming the MessagingService limit is per server.
- Avoid: sending full state over an `UnreliableRemoteEvent`.
- Avoid: writing a large profile to one DataStore key many times a minute.
- DataStore keys, names and scopes are 50 characters or less; values are measured with `JSONEncode` and stay far below 4 MB.
- Autosave frequency x profile size stays under 4 MB/min per key.
- `GetRequestBudgetForRequestType` is logged before bulk reads or writes.

## Engine and API Changes 2025-2026
- Avoid: Writing `GetProductInfo`, `LoadCharacter` or `AwardBadge` in new code.
- Avoid: Setting `RenderFidelity = Performance` as an optimisation.
- Avoid: Assuming UI images can be 4K because 3D textures can.
- `grep -nE ":(GetProductInfo|PlayerOwnsAsset|AwardBadge|LoadCharacter|IsInGroup|GetRankInGroup|ApplyDescription|ReserveServer|Re…
- No gameplay logic depends on `RenderFidelity`.
- Text uses `FontFace`.

## Experience Notifications and Return Prompts
- Avoid: Opt-in prompt on join -> Prompt after a delayed-payoff action
- Avoid: Generic "come back" notifications -> Personal and actionable only
- Avoid: Several notifications queued per user per day -> One slot per user, keep the best
- Game meets eligibility (100 visits); strings created per use case, under 99 characters
- Opt-in prompt only after a delayed-payoff action, with a context line first
- At most one queued notification per user; priority rules decide which

## Friend Invites Referrals and Experience Invites
- Avoid: Rewarding on prompt open or on `GameInvitePromptClosed` -> Reward on qualified arrival
- Avoid: Reading `LaunchData` once in `PlayerAdded` -> Poll for a few seconds
- Avoid: Long `PromptMessage` -> Keep it short; overflowed text is not shown
- `CanSendGameInviteAsync` checked; button hidden when false
- Invite placed at moments that benefit from company, behind the pop-up gate
- Notification string includes `{experienceName}`; prompt message short

## Photo Mode and In-Game Screenshots with CaptureService
- Avoid: Capturing with the toolbar visible -> Hide UI, wait a frame, capture
- Avoid: Unleashed free camera -> Radius clamp around the character
- Avoid: Not restoring the camera -> Watchdog on every exit path
- Capture hides HUD, chat bubbles and nametags; `CaptureBegan/Ended` also handled for menu captures.
- Save and share only on explicit buttons; results handled gracefully.
- Free camera leashed, collides, and restores on every exit path.

## Policy and Age Rules 2026
- Avoid: Publishing without completing the maturity questionnaire, then wondering why nobody can join.
- Avoid: Showing odds as "Rare / Epic / Legendary" with no numbers, or showing base odds while a luck pass is active.
- Avoid: Selling a "luck x2" pass without stating the resulting odds.
- Maturity questionnaire complete for every published place.
- Every paid random item and luck modifier shows numeric odds summing to 100% before purchase.
- `ArePaidRandomItemsRestricted` and `IsPaidItemTradingAllowed` honoured server-side.

## Publishing an Experience
- Avoid: Launching for "everyone" and being surprised the game is 16+ only during evaluation.
- Avoid: Letting an age check or 2SV lapse on the account that publishes.
- Avoid: Restarting all servers on every small update (players hate it) or never restarting after a schema change (data loss).
- Creator account age-checked; 2SV on; account older than 2 days
- Content question answered or full questionnaire completed accurately
- Audience decision made (16+ only, or all ages with fee/Plus and evaluation)

## Regional Compliance - Paid Random Items and Country Rules
- Avoid: Failing open when `GetPolicyInfoForPlayerAsync` errors.
- Avoid: Client-only gating. UI hidden, remote still accepts the purchase.
- Avoid: Inferring country from locale.
- All money paths audited; every random outcome reachable with Robux identified.
- One server `PolicyGate`; missing keys and failures resolve to restrictive.
- Every prompt, receipt and trade handler re-checks on the server.

## Roblox Changes 2025-2026
- Avoid: Treating "deprecated" as "removed". Most 2026 deprecations (Async renames, `Enum.Font`) still run.
- Treating a beta as shipped. As of 2026-10-28, Script Sync, StyleQuery and Styling Transitions were still Studio betas, and Next Generation Replication on its own was not generally released.
- Trusting a planned date. Several rollouts slipped or were reverted (the first physics replication rollout was rolled back in May 2026; the mesh streaming default was planned for about July 2026 and its status was unconfirmed in October).
- New code uses the `Async` names from the rename list.
- Game has completed the maturity questionnaire (unrated games are unplayable).
- Any paid random item shows numerical odds for every outcome before purchase.

## Roblox Policies Ratings and Compliance
- Avoid: Thinking gem-priced eggs are exempt because gems can be earned.
- Avoid: Odds in an (i) icon with no word.
- Avoid: Display odds from a different table than the roll.
- Questionnaire complete, accurate, resubmitted after content changes
- Policy service on the server, fail-closed, attributes for UI
- Every paid random item: all outcomes, numerical odds, 100% sum, labelled details button

## Server Authority and Input Migration 2026
- Avoid: Turning on `AuthorityMode = Server` in a non-streaming game and debugging "missing parts" for a day.
- Avoid: Using `os.clock()`, `tick()` or `task.wait()` timing inside simulation code.
- Avoid: Forked player scripts without `StarterPlayer.CreateDefaultPlayerModule = Disabled` (the engine overrides them).
- `AuthorityMode = Server` forces StreamingEnabled, NextGenerationReplication, IAS scripts, UseFixedSimulation, Deferred signals.
- `BindToSimulation` code sits in a ModuleScript both sides run; uses `time()`; no Destroy, reparent or UserInputService.
- Predicted state lives in at most 64 attributes with short names and short strings.

## Subscriptions and Recurring Revenue
- Avoid: Granting the monthly bundle on `IsSubscribed` -> Grant on a paid cycle from payment history
- Avoid: Revoking perks during renewal processing -> Access follows `IsSubscribed`, which stays true in grace
- Avoid: Granting on `PromptSubscriptionPurchaseFinished` -> Wait for status change or recheck later
- Access gate (`IsSubscribed`) and delivery gate (paid cycle) are separate
- Cycle grant keyed on `CycleStartTime`, saved with the profile
- Refresh on join, on `UserSubscriptionStatusChanged` and every 15 minutes
