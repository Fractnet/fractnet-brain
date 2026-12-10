---
title: Roblox Lighting - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Lighting - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Atmosphere Sky Clouds and Post-Processing
- Fog stopped working: An `Atmosphere` was added -> Use Atmosphere density and haze.
- Skybox visible through mountains: `Offset` too low for the `Density` -> Raise `Offset`.
- Glare or Decay does nothing: `Haze` is 0 (and Glare 0 for Decay) -> Raise Haze first.
- Atmosphere or fog, not both.
- Density and Offset tuned together; no ghosting at the horizon.
- Clouds under Terrain, moved by `GlobalWind`.

## Elemental VFX Kits - Fire, Ice, Earth, Water, Wind and Lightning
- Avoid: Colour as the only identifier. Red fire and red blood, blue ice and blue lightning collide.
- Avoid: Ice that fades in. It reads as mist or magic, not ice.
- Avoid: Wind with a dark smoke layer. Looks like fire smoke.
- Palette table written per element, tested on your brightest and darkest map.
- Each element has a distinct motion signature visible in greyscale.
- Slashes and swing arcs spawn and emit only in the frontal arc; novas and auras may be radial.

## Light Sources and Shadows
- Light does not reach far enough: Range too low; Brightness does not extend it -> Raise Range (max 120).
- Light seems not to exist: Parented to something that is not an Attachment or BasePart, or Enabled false -> Parent correctly.
- Lamp casts a black shadow from its own shade: Light inside geometry with Shadows on -> Move it out, or CastShadow off on the shade.
- Each light has a job; decoration lights have Shadows off.
- Shadow-casting lights limited to a few hero lights per view.
- VFX parts have CastShadow off; VFX lights have Shadows off and expire.

## Lighting Mood and Time of Day
- Time differs between players: Each client ran its own timer from join -> Derive from server time and a published epoch.
- Night looks like dim day: Only ClockTime changes -> Mood keyframes for ambient, shifts, atmosphere.
- Night unplayable on phones: Ambient near black -> Tinted ambient, outlines on enemies.
- Server publishes epoch, cycle and day share; clients compute time.
- Mood keyframes for at least dawn, noon, dusk, midnight.
- Night readable on a dim phone screen.

## Lighting Technologies and Settings
- `Lighting.Technology` set by script errors: `Technology` deprecated, not scriptable -> Studio: Future=Realistic+Prioritize on, Voxel=Soft+off
- Fog settings do nothing: An `Atmosphere` is in `Lighting` (fog properties are hidden and ignored) -> Use `Atmosphere.Density`/`Haze` instead, or remove the Atmosphere.
- Indoors is as bright as outdoors: `GlobalShadows` off, or `Ambient` channels above `OutdoorAmbient` -> Turn shadows on; keep `Ambient` at or below `OutdoorAmbient` per channel.
- Old `Technology` mapped: Future = Realistic + Prioritize on, ShadowMap = Soft + on, Voxel = Soft + off.
- `LightingStyle` and `PrioritizeLightingQuality` chosen deliberately, not inherited from a template.
- `GlobalShadows` on unless the art style needs it off; interiors sealed and thick enough.

## Lightning Strikes and Thunder - Procedural Bolts and Sound Delay
- Avoid: Creating parts per strike -> Pool segment parts or beams
- Avoid: Each client randomises the bolt -> Seed from the server event
- Avoid: Bolt visible half a second -> Total under ~0.3 s with flicker
- Server sends `{seed, position, strikeAt}`; clients render identical bolts.
- Segment parts or beams pooled; segment count capped.
- Strike sequence under ~0.3 s with a weaker second stroke.

## Stylized Lighting Recipes
- Looks great on PC, flat on phone: Look depends on shadows; phones below quality 4 have none -> Contrast in colour shifts and ambient tint
- Night unplayable: Ambient lowered instead of hue shifted -> Blue hue, less saturation, ambient around a third
- White walls glow: Bloom threshold under 1 -> Threshold 1.2 to 2; let effects exceed it
- `LightingStyle` and material style chosen before tuning.
- Each zone has a named recipe stored as data.
- Greyscale test passed: characters, enemies, pickups and paths are distinct values.
