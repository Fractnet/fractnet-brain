---
title: Roblox Security - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Security - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Admin Commands Done Safely - Permissions and Audit Logs
- Avoid: Free-model admin from the toolbox -> Official source, read it, or in-house registry
- Avoid: Client-side rank checks -> Server `can()` in the registry
- Avoid: Group lookup error grants access -> Fail closed
- Role resolution on the server, failing closed; capability per command.
- One registry behind chat commands, panel and console helpers.
- Safe argument parsing; peers and superiors protected.

## Autoclicker and Macro Detection for Combat Remotes
- Avoid: Server accepts every click -> Cadence cap from game data
- Avoid: Kicking on bucket overflow -> Drop excess silently
- Avoid: Banning on low variance -> Soft signals and review only
- Every action remote has a server cadence cap derived from weapon or ability data.
- Hold-to-repeat offered wherever clicking speed is not the intended skill.
- Mash mechanics capped at a human-plausible counted rate.

## Creator Account Security and Takeover Recovery
- Avoid: 2SV via email only, on an email with weak security.
- Avoid: Owner account used daily for plugins, Discord files and testing.
- Avoid: Contractors with live edit access and funds permissions.
- Owner "vault" account separate from daily account; 2SV with app or key; backup codes offline.
- Email account secured with strong 2FA.
- Games owned by a group; funds permission limited to one or two people.

## Detecting Combat Exploits - Reach Rate and Aim
- Avoid: Accepting damage, multipliers or crits from the client -> Server computes from server stats
- Avoid: Casting from the client's origin -> Server origin, small offset allowed
- Avoid: Rewinding the attacker as well as the target -> Rewind targets only
- Client sends intent and targets only; never damage or stats.
- Server swing records with move data windows.
- Lag-compensated reach for PvP, bounded rewind.

## Detecting Movement Exploits - Speed Fly Noclip Teleport
- Avoid: Server moves without exemption -> Route every server move through one helper
- Avoid: Using `FloorMaterial` for grounded -> Server raycast
- Avoid: Flagging falls as fly -> Require "not descending"
- Movement cheating made worthless where possible (checkpoints, zone gates, distance-checked interactions).
- Every server-initiated move goes through an exemption helper.
- Teleport, hover and noclip checks with conservative thresholds.

## Economy Exploits - Dupes Races and Purchase Abuse
- Avoid: Yield between validation and write -> Synchronous commit
- Avoid: Item inventories as counts or arrays -> GUID-keyed dictionaries
- Avoid: Saving two trading profiles in arbitrary order -> Escrow record or receiver-first saves
- Every economic action goes through one synchronous commit with validation.
- Non-fungible items have GUIDs that persist through trades.
- Cross-player transfers use escrow or a safe save order.

## Exploits and Anti-Cheat
- Avoid: Kicking on one heuristic hit -> Suspicion score, multiple distinct signals
- Avoid: Instant visible punishment -> Delay; quiet mitigation first
- Avoid: Movement checks without server-move exemptions -> Every server move calls the exemption
- Threat model written for each new feature.
- All purchases granted in `ProcessReceipt` or checked with `UserOwnsGamePassAsync`.
- Prompts, click detectors and Touched validated like remotes.

## False Positives Lag and Fair Enforcement
- Avoid: Acting on single detectors -> Weighted, capped, multi-category scores
- Avoid: Counting correlated checks as independent -> Categories; caps per rule
- Avoid: New rules straight to enforce -> Shadow, review sample, canary
- Base rates understood: no visible punishment from one detector.
- Rules have ids with versions, categories, weights, caps and modes.
- Consequences require two categories unless a certain signal fired.

## How Exploits Work - The Client Boundary
- Avoid: Treating replicated data as private -> Secrets in ServerStorage; display copies only on the client
- Avoid: Trusting character state -> Server records the dash it authorised
- Avoid: Relaying raw arguments -> Validate, rebuild, then relay
- Every client-visible script is treated as public source.
- No secrets (odds, unreleased content, admin lists, internal URLs, keys) in replicated containers.
- Every client-to-server channel used by the feature is listed and validated on the server.

## Logging Bans and Appeals
- Avoid: Banning on the first signal -> Ladder; restrictions and mitigation first
- Avoid: Kicks only -> Kicked exploiters rejoin in seconds; use `BanAsync` for confirmed…
- Avoid: Specific ban messages ("speed detected") -> Neutral message plus case id
- `Players.BanningEnabled` set in Studio.
- One enforcement module; evidence recorded before every action.
- Escalation from `GetBanHistoryAsync`; scopes consistent.

## Rate Limiting and Abuse Prevention
- Avoid: Rate limit after expensive parsing or DataStore calls -> Rate limit first
- Avoid: One global cooldown table keyed by player name -> Key by `Player` (or `UserId`), clear on leave
- Avoid: Kicking on rate-limit hits -> Log and score; drop the request
- Every client-triggerable entry point has a per-player limit as its first statement, then type and range checks on every argument.
- Limits are 1.5x to 2x the fastest legitimate use, with logged rejections.
- Backend calls go through server-wide budgets.

## Remote Abuse Patterns and Rate Limiting in Practice
- Avoid: Expensive lookup before the rate limit -> Rate limit first
- Avoid: Range check without a finite check -> `math.isfinite(x)` (or `x == x`) first
- Avoid: Payload `userId` used as identity -> Use the injected sender
- Every remote goes through one guard: rate, shape, bounds, lock, act, score.
- Numbers: finite, integral where needed, ranged.
- Strings: length cap, valid UTF-8, membership in fixed sets for keys.

## Server Authority and Validation
- Avoid: Validating only type, not value -> Add finiteness, range, integrality, length
- Avoid: Trusting Tool attributes or names from the client's copy -> Look up by id in server state
- Avoid: Yield between check and write -> Mark first; plan-then-apply; busy flags
- Every remote handler starts with rate limit and `Guard.args`.
- Every numeric argument is checked for NaN, infinity, range and integrality.
- Every Instance argument is checked for type, location, ownership and distance.

## Testing Your Own Remotes - Fuzzing and Abuse Tests
- Avoid: Harness reachable in live servers -> Three-layer gate: location, `IsStudio`, no remote entry
- Avoid: Fuzzing against real DataStore data -> Studio API access off or test scope
- Avoid: Only testing "valid but wrong" values -> Include NaN, inf, huge, deep, wrong types
- Handlers registered through a router as plain functions.
- Harness gated by location, `RunService:IsStudio()`, and no remote trigger.
- Fuzzing never touches live data.

## Threat Modeling a Roblox Game
- Avoid: Ranking by how loudly players complain -> Rank by impact, reach, ease and stealth
- Avoid: Modeling only remotes -> Include Touched, prompts, owned physics, saves, third-party…
- Avoid: Ignoring "server to future server" -> Validate on load; invariant checks
- Assets listed with where their truth lives and who may change them.
- Trust boundaries drawn, including saves, HTTP, receipts, admin and third-party assets.
- Each boundary walked with STRIDE plus races and physics claims.

## Procedure: secure remotes

### Procedure for a new remote
1. Decide whether it needs to exist. State that only changes on the server belongs in attributes or replicated values, not events. Use a remote for moments (an action, a request), attributes for state (Debugging Client-Server Desync).

2. Pick the type.
   - `RemoteEvent` for anything that must arrive (requests, state changes, purchases).
   - `UnreliableRemoteEvent` only for small, sequenced, replaceable data such as cosmetic positions at 10 to 20 Hz. Payloads over 1,000 bytes are dropped silently (Roblox docs). Never use it for "stop" messages or state changes.
   - `RemoteFunction` only client to server. Never call `InvokeClient`: a crashed or malicious client can hang the server thread forever.

3. Create it on the server, in one folder, from one list. One server module creates every remote at startup. The client only waits for them. No remote is ever found by a name that content could reuse.

4. Write the handler in this exact order (the order matters because cheap checks must run before expensive ones):
   1. Rate limit, first statement, keyed by `Player` (or `UserId`) and a fixed action key, never by a client string. Set the limit at 1.5x to 2x the fastest legitimate use (rule of thumb from the vault).
   2. Shape and type: `typeof` every argument. Reject extra or missing arguments.
   3. Value checks:
      - Numbers: finite (`x == x` rejects NaN, and check against `math.huge`), integral where counts are expected, inside a range.
      - Vectors: every component finite, magnitude capped.
      - Strings: length cap, valid UTF-8, membership in a fixed set when it is an id or key.
      - Tables: key count and depth caps; never iterate a client table without a cap.
      - Instances: class check, `IsDescendantOf` the expected folder, ownership, and distance from the character. Prefer sending ids and looking up server objects.
   4. Context: is the player alive, in range, owning the item, off cooldown (one server function computes effective cooldown), not already busy?
   5. Lock and act: no yield between the check and the write it guards. Mark state first or hold a per-player busy flag. Two requests that both pass a check before either writes is how items get duplicated.
   6. Score, do not shout: on rejection drop silently and count a violation. Do not `warn` per request (log flooding) and do not kick on one violation (bad connections look like cheaters).

5. Compute outcomes on the server. Damage, prices, rewards, durations and multipliers come from server data only. The payload never carries a price, a damage number or a `userId` to act on (use the injected `player`).

6. Relay safely. When one client's action must be shown to others, build a fresh payload on the server and send that. Never `FireAllClients(...)` the caller's raw arguments. Filter by interest (nearby players) and limit tightly, because one request fans out to every client.

7. Clean up. Every per-player table (buckets, busy flags, last-swing times) is cleared on `PlayerRemoving`.

### Budgets to respect
- Client to server: about 500 requests per second per client, shared by all remotes of the same type (Roblox docs). A reliable remote fired every frame at 60 fps uses 60 of them and delays everything else, including purchase confirmations.
- Unreliable payloads: under 1,000 bytes or they are dropped (Roblox docs).
- Make value-granting actions idempotent so a retry never pays twice.

### Procedure for a review
1. List every remote, its type, direction and handler. Compare against the creation list; anything created elsewhere is a finding.
2. For each handler, check the six steps above in order and mark which are missing.
3. Grep for `InvokeClient`, `FireAllClients(` with forwarded arguments, `task.wait` or DataStore calls between a check and a write, and client-supplied prices or damage.
4. Check that debug, admin and test remotes are absent from live servers, or gated by `RunService:IsStudio()` plus a server allowlist.
5. Check Touched, ProximityPrompts and ClickDetectors with the same rules: they are client-triggerable entry points too.
6. Report findings ranked by impact (money and items first, then combat, then cosmetics), each with the line, the attack and the fix.

### Hard rules
- No `InvokeClient`, anywhere.
- No client-supplied numbers that change economy or combat outcomes.
- No yield between check and write on any handler that moves value.
- Errors are not validation. A handler that throws on bad input may leave half-written state; reject explicitly.
- Do not write exploit code. Abuse tests run only in Studio against your own handlers.

### Checks before finishing
- [ ] All remotes created by the server in one place.
- [ ] Every handler: rate limit, type, value (NaN, infinity, range, length), context, lock, act.
- [ ] Unreliable remotes carry small, loss-tolerant data only.
- [ ] Relays send server-built values with interest filtering.
- [ ] Per-player state cleared on leave.
- [ ] A honeypot remote and direction checks log suspicious clients (optional but recommended).
- [ ] Abuse-tested in Studio (see the anti-exploit-review procedure).

## Procedure: anti exploit review

### Procedure
1. Read the client boundary. Assume every client is modified. A modified client can read every replicated script and value, fire any remote with any arguments, move its own character and any physics it owns, and fake input. It cannot run code on the server or change server-owned state directly. Everything in `ReplicatedStorage`, `StarterPlayer` and `StarterGui` is public source.

2. List the assets. For each thing worth stealing or breaking, write where its truth lives and who may change it: currency, items, progression, purchases, leaderboards, other players' experience, admin powers, the save itself.

3. Draw the trust boundaries. Client to server (remotes, Touched, ProximityPrompts, ClickDetectors, owned physics, character position), server to DataStore (and future servers loading that data), HTTP and webhooks, receipts, admin tools, third-party assets and plugins.

4. Walk each boundary with STRIDE (spoofing, tampering, repudiation, information disclosure, denial of service, elevation of privilege) plus two Roblox-specific classes: races (two requests passing one check) and physics claims (anything the client owns).

5. Score and sort. Rank each threat by impact, reach, ease and stealth, not by how loudly players complain. For each, ask first "can design make this impossible?" before "how do we detect it?". Write accepted low risks down with a reason and a monitoring plan.

6. Check the high-value areas in this order.
   - Economy: every value-moving action goes through one synchronous commit (plan, validate, apply, record) with no yield inside. Non-fungible items have GUIDs that persist through trades. Cross-player transfers use escrow or a safe save order. Every profile writer, including admin tools, respects the session lock. Balances are capped well below 2^53. Promo, referral and daily rewards resist alt farming.
   - Purchases: grants happen only in `ProcessReceipt`, never from a client remote or `PromptProductPurchaseFinished`.
   - Remotes: apply the the secure-remotes procedure checklist to every handler.
   - Secrets: no odds tables, admin lists, unreleased content, internal URLs or keys in replicated containers.
   - Physics: gameplay-critical unanchored parts are server-owned or anchored, re-asserted after welds.
   - Combat: client sends intent and targets only. Server owns cadence (server-stamped cooldowns, bank-style pacing for melee), reach is checked against server positions with bounded lag compensation (rewind targets only, clamp the rewind), line of sight is checked, targets per swing are capped and deduped, and a rolling DPS backstop compares against the loadout maximum. Ranged attacks use a server origin.
   - Movement: first decide whether movement cheating matters (checkpoints and distance-checked interactions often make it worthless). If it does: teleport, hover and noclip checks with conservative thresholds, a leaky bucket rather than single samples, ping-scaled slack that is clamped, floor velocity subtracted for platform riders, a server raycast for grounded (not `FloorMaterial`), and one helper that exempts every server-initiated move.

7. Design enforcement before building detectors.
   - Mitigate quietly first: rubber-band, drop the request, revert the state.
   - Use a weighted, capped, multi-category score. Visible consequences need signals from two categories unless one certain signal fired.
   - New rules start in shadow mode, then a reviewed sample, then a canary, then enforcement. Fall back to shadow automatically on flag spikes.
   - Log every signal with ping, device, place version, rule version and server frame time.
   - For confirmed cases use `Players:BanAsync` (kicked exploiters rejoin in seconds). Use neutral ban messages with a case id, not "speed detected". Keep alt propagation off (`ExcludeAltAccounts = true`) unless confidence is high. Bans are not applied from Studio; test in a private production place. `Players.BanningEnabled` must be on.
   - Aim statistics go to a review queue, never straight to bans.

8. Test. In Studio only, run a fuzzer against handlers registered as plain functions: nil, booleans, boundaries, NaN, infinity, long strings, deep and huge tables, fake and wrong-place instances, bad vectors, plus race tests (concurrent `task.spawn` calls on every spending handler), spam, out-of-order and leave-mid-action tests. Check invariants (balances, items, busy flags) after every call. Gate the harness three ways: location, `RunService:IsStudio()`, and no remote entry. Never fuzz against live data.

9. Report. A ranked table: threat, asset, boundary, score, design fix, detection (if any), effort. Then the top five fixes to do first.

### Hard rules
- No exploit code, tools or bypass techniques. Describe attacker capability only as needed to design a defence.
- Client-side checks never punish anyone; they are for honest-player experience only.
- No visible consequence from a single detector.
- Assume Roblox's client anti-tamper does not exist when judging server design.
- Quarantine suspicious items on load; do not wipe them.

### Checks before finishing
- [ ] Assets, boundaries and threats written down, scored and sorted.
- [ ] A remote manifest exists or is recommended, enforced at startup.
- [ ] Economy commits are synchronous; items have GUIDs; lock respected by all writers.
- [ ] Detection proposals include shadow mode, logging context and a consequence ladder.
- [ ] Every proposed test is Studio-gated.
- [ ] A written repair procedure and a kill switch per economic feature are recommended.
