---
title: Roblox Monetization - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Monetization - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Ads and Rewarded Video
- Button never shows: Not eligible (questionnaire pending, traffic below 2,000/month), Serving off, or availability not `IsAvailable` -> Check the Eligibility page; Serving toggle
- Ad plays, no reward: Receipt handler does not know the reward product -> Add it to the grant table
- Reward granted twice: Granted after `ShowRewardedVideoAdAsync` *and* in `ProcessReceipt` -> Grant only in the receipt
- Eligibility met: creator ID + 2SV, game public, approved questionnaire, 2,000+ monthly visitors
- Reward product is deterministic, not Robux, not random, not inflationary
- Availability checked right before offering; one check per play

## Developer Products and ProcessReceipt
- Avoid: Two `BindReceiptHandler` registrations for the same product, or two catch-alls (The second script errors when it binds; its products route elsewhere) -> One filtered handler per product ID per receipt type, at most one catch-all; filtered beats catch-all, unmatched receipts fall to `ProcessReceipt`
- Avoid: Granting in `PromptProductPurchaseFinished` or another client signal -> Grant in `ProcessReceipt` only (client signals can be spoofed)
- Avoid: Returning `PurchaseGranted` before saving -> Save, then acknowledge
- With `BindReceiptHandler`: each script binds a filter array of its own product IDs, one catch-all at most, and returns…
- Exactly one `ProcessReceipt` assignment in the codebase (grep it)
- Player not in this server (`GetPlayerByUserId` is nil), unknown product or failed save returns `NotProcessedYet`

## Game Passes
- Avoid: Granting on a client remote.
- Avoid: Calling `UserOwnsGamePassAsync` every frame or every hit.
- Avoid: Using `MarketplaceService.PromptGamePassPurchaseFinished` on the client to change server state.
- Every pass has a custom icon (default icons convert worse; Docs recommend custom)
- One server ownership cache, updated on join and on purchase
- Unknown ownership retried, not stored as false

## Monetization Overview
- Avoid: Granting in `PromptProductPurchaseFinished`.
- Avoid: Hard-coded prices. Break regional pricing, price optimization and Plus discounts (Docs).
- Avoid: No purchase log. Roblox does not record per-user purchase history for you (Docs).
- Monetization plan written per the build order above
- Every product and pass created on the dashboard; no id 0 left visible as purchasable
- One server script owns `ProcessReceipt`, idempotent and data-store backed

## Paid Random Items and Odds Disclosure in Practice
- Avoid: Tier odds shown instead of final outcomes -> Flatten
- Avoid: Display table separate from roll table -> One source, roll from `Flatten`
- Avoid: Uncapped odds shown in a capped area -> Pass the cap; show 0%
- Every random system audited for direct, indirect and modifier money paths.
- Odds disclosed on every random system; restricted behaviour decided per system.
- Final-outcome odds flattened from the same tables the server rolls.

## Pricing and Store Design
- Avoid: Hard-coded prices (wrong for regional, test and Plus players).
- Avoid: A "70% off!" label that is not computed from real prices.
- Avoid: Selling currency with nothing worth buying.
- Every price on screen comes from `GetProductInfoAsync` (Dynamic Price Check passes)
- Price-level gate on gifts and trades of paid items
- Ladder of 3 to 5 rungs per category; value per Robux increases with size

## Purchase Data and Receipts
- Avoid: Returning `PurchaseGranted` before saving (Paid items lost on crash or failed save)
- Avoid: Granting without checking `PurchaseId` (Double grants on retries and concurrent servers)
- Avoid: Grant and id saved in different writes or keys (A crash keeps one without the other)
- Exactly one `ProcessReceipt`, covering every product id.
- Waits for the profile; refuses when it cannot save.
- Grant and `PurchaseId` recorded together, synchronously, in the same key.

## Refunds Chargebacks and Purchase Support
- Avoid: No purchase log -> Log every processed receipt with real Robux spent
- Avoid: Using the webhook Robux amount as revenue lost -> Use the logged amount
- Avoid: Webhook handler does the work before replying -> Verify, queue, reply, then process
- Purchase log with purchase id, product key, real Robux spent, grant contents, time.
- Boot assertion: every product has a supported grant.
- Transaction Refunded (and Subscription Refunded if relevant) webhooks configured with a secret.

## Robux Price Points and Offer Design
- Avoid: Hard-coded prices in UI -> Live lookups (Pricing and Store Design)
- Avoid: Ladder with a worse-value rung -> Monotone value assert at boot
- Avoid: Bonus labels typed by hand -> Compute from grant table
- Every category has 3 to 5 rungs with rising value per Robux.
- Bonus labels computed; ladder validated at boot.
- Impulse rung under 100 exists.

## Subscriptions and Premium Payouts
- Avoid: `PromptPremiumPurchase` or `MembershipType` checks in new code -> `PromptRobloxSubscriptionPurchase(player)` and…
- Avoid: Planning revenue around Premium playtime payouts (gone since July 2025).
- Avoid: Granting a Plus thank-you reward on `PromptRobloxSubscriptionPurchaseFinished` (it only says they tried).
- Subscription benefits distinct from passes; same on every platform
- Status cached server-side; `UserSubscriptionStatusChanged` handled
- Daily stipend idempotent per UTC day

## Unit Economics - ARPDAU, Payer Conversion, LTV and Ad Payback
- Avoid: Treating CPP as cost per new player.
- Avoid: Ignoring Creator Rewards in LTV, or counting them for users who were not attributed.
- Avoid: Comparing Robux revenue to dollar ad spend without converting at your real DevEx rate.
- Dashboard metrics read with the docs' definitions.
- First-seen day and acquisition source saved per player.
- Purchases logged server-side with cohort-day bucket and source.

## Procedure: monetization compliance

### Procedure
1. Inventory the money paths. List every pass, product and subscription with its id, key, grant and the UI surfaces that prompt it. Then list every random system and mark how money reaches it: directly (Robux egg), indirectly (currency that can be bought with Robux) or via a modifier (paid luck boost, pity, drop-rate boosts). Indirect paths count: a currency-priced egg is a paid random item if that currency can be bought with Robux.

2. Developer products and `ProcessReceipt`.
   - Exactly one `ProcessReceipt` assignment in the codebase. Grep it. A second assignment silently replaces the first, and that system's products never grant.
   - Dispatch by product key. Assert at startup that every configured product has a grant function.
   - Wait for the player's profile. If the player is gone or the profile cannot be saved, return `NotProcessedYet`.
   - Write the grant and the `PurchaseId` marker in the same saved document, in one write, then return `PurchaseGranted` only after that save succeeded.
   - Grant functions are pure and never yield inside `UpdateAsync`.
   - Never grant from `PromptProductPurchaseFinished` or a client remote.
   - Enforce one-per-player rules at prompt time, not at receipt time (refusing a paid receipt leaves it stuck).
   - Retired products keep their grant code forever.
   - Keep a purchase log: purchase id, product key, real Robux spent, grant contents, time. Support, refunds and data resets depend on it.
   - Docs publish no retry schedule and no automatic refund deadline for unprocessed receipts; community claims of refunds after a few days are unverified. Design as if an unprocessed receipt waits for the player's next visit.

3. Game passes.
   - One server ownership cache, filled on join with `UserOwnsGamePassAsync` and updated on purchase. Do not call it per hit or per frame.
   - If the ownership check fails, retry; never cache "false" from an error.
   - Reapply character benefits on every spawn.
   - Pass ids are per experience. Cross-game pass and product sales ended May 30, 2026 (vault, as of October 2026).
   - Never sell a consumable as a pass.

4. Prices.
   - Every price shown on screen comes from `MarketplaceService:GetProductInfoAsync` at runtime, never a hard-coded number. Regional pricing means hard-coded labels show the wrong amount while Roblox charges the correct one. Roblox's Dynamic Price Check tool flags mismatches.
   - Ask the user to compare the configured product list against the Creator Dashboard: ids, names and prices. Report every product the game prompts that is missing from the dashboard and every dashboard product with no grant.
   - "X% off" labels and bonus amounts are computed from real values, never typed by hand. Every timer is real.

5. Paid random items. For every random system reached by money:
   - Show all possible outcomes and their actual numerical odds before purchase, as percentages summing to 100%.
   - Flatten tier odds into final-outcome odds from the same tables the server rolls. One source of truth: the display and the roll call the same function.
   - Rounding: allowed to four or more places below the first non-zero digit, with a disclaimer. Never display a non-zero chance as 0%.
   - Put the odds behind a control labelled with a word ("Odds", "Details"), not a bare (i) icon, on every purchase surface: shop cards, pop-ups, in-world egg prompts, paid-currency confirmations.
   - Once-per-user outcomes: show that user's updated remaining odds; zero out empty tiers.
   - Modifiers (luck, pity, boosts) explain their effect numerically before purchase, show before and after, respect caps in the preview, disable at the cap, and update displayed odds live while active.
   - Recommend a chi-square test in CI that rolls each table and modifier state and compares with the displayed odds.
   - Rewards earned without Robux or paid currency are exempt.

6. PolicyService.
   - Call `PolicyService:GetPolicyInfoForPlayerAsync` on the server, in `pcall`, with retries. Fail closed: if it errors, treat the player as restricted.
   - If `ArePaidRandomItemsRestricted` is true, give a compliant alternative or keep the player away from the paid random item. Enforce in the server prompt path, not only in UI.
   - Gate trading of paid items on `IsPaidItemTradingAllowed`.
   - Replicate results as attributes for UI.

7. Other rules to check. No simulated gambling (coin flips, double-or-nothing), even for free currency. The Maturity and Compliance Questionnaire is complete and resubmitted after content changes. Subscription benefits are the same on every platform. Premium Payouts were replaced by Creator Rewards in July 2025; do not plan revenue around them. Revenue projections use the creator share and regional factors from the vault notes, not list prices.

8. Report. Group findings as: reliability (lost or double grants), price display, odds disclosure, restricted players, other policy. Each finding names the file, the surface and the fix.

### Hard rules
- Grants only in `ProcessReceipt` (products) or the server ownership cache (passes).
- No hard-coded prices.
- No paid random item without full numerical odds on every surface, drawn from the roll tables.
- PolicyService failures fail closed.
- Never ask players for account details in support flows; date, time and product name are enough.

### Checks before finishing
- [ ] One `ProcessReceipt`; startup assert covers every product.
- [ ] Grant and `PurchaseId` saved together; `PurchaseGranted` after save.
- [ ] Pass ownership cached server-side; errors retried.
- [ ] All prices from `GetProductInfoAsync`; dashboard comparison requested or done.
- [ ] Every paid random system disclosed, flattened, labelled, live-updating.
- [ ] Restricted players gated on the server with an alternative.
- [ ] Policy facts flagged as "as of October 2026".
