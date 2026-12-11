---
title: how we made $1,000,000 in 7 days from a roblox game
tags: [research/video]
---
# Singing brainrot: a 7-day trend MVP that peaked at 176K CCU
- Source: Jay (built by Jay), https://www.youtube.com/watch?v=UKS1lxScFEM
- Date: 2026-11-07 · Length: 12:36 · Studied: 2026-12-11
- TL;DR: A 7-day MVP on the brainrot trend with a new twist (eggs from a conveyor, hatch timers, singing pets that build a song) hit 176K CCU after ~$10-15/day of ads for a week, and drew a studio buyout. Rated 5/10: a concrete loop teardown and funnel numbers, but self-reported, about a year old, and mostly confirms the brain.

## The loop (buy, place, wait, hatch, earn)
- Core loop in 3-4 steps: buy an egg from a conveyor, place it on your plot, wait out a hatch timer, hatch a brainrot that sings and earns money per second.
- Built in chunks, one hurdle at a time: (1) how players get eggs: a conveyor nobody had used, unlike the mid-map spawns of a competitor; (2) how to stretch sessions: Grow a Garden style wait timers; (3) why eggs: RNG, because a predictable drop "would kill the enjoyment".
- Better eggs wait longer: 5, 10, 15, 30, 60 minutes. The wait builds anticipation and session time.
- Collection payoff is audible: each pet adds a part to your song (the My Singing Monsters idea), so finishing the set is the D1 reason to return. Tuned so the song can't be finished in one day; finishing unlocks more gameplay.
- Hourly events added early ("one of the first few"); he credits them with a large retention jump. No numbers given.

## Numbers (self-reported, unverified)
- 7 days to build; ~30 min playtime from sponsored traffic; very high new-user first-session retention and QPTR (then defined as converting past 5 minutes).
- Funnel: D1 ~30%, D7 10-14%, with a strong D2.
- Ads: ~$10-15/day for ~7 days, cut once home recommendations started; then 2K, 5K, 10K, 14K CCU, then 50K, 100K on following weekends, peak 176K.
- Studio buyout offer inside 7 days, amount not disclosed. Team claims eight hits in the year since.
- Stale flag: the ad spend and QPTR definition are from about a year ago; he says you no longer get into the algorithm that cheaply.

## His three priorities
- Packaging: icon and name must make the fantasy click instantly; if not, fix the name, the icon or the fantasy itself.
- Conversion at 30 s, 60 s and 5 min: onboard in the first 60 seconds with no long tutorial or text; introduce later loop parts later. Kids want to "turn off their heads".
- Discovery: read Roblox's own discovery docs and learn which stats it favours.
- Novelty over clones: thousands of animal/egg games won't all get recommended; a never-seen twist on a trend is what breaks out.

## Mistakes to avoid
- First post-buyout update was "absolutely horrible": chosen from partner suggestions, not player feedback.
- Rushed MVP shipped bugs, data loss and "data leaks". Speed is fine, but save data must be solid before scale.
- No update roadmap ready when the game blew up.

## New vs the brain
- Confirms: fast trend MVP and fast-follow ([[skills/Design/roblox-growth-design/Roblox Growth Design - Trend Games Reference|Trend Games Reference]]), wait timers from [[research/videos/grow-a-garden-retention-design|Grow a Garden]], short ad seeding until home recs ([[research/videos/home-recommendations-ccu-ramp|home-recommendations-ccu-ramp]]), first-60-seconds loop ([[skills/Design/roblox-game-design/Roblox Game Design - Extended Reference|Extended Reference]]).
- New: an audible set-completion meta (each collectible adds to a song) as the D1 driver; a novel acquisition mechanic (conveyor) as the twist on a saturated trend; post-breakout failure mode of taking partner advice over players.

## Apply to Fractnet (our application, not the video's claims)
- When fast-following a trend, name the one new mechanic in the concept line; game-concept should reject a pure reskin.
- Look for collection metas whose payoff is felt, not only counted (sound, a growing build, a visible display), gated so it can't finish in one day.
- Even a 7-day MVP passes the DataStore part of security-review and launch-gate before ads; data loss is the cost he names.
- Keep a short update backlog drafted before launch, sourced from playtests and player feedback.

Return to [[research/README|Research Index]].
