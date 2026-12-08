---
title: Roblox Packages
description: Low-context router for package-specific Roblox guidance.
tags:
  - roblox/packages
  - ai-router
---

# Packages

Load exactly one package note when the repository uses that dependency or the task proposes it. Inspect the manifest, lockfile, installed version, import path, and existing usage first. The foundation is already active; do not reload conventions or types from package notes.

| Quick note | Load for |
| --- | --- |
| [[roblox-brain/Packages/cmdr/Cmdr|Cmdr]] | Command definitions, server implementations, permission hooks, custom argument types, console setup, or command registration |
| [[roblox-brain/Packages/profile-store/ProfileStore|ProfileStore]] | Player profiles, session locks, auto-saving, profile messages, mocks, or migration from ProfileService |
| [[roblox-brain/Packages/react-lua/React Lua|React Lua]] | React, ReactRoblox, hooks, roots, portals, or Roact migration |

Open the selected quick note first. Open its reference only for a missing package-specific detail. Do not add, upgrade, or replace a dependency without task-specific justification.

Return to [[Main|Main Router]].
