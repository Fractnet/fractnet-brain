---
title: Designing UI - Tips and Best Practices
tags: [research/source]
---
# Cross-platform UI basics from the Engine UI team
- Source: uiuxartist (Roblox Engine UI team), https://devforum.roblox.com/t/3074034
- Date: 2024-07-17 · Type: DevForum staff tutorial · Studied: 2026-12-10
- TL;DR: Design mobile-first in the Device Emulator, size and position with Scale + AnchorPoint + constraints, use Offset only for pixel-exact bits, and keep clear of Roblox's own UI. Rated 5/10: correct staff basics, mostly already in the brain.

## Scale, anchor, offset
- Offset = pixels, Scale = fraction of parent. {0,100},{0,100} looks tiny on 1080p and big on phone; example converts it to 0.257 scale + UIAspectRatioConstraint (ratio 1). Plugin: AutoScale Lite.
- UICorner with scale radius (0.2) stays consistent across devices; offset radius (20) does not.
- AnchorPoint = origin (0,0 top-left; 0.5,0.5 center; 1,1 bottom-right); it also sets the grow direction on resize. Center: Anchor 0.5,0.5 + Position {0.5,0},{0.5,0}. Bottom-right: Anchor 1,1 + Position {1,0},{1,0}.
- Use Offset for pixel-precise elements, small icons that would stretch, and properties without scale. Article says UIStroke is offset-only: likely stale (UIStroke has since gained scale-based sizing; verify in Studio).

## Placement
- Patterns: HUD at edges; popup/modal for quick decisions; full-screen dialogs that pause play; toasts that auto-hide. Reference: Game UI Database.
- Top bar: offset height 36, expands; Roblox pushes UI below it unless ScreenInsets changed. Chat and leaderboard can be toggled by players; design around them or disable.
- Mobile: thumbstick bottom-left, jump bottom-right; Dynamic Island can sit on either side; keep ScreenInsets on so interactive UI stays in the safe area.
- Emulator: Test > Device; presets plus custom; test portrait if supported.

## New vs the brain
- Already covered by [[skills/Gameplay/roblox-gui/Roblox GUI Reference|GUI Reference]] §3 Scale and offset and §11 mobile-first review (GetGuiInset, TopbarInset, CoreUISafeInsets, Device Simulator) in more depth.
- New: scale-based UICorner radius tip; the 36-offset top bar figure (the brain prefers reading insets at runtime, which is better).

## Mistakes to avoid
- Designing in a 1920x1080 pixel mockup and porting offsets directly.
- Turning ScreenInsets off without checking notch devices.

## Apply to Fractnet (our application, not the source's claims)
- Lint our UI for UICorner offsets on scaled frames; switch to scale radius.
- Keep reading insets at runtime instead of hardcoding 36.

Return to [[research/README|Research Index]].
