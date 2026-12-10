---
title: Roblox Gameplay Systems - Worked Builds Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Gameplay Systems - Worked Builds Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Codes Redemption System End to End
- Avoid: Codes in `ReplicatedStorage`.
- Avoid: Case-sensitive matching: half the support tickets about codes are "it says invalid" for `Welcome`.
- Avoid: Telling the player "not active yet": it confirms an unreleased code.
- Code list server-only; live list validated
- Input normalised (case, whitespace, length, characters)
- Rate limit plus failure lockout

## Daily Rewards System End to End
- Avoid: Comparing timestamps instead of day indexes, then debugging "claimed 23 hours 59 minutes ago".
- Avoid: Using the client's `os.time()` or `DateTime.now()` for anything except display.
- Avoid: Marking the day claimed before the grant can fail.
- Day boundary is a server-side integer from UTC time with an explicit offset
- Missed-day policy decided and written down
- Claim takes no arguments, is rate-limited, never yields between check and mark

## Global Leaderboards End to End
- Avoid: Writing on every coin gain: the ordered write budget is gone in seconds on a busy server.
- Avoid: Resetting a weekly board by deleting keys from a single store, racing players who are still writing.
- Avoid: Different week formulas in different scripts.
- Scores sourced from profile stats only
- Write and list budgets computed for the worst server size
- Writes staggered, only on change, never lowering monotonic scores

## Melee Combat System End to End
- Avoid: Damage in a `Touched` handler on the blade.
- Avoid: Sending damage from the client. `Attack:FireServer(target, 50)` is an invitation.
- Avoid: Scripts inside the Tool. Every player gets a copy; fixes need to touch every copy; checks get duplicated and drift.
- Tool has no scripts; Tool name matches a `CombatConfig.Weapons` key
- Animations are owned by you or your group and set to Action priority
- Client sends only "attack" and "block(bool)"

## Pet Hatching and Following End to End
- Avoid: Server-side pet models with `AlignPosition`.
- Avoid: Storing pets as an array of kinds. "Delete the third Dog" is ambiguous.
- Avoid: Numeric table keys in saved data. A sparse numeric table (`{[1]=…, [5]=…}`) does not survive JSON the way you expect.
- Egg model names match `PetConfig.Eggs` keys; each egg has a ProximityPrompt and a PrimaryPart
- Every pet Kind in odds tables has a model in `ReplicatedStorage.PetModels`
- Odds labels come from `PetConfig.OddsPercent`

## Quest Chain System End to End
- Avoid: Saving the quest index. It breaks on the first content update.
- Avoid: Client-side progress counting "because the server also checks later".
- Avoid: One giant `if kind == … elseif` per quest.
- Template includes `Quests = { Completed = {}, Active = { Id = "", Count = 0 } }`
- Every quest id is unique; ids are never renamed without an alias
- No client remote can add progress

## Rebirth and Prestige System End to End
- Avoid: Formulas typed twice, once in the GUI and once on the server.
- Avoid: Rounding up in labels. "1.00M" for 999,999 coins makes players press a button that then refuses.
- Avoid: Rebirth cost growth with no second layer.
- One `RebirthMath` module used by both client and server
- Bulk "max" computed on the server; counts validated for NaN, fractions, bounds and type
- No yield between affordability check and reset

## Round-Based Minigame Loop End to End
- Avoid: Counting down with one remote per second.
- Avoid: Using `wait()` and `spawn()`. Deprecated and throttled; the code uses `task.wait`, `task.spawn` (see Task Library Coroutines…
- Avoid: Storing maps in `ReplicatedStorage`. Every client downloads every map at join.
- `ServerStorage.Maps` children match `RoundConfig.MapNames` exactly
- Every map has `Spawns` (enough parts) and, for Lava Rise, a `Lava` part
- `RoundGui.ResetOnSpawn = false`

## Saved Inventory End to End
- Avoid: Granting with `PlayerData.Get(player)` returning nil and not checking it: the grant silently does nothing.
- Avoid: Yielding (a `task.wait`, a data store call, `GetProductInfoAsync`) between "check the player owns it" and "remove it".
- Avoid: Saving inside every action. Writes are budgeted; save on the autosave and after purchases only.
- Studio API access on, Studio keys separate from live keys
- Only `PlayerData` touches the player data store
- Every remote payload type-checked, length-capped, rate-limited

## Shop with Game Passes and Developer Products End to End
- Avoid: Expecting a timed retry after `NotProcessedYet`.
- Avoid: Two scripts assigning `ProcessReceipt`: one system silently never gets receipts.
- Avoid: Granting in `PromptProductPurchaseFinished` (the docs say it does not confirm a purchase).
- Buyer not in this server returns `NotProcessedYet`; Roblox re-sends it on rejoin or the next product purchase.
- One `ProcessReceipt`, wrapped in `pcall`, returns `NotProcessedYet` on any doubt
- `PurchaseId` and grant saved together; acknowledged only after save

## Weekend Build - Arena Shooter with Server-Checked Hits
- Avoid: Trusting `claimedHit` for damage. Exploiters send any instance.
- Avoid: Server raycast from `HumanoidRootPart` while the client fires from the camera.
- Avoid: No slack in rate limits. Honest players lose shots.
- Damage, interval and range come from shared config; server enforces.
- Server re-raycasts from a tolerance-checked origin; ignores claimed hit for damage.
- Rate limit with jitter slack; unit-direction check.

## Weekend Build - Roleplay Town with Jobs and Paychecks
- Avoid: Paying for time online. AFK farms and auto-clickers drain your economy.
- Avoid: Client-side door locks. Anyone can walk in with a simple exploit.
- Avoid: Unlimited police slots. Kills the cops-vs-civilians balance.
- Jobs as Teams set by server; caps per job; tools swapped cleanly.
- Paycheck requires server-observed job activity in the window; zero pay explained.
- House ownership, lock and guests on server; interior volume enforced.

## Weekend Build - Survival Gather, Craft and Place
- Avoid: World-space saves. Bases land on the wrong plot.
- Avoid: Client-decided yield or recipe. Exploiters craft for free.
- Avoid: Removing ingredients one by one with a yield in between.
- Plot-relative, versioned save with inventory and pieces.
- Gather: tag, distance (plus node size), rate and depletion checked on server.
- Craft: check all, then remove all, no yield.

## fwjelaa Systems - Data and Purchase Guarantees
- Avoid: Adding a second writer (admin tool with `SetAsync`) -> route through `PlayerData` or respect the lease
- Avoid: Editing a released migration step -> add a new step, bump `schemaVersion`
- Avoid: Grant function that yields or mutates before validating -> validate first, then mutate synchronously
- Only `PlayerData` writes player keys; only `Receipts` sets `ProcessReceipt`.
- `SimulateLoadFailure` kicks without saving; `TestProfileKey` gives a fresh profile.
- Play/Stop/Play quickly exercises the locked path without data loss.

## fwjelaa Systems Library
- Avoid: Installing next to an existing data module -> migrate to one writer before shipping
- Avoid: Leaving an old `ProcessReceipt` assignment -> grep `ProcessReceipt`; keep `Receipts.Start` only
- Avoid: Using a per-system example and Main together -> one bootstrap only
- One data writer, one `ProcessReceipt`, one server Script, one remote creator.
- Config asserted at startup without errors (Output is clean on Play).
- Paid currencies, paid modifiers and restricted alternatives set.

## Procedure: system builder

### Procedure
1. Find the closest worked build. List `24 Worked Builds/` and read the matching note fully before writing code. If none matches, read `24 Worked Builds/Saved Inventory End to End.md`: it is the foundation build whose data layer, remote helper and rate limiter the others reuse. Reuse existing plumbing instead of creating parallel versions.

2. Write the decisions first. A short table of the choices that generate support tickets if left implicit. Examples from the builds: what a "day" is (fixed reset at 00:00 UTC plus an offset beats a rolling 24 hours), what happens on a missed day, what happens when the bag is full (refuse the claim so "either everything happened or nothing did"), what is stackable versus unique, and what the client is allowed to know.

3. Lay out the folders.
   ```
   ReplicatedStorage/Shared        config, item catalog, remote helper (Net), types
   ServerScriptService/Server      Main (the only server Script), PlayerData,
                                   DataTemplate, RateLimiter, Services/<Feature>Service
   ServerStorage                   things the client must never clone (Tools, secret tables)
   StarterPlayerScripts/Client     one LocalScript or controller per client feature
   ```
   One server `Script` requires modules in a known order; everything else is a `ModuleScript`. Display data (names, icons) is shared; prices, odds and grants are read by the server from its own copy. Secrets never sit in `ReplicatedStorage`. Use `--!strict` and typed exports.

4. Shared config. One module describes the content (items, rewards, odds, prices by product key). The server rolls and grants from it; the client only displays it. Odds labels and bonus text are generated from it, never typed by hand. Assert at startup that config is consistent (every reward exists, every odds table sums correctly, every product has a grant).

5. Server service.
   - Public functions are plain, testable functions (`Add`, `Remove`, `Claim`, `Equip`) that validate and mutate profile data synchronously, all-or-nothing.
   - Remote handlers are thin: rate limit, type and value checks, then call the service. Follow the secure-remotes procedure.
   - No yield between a check and the write it guards.
   - Pure logic (streak rules, day maths, odds rolls) lives in pure functions you can unit-test.
   - Server time comes from `os.time()` or `workspace:GetServerTimeNow()`, never the client.
   - Clear per-player state on `PlayerRemoving`.

6. Saving. Use the existing session-locked profile module. If none exists, build it with the datastore-safety procedure: `UpdateAsync` with a lease, distinct ready, locked and failed load outcomes, a schema version, staggered autosave below the lease, release on leave, parallel `BindToClose`. Add new fields through the template and reconcile, never by editing old migration steps. Only the data module touches the data store.

7. Purchases (if any). Grants go through the single `ProcessReceipt` dispatcher, recorded with the `PurchaseId` in the same write. Prices on screen come from `GetProductInfoAsync`. Paid random items need full odds disclosure and PolicyService gating. Follow the monetization-compliance procedure.

8. Client controller and UI.
   - The controller listens to server-owned state (attributes or a snapshot remote) and renders it. Labels never show local guesses.
   - Requests are sent as intent; the UI shows the server's answer (`ok`, `TooFast`, `NotOwned`, `BagFull`) with a clear message.
   - Per-entity visuals (pets following, effects) run on clients, culled by distance, with frame-rate independent smoothing.
   - Build UI with the ui-builder procedure.

9. Test in Studio (the worked builds' sequence):
   1. Enable Game Settings, Security, Enable Studio Access to API Services, and keep Studio on a separate test key or store.
   2. Give yourself content from the command bar through the service's own functions.
   3. Persistence: change state, Stop, Play again; it must still be there.
   4. Fresh profile via a test key attribute.
   5. Simulated load failure: you must be kicked (or play unsaved) and your save untouched.
   6. Lock contention: Play, Stop, Play quickly; the locked path must behave.
   7. Multi-client with two players: one player's actions never leak to the other.
   8. Spam and fuzz the remotes from a Studio-only script: most return `TooFast`, nothing is created from nothing.
   9. Unit-test pure functions (TestEZ or Jest-Lua).

10. Write the exploits table. For each attack (unowned ids, NaN or negative counts, long strings, double submit, join a second server before the first saves, local Tool clones, request floods, edited client config), name what stops it. Note what the system does not stop on its own, such as future callers of `Add` without validation.

### Hard rules
- One server Script, one remote creation list, one data writer, one `ProcessReceipt`.
- The client never decides prices, rewards, odds, damage or time.
- No yields between check and write; all-or-nothing grants.
- Studio tests never touch live data.
- All code labelled honestly: say "reviewed, not run" until it has been played.

### Checks before finishing
- [ ] Decisions table written.
- [ ] Folder layout matches the convention; strict types on.
- [ ] Config asserted at startup.
- [ ] Remote handlers rate limited and validated; services synchronous.
- [ ] Data saved through the session-locked module; schema updated.
- [ ] Client renders server state only.
- [ ] Persistence, fresh key, load failure, lock, two-client and spam tests run.
- [ ] Exploits table written.

## Procedure: systems

### Procedure
1. Survey first. Grep the project for `ProcessReceipt`, `GetDataStore`, `UpdateAsync`, `SetAsync`, `RemoteEvent`, `RemoteFunction`. If a data module or receipt handler already exists, do not install a second one: either migrate to `PlayerData`/`Receipts` (one writer, one `ProcessReceipt`) or adapt the services to the existing module's `Get`/`MarkDirty` equivalent. Two writers or two receipt handlers is a hard failure.
2. Install only what is needed, plus dependencies: every server service needs `PlayerData`; `Rewards` needs `Currency` + `Inventory`; `Inventory` needs `Policy`; `Shop` needs `Receipts`; `EggHatch` needs `Currency`, `Inventory`, `Policy`. All need the Shared folder.
3. Configure. Edit `FwjelaaConfig` (replace every `id = 0` with real Developer Product / Game Pass ids; ask the user, or leave 0 and say so: id 0 products are never prompted) and `FwjelaaSecrets`. Mark every currency `paid = true` if Robux can buy it directly or indirectly.
4. Wire in this order (see `examples/Main.server.luau`): `PlayerData.Configure` -> `Policy.Init` -> service `Init(config)` calls -> cross-module hooks (luck sources, custom grants, prompt checks, quest feeds) -> `Receipts.Start` -> `PlayerData.Start`. Services register their profile slice and remotes in `Init`; nothing loads before the slices exist; `Receipts.Start` asserts every product has a grant.
5. Client. Clients use `Net.Request` / `Net.On`, render attributes (`Coins`, `Rebirths`, `EffectiveLuck`, `Pass_<key>`, `PaidRandomAllowed`, `DataReady`) and show `Feedback.Text(result.code)`. Build real UI with the ui-builder procedure.
6. Extend with new services in the same shape: `Init(config)` that asserts config, calls `PlayerData.RegisterSlice`, declares remotes with `Net.Handle`; public functions that validate then mutate `profile.Data` synchronously and call `PlayerData.MarkDirty`.
7. Test (step list below), then score with `quality-score` (system rubric, minimum 8.5).

### Module contracts (the parts agents get wrong)
- Net. `Net.Handle(name, { rate = { burst, perSecond }, args = { validators }, handler })`. Order: rate limit -> arg count -> per-arg type/range -> handler (context checks, act). Extra args rejected. `exclusive` (default on) gives one in-flight request per player per remote. Rejections are scored (`Net.Violation`, `Net.GetViolationScore`), logged at most once per 30 s per player, never kicked on one. Validators: `T.integer`, `T.number`, `T.string(maxBytes, pattern)` (UTF-8 checked), `T.key(map)`, `T.oneOf`, `T.guid`, `T.vector3`, `T.array`, `T.instance`, `T.optional`. No `InvokeClient` exists anywhere.
- PlayerData. Lease `{Token, JobId, ExpiresAt}` (90 s) checked inside `UpdateAsync`; every save fenced by token; `ready`/`locked`/`failed`/`corrupt`/`newer` are distinct and only `ready` has a save path; staggered dirty-gated autosave that doubles as the lease heartbeat (30 s, clamped to lease/3); save + release on leave; `PlayerData.OnRelease(hook)` registers final writes on leave (Leaderboard uses it); parallel `BindToClose` waits for the saves and those hooks with a 26 s deadline (3 s in Studio); `findUnsavable` refuses NaN, infinity, Instances/Vector3, mixed or holed arrays before writing; `keyInfo` user ids and metadata passed through. `ProcessPurchaseAsync` records grant + `PurchaseId` + purchase log in the same document and write; returns `granted` only after the save. Studio switches (ServerStorage attributes): `TestProfileKey`, `SimulateLoadFailure`.
- Receipts. The only `ProcessReceipt`. Unknown product, absent player or unloaded profile -> `NotProcessedYet`. Paid grants force past a full bag. Limits and policy are checked at prompt time in `Shop.PromptProduct`, never by refusing a paid receipt. Retired products keep their entry. `Receipts.Granted` fires at most once per purchase, after the save (not for a redelivered receipt), so use it for announcements and analytics and keep anything the player owns in the grant.
- Shop. Soft-currency `Shop.Buy(key, qty)`: price from server config, affordability and bag space checked, then spend + grant with no yield. Passes: ownership cache from `UserOwnsGamePassAsync` (errors retried, never cached as "not owned"), updated by `PromptGamePassPurchaseFinished`. Prices on screen: `GetProductInfoAsync` on the client (see `examples/Shop.client.luau`).
- EggHatch. `computeFinals` (luck, pity counter, obtained once-items) feeds both the roll and `Eggs.GetOdds`, so display and roll cannot diverge. Luck has one function and one cap; paid luck sources and boosts are excluded for restricted players. `EffectiveLuck` attribute + `Eggs.OddsChanged` push keep open odds panels live. Boost preview returns numeric before/after and `atCap`. Boost products check `IsAtMaxLuck` and `CanAddTimedBoost` at prompt time; `GrantTimedBoost` always lands for a paid purchase (with the list full it extends or merges into an existing boost). Paid eggs (price currency `paid = true` or `paid` flag) are refused server-side when `ArePaidRandomItemsRestricted` is not exactly `false`; `restrictedNote` names the alternative (the example config gives a free quest path). Pity counters are saved. Hatched uniques carry `Paid` provenance.
- Policy. Two separate gates, `CanBuyPaidRandom` and `CanTradePaid`, fail closed (missing key, error, not fetched = restricted), retried in the background. `ForceRestrictedPolicy` ServerStorage attribute forces the restricted path in Studio.
- Inventory. Stable GUID per unique, never index-based; `CanAdd` before `Add`; `CanTrade(player, uid)` combines `tradable` with `Policy.CanTradePaid` for `Paid` items.
- Codes / DailyRewards / Quests. Mark-and-grant in one synchronous block after `Rewards.CanGrant`; refused (nothing marked) on a full bag. Codes: server-only list, normalised input, expiry by server UTC, one use per player, miss lockout by UserId. Daily: fixed UTC reset with offset, streak/grace as pure functions, countdown computed on the server. Quests: progress only from server code via `Quests.Report`.
- Rebirth. Closed-form geometric bulk cost and max, corrected to exact; registers the earn multiplier on its currency.
- Leaderboard. Profile is the truth; ordered store is an index. Studio uses `<storeName>_STUDIO` boards, like PlayerData. Writes every 120 s only when changed, plus once on leave from the detached profile; reads one page per board per 120 s, staggered; budget checked before both; monotonic boards never lower; weekly boards are a new store each Monday 00:00 UTC; `LogEncode` for simulator-scale numbers; `exclude` for bans and deletion requests.

### Decisions baked in (change consciously)
| Decision | Default | Why |
|---|---|---|
| Load failure | kick with a clear message | never play on defaults that could save over real data |
| Newer schema | refuse and kick | rolling updates would strip new fields |
| Day reset | 00:00 UTC + offset | honest countdown, every server agrees |
| Full bag on free reward | refuse, nothing marked | all-or-nothing |
| Full bag on paid receipt | grant anyway (force) | the player already paid |
| Rebirth | whole balance resets | the leftover is part of the trade |
| Timed luck boosts | expire in real time, offline too | simple and honest; state it in UI |
| Odds disclosure | on every egg, paid or not | removes the "is this paid?" grey zone |

### Exploits this library stops (and what it does not)
| Attack | Stopped by |
|---|---|
| Wrong types, NaN, infinity, fractions, long or invalid UTF-8 strings, extra args | `Net` validators |
| Remote floods / auto-clickers | `RateLimit` per remote per player, `exclusive` busy flag |
| Double submit / race to dupe | synchronous check-and-write, no yields, busy flag |
| Second server writing old data | lease + token fence in every `UpdateAsync` |
| Redelivered or concurrent receipts | `PurchaseId` recorded with the grant, `duplicate` path |
| Client-sent prices, odds, rewards, time | none accepted; all from server config and `os.time()` |
| Brute-forcing codes | rate limit + miss lockout by UserId |
| Restricted player buying paid random items via a side pop-up | gate in the server prompt path, not the UI |

Not stopped on its own: future server code that calls `Currency.Add` or `Inventory.Add` with unvalidated values; trades between players (no Trade module yet: use `Inventory.CanTrade` for both sides plus a ledger, vault `Trading Systems Without Duplication`); movement and combat exploits (use the Melee Combat worked build).

### Hard rules
- One `PlayerData`, one `Receipts.Start` (`ProcessReceipt`), one `Main` Script, one place that creates remotes (`Net`).
- Never edit migration steps after release; add a new one and bump `schemaVersion`.
- Never call `PlayerData.Get` inside a leaderboard `source` (use the profile argument).
- Never prompt a product with `id = 0`; never hard-code a Robux price.
- Treat policy facts as "as of October 2026" and tell the user to recheck the Creator Hub before shipping.
- Label results "reviewed, not run" until the specs and Play tests pass.
