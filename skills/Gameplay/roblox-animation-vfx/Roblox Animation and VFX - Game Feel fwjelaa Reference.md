---
title: Roblox Animation and VFX - Game Feel fwjelaa Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Animation and VFX - Game Feel fwjelaa Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Feedback Timing - Sound Visual and Haptic Sync
- Hits feel floaty with good assets: Sound files have 30 to 80 ms lead-ins -> Measure onset and peak; schedule early or trim
- First hit of the session is silent or late: Sound not loaded -> Preload combat sounds; pool instances
- Sound seems to cause the visual: Scheduled too early (over-corrected) -> Never early; err late
- Every combat sound has measured onset and peak in its registry entry.
- Scheduled sounds start early by their peak; reactive sounds are trimmed or skip their lead-in.
- Combat sounds are preloaded and pooled.

## Game Feel and Juice
- Game feels unresponsive: No immediate feedback on input -> Pop plus sound on every input within 100 ms.
- Rewards feel flat: Numbers snap -> Motion to the counter, count-up, pop.
- Juice on whiffs: Feedback scheduled at click time -> Fire on the hit marker.
- Every input: pop and sound.
- Every reward: motion, number, payoff pop.
- Big moments: anticipation then reveal.

## Gore Policy and Kid-Friendly Hit Feedback
- Avoid: Answering the questionnaire for the default setting instead of the maximum content the game can show.
- Avoid: Persistent blood decals in a Minimal-label game.
- Avoid: Red as the default hit colour. Easy to read as blood; pick a non-blood hit colour unless blood is intended.
- Label target chosen before art; VFX style guide states "stylised" or "blood".
- Questionnaire answered for the most extreme content reachable, including settings and modes.
- Default hit feedback uses non-blood colours and no persistent marks (for Minimal or Mild targets).

## Hit-Stop and Screen Shake Tuning by Numbers
- Light hits feel inconsistent on phones: 50 ms stops are 1 or 2 frames at 30 fps -> Raise important stops to 66 ms or more, or accept and rely on other layers
- Fast weapons feel laggy: Unbudgeted stops add up in flurries -> Rolling window budget with reserve for finishers
- Shake turns to jitter on phones: Noise frequency above Nyquist at low fps -> Cap at 0.4 x smoothed fps
- Every hit has one strength value; stop, trauma and kick derive from it.
- Light tier produces no stop and no shake.
- One hit-stop per swing; trauma scales with log of target count.

## Input Responsiveness Buffering and Coyote Time
- Combos drop when players mash: No buffer, or window shorter than hit-stop plus reaction -> Attack buffer 0.15 to 0.3 s; pause ageing during hit-stop
- An attack fires after the player stopped: Window too long, or no consume-once -> Shorter window; consume on use
- Dodge loses to attack when both pressed: No priority -> Defensive actions outrank offensive
- Every input produces a visible or audible response on the frame it is read.
- Nothing waits for a server reply before showing local feedback.
- Buffer windows per action; consume once; priorities; cleared on state changes.

## Juice on a Budget - Mobile and Low-End
- Random hitches seconds after big moments: Instances created and destroyed per effect; GC catches up later -> Pools, pre-warmed, bounded
- Phone drops frames on rewards only: Full-screen glows and post-processing -> Substitutes on low tiers; smaller, more opaque effects
- Quality flickers between tiers: No hysteresis -> Slow to rise, quick to fall, ignore spikes
- Each juice effect classified by cost bucket and tagged `info` or `decor`.
- Tier from the player's setting as a ceiling, adjusted by measured frame time with hysteresis.
- Per-frame spawn and per-second particle budgets enforced by one governor.

## Making Numbers Feel Good - Cooldowns Buffering and Coyote Time
- "My dash didn't work": Early press dropped -> Buffer plus small server grace
- Cooldown sweep lags behind: Waits for server reply -> Predict, then correct to server time
- Ability used twice on lag: Client-owned cooldown -> Server timestamp gate
- Cooldowns visible on buttons with ready cue and unavailable feedback.
- Server timestamp cooldowns with `GetServerTimeNow`, predicted on the client.
- Input buffer: one slot, short window, cleared on death/menu/stun.

## Reward Moments and Celebrations
- Collection grind feels slow despite pretty reveals: Reveal time not budgeted per hour -> Tier ladder, compact auto mode, skip after first view
- Big drops do not feel big: Lower tiers already use the strongest channels -> Reserve world dimming and HUD hiding for the top tiers
- Players accuse the game of rigging: Reels show unreachable items, or tells are random -> Reel from the real pool; tells driven by the result
- A tier ladder with lengths and layers; each tier adds layers.
- Reward animation time measured per hour of play, under about 10%.
- Server decides results before animation; reels show only reachable items; tells derive from the result.

## Screen Damage Effects - Hit Flash, Low-Health Vignette and Blur
- Avoid: Several scripts tweening the same `ColorCorrectionEffect`.
- Avoid: Effects parented to `Lighting` in a game that also uses lighting zones.
- Avoid: Uncapped stacking. Shotguns and DoT ticks white out the screen.
- One client module owns every screen effect instance.
- Hits are pulses; low health is a level; both capped.
- Damage effects driven by server-confirmed events, with source position for a directional indicator.

## Squash Stretch and Anticipation in UI and Characters
- Button squash looks like inflation: Height scaled without widening -> Area-preserving: width = 1 / height
- Labels jitter during presses: Text inside the squashed frame re-wraps -> Separate art and text layers
- Squash feels soft: Tweening into the deformation -> Set the extreme instantly, spring back
- Squash preserves area (UI) or volume (props); recovery has an overshoot.
- Text is never squashed; art and labels are separate layers.
- Pivot chosen by force direction (centre for presses, bottom for landings).
