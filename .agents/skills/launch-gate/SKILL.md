---
name: launch-gate
description: Go/no-go check before publishing a Roblox game, an update, or starting ads, covering build checks, data, security, purchases, performance, UI, onboarding, store page and ad readiness, with blockers first. Use for "ready to publish", "can we launch", "ship it", "start ads", "release checklist". It reports only; it never publishes or buys ads.
---
# Launch gate

Runs in the game repo. `<brain>` = `.brain/`. Publishing and ad spend are high risk: report, and let the user do them.

## Steps

1. **Freeze.** Name the commit or branch being judged.
2. **Run the checks** in `AGENTS.md` (stylua, selene, luau-lsp, rojo build). Record the real output. Never claim a check you didn't run.
3. **Work the gates** in `<brain>/skills/Tools/roblox-publish-checklist/Roblox Publish Checklist Reference.md` (sections 2-9), plus `... - Platform Rules Reference.md` for policy. Run `security-review` when remotes, data or purchases changed since the last launch.
4. **Fill the table**: ✓ passed with evidence, ✗ failed, ? needs Studio or the dashboard (say exactly what the user must check).

| Area | Gate |
| --- | --- |
| Build | All checks pass; no errors in a Studio playtest |
| Data | Session lock, retries, BindToClose, migration tested |
| Security | Remotes validated and rate-limited; no client-trusted values |
| Money | Receipts idempotent; odds shown and PolicyService-gated; prices set |
| Performance | Mobile memory and frame budget (Performance Reference targets) |
| UI | Phone, tablet, PC, console; nothing under core UI (`ui-review`) |
| Onboarding | Fun within 60 s; analytics funnel events fire |
| Store page | Icon, 2-5 thumbnails at 1920x1080, title, description, maturity questionnaire, age |
| Ads | Game monetized first; earnings objective; budget and stop rule set (`thumbnails-ads`) |

5. **Benchmarks** for "ready for ads": `<brain>/research/sources/roblox-benchmark-percentiles-2025.md`, `research/videos/home-recommendations-ccu-ramp.md` (bounce under 10%, D1 12-13%), `research/videos/first-ads-loss-case.md` (no ads before monetization).

## Report

**GO** or **NO-GO**, then blockers (✗) with file:line and fix, then the ? items for the user, then the full table.
