---
title: The Greatest Cartoony UI Tutorial on Roblox (w/ Figma)
tags: [research/video]
---
# Cartoony inventory panel in Figma, step by step
- Source: Kek (recorded by UI Genesis staff member "Hamorei", caption reading), https://www.youtube.com/watch?v=z16zs2v-FNI
- Date: 2026-02-26 · Length: 41:53 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: Real-time build of a pet-inventory screen in Figma (background, search bar, rarity pet frames, Equip Best / Delete / Filter buttons, close X, header) from a handful of repeated layer recipes. Rated 5/10: the recipes are the standard Roblox "cartoony" look and easy to reuse; no Roblox import step and the end product is sold ($5 Gumroad).

## Core recipes
- Canvas: 1920 x 1080 frame, dark fill so white panels read.
- Double border: shape with a 5 px dashed inner stroke (blue), duplicate below with a white outside stroke. Figma can't stack two strokes on one layer.
- "3D" slab: duplicate the shape, push it a few px down, darker solid fill behind the gradient top.
- One outline for the whole slab: duplicate both layers, Flatten to a vector, remove fill, outside stroke ~3 px; a white 6 px copy below for the outer ring.
- Gradients top-to-bottom, lighter on top (gold to dark orange = legendary).
- Corner radius 10 everywhere; drop shadows with Y = 0 and larger blur so panels float.
- Inner shadow on inputs (Y 0, ~30 % opacity) for an inset search bar.

## Texture and highlight
- Mask group: duplicate the top shape, Ctrl+G, "Use as mask"; anything dropped inside is clipped.
- Inside the mask: tilted white bars and halftone images, blend mode Soft Light or Overlay.
- Inner coloured stroke (4 px, bright tint of the rarity colour) on each card.
- Text: Fredoka One, white fill, black stroke, duplicate offset down for the same 3D drop.

## Workflow tips
- Alt-hover shows spacing; nudge with arrows until padding is equal; Alignment tools for centring.
- Ctrl+D after a manual offset repeats the same offset (fast grids).
- Rarity variants: select a row, edit "Selection colors" to recolour every gradient at once.
- Copy a whole property block (stroke) and paste onto another layer; weight may not carry.

## New vs the brain
- Already covered by [[skills/Gameplay/roblox-gui/Roblox GUI - Extended Reference|GUI Extended]] (Figma procedure, Fredoka One, bake blend modes and inner shadows into `img_` layers, stroke ratio about 7 %).
- New: the exact layer stack (slab + flattened outline + mask group) and Selection colors for rarity sets.
- Process side (what to show, hierarchy) is in [[research/sources/ui-design-curriculum|ui-design-curriculum]].

## Mistakes to avoid
- Stroking only the top layer of a slab (outline misses the 3D edge).
- Leaving Figma's default drop-shadow Y = 4.
- Building everything at fixed 1920 px with no plan for scale and 9-slice in Roblox (our concern; video never imports).

## Apply to Fractnet (our application, not the source's claims)
- Turn these recipes into a Figma component kit (slab button, rarity card, header, close X) with variants per rarity.
- Export textured slabs as 9-slice images; keep text and icons as live Roblox elements.
- Check every white-on-colour label keeps its black stroke at phone size.

Return to [[research/README|Research Index]].
