---
title: "[Full Release] Ship Fair And Competitive Games with Server Authority"
tags: [research/source]
---
# Server Authority full release: setup, limits, breaking change
- Source: welblander (Roblox staff), https://devforum.roblox.com/t/full-release-ship-fair-and-competitive-games-with-server-authority/4727993
- Date: 2026-07-09 · Type: DevForum announcement · Studied: 2026-12-10
- TL;DR: Server Authority (server-owned sim + client prediction and rollback) is live for all games, opt-in via `AuthorityMode = Server`; default avatars need no rewrite, custom gameplay moves to BindToSimulation + InputAction. Rated 7/10: the release's limits and breaking change matter for any competitive game. How it works inside: [[research/sources/server-authority-deep-dive|Server Authority deep dive]].

## Setup
- Workspace Properties > AuthorityMode = Server auto-sets NextGenerationReplication, PlayerScriptsUseInputActionSystem, SignalBehavior Deferred, StreamingEnabled, UseFixedSimulation.
- Convert on a copy of the game. Helpers: Instance Streaming Conversion skill (experimental AI skill via MCP) and expanded network simulation in Studio (latency, packet loss).
- Templates: Racing, Soccer, Laser Tag (Server Authority templates on Roblox). Docs: projects/server-authority and its Advanced Techniques page.
- Since beta: fewer mispredictions, better low-end framerate, Backpack and Tools supported.

## Breaking change
- Camera `InputAction` no longer syncs; `Player.InputContexts.CameraContext.CameraAction` is gone. Use `Player:GetCameraState()` → table with CFrame, FieldOfView, ViewportSize synced client to server.

## Known limits (at release)
- 8 actively playing animation tracks per Animator.
- 64 attributes per instance, limited string size (a Next Generation Replication constraint).
- Animate script: no custom emotes, default mood logic or strafing animations.
- RemoteEvents are not on the shared timeline: don't use them for anything that must line up with DataModel state.
- Swapping Tools during a misprediction can delete the Tool weld on the client (re-equip fixes).
- Mobile/console clients lag desktop updates by days and can't connect until updated.

## FAQ points
- Custom dash/flight is fine if scripted in the shared sim: the server only rejects movement it doesn't expect.
- Differs from `SetNetworkOwner(nil)`: that adds full latency; SA adds prediction, rollback, resim and dedicated APIs.
- Server CPU goes up; matters if already near the limit. Paid "Extended Services for Compute" raises per-player CPU.
- StreamingEnabled is required (auto-prediction uses streaming); Deferred signals keep listeners out of the resim loop.

## New vs the brain
- Already covered: six-setting bundle, BindToSimulation/InputAction, not-SetNetworkOwner ([[skills/Core/roblox-networking/Roblox Networking Reference|Networking Reference]] §0, [[skills/Core/roblox-security/Roblox Security Reference|Security Reference]]).
- New: GetCameraState migration, the 8-track and 64-attribute caps, RemoteEvents off the shared timeline, Animate script gaps, Tool-weld bug, mobile client lag, extra server CPU.

## Mistakes to avoid
- Reading the camera through CameraContext; syncing gameplay through RemoteEvents in SA games.
- Stacking more than 8 tracks per Animator (layered emotes + locomotion + tools).
- Attribute-heavy state designs (> 64 per instance).

## Apply to Fractnet (our application, not the source's claims)
- For any PvP/physics game decide SA at concept stage; start from the closest template.
- Add the release limits to our SA review checklist; budget tracks per Animator.
- Test with Studio network simulation at 150-200 ms before every SA release.

Return to [[research/README|Research Index]].
