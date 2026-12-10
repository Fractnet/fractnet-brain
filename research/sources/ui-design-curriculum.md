---
title: User interface design curriculum
tags: [research/source]
---
# UI design curriculum: style rules, hierarchy, wireframes, build
- Source: Roblox Creator Hub, https://create.roblox.com/docs/tutorials/curriculums/user-interface-design (3 chapter pages)
- Date: unconfirmed (living doc) · Type: official docs curriculum · Studied: 2026-12-10
- TL;DR: Define what players must know, group it into categories with their own style, wireframe a 3-tier screen hierarchy around core UI and thumb zones, then build in scale with attribute-driven scripts. Rated 6/10: a usable design process; build chapter is sample-specific (read first ~100K of 127K chars).

## Art style as rules (ch. 1)
- List what a joining player needs (goal, team, tools, status); group into categories (sample: objective, blaster, player state); style each category consistently (e.g. health = green + plus icon).
- Few colors, each with a meaning; reuse world team colors in UI. Never color alone: pair with icon, shape or motion (colorblind).
- Black/white overlays stay legible over a colorful 3D scene. Legibility beats looks.
- Icons: simple, low detail, distinct shape from 3D objects, genre-conventional; icons over text help localization.
- Interaction order: primary/secondary/tertiary actions sized by likelihood; scan top-down, left-right; visible focus state; touch targets ≥ 9x9 mm.
- Text system: fixed font roles; stylized fonts only for titles/alerts; room for longer translations; stroke or backing for contrast.

## Wireframes and flows (ch. 2)
- Tier 1 objective at top (prompt, team score); tier 2 weapon at center (crosshair, hit marker, cooldown over the weapon, mobile fire button by right thumb); tier 3 player state at sides (force field, respawn, tag-out). Team indicators live in 3D above players.
- Grey blocks first; compare against core UI and touch controls on several screens; disable unused core UI (sample drops the backpack).
- One adaptive layout for all devices rather than separate mobile/PC builds.
- Flow charts per task and per input method, including edge cases: quit mid-round, leave during team join, disconnects < 15 s.

## Implementation patterns (ch. 3)
- One ScreenGui per layer (HUD, picker, force field, out state, results), all disabled by default; a `setGuiExclusivelyEnabled` helper switches them.
- Scale-only values, e.g. objective frame Anchor 0.5,0 · Pos {0.5,0},{0.03,0} · Size {0.5,0},{0.13,0}; UIAspectRatioConstraint on scaled parts; UIListLayout padding in scale (0.025).
- State through attributes + `GetAttributeChangedSignal`; re-apply on CharacterAdded. Buttons generated from Configuration instances (add a weapon without touching UI).
- ScaleType Fit on images, TextScaled, ClipsDescendants, ZIndex -1 for background fade; UIGradient instead of fade images.
- Doc inconsistency: crosshair asset id differs between list and steps (14400935532 vs 14400935446).

## New vs the brain
- [[skills/Gameplay/roblox-gui/Roblox GUI Reference|GUI Reference]] covers safe insets, touch zones and 9 mm-class targets. New: category-based style rules, the 3-tier hierarchy, per-input user-flow charts, exclusive-ScreenGui and data-driven-button patterns.

## Mistakes to avoid
- Color as the only signal; fine-detail icons; similar labels in one flow; HUD overlapping thumbstick/jump; testing legibility on one background only.

## Apply to Fractnet (our application, not the source's claims)
- Start each game's UI doc with: player-needs list, 3 categories, tier map, one flow chart per core task.
- Use the exclusive-ScreenGui switcher and Configuration-driven buttons as our default HUD skeleton.

Return to [[research/README|Research Index]].
