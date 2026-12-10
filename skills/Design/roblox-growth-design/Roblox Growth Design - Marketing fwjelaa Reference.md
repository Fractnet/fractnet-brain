---
title: Roblox Growth Design - Marketing fwjelaa Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Growth Design - Marketing fwjelaa Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## A-B Testing and Experiments on Roblox
- Groups not the expected size (SRM warning): Enrolment depends on something the variant changes (for example, enrolling after a step that the variant makes easier) -> Enrol before the difference starts; restart the experiment
- Everything "not significant": Test underpowered; effect smaller than MDE -> Bolder change, larger rollout, longer duration, or accept that it does not matter
- Big early win that fades: Novelty effect or peeking -> Run the full duration; judge at the end
- Hypothesis, key, enrolment point, goal and guardrails written down
- MDE checked on the dashboard before starting; change bold enough to detect
- `GetConfigForPlayerAsync` + `GetValue` only at the moment of exposure

## Community Building
- Avoid: Group join prompts on join, repeated every few minutes, during the tutorial.
- Avoid: Rewarding likes, favourites or social posts.
- Avoid: External social handles in game text (no longer allowed).
- Friend boost and at least one co-op reason to play together
- Invite button using `CanSendGameInviteAsync` and launch data; reward after real play
- Group perk, re-checkable mid-session; prompt gated and capped

## Competitor Analysis Method
- Avoid: Studying only the genre leader and copying its scale.
- Avoid: Reading a competitor's success into one feature while ignoring their years of content and audience.
- Avoid: Using an old account with progress or personalisation, so the first session is not representative.
- Three tiers chosen: 1 to 2 leaders, 2 to 4 peers, 1 to 2 adjacent
- Watchlist set up in Creator Hub (up to nine games)
- Teardown template filled in live, on phone and PC, fresh account

## Discovery and the Algorithm
- First 60 seconds: player acts and gets rewarded without reading
- Join time measured on phone
- No pop-ups in the first minutes of a first session
- Onboarding funnel logged and reviewed weekly
- Day 2 to 7 return reasons exist (dailies, streaks, events)
- Social co-play rewards

## Experience Description and Search Keywords
- Avoid: Keyword lists in title or description.
- Avoid: Clever first lines that do not say what you do ("A journey awaits…").
- Avoid: Using other games' names to catch their searches.
- 15 to 30 candidate queries written from the player's point of view.
- First two description lines cover verb, subject, fantasy, social hook and the current update.
- Title is the brand plus one accurate descriptor.

## From CTR to CCU - Impressions, Play-Through and the Discovery Loop
- Avoid: chasing peak CCU screenshots. Symptom: decisions based on one Saturday evening.
- Avoid: buying ads to "boost ranking". Symptom: CCU drops back the day the budget ends.
- Avoid: fixing qPTR while bounce is high.
- CCU model in a spreadsheet with your own impressions, qPTR, retention, sessions and session length.
- Sensitivity run: which single input moves CCU most for your game right now.
- Organic Home metrics read separately from ads and other sources.

## Game Icon Design - Readable at Small Sizes
- Avoid: A scene instead of a subject. Unreadable at 64 px.
- Avoid: Low value contrast between subject and background.
- Avoid: Text-heavy icons with update tags.
- One big subject, readable expression, simple background.
- Passes the greyscale test.
- Hue distinct from the genre crowd; consistent brand colours.

## Game Trailers and Clean Footage - Capture, Freecam and Editing
- Avoid: Spoken narration or lyrics in the video thumbnail.
- Avoid: Studio-only lighting or post-processing the live game does not have.
- Avoid: Logo first. Wastes the hook.
- Edit permission confirmed for whoever films in live servers.
- Shots captured with freecam (low stiffness), Player Lock, nameplates hidden.
- Hook in the first 3 s; core verb by 10 s.

## Launch Strategy - The First Two Weeks
- Avoid: Launching on a Friday evening with nobody around on Saturday.
- Avoid: Treating day 1 CCU as the verdict instead of the funnel.
- Avoid: Shipping new content in week 1 while the onboarding leak is still open.
- First session played by outsiders on a phone; join time measured
- Onboarding funnel to minute 10, shop funnel, economy events live
- 2 to 5 distinct thumbnails, icon tested small, honest title and description

## Making Thumbnails in Studio and Blender - Capture, Lighting and Posing
- Avoid: screenshots of the live game with UI, chat and other players' names.
- Avoid: default noon lighting. Symptom: flat, shadowless subject that merges with the background.
- Avoid: default idle poses. Symptom: stiff characters with arms at their sides and no emotion.
- PhotoStudio place with sets, rigs, lighting presets and safe-area overlay.
- Key, rim and fill lights placed; background brighter or darker than the hero.
- Depth of field focused on the hero's face.

## Marketing to Kids and Teens - Age Rules and Paid-Promo Disclosure
- Avoid: Assuming under-13 users never see ads after April 2026.
- Avoid: Paying creators without a disclosure brief.
- Avoid: "Free Robux" framing in ads, thumbnails or creator content.
- Ad creative suitable for under-13 viewers and shows the real game.
- No false scarcity, no Robux promises, no personal data collection.
- Ads Manager access and billing set up by eligible ages.

## Rescuing a Weak Launch - Empty Servers, Low CCU and Relaunch Tactics
- Avoid: Diagnosing from CCU alone. CCU is an outcome; the funnel is the diagnosis.
- Avoid: Tuning on tiny samples. Get a few hundred sessions first.
- Avoid: Large server sizes at low CCU. Players are spread thin; servers feel empty.
- Funnel read stage by stage; broken stage identified.
- Few hundred attributed first sessions before conclusions.
- Server size and fill tuned for current CCU; places consolidated.

## Roblox Communities as Your On-Platform Hub
- Avoid: One group for games, funds and fans. A compromised moderator becomes a game and payout risk.
- Avoid: Deprecated `IsInGroup` / `GetRankInGroup` (and now `GetRankInGroupAsync`).
- Avoid: Client-granted member perks. Re-check on the server.
- Owning group and fan Community decided (separate once you have staff).
- Stable rank numbers; few roles with clear permissions.
- Membership checked server-side with async APIs, cached, re-checkable.

## Short-Form Video Marketing
- Avoid: Filming in the live game with real players' names visible.
- Avoid: Opening the clip with a logo or title card.
- Avoid: Text in the bottom or right edge, covered by the app's UI.
- Capture place with debug flags clearly marked, lighting matching live
- UI hide toggle and free camera for clean shots
- Hook in the first 1 to 2 seconds; text in the safe middle area

## Sponsored Ads and Campaign Math
- CPP far higher than expected: Weak creative; narrow targeting; Engagement objective (higher by design) -> Test new concepts; widen audience; separate budgets per objective
- Low CPP, terrible D1 for ad players: Creative over-promises, or the ad audience is broad and casual -> Change creative to show the real loop; check onboarding for ad players specifically
- Organic traffic fell during a campaign: Coincidence, or the campaign attracted players whose bad experience you also served organically -> Ads do not affect ranking (docs); look for a release or funnel change on the same date
- Clear goal per campaign: measurement, thumbnail test, reactivation, eligibility, or profit
- Objective, audience and budget type chosen deliberately (they cannot change later)
- Launch data tags whitelisted and logged as an analytics field

## Thumbnail Composition for High CTR - Focal Point, Contrast and Readability
- Avoid: a wide establishing shot of the map.
- Avoid: five characters in a line. Symptom: no face is big enough to read an emotion.
- Avoid: saturated everything. Symptom: subject and background have the same intensity; nothing pops.
- One focal subject at roughly 30 to 45 % of the frame, on a thirds point.
- Readable face with an emotion that matches the promise.
- Greyscale test passes; subject separated by value, then colour, then rim light.

## Thumbnail Genre Patterns - What Top Games Show
- Avoid: copying the genre leader's tile closely.
- Avoid: ignoring the dialect entirely. Symptom: a beautiful tile that players cannot place in a genre, so they skip it.
- Avoid: a horror palette on a cheerful game (or the reverse).
- 20 genre tiles studied at phone size; dialect written down.
- Two or three recognition cues kept; one difference cue chosen.
- The twist or unique object is visible at hero size.

## Thumbnail Review Checklist and Scoring Rubric
- Avoid: reviewing only the full-size image.
- Avoid: skipping the gates because the score is high.
- Avoid: letting the AI reviewer judge truthfulness without in-game screenshots.
- Full, small, greyscale versions, icon and in-game screenshots provided.
- G1 and G2 checked first; any fail blocks upload.
- Ten criteria scored 0, 0.5 or 1 with the definitions above.

## Thumbnail Specs, Rules and Upload - Sizes, Count and Policy
- Avoid: uploading 4:3 or square art as a thumbnail.
- Avoid: leaving the auto-generated thumbnail.
- Avoid: text along the bottom edge. Symptom: the player count covers your hook.
- All thumbnails 16:9, 1920 x 1080, under 3 MB.
- 2 to 5 active on the Home Page tab; details page ordered and alt-texted separately.
- Icon square, at least 512 x 512, previewed at 150 x 150.

## Thumbnail and Icon A-B Testing - Method, Sample Size and Reading Results
- Avoid: five near-identical variants. Symptom: no detectable difference, nothing learned.
- Avoid: picking a winner after two days. Symptom: the novelty lead disappears in week two.
- Avoid: deleting all "losers". Symptom: overall qPTR drops because segments lost their best match.
- Hypothesis, variable, metric, guardrail and stop rule written before upload.
- Control kept active; challengers differ in one variable or one idea.
- Run at least 7 days, ideally 10 to 14, outside update days.

## Thumbnails Icons and Store Page
- Avoid: Shipping with the auto-generated thumbnail (not eligible for Home recommendations).
- Avoid: Collage thumbnails with ten features at tile size.
- Avoid: Renders that look better than the game (moderation risk, bounce risk).
- Icon 512x512, tested at 150x150, localised for main locales
- 2 to 5 custom 16:9 thumbnails at 1920x1080, under 3 MB
- Nothing critical in the bottom area

## Update Cadence and Hype Cycles
- Avoid: Publishing the update and opening it to players at the same moment, with no time to catch release bugs.
- Avoid: Countdowns that restart, or "last chance" claims that are not true.
- Avoid: Teasing a feature that is not built.
- A written cadence: weekly rotation, weekend events, content every 2 to 4 weeks
- Feature freeze at T-10; event public at T-7; featuring submitted if eligible
- Publish before go-live; content gated by server time

## Thumbnails and CTR overview

### 1. What each storefront piece does
| Piece | Where players see it | Job | Note |
|---|---|---|---|
| **16:9 thumbnail** | Home "Recommended for You" tiles, top of the game details page, Sponsored ad tiles | Sell the moment: what you do and why it is exciting | Thumbnail Composition for High CTR - Focal Point, Contrast and Readability |
| **Square icon** | Continue, Favorites and Sponsored rows on Home, Search, Discover charts | Be recognised: one face or symbol that means "this game" | Game Icon Design - Readable at Small Sizes |
| **Title** | Under every tile | Name the verb and the noun ("Steal An Egg") | Experience Description and Search Keywords |
| **Description, video, extra images** | Details page | Confirm the promise for the player who is curious but not sure | Thumbnails Icons and Store Page |

- Since the 2024 Home change, Recommendations show the **first active 16:9 thumbnail** as a large tile, while the **1:1 icon** stays in Continue, Sponsored and Favorites rows and in Search and Discover (**Roblox docs**, staff announcement, March 2024, rollout to new mobile and tablet users updated February 2025: https://devforum.roblox.com/t/169-experience-thumbnails-are-coming-to-home-in-april-%E2%80%93-update-yours-now/2875237). In testing, the larger tiles gave **+7.2 %** unique plays from recommendations on web and desktop (**Measured**, same post).
- A **custom thumbnail is required** to receive impressions from Home recommendations; default thumbnails are ineligible (**Roblox docs**, https://create.roblox.com/docs/production/promotion/discovery).

So for a new game, the thumbnail does most of the work of being discovered; the icon does most of the work of being found again.

---

### 2. Three rates people confuse
| Term | Definition | Who reports it |
|---|---|---|
| **CTR (click-through rate)** | Clicks on a tile divided by impressions of that tile. The generic web-marketing term; see Click-Through Rate. | Sponsored ads report impressions and clicks (**Roblox docs**, https://create.roblox.com/docs/production/promotion/ads-manager) |
| **Play-through rate (PTR)** | The rate at which users play your game after seeing it in Recommended for You. Listed first among the "most important" ranking signals. | Acquisition dashboard, "Play through rate" chart (**Roblox docs**, discovery and https://create.roblox.com/docs/production/analytics/acquisition) |
| **Qualified play-through rate (qPTR)** | Qualified plays divided by Home recommendation impressions. A qualified play filters out accidental clicks and quick bounces. | Thumbnail personalisation's Thumbnail Performance table (**Roblox docs**, https://create.roblox.com/docs/production/promotion/thumbnails) |

Why the difference matters:
- A click is not a play. Players can tap a tile, read the details page and leave.
- A play is not a qualified play. A player who joins and leaves inside a few seconds counts as a play but not a qualified one.
- **qPTR is the number to optimise.** It rewards thumbnails that attract the players who then stay, which is exactly what the ranking also rewards. In this section "CTR" means "the share of people who saw the tile and went on to play properly" unless a table says otherwise.

---

### 3. The metric chain from tile to CCU
```
Impressions (Home, Search, Sponsored, ...)
  x qPTR                      <- thumbnail, icon, title
  = qualified plays
  x session length            <- first 3 minutes, core loop
  + returning sessions        <- D1, D7, D28 retention
  = total playtime per day
  / 1,440 minutes per day
  = average CCU
```

And the loop that makes it grow: Recommended for You ranks you on **per-user averages** of play-through rate, first-play bounce rate (under 60 s and 61 to 180 s), play days per user and playtime per user (capped at 60 minutes per user per game per day), measured only on users who joined **organically** from Recommended for You (**Roblox docs**, discovery page). Better numbers on those players earn more impressions, which feed the top of the chain again. The full arithmetic, with worked examples, is in From CTR to CCU - Impressions, Play-Through and the Discovery Loop.

Two consequences:
1. **A thumbnail alone cannot carry a game.** Doubling qPTR doubles plays at the same impressions, but if those players bounce, the bounce signal pulls impressions back down.
2. **A thumbnail can sink a good game.** With a weak tile, good per-user numbers never get enough organic players to prove themselves.

---

### 4. Where to start, by situation
| Situation | Read first | Then |
|---|---|---|
| Not launched yet | Thumbnail Specs, Rules and Upload - Sizes, Count and Policy | Composition, then production |
| Launched, few impressions | From CTR to CCU - Impressions, Play-Through and the Discovery Loop | Rescuing a Weak Launch - Empty Servers, Low CCU and Relaunch Tactics |
| Impressions fine, low qPTR | Thumbnail Composition for High CTR - Focal Point, Contrast and Readability | Thumbnail Genre Patterns - What Top Games Show |
| Have variants, unsure which wins | Thumbnail and Icon A-B Testing - Method, Sample Size and Reading Results | A-B Testing and Experiments on Roblox |
| Need to make the images | Making Thumbnails in Studio and Blender - Capture, Lighting and Posing | Icon and Thumbnail Rendering Pipeline |
| Want a second opinion or an AI review | Thumbnail Review Checklist and Scoring Rubric | Thumbnail Contrast |
| Planning launch timing | Launch Strategy - The First Two Weeks | Update Cadence and Hype Cycles |

---

### 5. The five ideas that matter most (Rule of thumb)
1. **One promise per thumbnail.** Each image sells one thing: a rare drop, a giant monster, a friend group, a huge number. Different thumbnails sell different promises, so personalisation can match each to a different audience.
2. **Readable at phone size.** If the promise does not read at about 320 x 180 px, it does not exist for most of your players.
3. **True to the game.** Roblox's docs ask for imagery that shows what players will find; misleading metadata is against the Community Standards and gets less exposure. Truthful art also protects your bounce rate.
4. **Measure qPTR and playtime together.** A thumbnail that raises qPTR while average playtime per qualified play falls is over-promising.
5. **Refresh with real updates.** Roblox's own advice is to test new thumbnails with major updates and then leave them until the next one (**Roblox docs**, thumbnails page).

---

### Common mistakes
- Avoid: optimising raw clicks. Symptom: impressions rise for a week, then fall as bounce rate climbs.
- Avoid: treating the icon and the thumbnail as the same image. Symptom: a cropped 16:9 scene as the icon, unreadable in the Continue row.
- Avoid: one thumbnail only. Symptom: personalisation never starts; every user sees the same image.
- Avoid: judging art on a desktop monitor. Symptom: details and text that vanish on a phone.
- Avoid: blaming the thumbnail for everything. Symptom: repeated art changes while D1 retention stays flat.

### Checklist
- [ ] Custom 16:9 thumbnails uploaded; 2 to 5 active on the Home Page tab.
- [ ] Icon readable at 150 px and consistent with the thumbnails.
- [ ] Each thumbnail sells one distinct, true promise.
- [ ] qPTR, average playtime and first-play bounce read together, weekly.
- [ ] Thumbnail changes dated in a change log next to releases.
- [ ] Next step chosen from the table in section 4.
