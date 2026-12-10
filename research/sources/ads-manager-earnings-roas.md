---
title: "Ads Manager RDC Recap: Earnings, ROAS Reporting, & Incrementality"
tags: [research/source]
---
# Ads Manager: Earnings objective, ROAS, incrementality
- Source: Roblox (Daguerrotypewriter), DevForum, https://devforum.roblox.com/t/ads-manager-rdc-recap-earnings-roas-reporting-incrementality/4909790; counterpoint: https://devforum.roblox.com/t/urgent-new-ads-manager-is-delivering-significantly-worse-results-x30-times-worse/3801409
- Date: 2026-10-02 · Type: DevForum announcement + replies · Studied: 2026-12-10
- TL;DR: Earnings campaigns optimize for spenders and report ROAS over a 30-day window; Roblox's own tests say ads add incremental plays and D7. Rated 8/10: first official ROAS and incrementality data, with community pushback worth weighing.

## Earnings objective and ROAS
- Beta May 2026, now full release. Eligible: ~30,000 games, roughly ARPU ≥6 Robux in H1 2026.
- >1,200 games ran it in beta; ~2 in 3 games reinvesting ≤4% of earnings hit ROAS >100%.
- Showcase: Ink Game spent $250/day for a reported 277% return (Roblox-selected example).
- ROAS = earnings / spend ($100 in, $100 back = 100%). Window: earnings up to 30 days after click-and-play.
- Counted: passes, developer products, Creator Rewards, Immersive Ads, Rewarded Video. Shown in USD alongside Robux.
- Estimated ROAS projects the final number weeks early, so no need to wait 30 days.

## Incrementality
- Unified Attribution (May 2026). RCTs on 21 campaigns: all 21 gave incremental plays.
- Median +14% incremental play sessions and +10% D7-retained users for exposed vs unexposed.
- Studies only for Plays-objective campaigns; request via a survey in the post.

## Operations
- Highly retentive games get better ad distribution (lower CPP, higher ROAS).
- Group ad accounts: separate permissions for creating campaigns vs spending group funds; campaigns can't move from personal to group.
- Each pause restarts a 24-48 h learning period; Roblox recommends auto-reload of Ad Credits.
- US 18+ DevEx earnings are used first when converting Robux to Ad Credits.
- Video in Sponsored Tiles rolling out; Sponsored Tiles now reach 13 and under.

## Counterpoints (community, unverified)
- Replies: ad players ~5.4 min sessions vs ~12 min for algorithm players; one dev says stopping ads doubled playtime.
- 2025 thread: new Ads Manager ~3.7-4.8k impressions per $ vs ~22k on classic (≈5x worse); $0.10-0.15 CPP reports. Staff blamed narrow targeting.
- Complaint that the retention-based distribution favors established games over new ones.

## New vs the brain
- New: Earnings objective, ROAS definition and 30-day window, eligibility (ARPU ≥6 R$), incrementality medians.
- Already covered by [[skills/Design/roblox-growth-design/Roblox Growth Design - Benchmarks and Sources Reference|Benchmarks and Sources]]: 24-48 h learning period, don't flicker campaigns, ads don't buy Home placement.
- Gap: the only rewarded-video earnings figure remains Roblox's projection of up to ~3% added earnings (DevForum /t/3838678); no ROAS split for it here.

## Mistakes to avoid
- Reading Roblox's showcase ROAS as typical; 1 in 3 beta games stayed under 100%.
- Pausing and restarting campaigns (resets learning).
- Narrow targeting on the new system.

## Apply to Fractnet (our application, not the source's claims)
- Plays objective for prototypes; switch to Earnings only after ARPU ≥6 R$ and D7 at our target.
- Cap Earnings tests at ~4% of trailing earnings; judge on Estimated ROAS after ~7 days, final at 30.
- Log ad-cohort vs organic session length separately to test the 5.4 vs 12 min claim on our games.

Return to [[research/README|Research Index]].
