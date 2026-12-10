---
title: Price optimization
tags: [research/source]
---
# Managed Pricing: price optimization tests
- Source: Roblox Creator Hub docs, https://create.roblox.com/docs/production/monetization/price-optimization
- Date: unconfirmed (living doc) · Type: Official docs · Studied: 2026-12-10
- TL;DR: Roblox auto-tests price points on passes and developer products and applies only revenue-positive changes, but needs ~60,000 transactions in 30 days. Rated 5/10: solid mechanics, out of reach for small games; the prep step matters now.

## How a test runs
- Users split into test groups (smallest cohort that can run it); each sees a different price; conversion compared.
- ~3 weeks per test, email when done; re-tests at least every 90 days.
- Tested products shown to 98% of users; 2% keep original prices as holdout ("overall revenue increase" counts both).
- Results: optimized price, % change, approximate long-term revenue impact; Review & Apply. Four-week review period tracks long-term impact.
- Applied only if incremental total revenue is positive. Stopping a test reverts prices; no manual price edits mid-test.

## Eligibility
- Usually ≥60,000 transactions (pass + dev product sales) in prior 30 days.
- Passes and developer products only; subscriptions not supported.

## Prep that works at any size
- Dynamic Price Check: Creations → game → Monetization → Managed Pricing → Dynamic Price Check; up to 5 test accounts, "Price pinned" or "Location pinned" mode; join and look for prices that did not change = hard-coded labels.
- Read prices at runtime: `MarketplaceService:GetProductInfoAsync(id, Enum.InfoType.Product / GamePass)` → `PriceInRobux`. Docs page still shows the older `GetProductInfo` name.

## New vs the brain
- Already covered by [[skills/Design/roblox-growth-design/Roblox Growth Design - Monetization and LiveOps Reference|Monetization and LiveOps]]: 60,000-transaction threshold, no hard-coded prices.
- Already covered by [[skills/Design/roblox-monetization/Roblox Monetization Reference|Monetization Reference]]: runtime `GetProductInfoAsync`.
- New: 98/2 holdout, ~3-week test, 90-day cadence, Dynamic Price Check tool and its two modes.

## Mistakes to avoid
- Hard-coded Robux labels in UI: they show wrong prices under regional pricing and block tests.
- Expecting this to tune a small game; below threshold, price manually.

## Apply to Fractnet (our application, not the source's claims)
- Run Dynamic Price Check (both modes) on every game before publish; add it to the publish checklist.
- Until eligible, run manual price tests one product at a time, two weeks each, and log in studio/analytics.

Return to [[research/README|Research Index]].
