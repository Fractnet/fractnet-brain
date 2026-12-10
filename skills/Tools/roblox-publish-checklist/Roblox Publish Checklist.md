---
name: roblox-publish-checklist
last_reviewed: 2026-10-14
---

# Roblox Publish Checklist

> Reference: [[skills/Tools/roblox-publish-checklist/Roblox Publish Checklist Reference|Full reference]]
> More: [[skills/Tools/roblox-publish-checklist/Roblox Publish Checklist - Platform Rules Reference|Platform Rules]]
## Quick Reference

### 1. Define the release

Record the changed places, scripts, assets, configuration, schemas, products, supported devices, and rollback path. Classify each gate as required, conditional, or not applicable before testing.

### 2. Block on high-consequence failures

- **Persistence changed:** load, save, migration, duplicate-session, disconnect, and shutdown behavior. Load [[skills/Core/roblox-data/Roblox Data|roblox-data]] or [[skills/Core/roblox-server-data/Roblox Server Data|roblox-server-data]].
- **Remotes or authority changed:** validate types, bounds, state, ownership, replay, and abusive frequency. Load [[skills/Core/roblox-networking/Roblox Networking|roblox-networking]] and [[skills/Core/roblox-security/Roblox Security|roblox-security]].
- **Purchases changed:** test durable, idempotent receipt grants and retries. Load [[skills/Design/roblox-monetization/Roblox Monetization|roblox-monetization]].
- **Cloud auth or webhooks changed:** verify secrets, scopes, callback state, retries, signatures, and deduplication. Load [[skills/Tools/roblox-cloud/Roblox Cloud|roblox-cloud]].

A failed high-consequence gate means NOT READY. Do not average it into a percentage. Precedence: user approval authorizes an otherwise permitted action; it does not satisfy a mandatory policy and does not turn a failed or unverified gate into PASS.

### 3. Exercise the shipped surface

- Run one normal flow plus failure, retry, leave/rejoin, and rapid-input cases relevant to the change.
- Test every supported input mode and representative viewport/device tier.
- Measure errors, memory, frame/network cost and streaming.
- Verify focus, touch targets, readable contrast, non-color state cues, reduced motion, and localized overflow where applicable.
- Confirm Dashboard metadata, permissions and policy; after publishing, verify the version actually serving players.

### 4. Require evidence

Every PASS cites a test, log, profiler capture, readback, screenshot, or dashboard inspection. UNVERIFIED if unavailable; approval is not evidence.

### Output

`READY`, `NOT READY`, or `READY WITH ACCEPTED RISK`; blockers first, then warnings, unverified gates, evidence, rollback plan, and skipped gates with reasons.

> Details: [[Roblox Publish Checklist Reference]]
