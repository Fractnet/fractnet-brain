---
title: I Made 4 Viral Roblox Games in a Row (The Harsh Truth)
tags:
  - research/video
  - roblox/design
---

# Boats Go Boom post-mortem: design for one player

- Source: Tizzy RBLX, https://www.youtube.com/watch?v=mNIV-kOU20w
- Date: 2026-11-28 · Length: 18:21 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: 6 months, ~$20K, peaked 6K CCU then died because it served three player types a little and none deeply. Pick one ideal player. Rated 9/10: best method in the batch.

## What went wrong
- Shipped too late: dev from May, 5-6 versions. Echo chamber: community and friends loved it, live players churned. D1 fine, D7 bad.
- Feature bloat: steal boats, build boats, motors, FPS, melee abilities, grappling hook, weather events.
- Wrong genre tag at first. The algorithm still sends players who engage deeply; "People Also Join" showed ragdoll sandbox and vehicle games, not FPS. Asked in chat: most players didn't know what FPS meant.
- Packaging picks the audience: the name "Boats Go Boom" drew physics-destruction kids, not FPS players.
- Muddy win condition: a tester took 15 min to understand how to win.
- 80% mobile players vs. build, repair, aim, reload, abilities, motor HP, teleport, loadouts: too much cognitive load.
- Bot matches lifted D1 but not D7: the novelty wore off.

## Three archetypes it split between
- FPS sweats: want competition and mechanical mastery (movement, aim, chained inputs); found it too easy, asked for ranked.
- Creative builders (~20-30%): want expression; hated their boat being blown up in seconds.
- Physics-destruction kids (majority): want "boat go boom"; nothing left once the novelty passed.

## Rule of one (from copywriting)
- One ideal player, one novel core mechanic, one core emotion.
- Pick one reference game, one player type in it, learn why they engage deeply (Doomspire Brick Battle looks casual but has deep movement tech).
- Find what else that player plays, then amplify the reason they play (Grapple Sniper Arena amplified FPS movement).
- Filter every feature through that player. Optional: have an AI simulate the player and ask "add this, yes or no?".
- Surrounding motivations (status, social, collection, progression) come after the bullseye.

## Mistakes to avoid
- Adding features each tester or archetype asks for.
- Trusting community praise over live retention.
- A name or thumbnail that promises a different game.

## Apply to Fractnet (our application, not the video's claims)
- Concept docs start with: ideal player, their reference game, why they engage, one mechanic, one emotion.
- After launch: check People Also Join in the first week; if it shows a different audience, decide to serve them or fix packaging.
- Win condition readable in one line within 30 s; count mobile actions per loop.
- Ship an MVP to live players early; don't judge on friends' feedback.
- Related: [[skills/Design/roblox-player-psychology/Roblox Player Psychology|Player Psychology]], [[skills/Design/roblox-game-design/Roblox Game Design - Concept Selection Reference|Concept Selection]].

Return to [[research/README|Research Index]].
