---
name: roblox-lighting
last_reviewed: 2026-12-11
---

# Roblox Lighting

> Reference: [[skills/Gameplay/roblox-lighting/Roblox Lighting Reference|Full reference]]
> More: [[skills/Gameplay/roblox-lighting/Roblox Lighting - Extended Reference|Extended]]
## Quick Reference

### Lighting Service
```luau
Lighting.ClockTime = 14            -- 0-24 numeric
Lighting.Brightness = 2            -- 0-10, default 2
Lighting.Ambient = Color3.fromRGB(70, 70, 70)        -- shadow fill
Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
Lighting.GlobalShadows = true
Lighting.ShadowSoftness = 0.2      -- 0=sharp, 1=soft
-- Configure tech/style/quality in Studio; these properties are not script-writable.
-- Verify enum values and device behavior against current Creator Hub docs before setting them.
```

### Atmosphere
```luau
local atmo = Instance.new("Atmosphere")
atmo.Density = 0.3    -- 0=clear, 1=opaque (keep <0.5)
atmo.Offset = 0.25    -- 0=ground, 1=sky
atmo.Color = Color3.fromRGB(199, 199, 199)   -- near fog
atmo.Decay = Color3.fromRGB(92, 92, 92)      -- far/horizon
atmo.Glare = 0        -- 0-10
atmo.Haze = 0         -- 0-10
atmo.Parent = Lighting
```

### Post-Processing (all parented to Lighting)
| Effect | Key Properties |
|--------|---------------|
| `BloomEffect` | Intensity (0-1), Size (px), Threshold (>0.7 recommended) |
| `ColorCorrectionEffect` | Brightness, Contrast, Saturation (-1 to 1), TintColor |
| `DepthOfFieldEffect` | FarIntensity, FocusDistance, InFocusRadius, NearIntensity |
| `SunRaysEffect` | Intensity (0-1), Spread (0-1) |

### Day/Night Cycle
```luau
local CYCLE_SPEED = 1  -- minutes per full day
task.spawn(function()
    while true do
        Lighting.ClockTime += (task.wait() / 60) * (24 / CYCLE_SPEED)
        if Lighting.ClockTime >= 24 then Lighting.ClockTime -= 24 end
    end
end)
```

### Local Lights
| Light | Use | Key Props |
|-------|-----|-----------|
| `PointLight` | Lamps, torches | Range, Brightness, Color |
| `SpotLight` | Flashlights | Range, Angle, Face |
| `SurfaceLight` | Screens, panels | Range, Angle, Face |

**Perf:** Limit shadow-casting lights to 4-6 visible. Use `Shadows=false` on most. Neon material = cheap glow.

**MCP:** Inspect, change minimally, capture, check performance.

### Volumetric Light (faked)
Roblox has no real volumetrics. Fake them with stacks of near-transparent layers. Cost grows with layer count, so use the fewest layers that still read. A stack fades when seen edge-on, and crossing a second stack fixes that at double the cost.

| Method | Setup | Use | Cost |
|--------|-------|-----|------|
| `Atmosphere` | Density, Haze | Distance fog | Cheapest |
| Particle volume | ParticleEmitter, LightInfluence 1, transparency 1 → ~0.85 → 1, Speed < 10 | Ambient haze, drifting fog, headlight glow | ~1 draw call |
| Part stack | Evenly spaced parts, Transparency ≥ 0.9, fitted to where the light ends | One hero light shaft (window) | Draw calls per part |
| Beam stack | Flat Beams (no FaceCamera), LightInfluence 1, ~1 stud apart, Transparency ~0.996 | Showcase scenes with tree shadows | Worst |

- Part stacks catch shadows and PointLight colour, but mesh stacks don't. Particles fill in slowly and look dark inside, so don't use them for quick indoor effects.
- Keep a light's Range inside the volume, or its edges show. Shafts must still look fine on low graphics settings, where there are no shadows.
- Measure draw calls and triangles in the MicroProfiler before keeping any stack.
- Source and the camera-attached beam fog rig: [[research/videos/volumetric-lighting-methods|Volumetric lighting methods]]

### Common Pitfalls
- Brightness >3 washes out. Density >0.5 = soup. Max 2-3 post effects.
- Avoid black Ambient. Technology is deprecated; it and its replacements are Studio-only.

### References
- Mood presets (Day, Golden Hour, Night, Horror, Underwater, Sci-Fi), zone tweens, full examples: [[Roblox Lighting Reference]]
