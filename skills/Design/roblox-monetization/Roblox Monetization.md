---
name: roblox-monetization
last_reviewed: 2026-10-14
---

# Roblox Monetization

> Reference: [[skills/Design/roblox-monetization/Roblox Monetization Reference|Full reference]]
> More: [[skills/Design/roblox-monetization/Roblox Monetization - Economy fwjelaa Reference|Economy fwjelaa]] · [[skills/Design/roblox-monetization/Roblox Monetization - fwjelaa Reference|fwjelaa]]
## Quick Reference

- Prompt purchases from the client, but grant value only from server-owned code.
- Passes: one server-owned ID→benefit registry; join and purchase refresh use the same idempotent benefit path. Full.md §2a.
- Developer Products: repeatable consumables. Grant through a server-owned receipt handler, either `ProcessReceipt` or `BindReceiptHandler` with `Enum.ReceiptType.DeveloperProduct`. `PromptProductPurchaseFinished` is not purchase confirmation.
- Failed receipts remain `NotProcessedYet`; retries depend on the chosen receipt API, not an invented timer. See [[Roblox Monetization Reference]].
- For eligibility-sensitive purchases, check `PolicyService` and current Roblox guidance. If a paid-random-item restriction applies, offer the user the documented choices, including earnable rewards, a known non-random sequence, or direct purchase. Do not default to hiding or blocking the feature; handle the affected purchase path without stopping unrelated work.
- Creator Rewards is a platform program, not a grant API. Track eligibility, attribution, engagement, and dashboard reporting separately from purchases and inventory.
- Test failed/duplicate grants, absent players, and interrupted saves. Transfers, subscription changes, and dynamic pricing: [[Roblox Monetization Reference]].
- A receipt handler's presence is not proof of correctness; inspect its ownership, durable idempotent grant, and retry paths for unknown products or absent players.

**Need the details?** Load [[Roblox Monetization Reference]] for purchase flows and failure handling.
