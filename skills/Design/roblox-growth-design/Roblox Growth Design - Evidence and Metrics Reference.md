# Roblox Growth Design - Evidence and Metrics Reference

> Navigation: [[skills/Design/Design Skills|Design Skills]] | [[skills/Design/roblox-growth-design/Roblox Growth Design|Quick note]] | [[skills/Design/roblox-growth-design/Roblox Growth Design Reference|Reference index]]

## Reference sections

- [[skills/Design/roblox-growth-design/Roblox Growth Design - Evidence and Metrics Reference|Evidence and Metrics]]
- [[skills/Design/roblox-growth-design/Roblox Growth Design - Positioning and Packaging Reference|Positioning and Packaging]]
- [[skills/Design/roblox-growth-design/Roblox Growth Design - Monetization and LiveOps Reference|Monetization and LiveOps]]
- [[skills/Design/roblox-growth-design/Roblox Growth Design - Benchmarks and Sources Reference|Benchmarks and Sources]]

## 1. Operating Model

A game-design diagnosis should connect four layers:

1. **Promise:** what audience the title, icon, thumbnails, and premise attract.
2. **First session:** join reliability, comprehension, time-to-fun, and the first core-loop payoff.
3. **Long-term game:** progression, variety, social value, identity, mastery, and LiveOps.
4. **Business:** transparent products that add player value without damaging trust or the economy.

Do not jump from a weak metric to a feature prescription. A metric is an observation. Several causes can produce the same observation, and one change can move several metrics.

### Evidence hierarchy

Use the strongest available evidence:

1. Roblox Experiments with an adequate minimum detectable effect (MDE), full planned duration, confidence intervals, and stable variants.
2. Cohort or release comparisons with acquisition source, platform, locale, player age, and seasonality controlled where practical.
3. Funnels, session traces, errors, performance reports, economy sources/sinks, and behavioral telemetry.
4. Moderated playtests, player observation, support reports, surveys, and community feedback.
5. Competitor teardown and informed judgment.

The lower levels generate hypotheses. They do not prove causation.

### Launch-week fix sprint

The first days after release are when stats move most; release is not "done".

- Within the first days, watch 2 hours of stranger or friend playtests (silent, no coaching) and play the top 3 competitors for an hour. Log every hesitation, missed UI element, soft-lock feeling and quit point as one change each.
- Ship the whole batch at once, then read the funnel and early stats again before the next ad push. One solo case: a ~4 min session launch, a 40-change list from ~2 hours of feedback, 10K CCU five days later (single anecdote, not a benchmark).
- Ignore verdicts such as "this has potential" or "this will blow up", even from successful devs: a game praised by a hit-game creator still flopped at 4 min playtime. Record behaviour, and act on a criticism once it repeats across testers.
- Judge short sessions together with sessions per user per day: a 5 min session played 5 times a day is ~25 min of daily playtime.

Source: [[research/videos/solo-ai-dev-two-10k-ccu-lessons|solo-ai-dev-two-10k-ccu-lessons]].

### Experiment brief

Before changing the game, write:

- **Observation:** what moved, for which cohort and date range?
- **Hypothesis:** if we change Y because evidence Z, metric X should move.
- **Primary metric:** one measure tied to the hypothesis.
- **Guardrails:** metrics that must not regress, such as errors, D1, economy inflation, payer complaints, accessibility, or mobile frame rate.
- **Exposure:** eligible players, control, variant, rollout, and planned duration.
- **Decision rule:** what confidence and practical effect justify shipping?

Roblox Experiments run for 14–60 days. Do not use first-day results for decisions, stop because a favorable line appears, or claim a causal win without statistical significance. Stop or roll back for safety, severe regressions, broken instrumentation, or invalid exposure. Games below roughly 1,000 daily active users may struggle to detect useful effects; use the dashboard's MDE rather than inventing a universal traffic threshold.

**Experiments mechanics (official).** In-game experiments apply per-player config values; matchmaking experiments test matchmaking configs (only one matchmaking experiment at a time; recommend 100% rollout to avoid isolating players). Implementation:

- Use `ConfigService:GetConfigForPlayerAsync(player)` (not `GetConfigAsync`) to get a player-specific snapshot. `GetValue` on that snapshot enrolls the player; the first call is random, every later call returns the same variant for the experiment duration.
- Call `GetValue` as late as possible. Calling it early enrolls players who never reach the feature you are testing.
- Target enrollment with your own criteria: check the condition (e.g. new player), then enroll only those players (e.g. `racesCompleted == 0`). For cross-session persistence, store the assignment.
- Experiments track all metrics (D1, D7, playtime, ARPU, ARPPU, payer conversion, session time) regardless of the goal metric you pick. Use the Results tab after completion; a metric is significant when its confidence interval does not overlap 0%. Use "Make decision" to promote a variant to the default config.

**Experiments best practices (official):**
- Start with a written cause-and-effect hypothesis.
- Use the MDE to decide if the experiment is worth running; if the MDE is too high (e.g. >100%), statistical significance is unlikely.
- Let experiments run their full duration: the novelty effect can skew early results in and out of significance.
- Don't act without significance. If one metric is up and another down, decide whether the trade-off is worth it.
- Avoid unrelated changes during a running experiment; they can invalidate results. Only run simultaneous experiments if confident they won't interact.
- Use confidence intervals for deep dives; a too-wide interval means the metric may never reach significance.
- Balance experiment results against qualitative player feedback and the product vision. Experiments are probabilities, not certainties.
- Document findings and decisions as a body of knowledge.

### Acquire evidence before diagnosis

Ask for the evidence that actually exists: Creator Dashboard screenshots or exports, cohort windows, release dates, acquisition mix, session recordings, and player feedback. Use Studio or project telemetry for runtime facts when available. State what is missing and never fabricate a metric, cohort, or causal explanation.

### Static project structure: hypothesis only

A static `.rbxl` or `.rbxm` can reveal implementation structures, not player success, usability, retention, conversion, or fun. Use a short handoff:

1. **Observe:** name the structure and evidence boundary.
2. **Question:** translate it into a player-facing question.
3. **Instrument:** choose the smallest success and abandonment events that can answer it.
4. **Test:** use observation, logs, cohorts, or an experiment. Keep static evidence and measured outcomes separate.

## 2. Official Home Recommendations Model

<!-- temporal: 2026-07 -->

Roblox's **Recommended for You** system has two stages:

### Retrieval

The system selects a personalized subset of games using signals such as engagement, retention, and monetization. Sponsored ads, search, charts, friends, teleports, notifications, curation, and external sharing can bring initial players and help a game receive consideration for organic discovery.

### Ranking

The system ranks retrieved candidates for each user. How far organic Home distribution expands depends on users acquired through Recommended for You. Engagement, retention, and monetization from users first acquired through ads, search, friends, social media, or another source do not enter this ranking stage.

This distinction matters:

- external acquisition can create a useful seed cohort and revenue;
- external cohort behavior is still valuable product evidence;
- it does not directly repair weak organic Home-ranking signals.

### Current signal groups

Roblox says signal influence changes over time. Treat this as a dated map, not a permanent formula.

**Most important**

- **Play through rate:** users who play after a Recommended for You impression.
- **First-play bounce rate:** users leaving after a short first play, segmented at under 60 seconds and 61–180 seconds. This is negative.
- **Play days per user:** average unique play days across D1, D2–7, and D8–28 windows.
- **Playtime per user:** capped for this signal at 60 minutes per user, per game, per day.

**Important**

- intentional co-play days per user;
- qualified play sessions per user;
- spend days per user;
- Robux spent per user.

These are per-user averages. Smaller games are not automatically disadvantaged by lower total player counts.

### Explore, expand, and context

Roblox explores a game with cohorts and can expand distribution when those cohorts respond well. Impression changes are also affected by:

- game updates and gameplay changes;
- recommendation-system changes;
- weekly, school-year, summer, and holiday seasonality;
- competing games improving faster;
- audience expansion into less perfectly matched cohorts.

A temporary decline in play through rate can accompany an impression increase. Do not treat every movement as a penalty or secretly changed feature weight.

### Dashboard workflow

In Creator Hub, use **Analytics > Acquisition > Home Recommendations** (also surfaced in the Creator Analytics Overview page):

1. Inspect Home recommendation impressions and plays.
2. Check the most important signals first.
3. If those are stable, inspect co-play, qualified sessions, spend days, and Robux spend.
4. Compare against similar-game benchmarks as rough context only. Benchmark games do not affect ranking.
5. Segment other acquisition sources separately.

<!-- temporal: 2026-08 -->

### 2026-08 RFY direction (Roblox CGO announcement)

Roblox's Chief Growth Officer stated the next Recommended-for-You update (targeted late August / early September 2026) will better recognize long-term player value: games players return to over time, and where players find value in purchases. Source: DevForum announcement, 2026-08-06.

Working guidance from the same post:

- If retention is low, fix core gameplay first: first session clarity, a satisfying core loop, reasons to return, and iteration from feedback and analytics. Monetization alone cannot carry a game players do not keep playing.
- If retention is strong, build sustainable monetization: value players can feel, offers integrated into progression rather than interrupting play, fair and transparent pricing, and continued content investment.
- Both retention and monetization drive Home impressions; games strong in only one still receive recommendations, but games strong in both may get broader distribution.
- Four factors move Home impressions: your own gameplay/updates, platform algorithm changes (announced transparently), seasonality (weekly peaks on Saturdays, summer/holiday/school cycles), and competing games improving faster. A drop while your signals are steady can be competitive, not punitive.

Treat the timing as temporal; re-check the announcement thread for launch status before citing the update as live.

### A working model of the algorithm

This model of Home recommendations is based on experience, not Roblox's published ranking rules.

**Traffic is learned from, but ads are cold traffic.** A new game needs initial traffic before it can be ranked; ads or short-form content (TikTok/YouTube clips) provide it. Ad traffic is the cheapest, least-qualified audience ("cold"): low engagement, low spend, low D1. Roblox uses ad traffic mainly for initial data to gauge the game and its audience. Home-algo traffic is the qualified audience: higher D1, D7, playtime, and spend. Do not panic if launch stats look bad on ad-sourced players.

**Ranking is progressive (unverified hypothesis).** Roblox docs state benchmark games do not affect ranking (see §2 Dashboard workflow). Separately, an operator model hypothesizes progressive staging: first against the broad genre (all games with similar loops/mechanics, including adjacent genres), then against "experiences with similar players": games your players also play (Analytics > Acquisition > Home Recommendations > benchmark). Practically, treat that benchmark as the competition that matters: this is where stats usually take a hit relative to the cohort, and where games with better stats steal your players (winner-takes-most). The staging mechanism itself is unconfirmed; do not cite it as a ranking rule.

**Ads money does not buy Home placement.** After initial data collection, ad players' statistics do not feed Home ranking (except some caveats). Running more ads without improving stats does not get you into the Home market; it only buys sponsored placement. The lever is meaningful stat-improving updates: run ads → collect data → find worst stat (D1, D7, playtime) → ship an update that improves it → rerun ads to re-feed data on the improved game. Updates move you up the ranking, not ad spend.

**The 28-day signals window (June 2026).** Roblox's RFY algorithm directly measures longer-term retention across Day 1, Day 2–7, and Day 8–28. The pre-June rolling "7-day window" guidance is stale. Optimize onboarding for D1, early loops for D2–7, and content cadence for D8–28; the skill's official §2 retention windows above match this.

**Beta mode (official feature).** While in Beta mode, your experience is not shown in Home recommendations. Use it to tune metrics with cheap ad traffic before opening to the algorithm, so the first Home exposure has already-optimized stats.

**June 2026 metric change (reading of official docs).** QPTR was split into **Play-Through Rate** (PTR: % of Home impressions converting to play sessions) and **First-Play Bounce Rate** (negative stat: % of players leaving within 60s; also a 61–180s bucket). D28 is now tracked. Bounce rate is a negative signal, so keep it low; clickbait/mystery-game packages that exploited QPTR are "cooked" because bounce rate now exposes them, and template clones and misleading titles suffer. **Experience detail page CTR** (users who played from detail page / users who viewed it) matters for overall PTR: put your best thumbnails and gameplay description there, not just on the Home tile.

**Game-as-funnel framing.** Think of the game as a funnel: Home impression → detail page view → play session → engagement → retention. Optimize the whole funnel, not just the thumbnail. Find and fix the single biggest bottleneck first (impression, detail page, bounce, D1, D7, D28), not everything at once.

**Diagnose with "rows" not totals.** In the Creator dashboard, slice engagement and funnels by device, platform, locale, and source. A game with good overall tutorial metrics can be terrible on console or mobile, and that friction caps growth. Console players play long and often; don't skip console.

**The 250 highly-engaged-player requirement (2026 platform change).** Games published for all-ages audiences are first available only to age-checked 16+ users until they complete Roblox's Kids/Select evaluation. Confirmation comes from Roblox's real-time multimodal moderation of player engagement (account age, play history, platform spend) verifying that players are genuine, not bots. Roblox's own definition of a highly engaged player: meets requirements on account tenure, playtime in your game, and platform spend, where platform spend means a minimum purchase **anywhere on Roblox in the last 60 days** (they do not need to spend in your game) **and** time spent in your game within that same window. The exact criteria "will evolve"; re-check the kids-and-select doc. Operator-reported dynamics (not official docs):

- Ads are served 16+ automatically with Roblox-recommended targeting; you do not need to target 16+ players yourself.
- You can hit Home algorithm placement before clearing the 250 threshold.
- The fastest path is ads for initial traffic, then Home impressions accelerate the count (engaged players come from Home faster than from ads).
- Anecdotal spend: roughly $16/day for ~2 weeks (~$180) hit the threshold from ads alone; one dev saw 190 in 2 weeks from 210K ad visits, then 350 more from 90K Home visits in 5 days.
- Not a huge new cost: similar to what launch ads already cost; commissions are an option if you cannot fund ads.
- **25 vs 250 thresholds (official).** The 250 unique plays by highly engaged players within 60 days is the Kids/Select **evaluation** requirement and applies to games published to all ages. Separately, the refundable **publishing fee** (1,000 R$) is refunded when your game maintains **25** highly engaged players for 60 days; the **expedited review fee** (100,000 R$) is refundable after 90 days if you maintain **25** highly engaged players. Different thresholds, different purposes. Do not conflate them.
- Fast track (official, shipped): the **expedited review fee** (100,000 R$/game, 48-hour review) lets timed launches reach kids/Select before the 250 bar; refundable after 90 days with 25 highly engaged players. See publish-games-and-places doc.

Source: official Roblox docs (kids-and-select, publish-games-and-places) plus operator reporting, June 2026; the operator dynamics above are experience-based. Re-check the docs for rollout status before citing as live.

## 3. Diagnose Metrics Without Single-Cause Thinking

### Low play through rate or thumbnail QPTR

Likely hypotheses:

- icon or thumbnail is unreadable at actual mobile size;
- the image does not communicate genre, action, fantasy, or tone;
- packaging attracts an audience the game cannot satisfy;
- the premise is too familiar without a clear distinction;
- a recent impression expansion reached a broader cohort.

Evidence to collect:

- Home Recommendation play through rate;
- thumbnail personalization QPTR by thumbnail and winning segment;
- qualified plays and average playtime per active thumbnail;
- mobile and desktop previews;
- mismatch between packaging promise and observed first session.

Do not use generic clickbait. A higher click rate paired with worse bounce or retention is not a win.

### High first-play bounce or weak early session survival

Investigate in this order:

1. join failures, crashes, errors, device memory, frame rate, and long loading;
2. metadata-to-game promise mismatch;
3. unclear controls or goal;
4. mandatory menus, dialogue, character creation, or tutorial before meaningful action;
5. first payoff arriving too late;
6. dead or confusing social spaces;
7. platform-specific input or UI failure.

Instrument milestones such as join complete, player gains control, first meaningful action, first reward, core loop complete, and session exit. Track negative outcomes too, such as a failed fight or blocked purchase prompt.

### Low D1 retention

Roblox points to three broad areas: core loop, first-time user experience, and performance.

Useful hypotheses:

- the core loop is understandable but not enjoyable;
- players enjoy one cycle but see no reason to return;
- onboarding teaches mechanics without communicating purpose;
- progression is invisible or the first goal feels arbitrary;
- starter resources do not let players sample the fun;
- mobile, localization, accessibility, or reliability failures affect a segment.

A brief tutorial or contextual tooltips can help. "No tutorial" is not a rule. Teach only the essentials, get to meaningful play quickly, deliver a joyful first payoff, and preview future progress.

- Instrument Funnels on every tutorial step to find the exact drop-off step, then fix that step specifically rather than redesigning the whole flow.
- "Show, don't tell" is a strong default for younger audiences: let players learn by doing (plant a seed and watch it grow) rather than reading a text block. Some control schemes still require text; keep it brief and contextual.
- Give a concrete reason to return tomorrow: a crop that finishes growing, a daily reward that escalates, a friend's base to visit.

### Retention changes without a release

<!-- temporal: 2026-10 -->

**Field observation:** D1 can rise as concurrent players increase and then fall after the peak with no game change. That points at social network effects: a busier game can offer more friends, opponents, and social reasons to return. This is a possible mechanism, not proof that scale alone raises retention or a documented ranking rule.

Before crediting an update or declaring a regression, compare mature acquisition cohorts, device/locale mix, seasonality, friend co-play, server occupancy, and matchmaking wait times. A change from paid to Home traffic can alter aggregate D1 without improving any cohort. If social density looks relevant, test better grouping or a solo fallback; do not buy more traffic merely to inflate CCU. See §2 for documented Home signals.

### Low D7 or D30 retention

Do not reduce this to adding daily rewards. Investigate:

- short-, medium-, and long-term goals;
- progression speed and difficulty;
- content variety and mastery depth;
- collections, identity, customization, or status;
- healthy co-play, parties, guilds, competition, and cooperation;
- endgame and recurring reasons to return;
- LiveOps cadence and whether updates deepen the core loop;
- economy inflation or old content becoming obsolete.

D7 often exposes progression weakness. D30 often exposes endgame, content cadence, social value, or exhaustion. The boundary is not absolute.

- A week of distinct content or goals gives D7 something to chase: a new zone, a rank, a collectible set, a limited-time event.
- Social-flex features (rare cosmetics, leaderboard placement, "admin abuse"-style novelty items players show off) give returning players something to signal status with.
- Live events on a regular cadence give lapsed players a reason to re-open the game.

### Low average session time

Check whether players reach the fun, then whether the loop sustains interest:

- time to first meaningful choice;
- action density versus waiting and travel;
- reward feedback and goal clarity;
- loop variety and escalating challenge;
- social interaction where it genuinely fits;
- performance degradation in longer sessions;
- natural stopping points and return hooks.

Give every core-loop action immediate feedback. A rock hit plays a sound and adds slight camera shake; a coin collected pops and increments a visible counter. SFX + VFX on small actions makes the loop feel alive. Test whether feedback density actually moves your playtime before assuming it will.

Longer is not always better. Respect natural sessions; do not trap players with friction or punish leaving.

### Low payer conversion

Investigate product value and purchase friction:

- can players find and understand the shop?
- is the product useful, expressive, durable, or fun?
- does the product fit the player's current progression?
- are there transparent options at several price points?
- does onboarding show value before asking for payment?
- does the funnel fail before or after a Roblox purchase prompt?

A lower-cost first-purchase offer is one hypothesis, not a default. Measure downstream retention, refund/support sentiment, and economy impact.

- A very cheap starter pack (under 50 Robux) removes the "first purchase" barrier; the goal is converting a non-payer into a payer, not maximizing that transaction.
- Cheap repeatable consumable developer products (e.g., 19 Robux to double offline earnings on login) build a purchasing habit without requiring a large commitment.

**Official item taxonomy.** Purchasable items are durable (unlimited uses, e.g. skins) or consumable (limited uses, e.g. boosts), and each is enhancement (improves capability: speed, protection, tools, event access) or expression (personalizes: skins, emotes, pets). Know what is being sold, where, and how, and make the purpose of each item legible to the player: a purchasable item should have visible value (Roblox's example: a flashlight in *Doors* that players immediately understand aids exploration). Describe items accurately and truthfully.

**Official shop design.** The shop is the experience's economy information hub, not just a market. Make it:
- **Integrated**: consistent icon/UI, quick in and out without disrupting play;
- **Contextual**: players need surrounding context to judge an item's value; explain items in relation to gameplay and each other (a "Revives" explanation teaches that reviving is core, limited functionality);
- **Inviting**: a destination to linger and browse; rotating or new stock gives players a reason to revisit.

Season passes are a documented delivery vehicle for cadence content (official creator-docs page: season-pass-design), though in practice few Roblox games run a classic paid-track pass. A good season pass: follows shop best practices, offers **free and premium tiers** (free keeps non-payers earning; premium is a superset rewarding payers), has **attractive rewards** previewed and tied to the core loop, a **manageable timeframe** (reward spacing relative to average session time; short and long missions; clearly communicated XP levels), and clear remaining-time communication.

### Low ARPPU or ARPDAU

Low ARPPU can mean the catalog lacks depth for engaged payers, but it can also reflect audience, regional pricing, product mix, or a healthy low-pressure economy. Consider durable and consumable options, seasonal products, and meaningful catalog variety.

Always inspect ARPDAU and payer concentration. High ARPPU with low ARPDAU can mean revenue depends on a narrow subset. Do not design around "whales" or use coercive scarcity, deceptive odds, pay-to-escape friction, or manipulative loss aversion.

Tiered pricing ("small / medium / large fries") gives engaged payers somewhere to go: a basic pack, a pro pack, and an expensive overpowered pack. The expensive tier exists for players who want to spend; the cheap tiers keep the majority comfortable. Test whether your audience actually has a high-end segment before building for one.

### Declining impressions

Do not assume a shadow penalty. Check:

- Home signal changes by their documented priority;
- recent updates and regression dates;
- acquisition-source mix;
- seasonality;
- broader-cohort exploration;
- competing games and changing audience preferences;
- a Creator Dashboard reduced-exposure banner.
