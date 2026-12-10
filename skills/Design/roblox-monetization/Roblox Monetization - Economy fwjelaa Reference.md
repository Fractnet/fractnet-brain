---
title: Roblox Monetization - Economy fwjelaa Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Monetization - Economy fwjelaa Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Currency Architecture - Soft Hard and Event Currencies
- Avoid: Two currencies with the same sources and sinks -> Merge; convert old balances once
- Avoid: Fixed-price cosmetics in an exponential currency -> Move them to a flat currency
- Avoid: Pack sizes not on the price unit -> Common price unit; re-size packs
- Every currency has one job, one distinct faucet and one distinct sink.
- Scale decided (flat or exponential); fixed-price content lives in a flat currency.
- Premium anchor fixed; every price and pack a multiple of a common unit.

## Drop Tables Rarity and Pity Systems
- Avoid: Odds scattered in enemy scripts -> Drop tables as data
- Avoid: Weights and chances mixed in one list -> Separate `pick` and `independent` fields
- Avoid: Self-referencing sub-tables -> Depth guard; config validation
- Every drop in the game comes from a named, versioned table.
- Expected drops per evaluation computed in tests and diffed on every change.
- Weighted picks and independent chances kept in separate fields; nesting depth guarded.

## Economies and Currencies
- Avoid: Fixed rewards in an exponential game -> Scale to next price
- Avoid: Prices tuned item by item -> One income model
- Avoid: Too many currencies -> Merge or remove
- Each currency has listed faucets and sinks per stage.
- Prices and rewards derived from an income model.
- All transactions server-side, validated, non-yielding, logged.

## Economy Inflation Sinks and Faucets Math
- Avoid: Prices tuned one by one -> Derive all prices from one income model
- Avoid: `p < g` -> Raise `p` for new content
- Avoid: Unbounded multiplicative stacking -> Additive buckets, declared max gap
- Target time-to-afford bands written down per purchase type.
- Income and price growth per zone known; `p / g` checked.
- Maximum payer gap declared; all multipliers stack by a defined rule.

## Economy Telemetry and Balancing Live
- Avoid: Logging before commit -> Log in the wallet after mutation
- Avoid: SKU renamed -> Stable SKU strings
- Avoid: Whole-population medians -> Segment by progress cohort
- All economy events logged from the wallet, after commit, with stable names.
- Custom fields used for progress band, config version and variant.
- Hours held, velocity and time to afford tracked per progress cohort.

## Player-Driven Trading Economies
- Avoid: Power items tradeable -> Bind progression items
- Avoid: Last-trade price shown -> Robust median over distinct pairs
- Avoid: No trade cooldown -> Cooldown on newly acquired items
- Decided which items should have a market price; progression items bound.
- Trade cooldown on new acquisitions; requirements and receive caps for new accounts.
- Format chosen from the ladder; premium currency never tradeable.

## Pricing Curves and Upgrade Costs
- Avoid: Cost curve tuned without the benefit curve -> Compare benefit per coin on the greedy path
- Avoid: Multiplicative income upgrade with low `r` -> `r` well above the per-level multiplier; count it in stacking
- Avoid: Polynomial cost on an uncapped track -> Exponential cost or a cap
- Every track has a cost curve and a benefit curve, both written down.
- Payback time per level computed; natural cap `L*` known per zone.
- Multiplicative tracks checked against stacking rules and payer gap.

## RNG Drops and Luck Systems
- Avoid: Rolling on the client -> Server rolls only
- Avoid: Displayed odds from a different table -> One data source
- Avoid: Unbounded multiplicative luck -> Additive or capped stacking
- Server-side rolls with dedicated `Random` objects.
- One documented luck definition, capped stacking, total shown to the player.
- Pity or deterministic progress for every rare chase.

## Simulating an Economy Before Launch
- Avoid: Trusting absolute numbers -> Use the model for comparisons only
- Avoid: Average player only -> Archetypes with session distributions
- Avoid: No churn feedback -> Stuck-dependent churn
- Archetypes with shares, sessions per day and session length distributions.
- Explicit spending policy, simple enough to explain.
- Churn that depends on being stuck.
