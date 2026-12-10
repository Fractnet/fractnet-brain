---
title: Roblox Studio MCP - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Studio MCP - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## AI-Ready Project Boilerplate - Repo Layout Agents Navigate Well
- Avoid: One giant server script; every task starts with reading all of it.
- Avoid: CLAUDE.md as a 600-line manual that dilutes the rules that matter.
- Avoid: No single check command, so agents skip verification or guess commands.
- Service-per-feature layout; thin remote handlers; data-only config.
- CLAUDE.md or AGENTS.md under ~200 lines with commands, layout, rules.
- PROJECT_STATE.md and handoffs/ in place.

## Agent Handoff Notes - Project State and Resume Templates
- Avoid: No state file; every session starts with a full re-read.
- Avoid: "Works" with no evidence.
- Avoid: Decisions without dates or reasons, so they get reopened.
- CLAUDE.md or AGENTS.md has the start and end session protocol.
- PROJECT_STATE.md exists, under ~150 lines, with Identity, Works, In progress, Broken, Decisions, Open questions, Do not touch.
- Every session ends with a handoff file with a concrete next step.

## Agent Review Loops and Guardrails in Practice
- Avoid: All rules in the instructions file -> Promote to permissions, hooks, gates
- Avoid: Hook exits 1 to "block" -> Exit 2 for policy hooks
- Avoid: Denying the dangerous tool but allowing raw code execution unchecked -> Content hook on code execution
- Each rule placed in the strongest layer that can express it.
- Permissions: deny banned tools, ask on broad writes, allow read-only.
- PreToolUse hook on code execution: undo, play control, unbounded loops, bulk deletes; exits 2; logs blocks.

## Blender MCP
- Every tool fails to connect: Add-on server not started, wrong port, Blender closed -> Start the server in add-on preferences; restart the client
- Call times out: Blender busy (render, modal operator, dialog) -> Wait; cancel the modal; move heavy work to `blender -b`
- Code "failed" but the scene changed: Non-dict result reported as error after running -> Re-inspect; return dicts
- Official server, Blender 5.1+, add-on enabled, server started.
- Working on a copy of the .blend, or the file is under version control.
- The agent inspects before editing and returns dicts.

## Built-In Studio MCP vs Community MCP Servers - Migration Guide
- Avoid: Leaving the old server configured next to the new one.
- Avoid: Old plugin still installed and enabled.
- Avoid: Permission rules and hook matchers still naming old tools, so approvals and checks quietly vanish.
- Old server entries removed from every client.
- Old Studio plugin disabled or uninstalled.
- Built-in server enabled and verified with `list_roblox_studios`.

## Case Study - Building a Game with AI Agents
- The rules in Safety Rules for AI Agents in Studio were not designed up front.
- Write the rules down, with numbers. "Under 1.5 s" works; "be careful" does not.
- Keep a map of the place in the instructions.
- Studio is for I/O and truth; compute elsewhere.

## MCP Workflows for Building Worlds
- Avoid: Asking for a vibe ("make it lush") instead of a placement table.
- Avoid: Placing at computed heights instead of raycast hits.
- Avoid: Default raycast filters that hit other props.
- Target area and owner confirmed (no other agent working there).
- Snapshot or Version History save done; terrain region copied if terrain will change.
- Placement table on disk; reviewed for one zone.

## MCP Workflows for Scripting and Debugging
- Avoid: Editing from memory instead of a fresh `script_read`.
- Avoid: Saving without compiling.
- Avoid: "Testing" with a cached `require`.
- Fresh read of the target and its callers.
- One focused edit.
- Gate: compile, use-before-definition, size, clone-require.

## Multiple Agents in One Studio
- Avoid: No ownership table; agents discover each other by collision.
- Avoid: Agents with their own backup habits filling the place.
- Avoid: A spawned agent briefed without its boundaries.
- Area assigned and recorded in the ownership table.
- WIP folder, test spot, port and log prefix assigned.
- Rules file read; reserved names known.

## Roblox Studio MCP Server
- Avoid: Using a cached `studio_id` after a Studio restart.
- Avoid: Calling `start_stop_play` in a Studio someone else is testing in.
- Avoid: One huge `execute_luau` that builds a whole level in a single call.
- Studio updated; Assistant > … > Manage MCP Servers > Enable Studio as MCP server (local, stdio); green indicator shows the…
- `list_roblox_studios` called; correct place id chosen.
- `get_studio_state` says Edit.

## Running Many AI Agents on One Roblox Place
- A fix disappears after another agent's change: Two writers on one module -> Single owner per area
- Batch items done twice or skipped: No claims -> Claim files with expiry and status
- Edits silently revert recent work: Edit based on a stale read -> Fresh read and changed-since-read check
- Ownership map on disk; one writer per module or folder.
- Claim files with `claimed_by`, `claimed_at`, status and expiry for batch work.
- Every edit preceded by a fresh read and guarded by a changed-since-read check.

## Safety Rules for AI Agents in Studio
- Avoid: Trusting instructions alone for rules a host permission could enforce.
- Avoid: Letting each agent invent its own backup scheme.
- Avoid: "Quick" undo to fix an agent mistake.
- Instructions file loaded (rules, place map, owned areas).
- Correct Studio and place id selected.
- Studio in Edit; nobody's test interrupted.

## Setting Up MCP Clients
- Avoid: Editing config and not restarting the host.
- Avoid: `mcpServers` in VS Code, `servers` elsewhere.
- Avoid: API keys in `args`.
- Server enabled in the app (Studio toggle, Blender add-on).
- Config added via Quick connect or JSON with the right key name.
- Host fully restarted.

## Studio Automation Without Freezing Studio
- Studio frozen for many minutes on a search: Leading `[^\n]*` or `.-` in `gmatch` over big sources -> Plain `find` first, or split lines
- Studio unresponsive during bulk edits: No yielding -> `task.wait()` every ~50 ms, paged jobs
- Write of a generated module fails: ~200k character source cap -> Split data modules
- No pattern starts with `[^…]*`, `.*` or `.-`; literals found with plain `find`.
- Long jobs yield and are paged across calls.
- Source length checked against the cap before writing.

## Studio Plugins and Local HTTP Bridges
- Avoid: No token on a state-changing endpoint. Symptom: unexpected jobs or edits, possibly triggered from a browser tab.
- Avoid: Polling without back-off when the server is down.
- Avoid: Leaving HTTP enabled in the live place. Symptom: an audit finds outbound requests from game scripts you did not write.
- Servers bound to 127.0.0.1; ports recorded.
- Receiver validates paths and sizes.
- Loader uses cache busting and readable chunk names.

## What Is MCP
- Avoid: Printing to stdout in a stdio server. Breaks the connection, often silently.
- Avoid: Editing the config and not restarting the host.
- Avoid: One giant tool that does everything. The model chooses poorly between modes hidden in one string argument.
- Who publishes it? Official (Roblox, Blender Lab) or community?
- Which transport? If HTTP, is it bound to localhost?
- List its tools. Which ones write, delete, publish, upload or spend money?

## Writing Your Own MCP Server
- Avoid: `print()` in a stdio server.
- Avoid: A tool that blocks the event loop while waiting for Studio.
- Avoid: A plugin loop with no back-off when the server is down (it spins errors into the Output).
- HTTP bound to 127.0.0.1; token required; token from environment, never printed.
- Whitelisted job kinds; no generic eval unless you truly need it.
- Size limits on request bodies; timeouts on every wait.
