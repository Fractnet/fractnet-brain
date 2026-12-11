---
title: I Built a Better Data System for Roblox
tags: [research/video]
---
# DataService: ProfileStore + replication wrapper
- Source: Leif, https://www.youtube.com/watch?v=YSNAFlRF96o
- Date: 2026-02-26 · Length: 7:11 · Studied: 2026-12-11 (full auto transcript)
- TL;DR: an open-source wrapper (MIT, Wally `leifstout/dataservice`) that bundles ProfileStore saving, auto replication to the client and per-path change signals behind `Init({ template })`. Rated 5/10: the package itself overlaps our ProfileStore notes; the new parts are the debug switches (play as another user's data) and the "one module owns save + replicate + signal" shape.

## API shape
- Server and client halves; both just call `Init`. Only required option: `template` (the new-player data).
- `Get(player, path)`, `Set(player, path, value)`, `Update(player, path, fn)`; nested values use a path table like `{"Inventory", "Apples"}`. `Update` takes the current value and returns the new one.
- Client `Get(path)` reads the replicated copy (player implied). `GetChangedSignal(path)` returns a signal; he binds a TextLabel to it for reactive UI.
- Hooks: `OnPlayerInit` (stamp session start, join count) and a player-removing callback (playtime, boosts) run against the data.
- He keeps the template plus its exported types in a separate `DataTemplate` module; game code reads typed sub-tables (his example: daily gems with a payout timestamp).
- Also wraps global updates (not shown).

## Debug switches (the new part)
- `useMock`: fresh first-join data, never saved. Good for onboarding tests.
- `resetData`: wipes the real saved data on Play.
- `viewedUserId`: load and play as another user's data without saving; he uses it to reproduce a top player's bug report.
- `overriddenUserId`: same, but writes to that user's data.

## Caveats
- Repo last pushed 2026-02-26 (the video's day), 7 open issues, 89 stars at study time: treat as unmaintained until checked.
- `overriddenUserId` and `resetData` write to live player data from Studio. One forgotten flag is a data-loss incident.
- Auto-replicating the whole profile can leak server-only fields and send more than the client needs; our rule is validated projections only.
- Not verified against its source: session-lock handling, `Cancel` on leave, kick-on-nil, `AddUserId`.

## Apply to Fractnet (our application, not the video's claims)
- Keep raw ProfileStore per [[skills/Packages/profile-store/ProfileStore|ProfileStore]]; don't adopt this package without reading its source against that lifecycle.
- Worth copying into our data module: a read-only "view another user's data" switch for support repros, gated to Studio (`RunService:IsStudio()`) and never saving. Skip a write-override switch, or make it require a typed confirmation.
- A mock flag for first-join tests matches `ProfileStore.Mock`; expose it as one config toggle.
- Per-path change signals on the client are a clean way to drive HUD values; feed them from our projection, not the full profile.

Return to [[research/README|Research Index]].
