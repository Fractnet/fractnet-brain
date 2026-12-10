---
name: roblox-tooling
last_reviewed: 2026-10-14
---

# Roblox Tooling

> Reference: [[skills/Tools/roblox-tooling/Roblox Tooling Reference|Full reference]]
> More: [[skills/Tools/roblox-tooling/Roblox Tooling - Audit and Checks Reference|Audit and Checks]] · [[skills/Tools/roblox-tooling/Roblox Tooling - Pipelines Reference|Pipelines]] · [[skills/Tools/roblox-tooling/Roblox Tooling - Quality Rubrics Reference|Quality Rubrics]] · [[skills/Tools/roblox-tooling/Roblox Tooling - Resource Links Reference|Resource Links]] · [[skills/Tools/roblox-tooling/Roblox Tooling - Extended Reference|Extended]]
## Quick Reference

- Rojo when files own the truth; Wally for manifests+lockfile (explicit realm). Pin tools via the project's manager; new projects lead with Rokit (Aftman archived, reads `aftman.toml`).
- Selene + StyLua check-mode in CI (no silent rewrites); Lune for standalone Luau; Rojo sourcemap for editor tooling.
- CI gates on parsed results and counts, not exit codes; split logic/file/HTTP/engine suites ([[Roblox Tooling Reference]]).

**Source-of-truth first.** Know Studio vs files before editing; never assume sync. `rojo syncback` pulls saved-place edits, not live two-way sync — dry-run first. Don't impose optional tools. TestEZ archived: keep where used.

**Script writes from plugin/MCP** go through `ScriptEditorService:UpdateSourceAsync` (raw `.Source` writes can clobber an open editor) + one `ChangeHistoryService` recording per bounded mutation. Script Sync conflicts resolve as Keep Studio vs Keep Disk — never assume either side wins. See [[Roblox Tooling Reference]] §§1b–1d.

**Details:** [[Roblox Tooling Reference]] (setup, file layout, CI examples).
