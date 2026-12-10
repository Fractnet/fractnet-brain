---
title: "[General Release] Luau's New Type Solver"
tags: [research/source]
---
# Luau New Type Solver general release
- Source: Yuria_theWitch (Roblox Luau team), https://devforum.roblox.com/t/general-release-luau%E2%80%99s-new-type-solver/4084991
- Date: 2025-11-20 · Type: DevForum announcement · Studied: 2026-12-10
- TL;DR: New solver on by default for nocheck/nonstrict scripts, strict projects opt in per place; a rewritten nonstrict mode warns only on definite errors; two Workspace Scripting properties control solver and default mode. Rated 6/10: needed for project setup, but the brain already logs the rollout.

## Settings
- `Workspace.UseNewLuauTypeSolver` (Default / Enabled / Disabled): per place, applies to every collaborator; drives autocomplete, hover types and Script Analysis. Kept at least one year and until the old engine is sunset.
- `Workspace.LuauTypeCheckMode`: default mode for scripts without a directive; new Roblox templates start at Nonstrict. `--!strict` / `--!nonstrict` directives still win. Kept permanently.
- Strict-mode projects stayed on the old solver by default. Studio Beta toggle removed 2026-01-07; beta users had to set the property to Enabled.
- Old inference engine promised "through 2026". As of this study (2026-12-10) that window is ending: check current Studio status before relying on the old solver.

## What the solver adds
- Read-only table properties; better refinements (tracks type changes through control flow); type functions; better singleton handling; relaxed casts (less casting through `any`).
- New nonstrict: one shared inference pass, separate "typecheckers" per mode. Nonstrict reports lint-style issues (unknown globals, typos) and code that must fail at runtime (a param passed to both `math.abs` and `string.lower`), not code that only might fail.

## Known issues (at release)
- Verbose or unclear error messages; slower in some cases with high Studio memory; some strict-mode false positives and leftover "blocked type" errors.
- Edit-time only: none of this affects live servers.

## New vs the brain
- Already covered by [[skills/Core/roblox-luau-types/Roblox Luau Types Reference|Luau Types Reference]] (rollout date, auto-migration, strict opt-in, new-solver-only constructs) and [[skills/Core/roblox-luau-types/Roblox Luau Types|Luau Types]] (`UseNewLuauTypeSolver` gate).
- New: `LuauTypeCheckMode` as a per-place default; the definite-error rule of new nonstrict; old-engine end-of-2026 horizon.

## Mistakes to avoid
- Assuming strict projects got the new solver automatically.
- "Fixing" new-solver strict errors by casting to `any` instead of fixing real bugs the old solver missed.
- Letting collaborators run different solver settings (it's per place, so set it explicitly).

## Apply to Fractnet (our application, not the source's claims)
- Template places: `UseNewLuauTypeSolver = Enabled`, `LuauTypeCheckMode = Strict`, and keep `--!strict` headers so Rojo files are explicit.
- Note in repo standards which solver CI/luau-lsp assumes, so editor and Studio agree.

Return to [[research/README|Research Index]].
