---
title: Roblox Camera - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Camera - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Camera Obstruction Handling - Occlusion Modes, Fades and Collision
- Avoid: Decorative walls with `CanCollide = false` in Zoom mode -> Collision on shells, or custom occluder rules
- Avoid: Invisicam on single huge parts -> Split walls; or zoom mode indoors
- Avoid: Raycast instead of spherecast -> Spherecast with radius 0.5 to 1
- Occlusion mode chosen per area (zoom outdoors, invisicam or zoom-limit indoors).
- Decorative and thin props excluded from occlusion deliberately.
- Custom cameras spherecast from the pivot with instant-in, slow-out.

## Camera Settings - FOV Shake Sensitivity and Shift-Lock
- FOV resets after sprinting: Sprint writes `FieldOfView` directly -> One FOV owner with named kicks
- Custom camera feels too fast or slow: Ignores `MouseSensitivity` -> Multiply by the Roblox value
- Inverted players cannot play: Custom pitch ignores invert -> `GetCameraYInvertValue()`
- FOV slider 60-100, one owner, kicks scaled by the shake setting.
- Shake 0-100%, applied at the sum point, starts low under reduced motion.
- Custom cameras read Roblox sensitivity and invert.

## Camera Shake and Camera FX
- FOV ends up a degree off after a session: Exponential decays never reach 0 -> Finite envelopes ending at exactly 0
- Effects fight sprint FOV: Two writers of FieldOfView -> One owner adds the stack's delta
- Camera turns slightly after every dash: Look rotated in the offset, not undone -> Translation and roll only; undo before the module

## Camera Systems
- Avoid: Shake written into `CFrame` without removal -> Apply at Camera+1, remove at Camera-1
- Avoid: Several systems tween FOV -> One FOV owner summing effects
- Avoid: Server tries to set the camera -> Remote to the client
- Camera code only on the client; bound at the right RenderStep priority.
- Additive effects never drift and end at zero.
- Cutscenes save and restore type, subject, FOV and GUI, with a watchdog.

## Cameras and Cutscenes
- Camera slowly turns after effects: Additive offset not undone, or yaw in the offset -> Undo at Camera-1; translation and roll only
- HUD missing after a cutscene: No restore on an error path -> Watchdog and restore on every exit
- Camera stuck Scriptable after death: Restore not hooked to Died / CharacterRemoving -> Hook both

## Chase Cameras and Speed Effects for Vehicles
- Avoid: Following full chassis rotation -> Follow yaw only
- Avoid: Per-frame `Lerp(x, 0.1)` -> `1 - exp(-dt * k)` smoothing
- Avoid: Several scripts tween FOV -> One FOV owner sums layers
- Chase camera binds on seat, unbinds on every exit path.
- Yaw-only follow with dt-correct smoothing; drift blend toward velocity.
- One normalised speed value drives FOV, distance, shake, lines and wind.

## First-Person Viewmodels - Arms Rig, Sway and Camera Binding
- Avoid: Queryable viewmodel parts -> `CanQuery`, `CanCollide`, `CanTouch` off
- Avoid: Bound before the camera -> Bind after camera priority
- Avoid: Mouse-delta sway only -> Sway from camera rotation change
- Local-only viewmodel under the camera; all parts non-colliding, non-queryable, shadowless.
- Bound after camera priority; destroyed on every exit path.
- Sway works for mouse, touch and gamepad; bob scales with speed; reduced-motion respected.

## Layering Camera Feedback on the Default Camera
- Effect never visible: Step bound before or at `Camera` priority -> Bind at `Camera.Value + 1`
- View zooms out forever: `FieldOfView +=` every frame -> Track and replace your contribution
- Sprint FOV snaps wrongly after a punch: Subtracting a contribution another script already overwrote -> Compare with the value you last wrote
- Feedback step bound at `Enum.RenderPriority.Camera.Value + 1`.
- FOV contribution tracked and replaced, never accumulated.
- Other scripts' FOV writes detected by comparing with the last written value.

## Snippets - Camera Shake and FX
- Avoid: Writing `Camera.CFrame` additively without removing it (camera drifts).
- Avoid: Switching to `Scriptable` for gameplay shake.
- Avoid: Random per-frame jitter instead of noise.

## Springs That Survive Long Frames - dt Clamps and NaN Guards
- Black screen after teleport or a big load, needs rejoin: Euler spring exploded on a long frame, `NaN` CFrame written each frame -> Clamp dt, sub-step, reset on `NaN`, guard the write
- Springs jitter only on low-end phones: Bouncy spring past its stability limit at 25 to 30 fps -> Sub-steps of 1/120 s
- Camera "pops" after alt-tab: Unclamped dt of several seconds integrated in one step -> `MAX_DT` clamp
- No spring integrates more than 1/120 s per step.
- `dt` clamped to about 0.1 s before stepping.
- Value and velocity reset to target on `NaN` or runaway.
