---
name: roblox-production
last_reviewed: 2026-12-10
---

# Roblox Production

> Reference: [[skills/Design/roblox-production/Roblox Production - Extended Reference|Full reference]]
## Quick Reference

Planning, scoping, release, incidents, disaster recovery, team workflow, community and moderation, business and legal basics.

**Scope**: write the 30-second, 5-minute and session loops in one paragraph each; define the content unit and make the launch set a number; pass a style gate before building volume; no systems before the loop is fun (stranger playtest, first reward under 60 s). Data and receipts early, not in the last week; store page a week before launch. Reskinning a proven template means editing config, not rewriting services.

**Release**: named save (with notes) before every risky change; grep for Studio-only features before publishing; old servers keep running old code until restarted; a kill switch on any feature that replaces old behaviour; know the rollback path (restore version, publish, restart servers); post-mortem after every incident.

**Disaster recovery**: nothing stored only on Roblox: git remote plus a second copy, weekly off-Roblox place exports, asset source files with a manifest, assets owned by the group, and no single person holding every key and the owner role.

**Community and moderation**: filter all player text on the server; respect platform blocks and mutes in custom systems; clear rules, visible enforcement, no public shaming.

**Business**: DevEx $0.0038 per earned Robux (purchased Robux is not exchangeable); games and assets owned by a group with source files kept; a licence log for every third-party asset and library (no non-commercial or unknown licences in paid games); fixed pay for bounded contractor work, revenue shares only for core members with vesting; a reserve of three months of fixed costs.

See the reference for case studies, release process, team roles, the 30-day solo plan and the template reskin checklist. Our own AGENTS.md and repo workflow win over anything here.
