---
title: Roblox GUI - Accessibility Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox GUI - Accessibility Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Captions and Audio Accessibility
- Avoid: Subtitles without speaker names.
- Avoid: Sound captions for noise, none for threats.
- Avoid: Captions that cover touch controls or the hotbar on phones.
- Subtitles with speaker names; sound captions for information-bearing sounds only.
- Two to three lines at most; reading time at least 1.5 s; merged repeats; priorities.
- Captions sized by player setting, on a plate that respects `PreferredTransparency`.

## Colour-Blind Safe Design
- Avoid: Red/green for ally/enemy, ready/locked or heal/damage with no second channel.
- Avoid: Rarity tiers that differ only in hue, with the name hidden on small cards.
- Avoid: Status effects shown as small coloured pips.
- Every information-carrying colour has a second channel (shape, icon, text, pattern, lightness).
- Critical pairs pass the audit under normal, protan, deutan and tritan, with lightness checked.
- Two-team games use blue/orange (or similar) plus emblems.

## Difficulty Options and Cognitive Load
- Avoid: One "Easy / Hard" toggle that bundles unrelated changes.
- Avoid: Client-trusted multipliers that become god mode.
- Avoid: Assists that can be toggled mid-fight to dodge a hit.
- Difficulty split into named assists, with presets for players who do not configure.
- Each assist classified: personal, personal with fairness impact, or world-level (instanced only).
- Assists stored and enforced on the server, sanitised, rate-limited, locked in combat where needed.

## Input Remapping and One-Handed Play
- Avoid: Labels from `KeyCode.Name`, wrong on non-QWERTY keyboards.
- Avoid: Saved bindings trusted by the server without sanitising.
- Avoid: Saving full binding tables, so new actions never get defaults.
- Stable action ids; defaults in code; saves store only differences.
- Remap screen with capture, cancel, swap on conflict, reset per action and all.
- Reserved keys cannot be bound; settings key always reachable.

## Motion Sensitivity and Camera Comfort
- Avoid: Camera roll on hits, landings or dizziness effects.
- Avoid: Head bob on by default with no off switch.
- Avoid: Several systems tweening FOV independently.
- One comfort module combines `ReducedMotionEnabled` with saved player overrides and fires a change signal.
- FOV slider (about 60 to 100), one FOV owner, effect contributions scaled and clamped.
- Camera shake scalable to zero; no gameplay roll.

## Onboarding Accessibility and Cross-Device Prompts
- Avoid: "Press E" for everyone -> Token resolved per device, updated on switch
- Avoid: Labels ignore remapped keys -> Read the bound key from the input binding
- Avoid: Tutorial banner under the notch -> `ScreenInsets` set to the core UI safe area
- Prompt text resolved per device and re-rendered on device change.
- Remapped bindings shown correctly.
- Tutorial UI inside the safe area; readable at phone width; targets 44 px or more.

## Readable Text and UI Scale
- Avoid: `TextScaled` for content, so the player's text size does nothing.
- Avoid: Fixed-height text boxes that clip at `Largest`.
- Avoid: Tight `MaxTextSize` constraints on body text.
- Rendered body text meets the minimums for each device class, measured, not assumed.
- One `UIScale` controller combines device base and player preference, clamped to fit.
- No content text uses `TextScaled`; constraints on body text are generous.
