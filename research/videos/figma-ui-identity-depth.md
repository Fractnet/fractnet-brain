---
title: Make Your Roblox UI Look 10x Better
tags: [research/video]
---
# UI identity and depth in Figma, plus a shop layout
- Source: Develuper, https://www.youtube.com/watch?v=F6AtQKo3uIY
- Date: 2026-08-21 · Length: 7:03 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: Flat Roblox UI lacks two things: identity (colour, shape, type, texture) and depth (3D slab); build both in Figma, then export images under 1024 px and rebuild in Studio. Short shop-layout rules at the end. Rated 5/10: compact and correct, adds edge highlighting and shop structure; Figma recipes overlap the Kek tutorial.

## Button recipe
- Rounded rectangle, saturated gradient with the brightest colour on top (yellow to orange).
- Depth: duplicate, Shift-drag straight down, darker colour behind; flatten both; black outside stroke.
- Text: Fredoka One, thick stroke, same depth trick.
- Icons: paste SVG so the colour can change; vectorise bitmap icons with a plugin; give the icon the depth trick too.
- Shine: an invisible frame as mask, shapes inside, pick a blend mode.
- Edge highlighting: a second invisible frame of the same shape with an inside stroke and a blend mode; small detail, big lift.
- Optional stars/sparkles inside the mask, drop shadow last.

## Shop structure
- Top bar that stands out and opens the shop.
- Background: white with details, or semi-transparent black, so item colours have room.
- Hero item first and biggest; smaller, less attractive items after.
- Each item: name, short description if it bundles things, large image, green price button, currency icon (Robux) on the price.

## Figma to Studio
- Export every element separately; keep detailed images just under 1024 px since Roblox downscales larger ones.
- Upload through the Asset Manager, rebuild with ImageLabels/ImageButtons. Tedious; result looked slightly soft.

## New vs the brain
- New: edge-highlight layer; hero-item-first shop ordering with currency icon on the price.
- Already covered by [[skills/Gameplay/roblox-gui/Roblox GUI - Extended Reference|GUI Extended]]: Figma procedure, bake blend modes into images, one green button per screen, prices from `GetProductInfo`. 1024 cap agrees with [[skills/Gameplay/roblox-modeling/Roblox Modeling - Blender Export Reference|Blender Export]].
- Recipes also in [[research/videos/figma-cartoony-ui-panel|figma-cartoony-ui-panel]]; scaling caveats in [[research/sources/cross-platform-ui-tips|cross-platform-ui-tips]].
- Tension: "green price button on every item" vs the brain's "no second green button on a screen"; decide per screen.

## Mistakes to avoid
- Low-saturation gradients or bright colour at the bottom.
- Bitmap icons you can't recolour.
- Images over 1024 px (downscaled and blurry).
- Exporting text as images.

## Apply to Fractnet (our application, not the source's claims)
- Add the edge-highlight layer to our Figma slab components.
- Shop template: hero offer first, then tiers; currency icon on every price.
- Price buttons: test green per item vs one accent "buy" style against the one-green-button rule.

Return to [[research/README|Research Index]].
