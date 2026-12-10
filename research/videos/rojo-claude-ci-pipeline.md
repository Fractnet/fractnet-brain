---
title: How Pros Build Roblox Games with VS Code, Rojo, and Claude
tags: [research/video]
---
# Rojo + Claude Code + GitHub CI/CD pipeline
- Source: Crusherfire, https://www.youtube.com/watch?v=J7-8pSjvToI
- Date: 2026-11-21 · Length: 61:43 · Studied: 2026-12-10
- TL;DR: Game as files (Rojo) in Git; Claude Code edits them, tests in Studio over MCP and opens a PR; CI type-checks, lints and runs specs on a CI place, merges publish to staging and a GitHub release publishes production. Rated 8/10: the closest public match to our template, with exact Open Cloud scopes and branch rules.

## Why files, not Studio
- Agents read/search/edit files faster and with fewer tokens than editing scripts through MCP tools.
- Git gives a reviewable diff per agent change, CI on PRs, and worktrees for parallel agents.
- Built-in Script Sync syncs only scripts and folders; Roblox docs point to Rojo for whole-project version control.
- Claims the Rojo VS Code extension is outdated; runs Rojo from the CLI instead (contrast [[research/videos/rojo-wally-vscode-setup|Leif]], who uses it).

## Toolchain (Windows, PowerShell)
- VS Code extensions: Luau Language Server, StyLua, Selene, GitHub Pull Requests, Claude Code.
- Git (default branch `main`), GitHub CLI (`gh auth login`), `git config --global user.name/user.email`.
- Rokit pins `rojo`, `stylua`, `selene`, `luau-lsp`, `lune` in `rokit.toml`. pesde installed from its release zip with `self-install`; its docs advise against installing it through Rokit.
- pesde flow: `pesde init` (target roblox, Rojo script package), `pesde add`, `pesde install`; map `Roblox_Packages` into ReplicatedStorage in `default.project.json`; `selene.toml` needs `std = "roblox"`.
- Node.js 22+ for the community Studio MCP server (repo not named in audio), added with `claude mcp add --scope user`; the built-in Studio MCP also works.
- His open-source skills plugin: 13 skills (style, architecture for his module loader, Rojo, testing, profiling) plus hooks that force skill loading before Luau edits and run type check, lint and format.

## Agent workflow
- Plan first: an interview skill asks design questions (snapping, rate limits, server validation), then an HTML plan to approve before building.
- Effort set to high. Claude builds on a feature branch and opens a PR; review in VS Code with line comments handed back to Claude.

## CI/CD
- Three experiences: CI (specs run there), staging, production. IDs in `places.json`; multi-place repos keep each place under `places/`.
- Open Cloud key, experience-restricted: Universe Places Write (all three) + Luau Execution Sessions Write (CI only). No IP restriction (GitHub runner IPs unknown). Stored as a GitHub secret by a script.
- Roblox recommends a dedicated key account: at least 2 days old, age or ID verified, 2-step on.
- Ruleset "Protect Main": block deletion and force push, require PR, 0 approvals when solo, required checks `checks` + `specs`. Not enforced on private repos without GitHub Pro/Team.
- Merge to main: build, luau-lsp, Selene, StyLua, specs, then publish to staging. Tag a GitHub release (v1.0.0): publish to production.
- Fixes: re-paste the secret if specs fail on auth; restart the PC when a new tool isn't on PATH; `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser` for npm/npx; `rojo serve --port 34873` when 34872 is taken by another agent.

## New vs the brain
- Already covered: Rokit pins, Selene/StyLua/luau-lsp in CI, cloud tests for engine logic ([[skills/Tools/roblox-tooling/Roblox Tooling - Pipelines Reference|Pipelines]] "Code Pipeline"; [[skills/Tools/roblox-tooling/Roblox Tooling Reference|Tooling Reference]] §3 Wally/pesde, lest `cloud` backend). Key hygiene in Pipelines "Asset Upload Automation".
- New: exact key scopes per experience, the CI/staging/prod trio with release-tag promotion, ruleset settings and private-repo cost, dedicated-key-account requirements, port clash with parallel agents.
- Contradicts nothing; the brain prefers IP-restricted keys, which GitHub-hosted runners can't use.
- Wally: not covered. He uses pesde only. Wally setup is in [[research/videos/rojo-wally-vscode-setup|rojo-wally-vscode-setup]].

## Mistakes to avoid
- Merging agent PRs unread; you lose the ability to tell when the AI is "confidently wrong".
- One unrestricted key on your main account; keys shown on screen.
- Expecting branch protection on a free private repo.

## Apply to Fractnet (our application, not the source's claims)
- Check our template's workflows against this: CI place for specs, staging on merge, prod only on a release tag.
- Create a dedicated key account and per-purpose keys with the two scopes above.
- Give each worktree agent its own Rojo port; write the port rule into AGENTS.md.
- Compare his hooks (skill-before-edit, lint/format after edit) with ours in [[skills/Tools/roblox-studio-mcp/Roblox Studio MCP - Extended Reference|Studio MCP Extended]].

Return to [[research/README|Research Index]].
