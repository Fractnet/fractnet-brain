---
title: Roblox Game Design - Concept Selection Reference
source: fwjelaa vault 0.1.0 plugin (commands/debate, agents/*, council-method, quality-score) by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); condensed and adapted
---

# Roblox Game Design - Concept Selection Reference

How to pick which game to build, get an unbiased second opinion, and hold generated work to a bar. Use for concept choice, ship-readiness, economy numbers or art direction. Not for routine coding.

## Concept debate (pick or kill a concept)

Run as separate agents so no seat sees another's answer. The decider forces a decision, not consensus.

1. **Candidates.** If none given, generate 5: theme, core verb, why it is unoccupied, the clip moment in one sentence, and the point: the goal a player can state after one minute ("why play this?"). A loop with no stated goal is killed here.
2. **Independent scoring** (parallel): market timing, revenue, retention, scope. Each scores 0-10 per candidate with a fact or calculation, names the strongest objection to the leader, and one thing that would change its score. Send back any seat that scores everything 7-8.
3. **Red team** attacks the top two only: most likely (not scariest) failure mode, its base rate, the game 30 days after failing. Verdict FATAL / SURVIVABLE WITH CHANGES / NO FATAL FLAW.
4. **Rebuttal**: market and scope seats either concede (lower score) or rebut with a checkable counter-fact. "Fair, but..." is neither.
5. **Verdict**: SHIP one defended concept or KILL the field. No merged compromise concepts. Conceded points stay conceded. Name the strongest argument against the verdict and why it was overridden. Prefer dated primary sources over reasoning.
   - Weights: retention 30%, market timing 25%, scope realism 25%, revenue ceiling 20% (a game that ships and retains beats a better spreadsheet).
6. Write `docs/VERDICT.md`: decision, weighted scores, core verb and loop, rarity tiers (6-8, odds sum to 1.0), the 12-second muted clip moment, strongest counter-argument and override, kill-switch metrics and dates, what the first commit does. Implement in a fresh context.

## Seat heuristics

**Market timing**
- Pull live chart data first (Roblox Charts/Discover, RoMonitor, Rolimon's, Rotrends); every number carries a date.
- Anything that peaked more than ~8 weeks ago is declining. A large genre is not an open genre.
- Moat rule: progression and collection games build sunk-progression moats; a head-on rival to an entrenched incumbent scores below 4. Scores above 7 only for themes with no incumbent above 5K CCU.
- Theme filter (all required): unoccupied, thumbnail-legible to a 10-year-old at a glance, visually escalating (rare tiers look absurdly better), IP-clean (no anime, licensed characters or recognisable memes). Failing IP scores 0.

**Retention** (RFY algorithm, from 2026-06-15: 28-day window, buckets D1, D2-7, D8-28; only organic RFY joiners count)
- Hook must land in the first 90 s; first-play bounce is a ranking input.
- Variation between sessions, not session length, brings players back: a monotonous loop (one solo dev's 15K CCU grass-cutting game) peaks and dies fast.
- Day 8-28 is where games die: demand a named return mechanism (rebirth ladder, index completion, limited-time rarity, daily luck reset).
- Co-play days are weighted: require at least one reason to play with others.
- Honest thumbnails: click-and-bounce is net negative.
- D1 benchmarks: 20% good, 30% strong, 40%+ top tier.
- Rarity curve: something visibly rare within the first 2-3 minutes, then a widening curve so week three still has an unreached tier.

**Revenue**
- Model median first, then P90, then outlier; lead with the median. State conversion and ARPPU for every figure.
- DevEx $0.0038 per earned Robux; cashout minimum 30,000 earned Robux (~$114), once per month. Roblox keeps ~30% of in-game spend before DevEx. Rough benchmark: well-monetised games earn ~3-8 Robux per visit.
- State the visits or CCU needed to clear the cashout floor; say plainly when a concept never will.
- Prefer deterministic paid goods (luck multiplier pass, auto-roll pass, luck potions, storage, cosmetics) with the random roll itself free. Paid random items need odds summing to 100% shown before purchase and a PolicyService gate.

**Scope** (solo, AI-assisted; assume every plan is 40% more work)
- A concept that needs weekly content to survive its first six weeks scores below 5. Reward a finite front-loaded index (~120-200 entries, 15-30 h) plus an infinite rebirth tail.
- Hidden time sinks: rare-pull VFX polish (it is also the marketing asset), inventory serialisation and dupe prevention, an index UI that scales to hundreds of entries, session-locked data.
- Asset math: more than ~30 custom models fails on scope; recolours, scale and particle-tint variants multiply a small base set.
- Reusability: score up concepts where the next attempt means editing config, not rewriting services.

**Red team attack lines**: moat, timing (cresting trend?), cold start (where do the first 500 retained players come from, specifically?), treadmill (week four, index complete), differentiation (remove the theme: is it any different?), legal (IP, gambling-adjacent money, odds gaps are binary failures), platform risk (genres swept by moderation waves, such as the late-2026 ragdoll takedowns: keep a policy-safe variant), exploits (where does the first duper get in?). Base rate: most games never reach 30,000 earned Robux; most clones die under 1,000 visits.

## Council (unbiased second opinion)

One model alone anchors on its first idea, agrees with the user and grades its own work generously. Pick the smallest tier that fits and say which was used.

| Tier | When | Shape |
|---|---|---|
| Quick (default) | Comparing 2-3 options, reviewing one asset | Write your own answer privately; one Skeptic seat answers blind; side with evidence wins |
| Standard | Economy numbers, art direction, launch readiness, hard-to-undo architecture | 3 blind seats in parallel; anonymise as A/B/C; score against the rubric yourself |
| Full | Only when asked, or costly to reverse (live pricing, public release) | 5 seats + 2 anonymised reviewers + 1 chair |

- Frame first: restate the question neutrally (strip the preferred answer and loaded wording), fix a 3-5 point rubric before seeing answers, give every seat the same short evidence pack.
- Seats (pick to fit): Player Advocate (fun, clarity, a 12-year-old on a phone), Systems Engineer (correctness, security, performance, data), Art Director (readability, cohesion), Producer (scope, cost, cut list), Skeptic (assumes the obvious answer is wrong; always included).
- Escalate one tier only on a split or low-confidence result. Built work is judged from the real artifact (screenshots, scripts), never a description. Playtest data and Roblox docs override the council: seats share a model family.

## Quality bar for generated work

Loop: learn -> generate -> score -> fix the lowest criterion -> score ... -> log.
- Bar 8.5/10; below is a draft. Rubric per type (model, animation, UI, system, world, VFX): hard gates (any failure caps the score at 5.0) plus weighted criteria scored 0/1/2 against written anchors with evidence. `score = 10 x sum(w x pts/2) / sum(w)`.
- Before generating: read known defaults and past misses for that type and write a 3-6 line pre-flight plan of pitfalls to avoid.
- Judged criteria are scored by reviewers who did not make it; pass/fail uses the median of 3 blind reviewers (one reviewer's taste swings ~1 point).
- Fix the lowest-scoring, highest-weight criterion first, one targeted change per round, max 3 rounds; then stop and report the blocker.
- Log every result (type, first and final score, rounds, failed gates, fixes with score delta). Every ~10 entries of a type, distil: defaults common to passing results, criteria that fail first try in 30%+ of entries, fixes with a positive delta seen twice. Keep it short; delete contradicted lessons.
