---
title: "RDC25: What we announced"
tags: [research/source]
---
# RDC 2025 announcements for small studios
- Source: Roblox, DevForum, https://devforum.roblox.com/t/rdc25-what-we-announced/3920245
- Date: 2025-09-05 · Type: DevForum announcement · Studied: 2026-12-10
- TL;DR: DevEx to $0.0038, Creator Rewards early results, and a testing stack (Experience Betas, Configs, Experiments) plus Moments and regional pricing. Rated 6/10: the testing tools matter for us; status of each item has moved on since.

## Money
- DevEx $0.0035 → $0.0038 per Robux (+8.5%) for all eligible creators.
- Creators earned >$1B in the 12 months to 2025-06-30.
- Creator Rewards (summer 2025): creators earning ≥5 Robux up 171%; 73% of eligible experiences earned more than under engagement payouts (2025-07-24 to 08-24), so 27% earned the same or less.
- Regional Pricing live for passes, expanding to all item types. Rewarded Video Ads opened to more creators.
- Ads Manager: 40+ improvements; "Maximize Spend" objective (players likely to spend time and money) slated early 2026.

## Testing and live ops tools
- Experience Betas: test with smaller audiences, excluded from search and discovery.
- Configs: real-time feature on/off without redeploy or server restart.
- Experiments (beta): test features and matchmaking against key metrics.
- Custom Matchmaking incl. skill-based rolling out.
- 93% of top 1,000 creators use analytics.

## Discovery and tech
- Moments (beta): short gameplay clip feed with a Join button.
- Studio Assistant multi-step actions; MCP integration with third-party LLMs announced.
- Server authority early access; anti-cheat cut cheating exposure 84%; iOS playtime per crash +66%.
- SLIM replacing Model LOD for instance streaming; 4D Objects API (vehicles, weapons first); Text-to-Speech API.

## New vs the brain
- Already covered by [[skills/Design/roblox-production/Roblox Production - Extended Reference|Production Extended]]: $0.0038 standard rate.
- Already covered by [[skills/Design/roblox-monetization/Roblox Monetization Reference|Monetization Reference]]: Creator Rewards mechanics.
- Already covered by [[skills/Design/roblox-game-design/Roblox Game Design Reference|Game Design Reference]]: Moments design guidance.
- New: Creator Rewards 73/27 split result, Experience Betas, Configs, Experiments as a testing stack. Check current availability; this is a 2025 roadmap.

## Mistakes to avoid
- Treating "coming soon" items as shipped; verify each in Creator Hub.
- Assuming Creator Rewards beats old payouts for every game (27% did not).

## Apply to Fractnet (our application, not the source's claims)
- If Experience Betas and Configs are live, use them: beta-test prototypes off discovery, gate new features behind Configs for instant rollback.
- Apply to Experiments for A/B tests instead of building our own split logic.

Return to [[research/README|Research Index]].
