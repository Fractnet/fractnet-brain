---
name: ui-review
description: Build or review any Roblox UI (ScreenGui, HUD, menu, shop, dialog) so it works on phone, tablet, PC and console, covering layout, safe areas, scale, touch targets, gamepad focus, state and cleanup. Use when making, fixing or reviewing UI, or for "UI broken on phone", "buttons overlap", "text cut off", "can't use with controller".
---
# UI review

Runs in the game repo. `<brain>` = `.brain/`. Look first for an approved UI style in `<brain>/studio/patterns/` and in existing game UI, and match it.

## Checks

- **Layout**: Scale + AnchorPoint, size constraints, `UIAspectRatioConstraint` where shape matters; no fixed-pixel layout.
- **Safe areas**: nothing under the top bar, chat, the jump or thumbstick zones, or the notch ("11.2 What Roblox already occupies", "11.3 Safe-area containers").
- **Touch**: buttons about 44 px or larger on phone, spaced apart; text never overflows (`TextScaled` with a max size, or wrapping).
- **Console**: every action reachable with gamepad focus; a clear selection outline ("8. Gamepad focus and selection").
- **State**: one exclusive menu open at a time. UI reflects server state and never decides it ("6. UI state and server state").
- **Cleanup**: connections and tweens cleaned up on close; reopening the menu leaks nothing ("The reopen leak test").
- **Accessibility**: contrast, text size, no colour-only meaning (`Roblox GUI - Accessibility Reference.md`).

All section names are in `<brain>/skills/Gameplay/roblox-gui/Roblox GUI Reference.md`. Open only the one you need; its "UI checklist" is the full list.

## Verify

Check at phone landscape (about 800x360), tablet, 1080p PC and 4K console (Device Emulator, or screenshots through Studio MCP if available). If you can't view it, say which sizes the user must check.

## Report

Issues by device: what breaks, file or instance path, fix. Building: say what you checked at each size.
