---
name: cmdr
description: Compact Cmdr command, permission, and integration guidance for Roblox projects.
last_reviewed: 2026-11-12
tags:
  - roblox/packages
  - cmdr
  - commands
---

# Cmdr

> Navigation: [[roblox-brain/Packages/Packages|Packages]] | [[roblox-brain/Packages/cmdr/Cmdr Reference|Reference]]

- Inspect the pinned Cmdr version, package layout, require paths, command folders, registered hooks and types, and existing bootstrap before editing.
- Use Cmdr through its public API. Keep custom commands outside the package source and do not modify `BuiltInCommands`.
- Initialize Cmdr on the server and require `CmdrClient` on the client. Treat activation keys and the console UI as access to an interface, not authorization.
- Register only the commands, default-command groups, hooks, and types the project needs. Avoid exposing broad utilities by convenience.
- Define metadata in `<Command>.luau` and authoritative execution in `<Command>Server.luau`. Never place privileged behavior only in `ClientRun`.
- Enforce permissions with a server `BeforeRun` hook. Default-deny restricted groups and return a user-safe message when access is denied.
- Keep hooks fast and non-yielding. Preload or cache permission state through the owning service and fail closed while it is unavailable.
- Use `Group` as a policy category, not proof of permission. Validate the executor, current state, targets, bounds, ownership, and side effects again in the server implementation.
- Prefer built-in or custom argument types over parsing raw strings inside commands. Register custom types on both sides when client autocomplete and live validation are required.
- Treat `Data`, `ClientRun`, client hooks, autocomplete, and command hiding as untrusted or cosmetic. Client-provided command data requires server validation.
- Use `AfterRun` for bounded auditing or response shaping, not as the authority boundary. Do not log secrets or sensitive payloads.
- Do not add arbitrary code execution, unrestricted evaluation, or generic mutation commands.

## Conditional route

| Additional concern | Load |
| --- | --- |
| Remotes, payload validation, authority, or abuse limits | Repo `docs/standards/networking.md` |
| Protected calls, permission lookup failures, or audit logging | Repo `docs/standards/errors.md` |

Open the reference above only for a specific setup, command, hook, type, lifecycle, or review detail missing here.
