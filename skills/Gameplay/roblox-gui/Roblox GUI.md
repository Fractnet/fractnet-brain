---
name: roblox-gui
last_reviewed: 2026-10-14
---

# Roblox GUI

> Reference: [[skills/Gameplay/roblox-gui/Roblox GUI Reference|Full reference]]
> More: [[skills/Gameplay/roblox-gui/Roblox GUI - Accessibility Reference|Accessibility]] · [[skills/Gameplay/roblox-gui/Roblox GUI - Extended Reference|Extended]]
## Quick Reference

- Mobile first: design on the smallest landscape phone with touch controls, then grow ([[Roblox GUI Reference]] §11).
- Reserve top bar, thumbstick, jump, chat; interactive UI in `CoreUISafeInsets`; place by measured `AbsolutePosition`/`AbsoluteSize`.
- Check every element pair that can show together; reflow, don't shrink.
- Gamepad: one `SelectedObject` owner, `SelectionGroup` bounds, restored focus, layered Back (§8).
- Console: TV-safe area, `ViewportDisplaySize`, no chat window.
- Layouts own repeated layout; UI shows server state; a button is not an authority boundary.
- Reactive UI: per-screen cleanup; repeat open/close to test leaks. For React-managed interfaces, load [[skills/Packages/react-lua/React Lua|React Lua]]. Loading UI belongs in `ReplicatedFirst`.
- TextBox submit, grids, truncation, RichText safety, deprecated APIs: [[Roblox GUI Reference]].

> Details: [[Roblox GUI Reference]]
