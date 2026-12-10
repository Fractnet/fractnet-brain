---
title: Roblox Tooling - Quality Rubrics Reference
source: fwjelaa vault 0.1.0 plugin, skills/quality-score/rubrics by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/)
---

# Roblox Tooling - Quality Rubrics Reference

Scoring rubrics for generated or built work. Any failed hard gate caps the score at 5.0; criteria score 0/1/2 with weight W; `score = 10 x sum(W x pts/2) / sum(W)`; bar 8.5. Loop and reviewer rules: Game Design - Concept Selection reference.

## game system / Luau code


### Hard gates
- Runs without errors in Studio (output checked) or tests pass
- Server-authoritative: every remote validates type, range and rate on the server; the client is never trusted for currency, damage or ownership
- Data: saves use `pcall` plus retry, session lock or profile library, `BindToClose`; purchases are idempotent (`ProcessReceipt` returns correctly)
- Paid random items: odds shown, `PolicyService` gated (fail closed)
- No deprecated APIs (`wait`, `spawn`, `delay`) and no unbounded loops

### Criteria (0 / 1 / 2)
| # | Criterion | W | 0 | 1 | 2 |
|---|---|---|---|---|---|
| S1 | Correctness on edge cases (rejoin, leave mid-action, double click, lag) | 3 | breaks | some handled | all handled |
| S2 | Security beyond the gates (rate limits, sanity checks, exploit paths reviewed) | 3 | none | partial | reviewed |
| S3 | Performance (no per-frame allocations, connections cleaned up, mobile-safe) | 2 | leaks or spikes | ok | lean |
| S4 | Structure (config separate, modules, clear names, typed where useful) | 2 | tangled | ok | clean |
| S5 | Player-facing feedback (UI and VFX on every action, errors shown kindly) | 1 | silent | some | complete |
| S6 | Testability (a way to test without publishing) | 1 | none | manual | scripted |

## UI screen / HUD


### Hard gates
- Nothing clipped or off-screen at phone, tablet and PC sizes; respects safe areas and the notch
- Every button reachable and at least about 44 px touch size on phone
- No overlapping elements; text never overflows its box
- Works with gamepad or keyboard navigation if the game supports them

### Criteria (0 / 1 / 2)
| # | Criterion | W | 0 | 1 | 2 |
|---|---|---|---|---|---|
| U1 | Clarity: a new player knows what to press in 3 seconds | 3 | confusing | ok | instant |
| U2 | Visual hierarchy (one focal point, grouping, spacing rhythm) | 2 | flat | some | clear |
| U3 | Style consistency (fonts, strokes, palette, corner radius per the design system) | 2 | mixed | minor drift | consistent |
| U4 | Motion and feedback (hover, press, open and close tweens, sounds) | 2 | none | some | polished |
| U5 | Readability (contrast, font size on phone) | 2 | hard to read | ok | crisp |
| U6 | Performance (no per-frame UI rebuilds, pooled lists) | 1 | heavy | ok | lean |

## world / zone / level


### Hard gates
- No floating or buried props (raycast-checked), no unintended overlaps
- Main path walkable with no invisible blockers; spawn safe
- Static parts anchored; decoration `CanCollide` off where it has no gameplay purpose
- Within the budget (part, triangle and light counts for the target devices)

### Criteria (0 / 1 / 2)
| # | Criterion | W | 0 | 1 | 2 |
|---|---|---|---|---|---|
| W1 | Composition and focal point from the player's view | 3 | none | weak | strong |
| W2 | Navigation readability (paths, landmarks, sight lines) | 3 | lost | ok | obvious |
| W3 | Style cohesion (materials, palette, asset style) | 2 | mixed | minor clashes | cohesive |
| W4 | Lighting and atmosphere mood | 2 | default | tuned | striking |
| W5 | Detail density (no empty flats, no clutter) | 1 | empty or cluttered | uneven | balanced |
| W6 | Scale against the R15 avatar | 1 | wrong | mostly right | right |

## 3D model (Roblox)


### Hard gates (any fail caps the score at 5.0)
- A1 tris within the class ceiling (hard limit 20,000)
- A2 watertight (unless a foliage card)
- A3 no flipped or inconsistent normals
- A4 no n-gons
- A5 no loose or degenerate geometry
- A6 transforms applied
- A8 one UV map, inside 0-1
- A10 one material per object
- A7 sane size in studs
- A12 origin at the documented placement point
- A15 symmetry: objects that are symmetric by design (shields, badges, swords across the blade's flat, bottles,
  most props) have `lf.symmetry_error(ob, axis)` <= 1 % of size (`lf.gate(..., symmetric="X")`)
- A16 feature alignment and seating: features meant to be centred (emblems, gems, guards, blades on grips) are
  within 2 % of size of their parent's centre/axis (`lf.alignment_report`), and features meant to sit on a
  surface touch it (`lf.seated`, no floating gap)
- A17 no self-intersections inside one shell (`lf.self_intersections`: folded profiles, looped insets, sweeps
  through themselves). Separate shells pushed into each other on purpose are allowed
- A18 clean planar caps and shading: no overlapping or folded triangles in flat caps, no flipped or degenerate
  faces (`lf.planar_cap_check`, `lf.shading_artifacts`)

### Review order (blind reviewer)
1. Correctness first: symmetry (is a symmetric-by-design object lopsided?), centring (emblem, blade, gem
   off-centre?), seating (anything floating or sunk too deep?). A visible failure here caps V1, V3 and V5 at 1.
2. Surface artifacts in the close-ups (`lf.render_review(..., features=[...])`): patches, pinches, seams,
   z-fighting, stray faceting. A visible artifact caps V5 at 1.
3. Then style: silhouette, hierarchy, proportion, edges, palette.
Workbench studio light comes from one side, so a symmetric object can *look* lopsided from shading alone:
judge symmetry from the outline in the front view and silhouette, and check the A15 number.

### Criteria (0 / 1 / 2)
| # | Criterion | W | 0 | 1 | 2 |
|---|---|---|---|---|---|
| V1 | Silhouette at 64 px, all angles | 3 | unrecognisable | readable from one angle | readable from all |
| V2 | Big / medium / small hierarchy | 2 | uniform noise | some | clear |
| V3 | Proportion fits style | 2 | stiff primitives | partly exaggerated | confident stylised |
| V4 | Edge treatment | 2 | razor or blobby | inconsistent bevels | consistent bevels catch light |
| V5 | Clean shading | 2 | artifacts | minor | clean |
| V6 | Palette (2-3 colours + value contrast) | 1 | noisy | too many hues | disciplined |
| V7 | Geometry economy (tris vs class target) | 1 | over ceiling or wasteful | over target | at or under target |
| V8 | Matches kit (texel, bevel, palette) | 1 | clashes | minor mismatch | indistinguishable |
| V9 | Studio-ready (collision, flags, colour white for vertex colours) | 1 | wrong | one issue | correct |

Evidence: the gate report (A1-A18), the four renders (front, three-quarter, top, silhouette), the feature
close-ups (studio + flat light), and tris against `lf.BUDGETS`.

## PBR material set (Roblox MaterialVariant / SurfaceAppearance)

Stylised vs Realistic Material Pipelines) and `fwjelaa vault/14 3D Modeling/Texturing and PBR Baking.md` (value ranges).
Generator and gate code: `tools/pack/gen_materials.py`, `tools/pack/packutil.py` (`material_gates`).
Evidence: `meta.json` gate report, `preview.png` (tiled ground 3x3, sphere, cube under neutral sun + sky, plus a 2x2
colour tile and the normal map), and the family sheet in `_sheets/`.

### Hard gates (any fail caps the score at 5.0; failed items are dropped, not shipped)
- G1 Maps: `Color.png`, `Color_Neutral.png`, `Normal.png`, `Roughness.png`, `Metalness.png` as separate PNGs, all 1024 x 1024.
- G2 Seamless tiling, two checks:
  - wrap-diff: for every map, the step across the wrapped edge (last row to first row, last column to first column)
    divided by the 95th percentile of the per-row / per-column steps inside the map. Must be **<= 1.25** on both axes.
    (A tiling map scores ~1 or below: the seam is just another row.)
  - shift proof: the source shader is re-baked with UV + (0.5, 0.5); it must equal the half-rolled bake
    (mean abs difference **<= 0.004**). This proves periodicity even when a mortar or panel line happens to sit on the edge.
- G3 Normal is tangent space, OpenGL (+Y up, Roblox convention): mean XY within 0.03 of 0.5, mean Z > 0.75 (encoded).
- G4 No baked directional lighting in Color: |corr(luminance, normal X)| and |corr(luminance, normal Y)| both **< 0.25**.
  (Height-based tone, such as darker grout or lighter stone tops, is allowed; light from one side is not.)
- G5 Plausible values: dielectric albedo luminance p1 >= 28 and p99 <= 242 sRGB (decals with light content: 250);
  metalness binary (pixels between 0.15 and 0.85 <= 6 %); metal albedo luminance >= 110; roughness min >= 0.02 and
  mean inside the family's stated range.
- G6 Not degenerate: Color luminance std > 3 (sRGB units), normal not flat.

### Review order (blind reviewer)
1. Seams and repetition first: look at the 3x3 ground. A visible seam caps M4 at 0; an obvious repeating hot spot caps M4 at 1.
2. Readability at the preview distance: can you name the material without the label? If not, M1 is at most 1.
3. Then palette, normals, recolourability, variety.
Judge from the preview and the sheet only; the sun comes from one side, so a lit side is the light, not the texture.

### Criteria (0 / 1 / 2)
| # | Criterion | W | 0 | 1 | 2 |
|---|---|---|---|---|---|
| M1 | Stylised readability at game distance (names itself on sphere, cube and ground) | 3 | noise or wrong material | readable up close only | instantly readable, clear big/medium/small shapes |
| M2 | Palette discipline (2-4 related hues, value groups, no muddy or neon accidents) | 2 | noisy or muddy | too many hues or flat values | disciplined, appealing |
| M3 | Normal strength and shape (relief matches the material, not flat, not crunchy) | 2 | flat or noisy | too weak or too strong in places | chunky, clean, matches the colour shapes |
| M4 | Tiling invisibility on the 3x3 ground (no seam, no obvious repeating landmark) | 2 | seam or grid of landmarks | mild repetition | reads as one continuous surface |
| M5 | Recolourability (`Color_Neutral.png` keeps the value structure; mean 0.65-0.8; tints cleanly) | 1 | missing or crushed | usable with care | clean tint base (measured: mean, p5-p95 spread >= 0.15) |
| M6 | Variety inside the family (family sheet: themes and parameters genuinely differ) | 1 | clones | palette swaps only | distinct looks |
| M7 | PBR behaviour (metals read metallic, glossy materials glossy, matte stays matte) | 1 | wrong | mostly right | right |

`score = 10 x sum(weight x points/2) / sum(weight)` (weights sum to 12).
Pass bar 8.5. Family pass/fail uses 3 independent blind reviewers, median per criterion; spread >= 2 points on a
criterion is recorded in the ledger. M5 and the gates are measured, not judged.

## Skybox (Roblox `Sky`, six faces) + Lighting preset

Lighting Mood and Time of Day) and `fwjelaa vault/06 World Building and Art/Water Sky and Atmosphere Art.md`.
Generator and gate code: `tools/pack/gen_skies.py`, `tools/pack/packutil.py`.
Evidence: the six `Sky*.png` faces, `preview.png` (two game-camera views at the horizon with a neutral test ground,
plus the unfolded cube cross), `lighting.json`, and the family sheet in `_sheets/`.

Face convention used by the generator (Roblox space, Y up, front = -Z): Ft -Z, Bk +Z, Rt +X, Lf -X, Up +Y, Dn -Y.
Up and Dn in-plane rotation is configurable (`--updn-rot`) and **unverified in Studio**; default = cube-cross layout
(bottom edge of Up meets the top edge of Ft, top edge of Dn meets the bottom edge of Ft).

### Hard gates (any fail caps the score at 5.0; failed items are dropped)
- S1 Six faces `SkyBk/Dn/Ft/Lf/Rt/Up.png`, each 1024 x 1024, RGB.
- S2 Seamless cube edges: for all 12 cube seams, the mean colour step across the seam (edge pixel of one face to the
  touching edge pixel of its neighbour, mapped through the face convention above) divided by the mean step between the
  two pixel rows just inside each face (+0.0015 floor). Worst of the 24 one-sided seam measurements **<= 1.6**.
  (No absolute cap: star fields have large steps everywhere; the ratio is what exposes a seam.)
- S3 No pole pinching: on Up and Dn (2x downsampled), the median angular pixel gradient on rings close to the pole
  (r = 0.04, 0.06, 0.08 of the face half-width) divided by rings further out (r = 0.2, 0.25, 0.3). Must be **<= 2.5**.
  A lat-long-mapped sky converges all round the pole (gradient ~1/r, ratio well above 3); a direction-based sky is ~1.
- S4 One sun: if a sun disc is painted, `lighting.json` sets `Sky.CelestialBodiesShown = false`; otherwise no disc is painted.
- S5 `lighting.json` present, valid, and every value inside the ranges in the Stylized Lighting Recipes note
  (Atmosphere.Density 0.2-0.7, Haze 0-3, Brightness 0-4, Ambient not near black at night).

### Review order (blind reviewer)
1. Seams/poles first on the cross: a visible seam or a pinch caps K3 and K4 at 1.
2. Mood: can you name the time of day / weather / fantasy theme from the game view alone?
3. Then colour harmony, horizon, clouds, and how usable the preset is in a Roblox game.

### Criteria (0 / 1 / 2)
| # | Criterion | W | 0 | 1 | 2 |
|---|---|---|---|---|---|
| K1 | Mood readability (time of day, weather or theme is obvious at a glance) | 3 | ambiguous | readable but generic | instantly reads, has character |
| K2 | Colour harmony (zenith-horizon gradient, complementary accents, no banding or muddy greys) | 2 | clashing or banded | ok | beautiful, controlled |
| K3 | Horizon clarity (a clear, believable horizon band the Atmosphere can melt into; Dn face not distracting) | 2 | no horizon or harsh line | acceptable | clean, game-ready |
| K4 | Cloud / feature stylisation (clouds, stars, aurora, nebula: shaped, layered, stylised, not noise) | 2 | noise | partly shaped | confident stylised shapes |
| K5 | Roblox Lighting usefulness (`lighting.json` matches the sky: Atmosphere colour from the horizon, ambient tint, sun colour) | 1 | missing or mismatched | generic | matched and ready to paste (measured: Atmosphere.Color within 25 RGB of the horizon colour) |
| K6 | Variety inside the family (sheet) | 1 | clones | palette swaps | distinct |

`score = 10 x sum(weight x points/2) / sum(weight)` (weights sum to 11).
Pass bar 8.5. Family pass/fail uses 3 independent blind reviewers, median per criterion; record spreads >= 2 points.

## animation clip (R15)


### Hard gates
- Foot slide on planted frames under 0.02 studs
- `ik_unreachable_max_studs` = 0
- `motor6d_fk_check_max_err_studs` = 0 (export matches)
- No body overlap deeper than 0.05 studs (limbs through torso or head), if the overlap check exists
- `wrist_clamped_deg` under 5 on every blade key (weapon clips)
- Loop clips: first frame equals last frame; priority set
- Arm twist (weapon clips, `qa.arm_twist`): sword-arm roll rate 25 deg/frame or less outside the contact frames (Hit -1 to Hit +2), and `right_arm_reversals_in_swing` = 0 (sign changes of the roll rate about the segment's own axis inside TrailOn-3 .. TrailOff). Source: Human Swing Biomechanics.

### Criteria (0 / 1 / 2)
| # | Criterion | W | 0 | 1 | 2 |
|---|---|---|---|---|---|
| P1 | Key poses read as clear silhouettes in both views | 3 | muddy | some clear | every key reads |
| P2 | Timing and spacing (eases, holds, snaps) | 3 | linear or even | some contrast | punchy, intentional |
| P3 | Anticipation, then action, then follow-through | 2 | missing | weak | clear |
| P4 | Weight (hips over support, believable mass) | 2 | floaty or off balance | ok | grounded |
| P5 | Overlap and arcs (torso leads, limbs trail, curved paths) | 2 | everything moves at once | some | fluid arcs |
| P6 | Contact (feet plant, blade edge leads, hit frame sells impact) | 2 | none | partial | sells it |
| P7 | Fits gameplay (length, markers, readable at game camera distance) | 1 | wrong | ok | ideal |

Evidence: the JSON QA numbers, the contact sheet, and the MP4 preview.

## VFX


### Hard gates
- Cleans itself up (Debris or explicit destroy); no leaking instances or connections
- Burst effects use `:Emit()`, not emitters left enabled
- Particle and light budget OK for mobile (stated counts)
- No invented asset ids

### Criteria (0 / 1 / 2)
| # | Criterion | W | 0 | 1 | 2 |
|---|---|---|---|---|---|
| X1 | Read at game distance (silhouette, shape language) | 3 | noise | ok | instantly readable |
| X2 | Timing layers (flash, then main shape, then secondary, then fade) | 3 | one blob | some layering | crisp sequence |
| X3 | Colour and value (core-to-edge gradient, dark contrast layer) | 2 | flat | ok | punchy |
| X4 | Motion quality (drag, size and transparency curves, no linear fades) | 2 | default curves | some tuning | polished |
| X5 | Sync with gameplay (markers, hit frame, sound) | 1 | off | close | exact |
| X6 | Reads as a frontal attack (slash arcs stay within about +-100 deg of the LookVector; debris and ground marks biased forward. Explosions, auras and dashes: radial or path-shaped is fine, score 2 unless they read as an attack behind the character) | 2 | full circle or behind the back | mostly in front, spills past ~110 deg | entirely in front |

### Rules
- Slashes play only in front of the character: no 360 rings or spins. Arcs 120 to 200 deg centred on the LookVector, from the weapon side across the front.
- Scores logged before X6 existed (weights summed to 11) are not directly comparable; recompute with X6 when re-scoring.

## tutorial / first-time user experience (FTUE)


### Hard gates
- A fresh account reaches control and the first objective with no error in the output, on phone, PC and gamepad
- Progress and rewards are decided on the server; the client can only report UI-only steps, which pay nothing that matters
- Progress is saved per step id: a rejoin mid-tutorial resumes, finished steps never show again, a failed data load never restarts the tutorial
- Skip exists (immediately for returning accounts) and leaves the player in the same state as finishing, rewards paid once
- No purchase prompt and no unskippable cutscene longer than about 5 seconds during onboarding
- Social play (joining, chatting, playing with friends) is never blocked by the tutorial

### Criteria (0 / 1 / 2)
| # | Criterion | W | 0 | 1 | 2 |
|---|---|---|---|---|---|
| T1 | Time to first meaningful action (from control) | 3 | over 45 s | 20 to 45 s | under 20 s |
| T2 | Teach by doing: one verb per step, objective text 8 words or fewer, no text walls or slideshows | 3 | reading-first | mostly doing | every step is an action |
| T3 | Reward pacing: first reward under 60 s, every step pays visibly, core loop completed once in the session | 3 | late or flat | some | early and every step |
| T4 | Guidance quality: one goal and one pointer at a time, exact targets, hints only when stuck, guidance fades with competence | 2 | cluttered or missing | ok | precise and adaptive |
| T5 | Progressive disclosure and hand-off: HUD revealed as taught, locked features visible, a next goal after the end | 2 | everything at once, dead end | partial | staged with a next goal |
| T6 | Device and accessibility: correct glyphs per device and on switch, safe areas, 44 px targets, colour plus shape, Reduced Motion honoured | 2 | wrong or missing | one device right | all devices right |
| T7 | Robustness: rejoin, death, two tutorial players in one server, step renamed after launch | 2 | breaks | some handled | all handled |
| T8 | Measurement: funnel per step (Joined to Finished), skip and hint events, versioned when steps change | 1 | none | partial | complete |
| T9 | Genre fit: the first five minutes match the genre pattern (feel, risk, social) | 1 | mismatched | ok | strong |
