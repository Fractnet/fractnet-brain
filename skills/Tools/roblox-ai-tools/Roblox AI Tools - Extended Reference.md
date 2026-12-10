---
title: Roblox AI Tools - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox AI Tools - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## AI 3D Model Generation Outside Roblox
- Avoid: Importing a 400,000 triangle generated model and letting the importer fail or split it.
- Avoid: Keeping baked lighting in the colour map.
- Avoid: Decimating a hard-surface object and keeping its wobbly edges.
- Licence on the plan used: commercial use, attribution, ownership noted.
- Transforms applied, origin set, scale and facing correct.
- Under 20,000 triangles per mesh and within your own budget.

## AI Agents and Autonomous Workflows
- Avoid: Running agents in a shared place without written rules.
- Avoid: Letting agents start Play or use undo in a place others use.
- Avoid: One huge Studio call instead of sliced short ones.
- Rules file with Studio, offline and verification rules.
- Ownership map for every agent session.
- Snapshot and rollback path for every risky change.

## AI Animation and Motion from Video
- Avoid: Feet out of frame in the source video.
- Avoid: Shipping captured clips without key reduction (hundreds of keys per second).
- Avoid: Captured combat swings with no designed contact frame.
- Video: under 15 s, one person, full body, stable camera, neutral start and end.
- Cleanup: jitter filtered, feet locked, root handled, wrists unrolled.
- Keys reduced with an error bound; no segment over about 120 degrees; none at 180.

## AI Asset Pipelines - Scoring, Reviewers and Spot Checks
- Avoid: Letting a reviewer see the maker's intent, then wondering why scores rise every round.
- Avoid: Averaging three totals instead of taking the median per criterion.
- Avoid: Using a judged criterion for something measurable (tiling, symmetry, tri count).
- Every measurable property is a gate with a numeric threshold
- Reviewer sees evidence and rubric only, plus calibration anchors
- Grades re-added by script from evidence lines

## AI Audio - Voice Music and SFX
- Avoid: Free-tier generated music in a monetised game.
- Avoid: Assuming a later subscription licenses audio made earlier.
- Avoid: Asking an AI for sound ids.
- Terms checked for the plan used at generation time; copy saved.
- Every uploaded id recorded by script; none invented.
- Loudness measured; every id has a levelling entry.

## AI Code Assistants for Luau
- Avoid: Accepting inline completions for member names without reading them.
- Avoid: Asking a chat model for a system without telling it where code runs and what it trusts.
- Avoid: Letting an agent rewrite whole files that others also edit.
- Code in files with Git, or a disciplined local-copy-and-compare habit.
- Project memory file with hard rules and checks.
- Docs access (llms.txt, `.md` reference pages, `http_get`) and an instruction to use it.

## AI Image Generation for Icons Thumbnails and Concepts
- Avoid: AI-generated item icons that do not match the item.
- Avoid: Thumbnails showing features, places or graphics the game does not have.
- Avoid: Generated text on thumbnails (misspellings, gibberish letters).
- Concepts: style references supplied; silhouettes first.
- Icons: rendered from real models with one framing standard.
- Thumbnails: every gameplay element real; AI only for non-claims.

## AI Material and Texture Generation
- Avoid: Using Texture Generator for a floor (it targets one mesh) or Material Generator for a character.
- Avoid: Generating a variant per colour instead of one grayscale variant tinted by `Color`.
- Avoid: Changing `Material` on palette-textured MeshParts and seeing no change.
- Style decided before generating.
- Studs Per Tile checked at close, gameplay and far distance.
- Variants named for the project and stored where scripts expect them.

## AI Pitfalls - Assets and Import
- Avoid: Fixing scale, pivots or colours in Studio instead of at the source file.
- Avoid: Exporting GLB with Apply Modifiers off, so Mirror and Bevel vanish (turning it on keeps Armature skinning but drops shape keys).
- Avoid: Re-exporting the same model with different settings per teammate.
- Size checked against an R15 avatar after import.
- GLB exported with Apply Modifiers on (Armature is kept), or modifiers applied by hand on meshes with shape keys.
- Vertex colours ACTIVE, `MeshPart.Color` white.

## AI Pitfalls - Data and Monetization
- Avoid: Defaults written over real data after a failed load.
- Avoid: `UpdateAsync` callbacks that yield or fire events.
- Avoid: Saving on every coin change instead of a dirty flag plus interval.
- All read-modify-write paths use `UpdateAsync` or a session-locked profile.
- Failed load blocks saving.
- `ProcessReceipt` is single, idempotent on `PurchaseId`, and saves before `PurchaseGranted`.

## AI Pitfalls - Networking and Security
- Avoid: Validating on the client "for responsiveness" and forgetting the server copy.
- Avoid: One remote per action with no shared validation and rate-limit wrapper.
- Avoid: Kicking on the first anomaly (false positives on lag).
- Every `OnServerEvent` validates type, NaN, range, ownership and rate first.
- No client-sent price, damage, reward or position used as truth.
- No `InvokeClient`.

## AI Pitfalls - Physics and Animation
- Avoid: Debugging a pose in world space when the error is in the joint frame.
- Avoid: Tuning animation playback speed to hide foot sliding; fix strides at the source (Measured: forcing 2-4x rates looked frantic).
- Avoid: Expecting Edit-mode previews to match Play.
- No per-frame `C0` writes; procedural layers use `Transform` in `PreSimulation`.
- Every track has an explicit priority; no `.Value` sorting.
- Attack clips that play while moving have no lower-body keys.

## AI Pitfalls - Stale APIs and Luau
- Avoid: Pre-2026 names (`AwardBadge`, `GetProductInfo`, `LoadCharacter`, `ReserveServerAsync`, `TeleportPartyAsync`…
- Avoid: Replacing `wait` with `task.wait` inside a polling loop that should be an event connection.
- Avoid: Converting `BodyVelocity` to `LinearVelocity` without an attachment or with `RelativeTo` wrong.
- Every lint pattern above returns nothing in new code.
- Animator created on the server; tracks loaded once and reused.
- No chat code outside TextChatService.

## AI Pitfalls - UI and Input
- Avoid: Testing only in the default Studio viewport.
- Avoid: UIScale applied twice (parent and child), so phones get double shrink.
- Avoid: `ClipsDescendants` on a frame with `UICorner` and expecting rounded clipping (use `CanvasGroup`, which costs memory).
- Checked at 844 x 390, 667 x 375, 1920 x 1080 and a notched phone.
- Drawn text 12 px or more, taps 44 px or more, gaps 8 px or more.
- Safe-area insets set on interactive HUDs.

## AI in Roblox Development Overview
- What will it produce, and what is the concrete check that proves each output is right?
- Does its licence allow commercial use in a Roblox experience on the plan you will use?
- Does using it change your content maturity questionnaire answers?
- If it touches Studio: can it break other people's work in a shared place?
- Who has final say on taste (art, audio, feel), and when do they look?
- Is every claim of "done" labelled with how it was verified?

## Agent Orchestration - Sub-Agents, Hooks and Skill Costs
- Avoid: Spawning a sub-agent for a lookup that one search call would answer.
- Avoid: Fanning out makers and reviewers from one unbudgeted pool, then shipping unreviewed items.
- Avoid: Hooks that block on style warnings.
- Lookup sub-agents get one question, a place to look, and an answer shape
- Concurrency budget written down; review slots reserved
- Skipped reviews logged as skipped

## Benchmark - Does a Knowledge Vault Make AI Better at Roblox
- Avoid: Concluding the vault makes the model "smarter".
- Avoid: Benchmarking only on tasks the vault was written for, then quoting the number as general.
- Avoid: Ignoring cost: always-on lookups double latency on questions that didn't need them.
- Answer keys cite primary sources
- Same model both arms; blind, shuffled grading; median of 3
- Results split by category (recent vs evergreen)

## Evaluating AI Tools - A Practical Rubric
- Avoid: Evaluating on toy tasks -> Backlog tasks across difficulty
- Avoid: Counting generation time only -> Time to accepted result
- Avoid: No baseline -> Time the same tasks your usual way
- 8 to 12 real backlog tasks chosen, across difficulty.
- Acceptance criteria written before the trial.
- Every task logged: attempts, generation, verification, fix, integration, outcome.

## In-Game AI - LLM NPCs and Text Generation
- Avoid: Calling the API from the client, or putting an API key in a script.
- Avoid: Showing unfiltered model output.
- Avoid: Broadcasting one player's AI conversation to the whole server.
- Server-only generation; input validated, length-capped and filtered.
- Output filtered and sent to the interacting player only (or filtered for broadcast on purpose).
- AI notice visible at the start and throughout.

## Local vs Cloud AI - Keeping Unreleased Game Code Private
- Never deciding on the consumer training toggle.
- Avoid: Secrets in `.env` files the agent reads freely.
- Avoid: Sharing a session via `/feedback` or a public paste without checking content.
- Account type and training setting chosen deliberately; recorded for the team.
- Secret files denied in agent permissions; no keys in the repo.
- Local transcript retention set for the machine's risk.

## Obsidian Vaults for AI Agents - Structure, Graph and Theming
- Avoid: Adding a "Home" link to every note and wondering why the graph is one ball.
- Avoid: Debugging CSS while the vault is in restricted mode.
- Avoid: Snippet rules without `!important` competing with a theme that uses it.
- Fixed note shape; hub per section; generated TL;DR and slim index
- Links mostly section-local; few deliberate bridges
- Restricted mode off before theme debugging

## Prompting and Verifying AI Output
- Avoid: Asking "does it work?" and accepting "yes".
- Avoid: Verifying in Studio and shipping features that depend on live-only behaviour.
- Avoid: Relying on screenshots an agent says it took, when the capture may have been black.
- Prompt states context, rules, API era and what done means.
- Each change verified to a named rung; the rung is reported.
- Live-only dependencies tested in a live or team-test server.

## Roblox Built-In AI Tools Timeline 2023-2026
- Avoid: Following an AI tutorial without checking when it was written.
- Avoid: Assuming a model knows about tools released after its training data.
- Avoid: Treating betas as stable.
- Advice dated before acting on it.
- Tool names checked against the current MCP tool list.
- New announcements added with links and dates.

## Roblox Generative AI - Cube Mesh and Texture Generation
- Avoid: Placing a generated mesh at whatever size it arrived.
- Avoid: Firing many generation jobs in parallel and reading "Too Many Requests" as a bug.
- Avoid: Using anatomy words in prompts for a stylised or horror set and wondering why everything fails.
- Raw size and proportions checked after every generation.
- Jobs queued, a few at a time.
- Collision and render fidelity set; triangles within budget.

## Roblox Policies on AI-Generated Content
- Avoid: Assuming that because an AI made it, nobody owns it and anyone may use it.
- Avoid: Free-plan output in a monetised game.
- Avoid: AI thumbnails showing scenes the game does not contain.
- AI-made art, audio or code in the game
- AI-assisted thumbnails and trailers
- NPC chat via `TextGenerator`

## Roblox Studio Assistant
- Avoid: Starting every task in the same long chat.
- Avoid: Accepting a plan without reading which scripts it touches.
- Avoid: Letting Assistant insert Creator Store assets without inspecting their scripts.
- New chat for a new task, with a conventions brief.
- Planning Mode for anything that touches more than one script.
- Snapshot before risky edits; no undo in shared places.

## Token Cost Benchmarks
- Avoid: Reading `INDEX.md` or `INDEX_SLIM.md` whole (37-54k tok) instead of grepping it.
- Avoid: Reading the router for one quick question.
- Avoid: Opening whole notes (median 4k tok) when the TL;DR plus one section answers it.
- Grep `INDEX_SLIM.md`; check the `~tok` cost before opening a note
- TL;DR first, then only the sections you need
- High-stakes topic? Read full Common mistakes + Checklist + the numbers section

## What AI Models Get Wrong in Roblox
- Avoid: Server trusts values the client sends (price, damage, target position, item id it "owns") -> Client sends intent; server recomputes and validates
- Avoid: Legacy and renamed APIs: `wait`, `spawn`, `Humanoid:LoadAnimation`, `BodyVelocity`, `FindPartOnRay`, `GetProductInfo` -> `task.*`, `Animator`, mover constraints, `workspace:Raycast`, `...Async` names
- Avoid: `SetAsync` read-modify-write, no session lock, no retry budget -> `UpdateAsync` or a session-locked profile; bounded retries
- Lint table run; every hit resolved or justified.
- Each RemoteEvent handler validated against AI Pitfalls - Networking and Security.
- Data and purchase code checked against AI Pitfalls - Data and Monetization.

## Who Owns AI-Generated Code and Assets
- Avoid: Assuming a vendor's "you own the output" means copyright exists and is enforceable.
- Avoid: Raw AI output as the mascot or logo you will need to defend.
- Avoid: No record of which tool and plan made which asset.
- Core identity assets human-authored or substantially human-edited.
- Provenance recorded for every AI asset (tool, model, plan, date, human changes).
- Terms snapshot saved for each tool used commercially.

## Windows Tooling Pitfalls for Agent Pipelines
- Avoid: Using `Get-Content | … | Set-Content` on UTF-8 notes in Windows PowerShell 5.1.
- Avoid: Renaming a project folder without grepping for the old name.
- Avoid: Writing `python` in commands that agents will run on Windows.
- File edits go through UTF-8-safe tools or explicit `-Encoding utf8`
- Mojibake grep after any bulk text edit
- Every path quoted; forward slashes in Bash
