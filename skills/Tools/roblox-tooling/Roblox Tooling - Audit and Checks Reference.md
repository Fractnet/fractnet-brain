---
title: Roblox Tooling - Audit and Checks Reference
source: fwjelaa vault 0.1.0 plugin (commands/audit.md, hooks/README.md) by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); condensed
---

# Roblox Tooling - Audit and Checks Reference

A static Luau check list worth enforcing (lint, hook or review) and a whole-project audit procedure.

## Static checks (regex + block tracking; treat hits as leads, not verdicts)
Strip comments and strings before matching. Skip Packages, DevPackages, ServerPackages, _Index, node_modules, .git.

| id | sev | flags |
|---|---|---|
| deprecated-wait/spawn/delay | warn | global `wait(`, `spawn(`, `delay(` unless the file defines its own |
| instance-new-parent | warn | `Instance.new(class, parent)` |
| remote-unvalidated-args | warn | `OnServerEvent`/`OnServerInvoke` handler using a client argument with no `typeof`/`type`/`tonumber`/`IsA`/lookup/validator (type annotations do not count) |
| remote-invokeclient | warn | any `:InvokeClient(` |
| datastore-no-pcall | error | `GetAsync/SetAsync/UpdateAsync/IncrementAsync/RemoveAsync` outside pcall/xpcall/Promise/retry |
| datastore-setasync-player | warn | `SetAsync` on player-keyed data |
| datastore-no-bindtoclose | warn | a `PlayerRemoving` save with no `BindToClose` in the file |
| receipt-bad-return | error | `ProcessReceipt` returns true/false/nil or has no `NotProcessedYet` path |
| receipt-no-idempotency | warn | `ProcessReceipt` file never mentions `PurchaseId` |
| receipt-grant-before-save | warn | value or attribute change before the first save in the handler |
| paid-random-no-policy | warn | `MarketplaceService` + `math.random`/`Random.new` with no `PolicyService`/`ArePaidRandomItemsRestricted` |
| connect-in-loop | warn | `:Connect(` inside a loop or per-frame handler with no stored disconnect or cleanup bag |
| while-true-no-yield | error | `while true do` / `repeat ... until false` with no yield, break or return |
| client-sets-currency | error | client script assigns leaderstats/currency `.Value` or `SetAttribute("Coins", ...)` |
| findfirstchild-chain | info | `:FindFirstChild*(...)` result indexed immediately |

Silence a deliberate case with an ignore comment plus a reason. Known limits: does not follow `require`, client/server decided by path, multi-line constructs approximated.

Hook idea for agents: a PostToolUse hook on Write/Edit runs the checker on changed Luau lines only; errors return `{"decision":"block","reason":...}` (the agent fixes them next turn), warnings return `additionalContext`. One command line can serve both sh and PowerShell: `` echo `# <#` >/dev/null; sh check.sh; exit $? #> >$null; powershell -NoProfile -ExecutionPolicy Bypass -File check.ps1; exit $LASTEXITCODE ``.

## Project audit procedure (review only; offer fixes after)
1. Run the static checks; confirm or dismiss each hit with a reason.
2. Map what checks cannot see: entry points (`OnServerEvent`, `OnServerInvoke`, `InvokeClient`, `Touched`, ProximityPrompt, ClickDetector); data (`GetDataStore`, `UpdateAsync`, `SetAsync`, profile libraries, `BindToClose`, `PlayerRemoving`); money (`ProcessReceipt`, purchase prompts, `UserOwnsGamePassAsync`, `PolicyService`, randomness near anything bought); runtime cost (`while true`, per-frame handlers, `:Connect(` in loops, `Instance.new` in hot paths). Note server, client and shared files.
3. Review in order: remotes (rate, type, value, ownership, lock) -> data (pcall, retries, session lock, UpdateAsync, autosave, BindToClose, receipt idempotency) -> exploits (economy and combat threat model, dupe races, purchase abuse) -> performance (leaks, unyielding loops, per-frame allocations; label "static, not measured" without Studio numbers) -> paid random items (odds before purchase, fail-closed policy gate).
4. Rank fixes: **P0** lost or duped data or purchases, client-controlled currency/items/damage, exploitable remotes, ProcessReceipt errors, paid random items without policy gate or odds. **P1** freezes and crashes (unyielding loops, InvokeClient hangs), unprotected DataStore calls, missing BindToClose. **P2** leaks, per-frame waste, connection buildup, replication churn. **P3** deprecated APIs, `Instance.new` parent arg, unchecked `FindFirstChild` chains, style.
5. Report: counts line; ranked table `# | P | Area | File:line | Problem | Why | Fix | Effort S/M/L` (group repeats); dismissed findings with reasons; top 3 next fixes.
