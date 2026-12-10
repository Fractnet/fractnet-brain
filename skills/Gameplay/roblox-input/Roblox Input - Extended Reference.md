---
title: Roblox Input - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Input - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Controller Support QoL
- Controller stuck on menu open: Nothing selected -> Set `SelectedObject`
- Keyboard letters shown to pad players: Glyph chosen at startup -> Follow `PreferredInput` live
- PlayStation players see Xbox glyphs: Custom glyph sheet -> `GetImageForKeyCode`
- Every menu selects on open; B closes; selection contained.
- Glyphs follow `PreferredInput` and use engine images.
- Every HUD action reachable by controller.

## Hold-to-Attack Input That Never Sticks
- Held attacks faster than clicking: Loop bypasses pace or stamina gates -> Loop calls the same `tryAttack`
- Character keeps attacking after alt-tab: No End event arrived -> Reset on `WindowFocusReleased`
- Attacking continues with button up: Release consumed elsewhere -> Poll `IsMouseButtonPressed` in the loop
- Hold loop uses exactly the same gates as a click.
- Held state cleared on End, Cancel, `WindowFocusReleased`, death and menu open.
- Polled button state checked inside the loop.

## Mobile Button Layout Editor
- Layout wrong on another phone: Pixel positions saved -> Scale positions in a safe-area container
- Buttons under the notch: Container covers full screen -> Safe-area container
- Overlapping buttons after device change: No post-load check -> Overlap check and nudge
- Own `GuiButton`s bound to actions via `UIButton` or shared handlers.
- Edit mode disables gameplay input; save, cancel, reset pinned.
- Positions stored as scale within the safe area; sizes clamped.

## ProximityPrompt Gamepad Keys and the Hidden PlayerList Tab
- Ability press opens a nearby shop on console: Prompt default `ButtonX` shared with an ability -> Remap every prompt's `GamepadKeyCode`
- Some prompts still use X: Prompt created or changed after the initial pass -> `DescendantAdded` plus `PromptShown`
- Accidental shop opens during fights on PC: `E` shared with an ability, instant trigger -> Different key or a short `HoldDuration`
- One prompt gamepad key, used by no gameplay bind.
- Remap applied on start, on `DescendantAdded` and on `PromptShown`.
- Deliberate exceptions marked with an attribute.

## Rebinding Controls with the Input Action System
- Capturing a key also performs the action: Context still enabled -> Disable Gameplay context during capture
- Player bound Esc and cannot open menus: No reserved list -> Reserved keys rejected
- Two actions fire on one key: No conflict check -> Offer a swap
- Contexts per mode; actions and bindings named stably.
- Capture flow disables gameplay, cancels with Esc/B, times out.
- Reserved keys rejected; conflicts offer swap.

## Shift-Lock Sprint and Gamepad B for Menus
- Camera flips into shift-lock when sprinting: Sprint and mouse lock both on Shift -> Move sprint, or disable the option and provide your own lock
- Dash on B dead outside menus: B bound globally to close panels -> Bind only while a panel is open
- Dash fires as a menu closes: Release reached the dash binding -> Sink every state of the close action
- Sprint and mouse lock do not share a key, or the overlap is intended and documented.
- If the platform shift-lock is disabled, an alternative exists and releases for menus.
- B close-binding exists only while a panel is open, at high priority.
