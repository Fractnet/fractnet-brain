---
name: security-review
description: Exploit and safety review of Roblox Luau code covering remotes, server authority, player data, purchases and trading, with findings ranked by severity. Use when adding or reviewing RemoteEvents or RemoteFunctions, DataStores, ProcessReceipt, game passes, trading or currency, for "can this be exploited", "duped items", "paid and got nothing", or before merging or shipping such code.
---
# Security review

Runs in the game repo. `<brain>` = `.brain/`. A review is peer mode: report findings and don't fix unless asked.

## Scope

The diff (`git diff main...HEAD`) or the files named. List every remote and handler, DataStore read or write, purchase path and client-trusted value before judging.

## Hard rules (check every handler)

- The client sends intent only. Prices, damage, rewards and the acting player come from the server (use the injected `player`).
- Handler order: rate limit (keyed by player + fixed action) → `typeof` every argument → values (finite, integer, range, string length, set membership, instance ancestry and distance) → context (alive, owns it, cooldown) → act with no yield between the check and the write.
- No `InvokeClient`. No raw client args relayed with `FireAllClients`. Per-player tables cleared on `PlayerRemoving`.
- Data: session lock, `pcall` + bounded retry, `BindToClose`, no dupes across servers.
- Money: one `ProcessReceipt`, idempotent, returns `PurchaseGranted` only after the grant is saved. Paid random items show odds and are gated by `PolicyService` (fail closed).

## Procedure detail (open only the section you need)

- Remotes: `<brain>/skills/Core/roblox-security/Roblox Security - Extended Reference.md`, "Procedure: secure remotes > Procedure for a review"; plus `docs/standards/networking.md`.
- Exploit paths: the same file, "Procedure: anti exploit review"; `Roblox Security Reference.md`, "Security Audit Checklist".
- Data: `<brain>/skills/Core/roblox-data/Roblox Data Reference.md`, "9. Data safety checklist".
- Money: `<brain>/skills/Design/roblox-monetization/Roblox Monetization Reference.md`, "3. Centralize Developer Product receipts" and "Monetization checklist".

## Report

| Severity | file:line | Exploit (concrete steps a cheater takes) | Fix |
| --- | --- | --- | --- |

Critical = lost data, free currency or items, server crash. High = gameplay advantage or griefing. Medium = abuse needing effort. Low = hardening. If nothing is found, say so and list what was checked.
