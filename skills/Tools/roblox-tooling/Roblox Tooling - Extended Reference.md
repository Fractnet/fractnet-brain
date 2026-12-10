---
title: Roblox Tooling - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Tooling - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Building a Studio Plugin End to End
- Avoid: No `IsEdit` guard -> Return before creating anything outside Edit
- Avoid: Helpers parented to Workspace -> `CoreGui` for visuals; tagged and cleaned otherwise
- Avoid: Connections not cleaned -> One Janitor, cleaned on `Unloading`
- Top-level script is a guard plus one `require`; logic in modules that receive `plugin`.
- `RunService:IsEdit()` guard before any UI is created.
- One Janitor owns every long-lived connection and instance; cleaned on `Unloading`.

## Command Bar and Studio Scripting
- Avoid: Undo in a shared session -> Snapshots; never undo
- Avoid: `require` from the bar after editing a module -> Clone-require
- Avoid: Changing a required module's table to affect a running test -> Gated cheat remotes or attributes
- Edit-only guard.
- Reads shared modules with clone-require.
- Resolves targets by path, tag or attribute, never Selection.

## Creator Store and Toolbox Safety
- Avoid: Inserting directly into the live place -> Scratch place first
- Avoid: Trusting a model because it has many likes -> Read the scripts
- Avoid: Deleting the model and assuming it is gone -> Audit the whole place
- Insert unknown assets only into a scratch place with scripts disabled.
- Read every script in an inserted asset.
- Run the audit script before every release and after installing a new plugin.

## Explorer Properties and Selection
- Avoid: `Ctrl V` expecting paste into selection -> `Ctrl Shift V`
- Avoid: Increment naming on while code uses names -> Turn it off, or look up by tag
- Avoid: Multi-select edit across mixed classes -> Search with `is:` first, then select all matches
- Know `Ctrl Shift X` (search) and `Ctrl Shift P` (property filter).
- Use `is:`, `tag:` and `.` queries before writing a script.
- Review a bulk selection in Properties before typing a value.

## External Tooling - Rojo Wally Selene StyLua
- Avoid: `$path` on `Workspace` without ignoring unknowns -> Map code containers only, or `$ignoreUnknownInstances: true`
- Avoid: Syncing into the live place -> `servePlaceIds` set to the dev place
- Avoid: Mixing Script Sync and Rojo naming -> One convention per repo
- Decision written down: Script Sync or Rojo, and which naming convention.
- `rokit.toml`, `wally.toml`, `wally.lock`, `selene.toml`, `stylua.toml`, `.luaurc` committed.
- Rojo maps code only; world protected; `servePlaceIds` set.

## Git and Source Control for Roblox
- Avoid: Committing `.rbxl` place files as the source -> Code as text; place versions in the cloud
- Avoid: Rojo live-sync from a feature branch into the shared place -> Personal dev places per branch
- Avoid: Code change that renames something the world uses, with no place change (Runtime errors after merge) -> PR "requires" section, done at merge
- Model (A, B or C) chosen and documented, with container ownership.
- `.gitignore` and `.gitattributes` in place; LF everywhere.
- Tool versions pinned; `wally.lock` committed.

## Packages and Asset Reuse
- Avoid: Deleting or moving `PackageLink` -> Never touch it
- Avoid: Editing one copy "just here" -> Use configuration attributes for per-copy differences
- Avoid: Publishing a parent before its nested package -> Publish inside-out
- Packages created under the group.
- Single objects wrapped in a Model before converting.
- Per-copy differences only through root attributes.

## Places Universes and Experience Settings
- Avoid: Studio API access on in the live universe -> Dev universe, or isolated keys
- Avoid: Code assumes `PlaceId ~= 0` -> Handle 0 explicitly
- Avoid: Publishing over the start place with plain Publish when changing start place (Overwrites the wrong place) -> Publish As, choose the current start place
- Dev universe exists and mirrors the live place structure.
- Studio API access on only where data is disposable.
- Environment module for ids; no ids scattered in scripts.

## Plugin Security and Permissions
- Avoid: Treating permission prompts as a sandbox -> Choose plugins carefully; audit
- Avoid: Approving a domain without asking why -> Approve only documented domains
- Avoid: Granting script injection to building plugins -> Code tools only
- Every installed plugin is on the approved list with permissions noted.
- New plugins are audited in an empty place before installation.
- Script injection only for code tools; HTTP domains documented.

## Plugin UI with DockWidgets
- Avoid: Changing the widget id between versions -> Keep ids permanent; change once on purpose
- Avoid: Override flag true with `initialEnabled = true` -> Respect restore unless you have a reason
- Avoid: Hard-coded colours -> Style guide colours, role attributes, one watcher
- `CreateDockWidgetPluginGuiAsync`, permanent prefixed id, restore respected.
- Toolbar button synced to `Enabled` through the property signal.
- Every object themed by role; one `ThemeChanged` connection.

## Plugins - Using and Writing
- Avoid: Using deprecated `CreateDockWidgetPluginGui` -> `CreateDockWidgetPluginGuiAsync`
- Avoid: Recording never finished on error -> Finish with Cancel in the error path
- Avoid: Editing the original script after Save as Local Plugin -> Delete it, edit in `PluginDebugService`
- Plugin debugging on; dev loop through `PluginDebugService`.
- Async widget API, correct `DockWidgetPluginGuiInfo` order.
- Every change in a recording that always finishes.

## Publishing Selling and Updating Plugins
- Avoid: Publishing each update as a new asset -> Publish over the same asset
- Avoid: Selling from a group account -> Individual ownership
- Avoid: Changing seller bank details just before a payout -> Change just after a payout
- Account verified (age check or ID); quota planned.
- For selling: Stripe seller account approved, 2-step verification on, individually owned asset.
- Price within $4.99 to $249.99; store page with video, images in both themes, changelog.

## Selection Editing and Bulk Tools
- Avoid: No ancestor normalisation -> Normalise roots first
- Avoid: Moving parts of a model individually -> `PivotTo` on roots
- Avoid: Editing locked parts silently -> Skip locked; report the count
- Selection read once per operation, filtered by class, normalised to roots and parts.
- Locked parts skipped and counted; packages detected.
- Models moved by pivot; operations choose roots or parts deliberately.

## Studio Assistant and AI Tools
- Avoid: Letting an assistant "fix everything" in one go -> Planning Mode, small steps
- Avoid: No snapshot before AI bulk edits -> Snapshot plus named save
- Avoid: Accepting Code Assist output verbatim -> Review and lint
- Team conventions skill written and enabled for everyone.
- Planning Mode for multi-system work.
- Snapshot and named save before AI-driven bulk changes.

## Studio Interface Tour
- Avoid: Tuning values during a test -> Copy, Stop, paste; or tune attributes in Edit
- Avoid: Running a command with the wrong Client/Server toggle -> Check the viewport border colour first: blue client, green server
- Avoid: Leaving an edit-time preview on -> Every preview tool has an explicit `off` path, used straight after
- Studio installed and signed in; check for the Update button.
- Team custom tab JSON copied into `CustomRibbonTabs`; Reload custom tabs.
- Output: Show Context and Show Source on.

## Studio Settings and Shortcuts
- Avoid: Auto-recovery never checked -> Verify the AutoSaves folder fills during a session
- Avoid: Editor formatting fighting StyLua -> One formatter only
- Avoid: Plugins load during tests -> `LoadUserPluginsInRunModes` off
- Auto-recovery on and the folder verified.
- Output context and source on.
- One formatter, matching indent settings.

## Team Create and Collaboration
- Avoid: Experimenting in the shared place -> Sandbox place
- Avoid: Reverting while others are editing -> Disable Team Create, then revert
- Avoid: Drafts on one PC, working from another -> Commit before switching machines
- Game owned by a group with role-based edit rights.
- Age-check and trusted-friend requirements checked for every collaborator.
- Ownership table and test-object naming agreed.

## Testing Modes - Play Run and Multi-Client
- Avoid: Testing only in solo Test -> Server & Clients for every multiplayer feature
- Avoid: Tuning during a test -> Copy, Stop, paste, or tune attributes in Edit
- Avoid: Assuming Pause freezes everything -> Know which RunService events pause
- Each new feature tested in Run, Test (both sides), and Server & Clients.
- Network Simulator pass at 3G for anything latency-sensitive.
- Device Simulator pass for every UI change.

## Undo and ChangeHistoryService Done Right
- Avoid: Using `SetWaypoint` in new code -> Recordings
- Avoid: Returning early on error without finishing -> `Cancel` on every failure path
- Avoid: Yielding (HTTP, `task.wait`, `WaitForChild`) inside a recording -> Compute first, then a synchronous write block
- All writes go through one helper that begins, commits, and cancels on error.
- `recoverStale` runs at startup.
- No yields inside recordings; computation happens first.

## Version History and Backups
- Avoid: Backup folders inside the place -> Disk exports; one temporary safety copy max
- Avoid: Restoring during a live Team Create session -> Disable Team Create first
- Avoid: Restoring and expecting players to see it -> Publish and restart servers
- Named save with notes before every risky change.
- Surgical snapshot (attributes, JSON, TerrainRegion, `.lua`) for the specific change.
- Removed content exported to disk, verified, listed in a manifest.
