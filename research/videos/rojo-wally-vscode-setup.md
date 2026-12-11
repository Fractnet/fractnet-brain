---
title: How Big Studios Develop on Roblox
tags: [research/video]
---
# VS Code + Rojo + Wally + Git starter setup
- Source: Leif, https://www.youtube.com/watch?v=IJDg6tRJmHo
- Date: 2025-05-19 · Length: 16:05 · Studied: 2026-12-10 · Re-checked: 2026-12-11 (nothing missed; he claims his workflow shipped games with 150M+ plays)
- TL;DR: The classic pro stack (Rokit, Rojo, Wally, Selene, StyLua, Git/GitHub) set up step by step, with Wally realms and the package-types fix. Rated 5/10: solid but basic; its one gap-filler is a Wally walkthrough.

## Setup order
- Rokit from GitHub release (restart PC after), then `rokit init`, `rokit add rojo`, `rojo init`.
- Trim `default.project.json`: remove Workspace entries unless Rojo should own instances.
- Naming: `*.server.luau` Script, `*.client.luau` LocalScript, plain `.luau` ModuleScript.
- Uses the Rojo VS Code extension (Ctrl+Shift+P, "Rojo") to install the Studio plugin and start serving. [[research/videos/rojo-claude-ci-pipeline|Crusherfire]] calls that extension outdated (2026).
- Selene needs a one-line `selene.toml`; StyLua format-on-save via user settings JSON.
- Luau LSP setting "auto imports": completes `require` paths and `GetService` calls.

## Wally
- `rokit add wally`, `rokit add wally-package-types`, `wally init` creates `wally.toml`.
- Copy a package line from wally.run into `[dependencies]`; he renames keys to PascalCase.
- Server-only packages (e.g. ProfileService) go in `[server-dependencies]`.
- `wally install` creates `Packages` and `ServerPackages`; map them to ReplicatedStorage and ServerScriptService in the project file.
- Wally does not export types through its link files; run `wally-package-types` after install (exact command in his description).
- Gitignore `Packages/`, `ServerPackages/`, `sourcemap.json`, and `wally.lock`.

## Git basics
- Commit per meaningful change; feature branch per change (example: tank class); merge via PR, then pull.

## New vs the brain
- Already covered: Rokit/Rojo/Wally/Selene/StyLua roles, realms, committed `wally.lock` ([[skills/Tools/roblox-tooling/Roblox Tooling Reference|Tooling Reference]] §3, [[skills/Tools/roblox-tooling/Roblox Tooling - Extended Reference|Tooling Extended]] "External Tooling").
- New: `wally-package-types` step for typed requires; luau-lsp auto-imports setting.
- Contradicts the brain: he ignores `wally.lock`; the brain says commit it. Follow the brain.

## Mistakes to avoid
- Gitignoring `wally.lock` (non-reproducible installs).
- Shared-realm packages that need server-only deps (Wally fails at resolution).
- Leaving the template's Workspace mapping, so Rojo overwrites map edits.

## Apply to Fractnet (our application, not the source's claims)
- If a repo uses Wally, add `wally-package-types` to the install script and CI.
- Turn on luau-lsp auto-imports in our workspace settings.

Return to [[research/README|Research Index]].
