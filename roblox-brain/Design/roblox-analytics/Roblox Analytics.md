---
name: roblox-analytics
last_reviewed: 2026-10-14
---

# Roblox Analytics

> Reference: [[roblox-brain/Design/roblox-analytics/Roblox Analytics Reference|Full reference]]
## Quick Reference

Key rules:
- Built-in `AnalyticsService`; no third-party SDK.
- Event types: Custom (counters/values), Economy (currency flow), Funnel (step progression)
- Rate limit: 120 + (20 × CCU) calls/minute. Batch where possible.
- Economy events report committed changes; diagnostic events can record failed attempts.
- Report the balance the committed mutation RETURNED; never recompute it from the `leaderstats` replica — re-adding double-counts.
- Economy events track sources (earned) and sinks (spent) separately.
- Funnel steps need not fire in order; skipped steps back-fill when a later step logs.
- Dashboard ~24-hour delay; "View Events" validates in real time.
- Server-side logging preferred; client-side only for UI interaction tracking.
- Creator Rewards: no AnalyticsService grant event. Track leading indicators (session duration, onboarding, referrals); Creator Dashboard owns payouts.
- First-session traces: bounded buffer, shared save owner, RTBF + retention. Eligibility from player history, not missing traces; attempts matter. [[Roblox Analytics Reference]] §8.

**Economy health (decision layer):**
- Instrument from day one; you cannot backfill history.
- Log source AND sink per currency with SKUs + the mutation's returned balance.
- Health signals: sink/source ratio, inflation, whale concentration, elasticity, sink sufficiency, D1/D7 cohorts. Thresholds are heuristics.
- Economy breaks: verify events, read narrowest broken signal, change ONE lever, re-check.

**Cross-refs:** [[roblox-brain/Design/roblox-growth-design/Roblox Growth Design|roblox-growth-design]] (audit workflow); [[roblox-brain/Design/roblox-monetization/Roblox Monetization|roblox-monetization]] (purchase funnel).

**Need more detail?** [[Roblox Analytics Reference]]: code examples, API tables, edge cases.
