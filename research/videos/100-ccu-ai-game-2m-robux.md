---
title: How My 100 Player AI Roblox Game Made 2,000,000 Robux
tags:
  - research/video
  - roblox/design
---

# 100 CCU AI game, 2M Robux

- Source: Tap, https://www.youtube.com/watch?v=KoGT6LokHBE
- Date: 2026-11-09 · Length: 23:51 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: profit comes from niche + paying audience (teens/adults) + must-buy monetization + ads with tested thumbnails and a game video, not from CCU; AI (Claude + Obsidian + Figma) does the building.

## Case: Incremental Piece (his first game)
- Anime/One Piece 2D incremental, made Apr 2026 with a friend, built with AI. ~500k visits.
- Peak CCU 100. Total ~1.9M Robux (≈ 7,000 USD by his DevEx calculator).
- Still earning at ~5 avg players / ~0-1 CCU: 8,000 Robux last week, 92,000 Robux last month.
- Why it earned: targeted an older audience, not kids; strong must-buy monetization.
- Origin: Fruit Piece Incremental (4.9M visits) peaked then dropped to ~20 CCU after ~a month; JJK incrementals hit 1.1M and 8M visits. Gap: remake the fading hit "10x better".
- "10x better" = good VFX, time on systems, one system no rival had (summoning). Players see a familiar genre, open the tabs, find something new, stay.
- Incrementals (esp. 2D) are called the easiest Roblox games to build.

## Idea and niche
- Drop "next big thing" thinking. Copies of the top game (steal a ___, throw food for ___) will not hit 500k-1M CCU.
- Steal-a niche is saturated and not even among the best niches. Search the concept on Roblox first: hundreds of copies with near-identical thumbnails = no reason to click yours.
- CCU ≠ profit. Target: maybe 500 CCU earning ~2M Robux/month is "possible" with the right audience + monetization; "2K a month off 100 CCU" possible.
- Pick: profitable, unsaturated niche; weigh monetization potential, idea and uniqueness together.
- Check the AI's idea list yourself: judge potential, and find a winning game with a similar concept as proof.
- Strong fantasy (via Tizzy RBLX): players should picture the fantasy from the name + thumbnail alone. Perfect it and ideas get far better.

## Audience and money
- Kids ask parents for Robux; teens to adults have their own money and spend thousands.
- You need money to launch: ads, or the 50k Robux publishing fee to bypass the "250 engagement players" gate. No ads = goes nowhere, even with a Claude plan and a finished game.
- His claim: without the fee, ads push to a 16+ audience, so make a 16+ game. Kid concepts shown to 16+ fail (example: Steal a Fossil, 16+, ads running, 0 CCU, 800 visits).
- ~$16/day of ads on a saturated kid concept: nobody clicks.

## Tools / AI workflow
- Claude: start on Pro, learn prompting + Roblox basics, then Max, then 20x Max; heavy users run multiple accounts.
- Obsidian = Claude's memory vault: every game, system, analysed video, VFX concept, modelling, animation stored. Reuse: "find system X from game A in the vault, apply it to game B".
- Research loop: have Claude read transcripts of dev YouTube videos (it cannot watch video), store them in the vault, then ask it for game ideas using that knowledge.
- Figma (free tier has AI generations) + Figma MCP from Claude: thumbnails, icons, UI, card art, planning (concepts, core loop), model inspiration. Needs a reference image. Cannot build the game.
- Scale: ~250 anime cards in < 1 hour using several Claude agents in parallel.
- Prompting: write the prompt out, ask ChatGPT to "enhance this prompt for Claude" (longer, more detailed), keep prompting until the game is good.

## Thumbnails and ads (Survive the Kaiju)
- ~700 USD on ads. CTRs 6.9 / 6.1 / 5.4 / 5.4 / 5.2%. Every thumbnail > 100k impressions; one 700k, one 600k at 4.7%, one 5.1%.
- Benchmarks (his): average CTR 1-2%; good starts at 3-5%.
- AI thumbnails work if you research the niche. One copied the brush/stroke art style of another thumbnail.
- Thumbnails must state the fantasy (soldier fleeing Ghidorah + title "Survive the Kaiju"). Use iconic, popular subjects. Design for the players, not your own taste: ones he found ugly hit 5%+.
- Volume: make 100+ thumbnails per game, keep the best ~10, run ads on those. AI rarely gets it on try 1-2.
- QA: view all thumbnails together on one screen (AI can composite them); which stands out, would you click?

## Game page video
- Anime Stickman RNG: ~200 USD ads, CTR mostly poor (best 2.8 / 2.3%); 1,000 clicks, only 25 plays. Cause: no video on the game page.
- Kaiju (has video): 400 clicks → ~300 plays (~75%); 1,800 clicks → 900 plays (50%).
- Video shows content/gameplay so players picture themselves playing; thumbnails + description alone feel boring.

## Monetization
- Make game passes feel must-buy: without them you cannot keep up with other players. Roblox is competitive.
- Incremental Piece set: auto-play pass, 2x gems pass, bundles (gems + scrolls to reroll haki/race), many dev products.

## Community
- Dev Discords are for connections (devs, investors), not information. His investors paid for ads on two games.

## Mistakes to avoid
- Copying the top kids' game; chasing CCU.
- Kid concept with a 16+ audience.
- Launching without ad budget.
- Running ads with no game page video.
- Taking the AI's first idea or first thumbnails.

## Apply to Fractnet (our application, not the video's claims)
- This brain (`research/` + `studio/`) is the vault-memory pattern he describes. After each game, log it in `studio/games/`, reusable systems in `studio/systems/`, ad/CTR/click-to-play numbers in `studio/analytics/`.
- Before a first game: shortlist niches with Claude from `research/videos/`, search each concept on Roblox to count copies, prefer a fading hit we can do 10x better with one unique system. 2D incrementals are a cheap first target.
- Decide audience and launch budget up front: either the 50k Robux fee, or ads with a 16+ concept. Check the current gate and fee on Roblox before planning around his numbers.
- Add to the publish checklist: game page video required before ads; 100+ thumbnail drafts → best ~10 → ad test; record CTR and click-to-play per thumbnail.
- Thumbnails/UI: use the Figma MCP (authorise it in Claude first) with a reference image; parallel agents for asset batches.
- Monetization: plan must-buy passes (auto-play, 2x currency, bundles) with the core loop; see [[skills/Design/roblox-monetization/Roblox Monetization|Monetization]] for policy and receipts.
- Next research: Tizzy RBLX videos on game ideas, fantasy, analytics (https://www.youtube.com/@TizzyRBLX12).

Return to [[research/README|Research Index]].
