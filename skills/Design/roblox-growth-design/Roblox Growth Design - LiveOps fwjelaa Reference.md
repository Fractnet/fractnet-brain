---
title: Roblox Growth Design - LiveOps fwjelaa Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Growth Design - LiveOps fwjelaa Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Analytics and Funnels
- Avoid: Logging from the client or testing in Studio and concluding "analytics is broken".
- Avoid: User ids, timestamps or free text in custom fields (cardinality).
- Avoid: One event name per item instead of one name with a field.
- One analytics module, server-only, all calls in `pcall`
- All currency changes through one function that logs economy events
- Onboarding funnel from join to 10 minutes

## Battle Pass and Season Design
- "I bought premium and got nothing" at season end: Receipt arrived after `endsAt` and was refused or parked -> Every receipt resolves; boundary rule decided in advance
- Rewards for tiers 1 to 7 missing after a mid-season upgrade: Premium only enabled future claims -> Retroactive by design: claimability depends on reached tier, not on purchase time
- XP counted twice for one mission: Mission completion granted on two servers or replayed after a teleport -> Mission completion keyed by `dayNumber:missionId` in the profile, checked before granting
- Retention and content capacity justify a pass (section 2)
- Target player defined; XP budget sheet with 15 to 20 percent slack
- Free track has an instant tier 1 claim and its own capstone

## Economy Resets and Seasonal Wipes
- Some players rolled over twice, lost new-season progress: Rollover keyed on a timestamp or flag that was reset, not season id -> Idempotent on season id
- Players wiped a day early: Season config mistyped; no "never roll early" guard -> Guard on `startsAt`; validate configs
- Old-season servers keep granting old-season currency after the boundary: Cached season id; outdated build -> Refresh at boundary; restart servers
- Reset type chosen from the least damaging that solves the problem
- Problem measured, not felt
- Profile split into permanent and seasonal parts

## Event Calendars and Content Planning
- Avoid: Calendar drawn before measuring throughput -> Plan from the last six weeks' output
- Avoid: No slack -> One buffer week per month
- Avoid: Multiplier every weekend -> Space them; measure weekdays
- Roadmap, calendar and work plan are separate documents
- Throughput measured; maintenance share estimated
- Mostly config, rotation and reskin events; one mechanic or content event per month at most

## Feature Flags and Staged Rollouts
- Avoid: `math.random` to decide inclusion -> Deterministic hash with per-flag salt
- Avoid: Same salt for every flag -> Flag name in the hash input
- Avoid: Release flag defaults on -> Default off, in code
- Every flag has a kind, an owner, a safe default and (for release flags) a removal date
- Release flags default off; kill switches default on
- Sticky bucketing with a per-flag salt; uniformity checked once

## Limited-Time Offers - Design and Ethics
- Avoid: Countdown from the client clock or GUI open time -> Server-stored `endsAt`, shown with server time
- Avoid: Personal timer started on join for every offer -> Start on first actual view
- Avoid: Profile save failed, timer re-armed -> Reliable saving; check in QA
- Every time limit is literally true; every "never returns" claim is a promise you will keep
- End times stored on the server; personal timers fixed on first view; never re-armed
- Client countdowns use server time and never restart themselves

## Live Ops Events and Updates
- Event live on some servers, not others: Schedule derived from server start or local state -> Derive from UTC time
- Countdown shows wrong time: Client clock -> Use server time
- Players claim twice: Claim flag not in profile, or grant before flag -> Flag first, same profile, no yield
- All schedules derived from UTC time in one shared module
- Event claims idempotent per event id
- Event created in Creator Hub with unique thumbnail; event place set if needed

## Measuring Onboarding - Funnels, Drop-off and A-B Tests
- Avoid: Logging steps from the client -> Server-only, validated
- Avoid: Same step number logged twice -> Forward-only guard per player
- Avoid: Testing in Studio and seeing nothing -> Expected: events come from published servers
- Joined, every step and Finished logged on the server, forward-only.
- Skip and hint events with the step id in a custom field.
- Versioned funnel name whenever steps are reordered.

## Patch Notes and Player Communication
- Avoid: "Bug fixes and improvements" -> Specific, numbered changes
- Avoid: Notes shown on every join -> Once per version, server-tracked
- Avoid: Notes only in an external community -> In-game panel is canonical
- In-game What's New panel is the canonical source; other channels derive from it
- Panel shows once per version, skips brand-new players, never blocks play
- Notes stored as versioned config data, with translations if the game is localised
