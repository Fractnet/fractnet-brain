---
name: react-lua
description: Compact React Lua and ReactRoblox guidance for existing Roblox projects.
last_reviewed: 2026-11-12
tags:
  - roblox/packages
  - react-lua
  - ui
---

# React Lua

> Navigation: [[roblox-brain/Packages/Packages|Packages]] | [[roblox-brain/Packages/react-lua/React Lua Reference|Reference]]
- Inspect the repository's package aliases, version, imports, and existing React structure first.
- Use `React` for elements, components, hooks, context, and refs; use `ReactRoblox` for roots and portals.
- Prefer function components and hooks for new work. Keep rendering pure and state minimal.
- Own root lifecycle with `createRoot`, `root:render()`, and `root:unmount()`.
- Call hooks unconditionally at component or custom-hook top level.
- Effects synchronize with external systems and must clean up connections, tasks, and owned resources.
- Use `[React.Event.Name]` for events and `[React.Change.Property]` for property changes.
- Use refs only for imperative instance access or mutable values that must not render.
- Use stable domain keys for reorderable children.
- Add `memo`, `useMemo`, or `useCallback` only for an observed identity or render problem.
- React UI remains client presentation; the server retains authority.
- Use `RoactCompat` only as an incremental migration boundary.

## Conditional routes

| Additional concern | Load |
| --- | --- |
| Responsive layout, accessibility, gamepad focus, device testing | [[roblox-brain/Gameplay/roblox-gui/Roblox GUI|GUI]] |
| Input actions or device switching beyond ordinary UI events | [[roblox-brain/Gameplay/roblox-input/Roblox Input|Input]] |
| Root ownership, feature boundaries, application startup | [[roblox-brain/Core/roblox-architecture/Roblox Architecture|Architecture]] |
| Installing, upgrading, resolving, package tooling | [[roblox-brain/Tools/roblox-tooling/Roblox Tooling|Tooling]] |

Open the reference above only for a specific API, lifecycle, migration, or performance detail missing here.
