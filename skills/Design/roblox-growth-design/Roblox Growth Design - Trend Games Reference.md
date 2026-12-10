---
title: Roblox Growth Design - Trend Games Reference
source: fwjelaa vault 0.1.0 plugin, skills/the trend-game procedure/references/trend-games-research.md by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); research dated 2026-10; condensed
---

# Roblox Growth Design - Trend Games Reference

Viral "trend" games (Grow a Garden, Steal a Brainrot, Escape Tsunami, Steal An Egg) and the 2026 platform rules they run under. Labels: [Docs] Roblox documentation, [Rep] reported by press or trackers, [Der] derived. Roblox publishes no per-game revenue or "good retention" cutoffs: show the maths and label estimates.

## Key facts
- The skeleton repeats; winning does not. Hits were built by tiny teams in days, then scaled by operators with weekly updates (Grow a Garden: ~100k CCU in ~2 weeks, ~1M in ~a month). [Rep]
- Decay is brutal: peaks fall 90%+ (Steal a Brainrot ~25M CCU peak, later ~99% down; Escape Tsunami 5M to ~164k). Players are loyal to the genre loop, not the game. [Rep]
- Clones: hundreds per trend. A fast-follow makes sense only in the first ~2-6 weeks; followers that are not #1-#2 peak one to two orders of magnitude lower; in some subgenres the top two hold >80% of revenue. [Rep/Der]
- Copying is deprioritised and litigated: Roblox demotes place files and metadata that closely resemble existing games [Docs]; Steal a Brainrot's owners sued imitators over UI layout, art and aesthetic [Rep]. Mechanics are generally not protected; UI and art are the risk. Meme characters carry licensing risk.
- AI is mainstream (44% of top creators used Assistant or MCP in 2026) so the bar moved up: default AI output (grey baseplate, corner text UI, unstyled buttons) is spotted in seconds. [Docs/Rep]
- Macro tailwind faded: DAU 151.5M (Q3 2025) to 123M (Q2 2026); Roblox cited engagement moving from 2025 viral games to newer and evergreen ones. [Docs]

## Platform rules (2025-2026)
- **RFY (Home) signals** [Docs]: most important are play-through rate, first-play bounce (<60 s and 61-180 s), play days and playtime per user (capped at 60 min/user/game/day) over D1, D2-7, D8-28. Important: intentional co-play days (invites, joins, private/reserved servers), qualified sessions, spend days, Robux spent. Only organic RFY joiners count; signals are per-user averages; known bot engagement is excluded.
- From 2026-08-20 Home rewards games strong in both retention and monetisation. >90% of traffic starts on Home; signals update in ~24 h; traffic peaks Saturdays. No custom thumbnail = ineligible. Giveaway/Robux-led titles and misleading thumbnails are deprioritised.
- **Under-16 gate** (global since June 2026) [Docs]: new games reach only age-checked 16+ users until evaluated. Needs owner age check and verification, 2-Step Verification, maturity questionnaire, and a refundable 1,000 Robux fee (refunded after 90 days) or 2 months of Plus/Premium. Threshold: 250 unique plays by "highly engaged" age-checked users within 60 days. Expedited review: refundable 50,000 Robux. Plan launch around a 16+ trial and finish verification before launch day.
- **Paid random items** (since 2026-05-26) [Docs]: eggs, crates, spins, luck boosts, pity and bundles with randomness show numerical odds summing to 100% before purchase; boosted odds update live; every outcome gives value; gate with `PolicyService` (`ArePaidRandomItemsRestricted`, `IsPaidItemTradingAllowed`), failing closed. Violations risk removal and suspension.
- Maturity & Compliance questionnaire is mandatory to be playable (since 2025-09-30). Chat is age-banded with facial age checks (Jan 2026), which weakens in-server word of mouth.
- Creator Rewards [Docs]: 5 Robux per qualifying Active Spender per day (10+ min, your game among their first three that day); 35% of the first $100 spend of new or reactivated users you bring via share link (game needs 100+ DAU for 60 days).

## The common skeleton
| Layer | Pattern |
|---|---|
| Core verb | One verb a 7-year-old gets in <10 s: grow, steal, dig, fish, hatch |
| Economy | Owned units earn soft currency per second; buy better units |
| Rarity | 6-9 tiers plus multiplicative mutations (Gold, Diamond, Rainbow) |
| Luck | Server or event luck raises rare odds; paid boosts |
| Scarcity clock | Shop restock timer (~5 min), limited units, weekly exclusives |
| Base/plot | Personal visible plot on a shared server; slots grow with rebirth |
| Social pressure | Others see, steal, gift or trade your stuff; base lock creates defence tension |
| Prestige | Rebirth for multiplier, slots, unlocks |
| Return hooks | Offline earnings, timed restocks, daily rewards |
| Events | Weekly update + "admin abuse", weather, crossovers |

Sessions are short (15-16 min for trend hits vs 25-31 for longer-lived sims) and RFY credits only 60 min/day, so design for several short daily returns. [Rep/Docs]

## MVP for launch
1. One core verb with juice (sound, particle, number pop, camera nudge on every action).
2. Passive-income units + plot with visible slots and per-second earnings.
3. Rarity ladder + 1-3 mutation multipliers, all from one config module.
4. Shop with visible restock countdown and weighted stock table.
5. A social mechanic on the shared server (steal with lock, gift or trade), server-authoritative, PolicyService-gated if paid items trade.
6. Rebirth. 7. Session-locked saving. 8. Onboarding under 60 s (first purchase within ~30 s).
9. 2-4 passes, 3-6 products, a paid-luck item with odds UI. 10. Daily return hooks.
11. Mobile-first UI (~80% of DAU on mobile). 12. Anti-exploit basics (server currency, rate limits, server-checked steal distance and timing).
13. Original title and art, custom thumbnail, 3-5 thumbnails for personalisation, 512x512 icon readable at ~150 px. 14. Compliance (questionnaire, odds, under-16 readiness).
Later: trading UI polish, more leaderboards, quests, codes, season pass, cross-server events.

Template once, reskin per trend: data layer, economy config, weighted roll + live odds from the same table, synchronised restock scheduler, plot/slots/income, steal state machine, rebirth, monetisation, UI kit, event framework, analytics. The theme (characters, map, VFX, audio, names, thumbnails) is the twist and must be original. Never ship Toolbox "kits" unaudited.

## Spotting and judging a trend
- Signals: hourly CCU surges on trackers (rblxdb, RoMonitor, Rolimon's, RoWatcher), weekend visit spikes, big YouTubers/TikTokers covering it, meme velocity (Google Trends, TikTok sounds), your own Similar Experiences list in Creator Analytics.
- Longevity predictor: ~90%+ approval with 25-30 min sessions beats spike size.
- "Is it dead?": original's 30-day peak below ~10% of all-time, each new entrant peaks lower, meme declared over, twist-less clones stuck under a few thousand CCU. The genre loop often survives as a stable genre (Steal -> Steal An Egg a year later). [Der]

## Benchmarks (sanity ranges, mostly unverified)
- D1/D7/D30 simulator average ~25-32% / 11-14% / ~6%; top 10% D1 ~45%, D7 ~23%. Generic: D1 20/30/40% = good/great/excellent. If D1 < ~20% or bounce dominates, fix onboarding before content.
- Conversion 1-3% typical, top ~8%; platform ARPDAU $0.05-0.15; geography swings ARPDAU ~20x (US-heavy vs SEA/LatAm). CCU is not revenue.
- Developer nets ~$0.21-0.27 per real dollar spent. DevEx $0.0038/Robux ($0.005396 for 18+ spend in qualifying "novel" R15 games). 1,000 Robux = $9.99 web, 800 = $9.99 mobile.
- Tracker revenue model: engaged sessions = 2% of visits x 150 Robux x 70% x $0.0038 (a model, not a measurement).
- Thumbnail personalisation: 2-5 active thumbnails, bandit-optimised per user group, +8.5% average lift; needs ~1,000 DAU to matter; no native icon testing (test icon art as a thumbnail). Specs: 16:9, 1920x1080, <3 MB; icon >= 512x512.
- Ads: average cost per play ~$0.007-0.011; most devs use ads to seed organic recommendation, not as constant spend. Ads cannot rescue poor D1.

## Monetisation that works with the 2026 algorithm
- Typical sellers: 2x money pass (119-299 R$), VIP (199-499), season pass (~749), admin pass (1,999-4,999, drew pay-to-win criticism), cosmetic crates (paid random: odds + policy), luck boosts (probability modifiers: disclose numerically, update live), restock skips, limited units.
- Fair, optional monetisation tied to progression. Spend days are their own signal, so cheap, frequent, clearly valued offers matter. No "nothing" outcomes. Avoid pay-to-steal-everything (approval drops cut longevity).

## Live ops
- Weekly updates, usually Saturday, with admin-abuse events (owner spawns weather, restocks, exclusives live). Countdown to the next event on icon, thumbnail and HUD; use Experience Events for Home.
- Run restocks and events from a deterministic schedule (`os.time()` / `workspace:GetServerTimeNow()`) so every server matches; MessagingService for live admin triggers.
- Expect 90%+ decline from a peak; aim for a stable floor with weekly bumps. Games that stop updating decline within weeks.

## What separates hits from clones
A twist on the verb, not a reskin; a first session that hooks within ~30 s; weekly operations; juice and readability (big numbers, rarity colours, mutation VFX); mobile frame rate on crowded servers; ~90% approval; community and creator relationships; trust (no dupes, fair trades, visible enforcement); original art, UI and characters.

Juice checklist: rarity-coloured number pops, UI open/close tweens 0.15-0.25 s, purchase burst, mutation shimmer, steal alarm, full-screen rebirth moment, restock bell + countdown, server-wide rare-drop announcement, mobile haptics.

## 7-day plan (solo + AI)
- Day 0: verification, 2SV, fee; template set up.
- Day 1: pick the trend, check its decay stage, define a twist explainable in one sentence and visible in the thumbnail; quick skeptic review.
- Day 2: core loop playable within 60 s of spawn. Day 3: social mechanic, rarity/mutations, rebirth; review economy numbers once.
- Day 4: theme, original art, juice, UI (where generic AI output is decided). Day 5: monetisation, compliance, live-ops framework.
- Day 6: mobile performance, QA, metadata, maturity questionnaire, security review. Day 7: launch (Saturday), small ads test, watch first-play bounce and D1.
- Week 2+: weekly updates and events; read analytics; kill or double down.
- A human stays in the loop for economy tuning, security, compliance and original characters. Never promise a hit.
