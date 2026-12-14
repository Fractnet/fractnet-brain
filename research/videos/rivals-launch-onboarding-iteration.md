---
title: RIVALS launched with 20 players and zero marketing… then this happened | Made on Roblox #2
tags: [research/video]
---
# RIVALS: test-map origin, onboarding fixes, weapon identity

- Source: Roblox Creators (JParty interviewing Nosniy, Boom and SenseiWarrior of Nosniy Games), https://www.youtube.com/watch?v=gy_fAtIkqfo
- Date: 2026-10-30 · Length: 44:52 · Studied: 2026-12-14 (full English transcript)
- TL;DR: RIVALS came from a 5-minute test map in a failed zombie PvE project. It launched silently at ~20 players, fixed performance before announcing, then grew through an ads + onboarding-fix loop until the algorithm picked it up around day 7-8. About 15 of 45 minutes is gameplay banter. Mostly confirms the brain; the new parts are the concrete onboarding fixes, weapon identity, and creator support. Rated 5/10.

## Origin (their account)
- Weeks of brainstorm calls produced nothing. The first build, a zombie wave-defence FPS on a neon rooftop, "just wasn't very fun".
- They pivoted to duels. Nosniy built the Arena map in ~5 minutes as a test. The team played it for weeks, nearly deleted it as "just a test map", and it is still the most popular map.
- 2-3 months of in-house playtesting with a friend group before release. There was no marketing plan.
- They pick genres by what the team wants to play, not by market gaps ("you got to be passionate... or you won't finish it"). Their earlier Super Golf cut a planned map builder for scope.

## Launch
- Made the game public without announcing it: ~20 players, bad performance. Spent ~3 days fixing it with the MicroProfiler and Script Profiler, then announced to their existing communities and reached ~100 players.
- No matchmaking at launch: duel pads in a shared lobby, so up to ~20 duels ran in one server. Supporting that took 2-3 rewrites of the game's infrastructure. Matchmaking came later from an outside developer's service.

## Turning point: ads + onboarding loop
- Early ads brought a big influx and then lost nearly all of them. Diagnosis: onboarding.
- Fixes they name:
  - Spawn new players right next to the duel pads, not in the centre of the lobby.
  - A big green Play button at the bottom of the screen that acts as if the player stepped on a pad. This was their stand-in before matchmaking existed, and "that play button changed so much".
  - Less UI for new players; UI unlocks as the player completes more duels.
- Loop: ship a change, spend on ads again, measure how many players stay, repeat. After ~a week of this, around day 7-8, "the algorithm found it".
- Analytics came after the fun: an onboarding funnel from the soft tutorial to the first duel, tuned to cut churn. "We're not analytics guys"; the core idea should be fun without them.

## Weapon and map design
- Every weapon gets its own silhouette, design and function. There is no "sniper #1 vs sniper #2"; players pick the sniper because they like snipers.
- Competitive players are a minority. Gimmicky weapons that feel overpowered but have easy counters serve casual players.
- Balance depends on the map. Flamethrower is strong in Arena and weak on big maps, and strong in Silver but weak at top ranks.
- Win rate is tracked per weapon × rank × map; they say this became possible after Roblox upgraded its analytics. Most used: sniper and knife. Fan favourite: energy pistols.
- Mobile players love big open maps where they can snipe across. A flat centrepiece caused spawn-sniping, so they raised it (they say it is still "Sniper Central").
- Block out competitive maps first and check angles per weapon before art (from Super Golf).
- Players find exploits and mechanics the team never planned. Decide case by case whether to keep or remove each one.

## Cosmetics and community
- Cosmetic layers: skins (model, animations, SFX, hit-marker sound), wraps (texture/colour/material, some animated), charms that hang off the weapon, and finisher effects on eliminations.
- They first held back free skins. They now give them through skin tickets and cases and like the result.
- Rare status items: Arch Nemesis skins go only to the top 200 players each ranked season. An early 5,000 R$ key bundle sold almost nothing while the game was small.
- Planned: customizable profile cards, shown to the defeated player on the elimination card.
- Lots of Easter eggs and Roblox nostalgia (a slingshot based on the classic Roblox slingshot, hidden animals). Rumours about them feed YouTubers' myth-busting videos.
- Creator support: a server of regular RIVALS uploaders, where the team supplies models and assets for creator thumbnails. "You don't need that" early; support creators once they exist.
- Brand deals only when they fit the players. Their stance on monetization: "ethical", players "respect us".
- Team: 3 core members plus an animator; matchmaking, anti-cheat, music and VFX are outsourced. They keep the team small for quality control.

## Claims checked
- Best Shooter (RIVALS) and Best Studio (Nosniy Games) at the 2026 Roblox Innovation Awards: confirmed on the Roblox Newsroom.
- Per-weapon × rank × map win rates through Roblox analytics: possible with custom fields on custom events. The limits are up to 3 fields per event, string values only, and 8,000 unique value combinations across the three fields (create.roblox.com/docs/production/analytics/custom-fields). Our analytics skill already covers custom fields.
- Unverified: ~200-300K CCU, the 20/100-player launch numbers, the day 7-8 pickup, and "number one game in Korea".

## Rejected or flagged
- "Don't look at what the market's missing, build what you're passionate about": survivorship from a team with a decade of experience. Our concept and demand gates still apply; treat passion as a requirement on top of them.
- Releasing with known severe performance issues, even unannounced: run our performance audit before the first public build.
- Controller auto-shoot plus auto-aim: they call it controversial. Our aim-assist rules (assist by input type, bounded) stay.

## Mistakes to avoid
- Deleting the "test" content testers keep choosing to play.
- Spending on ads again without shipping an onboarding change first.
- A wall of UI for a player's first match.
- Clones of a hit: they say RIVALS copies have all failed, and only something "unique and different" works.

## Apply to Fractnet
- Ours: first-session placement rule. New players spawn within a few steps of the core action, and one large primary Play button starts it. Check this in the FTUE review.
- Ours: in playtests, log what testers keep choosing when they are free to choose (maps, modes, weapons). Promote those choices, even placeholder ones.
- Ours: soft launch order: unlisted or quiet public build, then profiler pass on real servers, then announce to our communities, then ads.
- Ours: each paid ad burst must be paired with a named onboarding change and a funnel readout. Never re-run ads on an unchanged build.
- Ours: for any combat game, log a match-result custom event with weapon / rank band / map as CustomField01-03. Bucket ranks so combinations stay under 8,000.
- Ours: weapon and item rosters: one clear identity per slot, no near-duplicates. Each gimmick item needs a written counter.
- Ours: once regular uploaders appear, set up a creator channel with thumbnail-ready models (fits the creator section in Production Extended).
