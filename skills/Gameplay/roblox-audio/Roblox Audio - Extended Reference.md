---
title: Roblox Audio - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Audio - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Ambient Soundscapes - Layer Stacks, Overlapping Zones and Voice Pools
- Avoid: New player per bed per transition -> One player per asset, volume targets
- Avoid: No hysteresis -> Dwell time and larger exit bounds
- Avoid: `Instance.new` per one-shot -> Fixed voice pool with stealing
- Soundscapes defined as data: beds and one-shot sets with conditions.
- Overlap resolution by priority with hysteresis; polled at 4 to 10 Hz.
- One player per bed asset; equal-power crossfades; random start offsets.

## Combat Sound Design and Feedback
- Hits feel mushy online, fine in Studio: Impact played on server confirmation -> Predict the neutral contact on the attacker's client
- False "you got hit": Hurt sound predicted -> Hurt only on server damage events
- Crits do not feel special: Crit is just a louder hit -> A tonal sting above the impact's range
- Outcome matrix written: each outcome distinct in spectrum and envelope.
- Neutral contact predicted on the attacker; meaning waits for the server.
- Kill and hurt confirms 2D and personal; never predicted.

## Custom Character Sounds - Replacing Default Footstep and Jump Sounds
- Avoid: Adding sounds to the rig without disabling the default -> Replace `RbxCharacterSounds`
- Avoid: Playing footsteps on the server -> Client-side for all characters
- Avoid: Speed-based loop for steps -> Animation markers
- `RbxCharacterSounds` replaced (disabled or forked, fork dated).
- Footstep markers on every locomotion animation.
- Surface from raycast with attribute overrides; Terrain covered.

## Engine and Tyre Audio Driven by RPM and Slip
- Avoid: One loop pitched over the whole RPM range -> 3 to 4 loops with windowed crossfades
- Avoid: RPM proportional to speed -> Gear model or banded sawtooth
- Avoid: Ignoring load -> On-load and off-load sets
- Vehicle model exposes rpm, load, slip, grounded and surface per frame.
- Engine uses windowed RPM layers with on/off-load sets and an idle loop.
- Tyre skid, rolling-by-surface, landing and wind layers in place.

## Music Licensing and Audio Upload Rules for 2026
- Avoid: Uploading commercial songs -> Only owned, commissioned or library audio
- Avoid: Third-party ids from old scripts -> Re-upload with rights, or replace
- Avoid: Personal uploads in a group game -> Upload to the group or grant permission
- Every audio asset has source, licence and uploader in the manifest.
- Music uploaded by the group that owns the game, or granted explicitly.
- Periodic load check for music ids, with fallbacks per context.

## Music and Adaptive Audio
- Hard cut between tracks: One player, swap asset -> Two decks, crossfade before the end.
- Background restarts after every shop visit: Stop resets / new track each time -> Pause at silence and resume.
- Stems drift out of sync: Started one by one -> `Play(atTime)` on mixer time.
- Every track licensed or owned; uploads within limits.
- Two-deck crossfades; fade-in on join; silences between tracks.
- Context switches with priorities; pause and resume where sensible.

## Sound Design Pitfalls - Reused Ids Onsets and Layered Loops
- A "chime" sounds like a weapon: Id reused by name, never checked -> Audit ids with `GetProductInfoAsync`, use role keys
- Swings feel like clicks after a batch: Trim removed the swell -> Trim before the -40 dB crossing, listen to each
- Swing disconnected from animation: Fade-in too short, peak not on contact frame -> 30 to 60 ms swell, align peak to contact
- Every sound id in the place counted and its real asset name checked.
- Code asks for roles, not raw ids.
- Trimmed sounds keep their swell; each trimmed swing auditioned.

## Sound Design for Games
- Hits feel late: Sound started on the beat, peak later -> Start at beat minus peak.
- Machine-gun repetition: One take, no variation -> Bags, pitch variance, layer recombination.
- Big creature roar sounds slow and blurry: Pitched down with PlaybackSpeed -> Pitch shifter or a lower take.
- Each core action layered (transient, body, air, sweetener).
- Peaks aligned to visual beats from measured data.
- Variation by bags, pitch and recombination; choke on rapid repeats.

## Sound Fundamentals
- Sound silent in the live game only: Experience lacks permission to the asset -> Upload under the experience owner; test live.
- First impact sound late: Not preloaded -> Preload with the owner.
- Mix wildly uneven: Volumes set by ear per file -> Measure and level.
- Assets uploaded under the experience owner and verified in a live server.
- Forbidden or removed ids listed.
- Bus tree with settings sliders wired to buses.

## Spatial Audio and Mixing
- Distant fights audible everywhere: Default 10,000-stud max distance -> Per-category distances.
- Sound cuts off abruptly: Inverse/Linear with a low max distance -> InverseTapered or a custom curve.
- Own footsteps sound far away: Listener at the third-person camera -> 2D own sounds or a closer listener.
- Attenuation set per category; no defaults left on positional sounds.
- Listener position chosen deliberately for the camera style.
- Every sound measured and levelled to a category target.

## The Audio API - Players Emitters Wires and Effects
- 3D sound silent: No listener (default location `None` or no voice), or listener not wired to output -> Create and wire a listener.
- Emitter silent for one listener only: Different `AudioInteractionGroup` -> Match groups.
- Wire does nothing: Pin name wrong, missing instance or a cycle (`Connected` false) -> Check `Wire.Connected`.
- Graph drawn before code: producers, buses, master chain, output.
- Listener strategy chosen (default or custom per category).
- Interaction groups consistent between emitters and listeners.

## Procedure: sfx

### Rules
- Never invent an asset id. A take is `rbxassetid://REPLACE_ME` until it holds an id that either came back
  from a Creator Store search in this session (Studio MCP `search_asset` or the user's Toolbox) or was given by the
  user. The module skips placeholders with one warning per name. Old third-party ids usually do not play (audio
  privacy): replace them, do not reuse them by name (Field Notes: Sound Design Pitfalls - Reused Ids Onsets and Layered Loops).
- Licensed premium sources only (table below). Every real id gets a `source` line in its layer and in the
  project's audio manifest: where it came from, the licence, who uploaded it, the date. The module warns once
  about a layer that has real ids and no `source`.
- The AI never downloads sound files. The user downloads from libraries they licence, edits, and uploads.
  Raw library files never go into a repo, a plugin, a model file or a public place.
- Cosmetic sounds play on the client. Your swing, your predicted contact, UI, footsteps: local. Other players'
  actions: each client plays them from the same replicated event or animation marker that drives their VFX, at
  about 0.7x. Server-played sounds replicate to everyone and arrive a round trip late (Sound Fundamentals).
- Predict only the neutral contact. Crit, block, kill, loot and player-hurt sounds wait for the server; a false
  "you got hit" is worse than a late one. Kill and hurt confirms are 2D for that one player (Combat Sound Design and Feedback).
- Every sound has a bus. A Sound with `SoundGroup = nil` ignores the volume sliders (58 Player QoL: Audio Mixer Settings with SoundGroups).
- Every information-bearing sound has a visual twin (telegraphs, off-screen threats) and, where it changes what
  the player does, a caption. Ambient beds, UI clicks and footsteps are not captioned (42 Accessibility: Captions and Audio Accessibility).

### Roblox audio upload rules (2026)
From the audio assets docs (https://create.roblox.com/docs/audio/assets, checked 2026-10-29) and Music Licensing and
Audio Upload Rules for 2026:
- `.mp3`, `.ogg`, `.wav` or `.flac`; under 20 MB and 7 minutes; 48 kHz or lower; mono or stereo (also 3.0 and 5.1).
- Monthly import caps: 2,000 per 30 days for ID-verified accounts, 100 for unverified ones. Re-check before a big batch.
- Private by default; grant use per experience. A personal upload in a group game is silent live; upload to the group.
- The uploader must hold the rights. Takedowns fail silently, so keep the manifest and load-check ids.

### Quality vetting checklist
Reject a candidate that fails any line; most library sounds pass only after the editing pipeline.

| Check | Threshold | Why |
|---|---|---|
| Sample rate | 48 kHz or 44.1 kHz source; never upsampled from lower | Roblox accepts up to 48 kHz; lower rates lose the top end that makes cracks read |
| Clipping | No flat-topped peaks in the source; true peak at or below -1 dBTP after export | A clipped source cannot be fixed by turning it down; lossy encoding can push near-0 dB peaks over |
| Onset | First transient within about 10 ms of the file start after trimming; `peak` set to the measured time | Marker plays start at `peak`, so the crack lands on the frame; 30 ms late fuses, 80 ms reads as lag |
| Dry for 3D | No baked room or hall reverb on positional sounds; any reverb tail decays below -60 dB within 0.3 s for melee | The game supplies distance and space; baked reverb sounds wrong at range and smears combos |
| Loudness | -18 LUFS momentary max (400 ms window), within 1 LU, for every one-shot; UI too | See below |
| Tails | Trimmed where the tail falls below -60 dB, with a fade; melee 0.6 s total or less, explosions 2 s or less | Long tails stack under fast combos and eat voices |
| Variations | At least 3 takes for any sound that plays often (swings, hits, footsteps, clicks, pickups); 4 to 6 for footsteps | Pitch jitter alone cannot hide a single repeated file |
| Channels | Mono for every 3D (positional) sound; stereo only for 2D UI, own-character sweeteners, music, ambience beds | A positional source is a point; mono halves the size and avoids phase problems |
| Character | Matches the family: same weapon material and size across takes, no voice, no music | Mismatched takes break the round-robin illusion |

Why -18 LUFS. Roblox does not normalise sound-effect loudness, so if every source file sits at the same
loudness the `volume` value in each layer becomes the whole mix, and swapping a take never changes the balance.
-18 LUFS matches the common loudness reference for mobile and handheld game mixes (Roblox's largest audience is on
phones), and leaves headroom for three or four layers plus other players' sounds before the master clips. Use the
momentary maximum because integrated loudness is gated and unreliable on files shorter than about half a second.
The quiet UI and footstep levels then come from `volume` (0.15 to 0.35), not from quieter files.

### Playbook
Layering. One file rarely carries an action. Stack layers with different jobs and different frequency
content so they do not mask each other (Sound Design for Games):

| Layer | Job | Sword example |
|---|---|---|
| Transient | the instant: sharp, 5 to 60 ms | slash crack, contact thud |
| Body | weight and character | metallic or air swish |
| Tail | size and space | lower, quieter whoosh 0.1 s later |
| Sweetener (optional) | identity | element sting: ice crackle, zap, ring |

Bigger actions get more layers, not more volume. Keep tails short or combos smear. Premium "designed" sounds often
already contain all three layers: split them in the editor or use the library's construction-kit layers, so each
part keeps its own bag and timing.

Variation. Round-robin bags (shuffle, draw without replacement, never the same take twice in a row), pitch
+-3 to 6 % and volume +-1 to 2 dB on transients and bodies. Do not randomise tonal stings or a signature cue
(crit, charge riser, kill confirm): they are learned symbols. Combo steps may climb one semitone each (x1.059,
cap 4 to 5 steps). `PlaybackSpeed` changes pitch and length together; for big low creatures pick a lower take or
use a pitch shifter instead of slowing a roar down.

Timing. Never early, late by as little as possible: 0 to 30 ms late fuses, 80 ms+ feels like input lag
(47 Game Feel: Feedback Timing - Sound Visual and Haptic Sync). Measure each file's onset and peak once. On a marker
the module starts a layer at its `peak` so the transient lands on the frame (`onBeat`). Swells are part of the
motion: start whooshes on the earlier `TrailOn` marker (or from 0 on `Hit` so their swell covers the 0.11 to 0.13 s
VFX sweep-in) and never trim a swing to its loudest sample. Interrupted moves cancel their scheduled layers.
Hit-stop: the impact plays at the start of the freeze and the sound is never paused.

Mix. Bus tree `SoundService > Master > SFX / Music / UI / Ambience` (assign `Sound.SoundGroup`, do not parent
under the group). Sliders map 0..1 to `base * v^2`; a squared curve feels even. Shape of the mix: your own actions
loudest, enemies below, UI far below combat, music and ambience a bed. Duck music and ambience 3 to 6 dB under
heavy hits (release 250 to 500 ms); classic Sounds cannot sidechain, so tween the Music group (Spatial Audio and Mixing).
Level by measurement, not by ear: files at one loudness target, mix with `volume`.

Spatial vs 2D. A Sound under a `BasePart` or `Attachment` is positional; anywhere else (SoundService, a GUI)
it is 2D. The listener is the camera, often 15 to 25 studs behind a third-person character, so play your own
character's sounds 2D (or with a large min distance) and other players' at their root. Never leave the 10 / 10000
stud defaults on a positional sound. `InverseTapered` fades to zero at max instead of cutting off:

| Preset (`FwjelaaSFX.Rolloff`) | Min | Max |
|---|---|---|
| `footstep` | 5 | 50 |
| `melee` | 8 | 100 |
| `ability` | 12 | 200 |
| `explosion` | 30 | 450 |

Voice limits. Cap live one-shots (24 on PC, 16 on touch here), give each name a cooldown (30 ms stops twenty
identical hits in one frame) and an instance cap, choke rapid repeats (a new swing stops the last), steal the
lowest priority and never the player's own hit or hurt. Gate by distance: never start what nobody can hear.
Reuse `Sound` instances; a new instance per hit churns memory and may wait on loading. Preload with
`ContentProvider:PreloadAsync` when the owner loads (equip, spawn); freshly uploaded assets can fail to preload for
20 to 60 s.

Footsteps. Replace the default `RbxCharacterSounds` (an empty LocalScript of that name in
`StarterPlayerScripts`) and play steps on `Footstep` markers, client-side for every character, one def per
surface material (Custom Character Sounds).

Accessibility. Captions for information-bearing sounds via `setCaptionHandler` (with a direction for 3D ones),
a visual twin for every telegraph, separate sliders per bus, and high-priority cues with 1 to 4 kHz content so
they survive phone speakers.

### Classic Sound vs the Audio API
| | Classic `Sound` + `SoundGroup` (this module) | Audio API |
|---|---|---|
| Objects | `Sound`, `SoundGroup`, `SoundEffect` children | `AudioPlayer` -> `Wire` -> `AudioEmitter` (3D) or `AudioFader` -> `AudioDeviceOutput` (2D); `AudioListener` -> output |
| Docs stance | still works everywhere; now "discouraged" | recommended for new work |
| Strengths | every tutorial and existing game; simple; works with no listener setup | real buses (faders), `AudioCompressor` "Sidechain" ducking, custom distance and angle curves (`SetDistanceAttenuation`), sample-accurate `Play(atTime)` on `SoundService:GetMixerTime()`, `AudioInteractionGroup` |
| Gotchas | no sidechain; pitch and speed coupled | 3D is silent without a listener (`SoundService.DefaultListenerLocation` `Camera`/`Character`, or `None` and build your own); `AudioPlayer.Volume` default is 1, not 0.5; pin names must match (`Wire.Connected`) |

Use the classic API for broad compatibility and small games (this module). Choose the Audio API for beat-locked
music and stingers, sidechain ducking, voice chat or directional sources; pool `AudioPlayer` + `AudioEmitter`
pairs the same way and keep the same layering, bag and cap logic (The Audio API - Players Emitters Wires and Effects).
