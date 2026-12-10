---
title: Roblox GUI - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox GUI - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Accessibility
- Avoid: `TextScaled` everywhere, ignoring the player's text size.
- Avoid: Fixed boxes that clip at `Largest`.
- Avoid: Glass panels that ignore `PreferredTransparency`.
- All three `GuiService` preferences honoured and listened to.
- Every screen tested at `Largest` text size.
- Contrast at least 4.5:1 for body text (or outlined text on art).

## Centre-Screen Announcements That Stay Centred
- Message sits right of centre on some devices: Offset from a width measured on another container -> `AnchorPoint (0.5, 0.5)` and scale 0.5
- Off-centre by half the label width: `AnchorPoint` left at (0, 0) -> Centre anchor
- Wrong after phone rotation: Width measured once at startup -> Scale positions recompute automatically
- Announcements anchored at (0.5, 0.5) and positioned by scale.
- Parent is a full-screen frame in its own `ScreenGui`.
- Vertical position clears the top bar on phones.

## Declarative UI - React-Lua and Fusion
- Avoid: Starting with Roact in new code.
- Avoid: Mixing Fusion 0.2 and 0.3 examples.
- Avoid: Animating via component state every frame.
- Library and version pinned (Wally or packages folder).
- Server-replicated data feeds one client store.
- Each property has exactly one owner.

## Designing Roblox UI in Figma - Frames, Safe Areas and Tokens
- Avoid: Designing only at 1920 x 1080 and never pasting the panel into a 667 x 375 frame.
- Avoid: Buttons under the top bar band or in the bottom-left thumb zone on phones.
- Avoid: Text smaller than 15 design px, which draws under 12 px on phones.
- Every frame at 1920 x 1080, with a `skip_safe_area` guide layer.
- Each panel pasted into a 667 x 375 frame; still readable, or a phone arrangement planned.
- Text at least 15 design px; taps at least 52 design px; gaps at least 10.

## Drag-and-Drop Inventories and Sliders with UIDragDetector
- Avoid: Dragging a child of a layout -> Custom response style plus ghost
- Avoid: Snapping after release -> Constraint function during drag
- Avoid: Ghost in the same clipped frame -> Top-level drag layer
- Sliders use `TranslateLine` with bounds, constraint-based snapping and keyboard/gamepad steps.
- Slot drags use custom response, a top-level ghost and `GetGuiObjectsAtPosition`.
- Moves are server-validated intents; locked items disable their detectors.

## Figma Property Mapping for Roblox UI
- Avoid: Using normalised gradient handles directly: every diagonal gradient points the wrong way.
- Avoid: Reading the size of a rotated node from `absoluteBoundingBox`.
- Avoid: Treating `strokeAlign` as always centred: inside strokes eat into the box, outside strokes add to it.
- Sizes in Offset at the reference resolution, with one `Fit` `UIScale` per branch.
- Constraints converted to `AnchorPoint`, Position and Size per the table.
- Auto layout mapped to `UIListLayout`, `UIPadding`, `UIFlexItem` and `AutomaticSize`.

## Figma to Roblox UI - Pipeline and Handoff
- Avoid: Pasting web code from `get_design_context` into Luau instead of mapping it.
- Avoid: Copying hex values into builders instead of mapping Figma variables to tokens.
- Avoid: Hand-editing a generated builder, then losing the edits on the next export.
- Frame read with `get_metadata` and `get_screenshot`, or exported with `geometry=paths`.
- Figma variables mapped into one theme token module.
- Builder generated: Offset at the reference resolution, one `Fit` `UIScale`, layout objects for auto layout.

## Gamepad and Console UX
- Avoid: No initial selection when a menu opens.
- Avoid: Selection escaping from a panel into the HUD behind it.
- Avoid: Selection lost or stuck in UI after a panel closes.
- Every panel: initial selection, trapped navigation, B closes, focus restored.
- Shoulder buttons switch tabs; key HUD actions mapped.
- Selection visual equals hover visual plus a strong ring.

## Glossy Icon Style - Owner Reference
- Avoid: Thin or black outlines: they lose the toy look and vanish at 32 px.
- Avoid: Smooth gradient shading instead of a crisp two-tone split: it looks generic.
- Avoid: A shine streak that runs the full length of the edge: it reads as a second outline.

## HUD Design
- Avoid: Hand-positioned HUD elements added feature by feature.
- Avoid: Checks with their own copy of positions (they drift from the game).
- Avoid: Popups with no queue and no gating (celebrations over death screens).
- A zone map agreed before building.
- Every stackable element is a slot row; the checker runs the game's placement code.
- 0 overlaps at five viewports and every scenario.

## Input - UserInputService and ContextActionService
- Avoid: Gameplay handlers that ignore `gameProcessedEvent`.
- Avoid: `MouseButton1Click` instead of `Activated`.
- Avoid: CAS bindings never unbound when the context ends.
- All UI actions use `Activated`.
- Every `UserInputService` gameplay handler checks `gameProcessedEvent`.
- Actions have keyboard, gamepad and touch bindings.

## Layout - Scale Offset and Constraints
- Avoid: Square icons sized with Scale on both axes (stretched everywhere but the design screen).
- Avoid: One global `UIScale` with no lower clamp, making phone text unreadable.
- Avoid: Two `UIScale`s on the same object (device scale and pop scale fighting).
- Every object's Scale or Offset choice is deliberate (table in section 2).
- Panels are authored at one design resolution with one device `UIScale`.
- Clamp floor computed from the smallest authored text (12 px drawn minimum).

## Localization
- Avoid: Translating scripted text once. Symptom: quest lines stay in the old language after the player switches language.
- Avoid: Dynamic labels with `AutoLocalize` on: tables full of "Gems: 1,240".
- Avoid: String concatenation for sentences with numbers.
- Scripted text via `GetTranslatorForPlayerAsync` (in `pcall`) + `FormatByKey`; re-translated when the translator's `LocaleId`…
- Source and supported languages set; translated content enabled.
- `AutoLocalize = false` on names, numbers and script-filled labels.

## Menu Archetypes - Shop Settings Codes Rewards
- Avoid: No pending state on claim and buy buttons (double requests).
- Avoid: Granting purchases from client prompt callbacks.
- Avoid: Code lists shipped to the client.
- One presenter, one open panel, large close in the top-right, gamepad B closes.
- Claim/buy buttons implement claim, claimed, locked and pending.
- All grants and validations on the server; claims marked before paying.

## Minimap and World Map UI - Projection, Rotation and Fog of War
- Avoid: Origin typed twice -> One shared `MapSpec`
- Avoid: Non-square image for a non-square world -> Pad world rect to square
- Avoid: Rotating a frame with `ClipsDescendants` -> `CanvasGroup` window, rotate an inner frame
- One projection spec shared by capture and UI; map up = world -Z.
- Map image square, aligned, and within the upload size limit (tiles if not).
- Rotating map uses a CanvasGroup window; upright icons counter-rotated.

## Nametags and Overhead Bars - Cost and Visibility Rules
- Avoid: Custom tags without disabling built-in -> `DisplayDistanceType = None`
- Avoid: Server-created tags -> Client tag manager
- Avoid: Enemy tags with `AlwaysOnTop` -> LOS check or no enemy tags
- Built-in displays disabled where custom tags exist (players and NPCs).
- Visibility table per relationship; enemies never through walls.
- Client tag manager with tiers, declutter and slow refresh.

## Notification and Toast Systems
- Avoid: Errors shown as corner toasts -> Inline feedback at the control that failed
- Avoid: Actionable info in a toast that expires -> Persistent badge or inbox entry
- Avoid: Server sends formatted English strings -> Send kind and parameters; format on client
- Every message has a chosen channel; errors are inline where possible.
- Notification kinds defined as data with priority, merge rule and lifetime.
- Server sends kind and parameters; client localises and formats.

## Off-Screen Objective Markers and Waypoint Arrows
- Avoid: No flip for Z < 0 -> Mirror `dir` when depth is negative
- Avoid: Wrong projection for the inset mode (Markers offset vertically by the top bar height) -> `WorldToViewportPoint` with `IgnoreGuiInset = true`, `WorldToScreenPoint` otherwise
- Avoid: Clamping to the raw viewport -> Safe rect plus HUD exclusion zones
- Projection call matches the ScreenGui's inset mode.
- Behind-camera case flipped and tested by turning 180 degrees.
- Clamp rectangle respects safe insets and HUD exclusion zones on phone.

## Onboarding and FTUE - Tutorials That Keep Players
- Avoid: "Welcome to…" text wall at spawn -> One short objective and a pointer
- Avoid: Teaching every system before the first reward -> Teach the core loop; the rest arrives as contextual tips
- Avoid: A tutorial step that can be failed by the economy -> Top the player up to exactly the price
- First meaningful action within about 10 to 20 s of control; first reward inside 60 s.
- One verb, one goal, one pointer per step; objective text 8 words or fewer.
- The whole core loop completed at least once in the first session.

## Race HUD - Position, Laps, Splits, Speedometer and Minimap
- Avoid: Server sends timer text every frame -> Local timer from server start time
- Avoid: `os.clock()` for the race timer -> `workspace:GetServerTimeNow()`
- Avoid: Client computes its own splits -> Server-sent split events
- HUD reads server attributes; nothing per-frame comes from the server.
- Timers computed from server time locally; monospaced digits.
- Splits from a server event with signed deltas.

## Responsive UI for Phone Tablet Console and PC
- Avoid: `TouchEnabled` used as "is a phone".
- Avoid: One global `UIScale` with no floor; phone text at 6 px.
- Avoid: Zoom-and-pan instead of real phone layouts.
- Device profile separates layout family from input.
- Five viewports plus a notched phone in every test pass.
- Numbers enforced: 12 px text, 44 px taps, 8 px gaps, 0 overlaps.

## Safe Areas and Insets
- Avoid: Treating `IgnoreGuiInset = true` as fullscreen (it is device-safe, not fullscreen).
- Avoid: Hard-coding the top bar height.
- Avoid: Reading `TopbarInset` once at startup.
- Every `ScreenGui` sets `ScreenInsets` explicitly.
- `SafeAreaCompatibility = None` on new guis.
- Edge-to-edge art lives in a separate `None` gui, skipped by scalers.

## ScreenGui Fundamentals
- Avoid: Screens organised into folders in `StarterGui`, which silently re-enables reset on spawn.
- Avoid: Using `ZIndex` to put one screen above another.
- Avoid: A modal backdrop made of a plain `Frame`: clicks pass straight through to the world.
- Every persistent screen: `ResetOnSpawn = false`, direct child of `StarterGui`.
- A written `DisplayOrder` band plan; tutorial layers on top.
- New screens use `ZIndexBehavior.Sibling`.

## Settings Menu Design for Roblox - Layout, Controls and Motion
- Avoid: Fixed pixel sizes copied from a desktop mockup.
- Avoid: Only the resting state designed. Symptom: controls with no hover, pressed, disabled or gamepad-selected look.
- Avoid: Tweening the slider fill while dragging.
- Page scrolls; rail and footer stay fixed; fits a landscape phone.
- Every control has rest, pressed, disabled and gamepad-selected states.
- Hit areas are at least about 44 points tall.

## Shared Close Buttons and Headers Across Many Screens
- X sizes vary panel to panel: Built by hand per panel -> One helper, sized from the header
- X tiny on phones, huge on PC: Pixel sizes -> `RelativeYY` scale relative to header height
- X cut in half: `ClipsDescendants` on header or panel -> Clip only the inner content frame
- Every panel's X comes from the shared helper.
- X is square, about 1.1 times the header height, anchored (1, 1) at the header's bottom-right.
- Overhang recomputed when the header resizes.

## Text Fonts and Rich Text
- Avoid: `GothamBlack` in new code (renders Montserrat).
- Avoid: `TextScaled` everywhere: inconsistent sizes and no response to the player's text size setting.
- Avoid: Untrusted text in rich text strings without escaping.
- All text uses `FontFace` with explicit family and weight.
- A written type scale with roles; two families at most.
- Variable-length text uses `AutomaticSize`; any `TextScaled` has a `UITextSizeConstraint`.

## Touch Gestures - Pinch, Pan, Swipe and Long Press
- Avoid: Applying cumulative pinch scale each frame -> Store at Begin, apply ratio or delta
- Avoid: World gestures with default camera active -> Custom camera or processed touches in the mode
- Avoid: Fixed pixel thresholds -> Scale by screen size
- Each touch feature chooses GuiObject events, UIS events or the custom recogniser deliberately.
- Gestures in a mode do not conflict with camera and thumbstick.
- Pinch zoom anchors around the pinch centre; pan has inertia where it fits.

## Tutorial Step Design Patterns - Teach by Doing
- Avoid: "Next" button slideshow at spawn -> Contextual steps that wait for the situation
- Avoid: Client fires "step done" -> Server signal from the system that knows
- Avoid: Two active steps, two beams -> One focused step; the rest wait
- Every step is verb plus target plus server completion signal.
- Objective 8 words or fewer; hint adds where or how.
- Guidance tool chosen by target location; one pointer at a time.

## UI Design Systems
- Avoid: Colours picked per screen instead of by role.
- Avoid: A design rule naming a removed font (Gotham).
- Avoid: Per-panel skins fighting the theme.
- Tokens for colour roles, type, spacing, radius, stroke, motion.
- Component builders or style rules; screens never hard-code values.
- Exceptions are attributes that every pass respects.

## UI Icon Pack - Third-Party Icons
- Avoid: shipping icons from the unlicensed folders -> use them as references, or find the creator's licence first
- Avoid: mixing glossy and flat icons on one screen -> pick one style per screen
- Avoid: pasting icon ids found online -> upload your own copy and use its id

## UI Layout Objects - Lists Grids and Pages
- Avoid: Tweening `Position` of a child under a layout (nothing happens).
- Avoid: `SortOrder = Name`, then a rename reorders the menu.
- Avoid: Duplicate `LayoutOrder`s (order varies between sessions).
- Every layout uses `SortOrder = LayoutOrder` with gapped, unique orders.
- Laid-out slots are static; animation happens on inner faces.
- Tab bars use flex `Fill`; card rows with uneven content use `Stretch`.

## UI Motion Language and Timing
- Avoid: Hiding on `Completed` without checking state -> Check `Enum.PlaybackState.Completed` and current intent
- Avoid: Back In on exits -> Quad or Quint In
- Avoid: Input disabled until entrance ends -> Accept input from first visible frame
- All UI tweens go through one module with named tokens.
- Exits are faster than entrances and use In easing without overshoot.
- Moves scale duration with screen-space distance, clamped.

## UI Style Directions - A Visual Vocabulary for Briefs
- Avoid: Briefing a UI with adjectives only ("clean, modern, fun").
- Avoid: Shipping or tracing art from reference screenshots.
- Avoid: Judging a style from one screen.
- Name one style direction, then attach 3 to 5 reference pictures.
- Say what to take (palette, shape, hierarchy) and what to leave (logos, characters, exact art).
- Turn the style into theme tokens and test it on the same set of screens.

## UIStroke on Text - Glyph Counters and the Stroke Ratio
- "10" reads as "1" plus a blob: Stroke closes the 0's counter -> Stroke at or below 7% of text size for rounded fonts
- "Fast" reads "Fust": "a" bowl filled -> Same; or a font with larger counters
- Looks fine in Studio, bad on phone: Fixed-pixel stroke on `TextScaled` text that shrinks -> `ScaledSize` stroke or fixed text sizes
- Stroke ratio set per font, measured on the rendered size.
- Rounded heavy fonts at or below about 7% stroke.
- Test string with 0, 6, 8, 9, a and e checked at the smallest size on a phone.

## Virtualized Lists and Large Inventories
- Avoid: Rebuilding all cards on any change -> Rebind only the affected index
- Avoid: State stored on the cell -> Store state by item key; apply in `bind`
- Avoid: Connecting events inside `bind` -> Connect once at creation; read an attribute
- Items stacked where possible; unique-item cap designed and shown in UI.
- Under ~100 entries: plain layout. Over ~300 or growing: virtualised.
- View array built by filter then sort, with a unique tiebreaker.

## World-Space UI - BillboardGui and SurfaceGui
- Avoid: Billboard sized in Scale when you wanted constant on-screen size (or the reverse).
- Avoid: No `MaxDistance`: hundreds of labels rendering across the map.
- Avoid: Hard-coded Y offsets that float above small enemies and sink into big ones.
- Size choice (studs or pixels) deliberate per element.
- Every billboard and surface gui has `MaxDistance`.
- Anchored to attachments or extents, not fixed offsets.

## fwjelaa UI Design System
- Avoid: Treating the kit as a style to imitate by hand instead of calling the components.
- Avoid: Adding a second green button to a screen.
- Avoid: Removing the ink stroke from captions on bright slabs.
- Modules in `ReplicatedStorage/FwjelaaUI`; one LocalScript per menu; `Controller.start()` and `register` called.
- Each window has a theme, an icon, one `go` action and a `defaultSelection`.
- Server owns every outcome; placeholders replaced.

## fwjelaa UI Spec
- Avoid: Changing a hex in a component instead of in the Theme.
- Avoid: Using `Size` tweens for pops or animating `UIStroke.Thickness` on text.
- Avoid: Setting text below 15 design units, or turning `TextScaled` off without a size cap or truncation.
- Every colour, size and timing used comes from `FwjelaaUITheme`.
- Text meets the contrast column above; bright slabs keep the ink stroke.
- Tap targets are at least 52 units (44 px drawn) with at least 8 px between them.

## Procedure: ui builder

### Procedure
1. Structure.
   - One `LocalScript` boots the UI from `StarterPlayerScripts`. Menus set `ResetOnSpawn = false`.
   - Assign `DisplayOrder` bands per ScreenGui and write them down.
   - Every `ScreenGui` sets `ScreenInsets` explicitly. Use `SafeAreaCompatibility = None` on new guis.
   - Split each screen into two layers: interactive content in a safe-area gui (`CoreUISafeInsets` or `DeviceSafeInsets`), edge-to-edge art (letterbox, vignette) in a separate `None` gui that no scaler touches.
   - `IgnoreGuiInset = true` means device-safe, not fullscreen.
   - Read the top bar position live from `GuiService.TopbarInset`; never hard-code its height. Top-down HUD slots start below it on phones.

2. Layout.
   - Author panels at one design resolution (1920 x 1080 is the vault's baseline) with one device `UIScale` per branch, clamped. Compute the floor from the smallest authored text so drawn text never falls below 12 px.
   - Square things (icons, slots) use `SizeConstraint` or `UIAspectRatioConstraint`, never Scale on both axes.
   - Variable-length text uses `AutomaticSize`, not `TextScaled`. Never combine the two. Auto-sized containers use Offset or auto children on the automatic axis.
   - Pop and press scales live on a child `UIScale`, separate from the device scale. Never two `UIScale`s on one object.
   - Use `UIPadding` for text insets, not position nudges. Do not read `AbsoluteSize` in the same frame you set `Size`.
   - Large lists are virtualized; do not rebuild a list on every change.

3. Input.
   - Buttons use `Activated` (works for mouse, touch and gamepad), not `MouseButton1Click`.
   - World input handlers respect `gameProcessedEvent`. Decorative full-screen frames have `Active = false`.
   - Every menu sets `GuiService.SelectedObject` at the start of its entrance and contains gamepad selection inside it.
   - Only one menu open at a time, managed by one panel manager.
   - Classify devices by capability (layout family separate from input type). `TouchEnabled` does not mean "phone".

4. Motion.
   - All UI tweens go through one motion module with named tokens; no panel builds its own `TweenInfo`.
   - Durations: 0.1 to 0.2 s for feedback and exits, 0.2 to 0.35 s for entrances, 0.35 to 0.6 s only for big reveals (rule of thumb). Below about 0.08 s a tween is invisible on low-end phones.
   - Scale move duration with screen-space distance: `clamp(base + k * sqrt(px), min, max)`, starting values base 0.12, k 0.012, min 0.15, max 0.45.
   - Exits are faster than entrances and use In easing without overshoot (no Back In on exits).
   - Hide-on-`Completed` checks the playback state and the current intent. Rapid toggling (10 taps per second) must end in the last requested state.
   - Staggers total at most about 0.4 s. Pops tween a `UIScale`, not `Size`. Idle loops pause when hidden.
   - Accept input from the first visible frame; never lock input until an entrance ends.

5. House menu style (cartoon and simulator games). fwjelaa's own design system is the the ui procedure skill. Use it for the five common menu archetypes (Shop, Codes, Rebirth, Settings, Daily Rewards) and take exact sizes, colours, fonts and icons from it rather than from memory. Whatever style the game uses, a menu ships only when:
   - Buttons look pressable (a raised edge or shadow), never flat rectangles.
   - Each button state (available, done, locked, skip or premium) has its own colour and also a word or icon, so colour is never the only signal.
   - Hover and press feedback scale from the centre (`AnchorPoint` 0.5, 0.5 with a child `UIScale`), small enough that the layout never jumps.
   - Every menu uses the same close button, in the same corner, at the same size.
   - Icons come from one registry and keep their own aspect ratio.
   - Decorative idle animation (spinning rays, shimmer) stops while the menu is hidden.
   - The menu fits both the smallest phone and a large desktop at the clamped device scale.
   - Fonts: do not use the Gotham family; Roblox retired it and it now renders as Montserrat (Roblox docs, as of October 2026). Pick a heavy `FontFace` such as `BuilderSansExtraBold`.
   - Every price comes from `GetProductInfoAsync`; paid random items show odds before purchase (see the monetization-compliance procedure).

6. Accessibility.
   - Honour and listen to `GuiService` preferences: preferred text size, `PreferredTransparency`, and `ReducedMotionEnabled`. Reduced motion swaps movement for fades and colour, not "shorter tweens" and not "nothing".
   - Test every screen at the `Largest` text size.
   - Body text contrast at least 4.5:1, or outlined text over art.
   - No colour-only signals (rarity, team, state also get a word, icon or shape).
   - Flashes at most three per second, with a screen-effects setting. Every important sound has a visual.
   - Tap targets at least 44 px drawn (48 for HUD buttons in the reference project), 8 px gaps, no rapid-tap requirements.

7. Test at fixed viewports in the Device Emulator during a play test: 1920 x 1080, 1366 x 768, 1024 x 600, 932 x 430, 844 x 390, 667 x 375, plus a notched 844 x 390 in both landscape orientations, and TV at 1920 x 1080 with the Large display size and a gamepad. Pass criteria (measured on the drawn result): text at least 12 px, taps at least 44 px, gaps at least 8 px, zero overlaps between interactive objects, nothing interactive outside the safe area. Then play on a real phone.

### Hard rules
- No hard-coded top bar heights or prices.
- No `TextScaled` with `AutomaticSize`; no two `UIScale`s on one branch.
- No interactive buttons in a `None` inset gui.
- Labels bind to server-owned values, never local guesses.
- Do not sign off phone UI without playing on a phone.

### Checks before finishing
- [ ] `ScreenInsets` set on every gui; edge art separated.
- [ ] One clamped device `UIScale`; 12 px text and 44 px taps at the floor.
- [ ] `Activated` everywhere; gamepad selection on open.
- [ ] Motion through tokens; interruption safe; reduced motion honoured.
- [ ] Seven viewports, a notched phone and a gamepad tested.
- [ ] Accessibility checks pass at `Largest` text.

## Procedure: ui

### Layout and responsive rules
- Use two ScreenGuis. The backdrop uses `ScreenInsets.None` and holds only the dimmer. The main layer uses `ScreenInsets.CoreUISafeInsets` and holds everything you can tap. Both use `SafeAreaCompatibility.None`, `ResetOnSpawn = false` and `ZIndexBehavior.Sibling`.
- Each window is a centre-anchored slot sized in design units, with a `Fit` UIScale. The panel inside it carries a separate `Motion` UIScale, so fitting and animation never fight over one property.
- The scale is `min(deviceBase x playerScale, fit)`, then raised to the touch floor of 44 / 52 = 0.846 on touch devices. If the floor would push a window off the screen, the slot shrinks instead and the body scrolls. Device base values: phone 1.0 (the fit clamp decides), desktop and tablet `clamp(height / 1000, 0.85, 1.4)`, console 1.35. A phone is a touch device whose safe-area short side is under 520 px.
- Keep a 16 px margin to the safe-area edge. The HUD launcher sits on the left edge, vertically centred, clear of the top bar, the thumbstick and the jump button.
- Test at 1920 x 1080, 1366 x 768, 1024 x 768 (touch), 844 x 390 and 667 x 375, in both landscape orientations on a notched profile.

### Motion rules
| Interaction | Value |
|---|---|
| Window open | Motion scale 0.86 to 1, 0.22 s Back Out; dimmer to 0.45 transparency in 0.18 s Quad Out |
| Window close | Scale to 0.90, 0.12 s Quad In, then hidden; dimmer out in 0.12 s |
| Hover / gamepad select | Body scale 1.04, 0.10 s Quad Out |
| Press | Face sinks by lip minus 2 px, scale 0.96, 0.05 s Quad Out |
| Release | Back Out, 0.16 s |
| Toggle | Knob and track colour, 0.16 s Quad Out |
| Progress fill | 0.35 s Quad Out |
| Claimable glow | Outline transparency 0.35 to 0.85, Sine InOut, 0.8 s half period, looping |
| Tier arrow nudge | ±3 px, Sine InOut, 0.6 s half period |
| Sunburst | One turn per 16 s, Linear |
| Error shake | 8, -8, 5, -5, 2, 0 px, 0.04 s steps |

Interruption: opening and closing are driven by state (`entry.open`). A reopen during a close continues from the current scale for the remaining fraction of the time. A cancelled close never hides the panel. Looping tweens belong to their window: they play on open and pause on close, so idle UI costs nothing. Under Reduced Motion there is no scale, spin, glow pulse, nudge or shake. Tween `UIScale.Scale`, never `Size`, for pops, and never tween the stroke `Thickness` on text.

### Accessibility
- Contrast: textHi 13.7:1, textMid 9.2:1, textLow 6.2:1 on dusk, and 5.1:1 or better on cards. Done text is 7.7:1 and locked text 5.3:1 on their slabs.
- States never depend on hue alone. Claimed is light with a tick and a veil. Locked is the darkest slab (Oklab L 0.36 against 0.73 for go) with a lock and LOCKED. Toggles show ON/OFF. Status lines start with a tick or `!`.
- Touch: 52 design units, never drawn under 44 px. Invisible pads extend small visuals. Keep at least 8 px between targets.
- Gamepad: every control is selectable with a white ring as its `SelectionImageObject`. Opening a window moves focus to its `defaultSelection`, or to the close button. Closing restores the previous focus. ButtonB closes. Setting rows are a single selection stop.
- Reduced Motion follows `GuiService.ReducedMotionEnabled` and the player can override it in Settings. Players can enlarge menus (0.8 to 1.3), but the fit clamp still wins.
- Escape belongs to Roblox. Use ButtonB, the close button or a tap outside the window.

### Procedure
1. Pre-flight (as `quality-score` requires): open `../quality-score/recipes/ui.md` and the project ledger if one exists. Write 3 to 6 lines covering which archetype this is, its one focal action, the menu theme, the device list to test, and which known misses this draft avoids.
2. Start from the closest example. Copy it, rename the window, and change the content. Keep the Window, Controller and component calls.
3. Data stays on the server. The UI renders state that the server owns (attributes, remotes) and sends intents. Prices come from `GetProductInfo`. Grants happen in `ProcessReceipt`. Codes, rewards and rebirths are validated on the server.
4. Test at the five viewports above, with touch, mouse and gamepad, with Reduced Motion on, at UI scale 1.3, and with long translated strings.
5. Score against `../quality-score/rubrics/ui.md`, then log the result. Fix the lowest high-weight criterion first.

### Common mistakes
- Two green buttons on one screen. Demote one to `neutral`.
- Removing the ink stroke from white captions on lime or gold slabs. They become unreadable at 2:1.
- Tweening `Size` for pops. The text steps and layouts reflow. Use the UIScale the kit gives you.
- Hiding a panel in a tween's `Completed` without checking the playback state. The Controller already handles this, so do not bypass it.
- Parenting windows to your own ScreenGui. They then miss fitting, the dimmer, focus handling and ButtonB.
- Putting the dimmer or edge art in the safe-area layer, or putting tappable UI in the `None` layer.
- Marking a pass owned from the prompt callback alone. Re-check ownership, and let the server grant.
- Pasting asset ids from the internet into the icon registry.

## Procedure: figma

### Design rules for Figma files that convert cleanly
1. Frames.
   - Design at 1920 x 1080, or set `--reference` to the frame size. One frame is one screen or panel.
   - Check every screen against a 667 x 375 phone frame. If a panel only fits at a scale below `12 / smallest text`, it needs a phone arrangement.
2. Safe areas. Keep interactive layers out of:
   - the Roblox top bar: read it live in game from `GuiService.TopbarInset`; in Figma, reserve a band about 60 px tall across the top (58 px is the commonly reported desktop height, unverified);
   - the phone notch side: about 60 px (the Roblox docs' `GetInsetArea` phone example reports 59 px);
   - the thumb zones: bottom-left stick, bottom-right jump.

   Draw these as `skip_` guide layers.
3. Auto layout everywhere it means "list". Use spacing and padding from the token steps (4, 8, 12, 16, 24, 32). Use Hug and Fill rather than hand-sized children. Avoid `GRID` auto layout and absolute children inside auto layout frames.
4. Layer names the converter reads:
   - `btn_` makes a button;
   - `img_` flattens the layer into one PNG;
   - `9s_name__24` makes a 9-slice with a 24 px inset;
   - `scroll_` makes a ScrollingFrame;
   - `skip_` marks annotations that are not built.

   Name everything else for what it is (`header`, `row_music`); the names become `Instance.Name`.
5. Fonts. Use the families Roblox ships (Builder Sans, Montserrat, Fredoka One, Nunito and the others in the mapping). The smallest text is 15 design px or more. Do not use letter spacing; Roblox has no tracking.
6. Effects. Use one drop shadow per node. Bake blurs, inner shadows, blend modes and noise into `img_` layers.
7. Components. Use one component set per control, with a `State` variant: `Default`, `Hover`, `Pressed`, `Disabled`, `Selected` (the gamepad focus ring, drawn on purpose). Add role variants (go, neutral, danger) as a second property.

### Hard rules
- No tokens in chat, files, code or logs. The REST path uses the user's own `FIGMA_TOKEN`.
- Do not create or modify Figma files unless the user explicitly asks, on a file they name.
- No invented asset ids; `REPLACE_ME` placeholders only.
- One `Fit` `UIScale` per branch. Motion uses its own `Motion` `UIScale`. No `TextScaled`.
- Buttons use `Activated`. Every state carries a word or icon as well as colour.
