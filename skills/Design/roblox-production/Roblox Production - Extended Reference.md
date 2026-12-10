---
title: Roblox Production - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Production - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Asset Pipelines
- Avoid: Hand-fixing imports. The next import needs the same fix; put it in the installer.
- Avoid: No id map. Ids get lost, invented or confused with someone else's.
- Avoid: Installing straight into the world. Install to a library, place from the library.
- Each asset family has a source script, an exporter, an installer, a placer and a verifier.
- Axis and scale conventions are written down and applied in code.
- Every upload writes an id map to disk.

## Building a Portfolio as a Roblox Developer
- Avoid: Forty pieces of uneven quality instead of six strong ones.
- Avoid: Renders without in-game views; maps without gameplay camera shots.
- Avoid: Systems shown only as screenshots; no explanation of how they work.
- One hub page; best three pieces first.
- Each piece: context, your role, problem, approach, numbers, media, lessons.
- Discipline-specific evidence (budgets, wireframes, code, flows, reels).

## Code Review for Luau Teams
- Avoid: Reviewing top to bottom -> Risk order: trust, data, yields, lifecycle, types, contracts, style
- Avoid: Remote parameters typed as concrete types -> Type as `unknown`, narrow at runtime
- Avoid: Huge pull requests -> Size limit, contract-first splits
- Checks (StyLua, Selene, luau-lsp, tests) pass before anyone reviews.
- Reviewer reads in risk order and asks "what if this runs twice?" for every grant.
- Every remote argument typed `unknown` and validated; rate limits present.

## Commissions Pricing and Contracts
- Avoid: Starting work on a message like "make me a combat system" with no written scope.
- Avoid: No "excludes" list.
- Avoid: Quoting Robux without computing its real-money value after DevEx.
- Rate computed from your own target and billable hours.
- Scope with includes, excludes, testing bar and revisions.
- Price, currency and milestone schedule written.

## DevEx and Cashing Out
- Avoid: Counting purchased Robux as income. Robux you bought is not exchangeable.
- Avoid: Assuming one rate. Standard is 0.0038 USD per Earned Robux; 0.0054 applies only to spend by age-checked US 18+ buyers in R15…
- Avoid: Misreading Creator Rewards. Daily Engagement: 5 Robux/day per Active Spender; Audience Expansion: 35% of new users' first $100.
- Read the current DevEx Terms of Use and the DevEx page on the Creator Hub.
- Verified email; legal name matches what you will use on the form.
- Tax form type known (W-9 or W-8); a tax professional consulted where needed.

## Disaster Recovery for a Roblox Game - Places, Code, Assets, Data and Accounts
- Avoid: Only Roblox-side history; nothing stored outside Roblox.
- Avoid: Assets uploaded under personal accounts with no source files.
- Avoid: One person holds every key and the group owner role.
- Inventory table filled in for your game.
- Weekly off-Roblox place exports; Git remote plus a second copy.
- Asset source files and manifest; assets owned by the group.

## Discord Servers for Roblox Games
- Avoid: "Join our Discord" text in game UI (not allowed).
- Avoid: Codes only on Discord.
- Avoid: Teen moderators with ban powers and no oversight.
- Decided whether a public server is needed; staffed by adults if it is
- No links or handles in game; links on game and community pages only
- Codes and news mirrored on-platform

## Documentation and Knowledge Bases
- Avoid: One document doing four jobs. The map fills with history and nobody can find anything.
- Avoid: Long change entries. Nobody reads them; put depth in systems notes.
- Avoid: No revert line. The change cannot be undone by anyone but its author.
- A project map exists, is short, and is edited in place.
- The changelog is append-only with tagged, dated entries of a few lines.
- Every entry has the request quote, paths, verification level and revert.

## Documentation and Onboarding New Developers
- Avoid: Access requested on day one -> Start access a week early
- Avoid: Setup guide never re-run -> One-command setup, tested on a clean machine
- Avoid: Shared-place rules buried -> Rules on page one
- Days-to-first-merged-change tracked for every hire.
- Access (age check, group role, 2SV, sandbox, repo, chat) requested a week before day one.
- One-command setup, tested on a clean machine recently.

## Groups Roles and Permissions for Studios
- Avoid: Founders' daily accounts as group owner.
- Avoid: "Edit experiences" granted group-wide to a contractor for one game.
- Avoid: Moderators under 18 given "Moderate experiences" (not allowed, and chat access is sensitive).
- Game and assets owned by the group
- Dedicated owner account with 2SV and offline backup codes
- Role ladder written down; each role's permissions reviewed against the risk table

## Hiring Freelancers and Revenue Shares
- Avoid: Revenue shares for bounded work.
- Avoid: Shares with no vesting, contribution rule or exit.
- Avoid: Giving away more total share than the game can carry after costs.
- Work is bounded and briefable; review time budgeted.
- Fixed pay for contractors; shares only for core members, from a set pool.
- Paid trial task.

## Legal Basics - IP Licenses and Assets
- Avoid: Treating anything public as free to use.
- Avoid: Assuming Creator Store assets are always clean.
- Avoid: Non-commercial licences in games with paid items.
- All game assets uploaded to the owning group, with source files kept.
- Licence log for every third-party asset and library.
- No non-commercial, share-alike or unknown licences in core content.

## Live Incident Response and Post-Mortems
- Avoid: Hunting the bug while the bug keeps corrupting data.
- Avoid: No kill switches, so the only containment is a full rollback.
- Avoid: Fixing forward with an untested hot fix instead of rolling back.
- Severity assigned in the first five minutes; data and Robux issues start at SEV1.
- Containment applied (flag, read-only saves, prompts off, rollback, restart).
- Timeline started immediately with incident start time.

## Open-Source Licenses for Roblox Libraries - Quick Reference
- Avoid: Using "free on GitHub" code that has no licence.
- Avoid: Deleting licence headers when copying a module into Studio.
- Avoid: Assuming MPL tools make your code MPL.
- Every third-party library has a known licence (no "none").
- Licence text or header travels with each library's code.
- Apache-2.0 changes marked; MPL file changes shared if distributed.

## Packages and Shared Assets Across Places
- Avoid: Expecting a package publish to be live -> Publish each place, restart servers
- Avoid: Granting a package but not its restricted meshes -> Grant the assets to that experience, knowing it is permanent
- Avoid: Builders publishing kit changes during an event -> Dev and stable package pairs
- Every shared thing assigned to a layer: asset id, package, or code.
- Private assets granted only to experiences the group will always own.
- Packages with restricted contents: the assets are granted to every experience that uses the package.

## Planning and Scoping a Roblox Game
- Avoid: Planning content without a content unit.
- Avoid: Building volume before the style gate. Hundreds of assets in a rejected style.
- Avoid: Deleting the old version before the new one is approved.
- The 30-second, 5-minute and session loops are written in one paragraph each.
- The content unit is defined and counted; the launch set is a number.
- Shared parts (rigs, kits, materials) are identified before production.

## Player Reports and In-Game Moderation
- Avoid: Report spam -> Weight by distinct reporters and servers; cap per target
- Avoid: Moderator abuse -> Weekly log review; remove first, investigate second
- Avoid: Kicking for safety issues instead of escalating -> Moderator script: platform report first
- Platform report reachable; players told where it is
- Rule-report flow with categories, no free text, server-attached context
- Reports rate-limited, retained for a fixed window, user ids only

## Release Process and Rollbacks
- Avoid: Publishing without a pre-release grep for Studio-only features.
- Avoid: Forgetting that old servers keep running old code.
- Avoid: No kill switch on a feature that replaces old behaviour.
- No runtime-registered keyframe clips in gameplay code
- Animations are published to the experience owner
- Product and pass ids are real

## Roadmaps Milestones and Scope Control
- Avoid: Roadmap as a giant task list -> Four layers; outcomes in Next and Later
- Avoid: Milestones defined by date -> Exit criteria anyone can check
- Avoid: Single-number estimates -> Three-point estimates and a personal multiplier
- One-page vision exists and new teammates read it first.
- Roadmap in Now, Next, Later; only Now has dates.
- Each milestone has exit criteria someone else can check.

## Running a Small Studio as a Business
- Avoid: Treating one good month as a salary.
- Avoid: No reserve while paying fixed costs.
- Avoid: Owner account without two-step verification, or shared.
- Games and assets owned by a group; owner account secured; ownership recorded.
- Monthly budget in Robux and money, from three-month averages.
- Reserve covering at least three months of fixed costs before adding more.

## Safe Changes in a Shared Place
- Avoid: Ctrl+Z after a bad scripted change. It undoes other people's work too.
- Avoid: Backup folders in the place. They become the performance problem.
- Avoid: Regenerating an area to fix a detail. Everything else in that area is lost.
- No undo; originals recorded as attributes or on disk.
- Terrain snapshot before any bulk write; owner OK for area regeneration.
- One change at a time, verified and recorded.

## Scoping and Roles for Small Teams
- Avoid: Planning with raw hours instead of productive hours.
- Avoid: Estimating the first unit of a content type like the hundredth.
- Avoid: No hours for integration, testing or data safety.
- Productive hours per week written down, per person.
- Every feature estimated as a range; integration and testing added.
- Total compared with capacity; cuts decided and recorded.

## Ship a Game in 30 Days - Week-by-Week Plan for a Solo Dev
- Avoid: Building systems before the loop is fun.
- Avoid: Leaving data and receipts to week 4. These are the bugs that lose players' purchases.
- Avoid: Store page made on launch night. The icon and thumbnails are your conversion; give them a week.
- Core loop passed a stranger playtest; first reward under 60 seconds.
- Save, rejoin, shutdown and purchase tests passed in a live test place.
- All remotes validated server-side; no client-trusted currency.

## Team Create Permissions and Workflows
- Avoid: Contractor given Edit on the live universe "for the sandbox place" -> Separate sandbox experience
- Avoid: Private meshes granted to a sandbox experience -> Grants are permanent; use placeholders in sandboxes from now on
- Avoid: Drafts held for days -> Commit at end of task and end of day
- Game owned by a group once more than two friends or any contractor is involved.
- Age-check compatibility confirmed for every collaborator before they are promised Team Create access.
- Access matches the project stage table; Publish limited to two leads.

## Team Roles and Workflows
- Avoid: No ownership map. Two people "improve" the same folder in the same hour.
- Avoid: Contracts in chat, not in notes. The second half of the feature is built against a misremembered interface.
- Avoid: Play-testing in the shared session while others build.
- Roles are named, even if one person holds several.
- An ownership map exists, by path, and is kept current.
- Shared hot files have a written edit protocol.

## Template Reskin Checklist - One Codebase, New Game
- Avoid: Copying the place into the old universe "temporarily".
- Avoid: Template product IDs left in config. Purchases fail or route to the wrong game.
- Avoid: Animations owned by a different group. Characters T-pose; no error in the output for players.

## Text Chat Customization with TextChatService
- Message `Text` reads as "" with a warning; chat tags gone: `PlatformIntegratedChat` enabled: `Text`, `Translation` and…
- Some players "never answer": They cannot see each other's chat because of age groups; check a…
- Whisper or party channel delivers to players who should not chat: Custom direct channel without `CanUsersDirectChatAsync` /…
- No player text travels through remotes; all chat via `TextChatService`
- No code reads, logs or reacts to message text (except `TextChatCommand`)
- Custom chat UI is a `TextChannelWindow` with `Target` set to its `TextChannel`; commands are `TextChatCommand`s

## Voice Chat and Safety Features
- Avoid: Place max players above 100 with voice expected (Voice silently absent; players complain it is "broken")
- Avoid: Stale team access lists (Players hear the other team after switching)
- Avoid: Map-wide radio for everyone (Strangers harass across the map; report rate climbs)
- Voice adds a core experience; otherwise disabled
- Place max players at or below 100 if voice is on
- Routing restricts only; nothing creates private channels between strangers

## Working with AI Assistants in Studio
- Avoid: Trusting a confident summary. Verify with numbers.
- Avoid: Letting an assistant press Play in a shared session.
- Avoid: Using undo to fix a mistake. In a shared place it undoes other people's work.
- Edit only; Play is the owner's or tester's.
- Pre-save gate: compile, scan, size, clone-require, harness.
- Numbers over screenshots for verification.

## Working with Content Creators
- Avoid: Paying for a video without disclosure in the agreement.
- Avoid: Scripting praise or forbidding criticism.
- Avoid: Admin powers or rigged luck for a creator on camera.
- Game filmable: hide-UI mode, fast start, readable big moments, private servers
- Creator fit checked: genre, audience age, conduct
- Written agreement with disclosure, honesty, payment and guardian terms

## Working with Contractors and Revenue Splits
- Avoid: Vague acceptance criteria -> Numbered, checkable criteria
- Avoid: No review window -> Fixed window, then accepted by default
- Avoid: Unpaid change requests -> Change orders
- Statement of work with numbered, checkable acceptance criteria and a review window.
- Change orders for every addition; mirrored in the scope ledger.
- Least access: file delivery, or a sandbox experience with per-game permissions.

## Lessons learned (one live action game, built by parallel workstreams)

### Planning and scope
| Lesson | What happened |
|---|---|
| Count content before building | "2 types + 1 mini-boss per zone" became dozens of designs, which made the cost visible |
| Gate on style before volume | A generated lobby kit was swapped in live and reverted the same day as low-detail |
| Build reusable parts first | A staging map was deleted; its enemies survived because they were map-independent |
| Write pacing in player minutes | Zones shrunk to 40% and restored the same day; a stage corridor built and reverted in a day |
| Delete the old version last | A replaced lobby (a few thousand instances) had to be copied back from an older version |
| Make budgets checkable | Enemy triangle counts ran 3 to 7x the plan after a redesign (measured) |
| Decide one place vs many early | The place grew until join time and Studio speed forced a cleanup |
| Keep a pending-decisions list | About twenty open owner decisions at one point; questions stopped repeating |
| Ask the owner in batches | A 30-question sitting produced a plan that held where it was asked |

### Team and workflow
| Lesson | What happened |
|---|---|
| Own areas by instance path | Without it, one workflow archived another's work as "foreign" |
| Write contracts before splitting a feature | A stage feature split between two workstreams met without integration bugs |
| Schedule play-testing as a role | "Nothing since this date is play-tested" became a standing note |
| Keep Play mode out of a shared session | One session's Play check locked everyone out of Edit |
| Hand testers a specific checklist | Builders know what they could not check in Edit |
| Clear test flags | A forced intro and a stale test save key changed what the next tester saw |
| One style, one header, one button | Ended per-screen restyles |
| Reserve names | A clip named like a sibling RemoteEvent broke a kit's damage |
| Put admin ids in one module | Admin ids lived in six scripts |
| Use review rubrics and independent judges | A UI audit reached 10.00 over more than 80 screen views (measured) |

### Safe changes
| Lesson | What happened |
|---|---|
| Never use undo in a shared place | Undo went about 40 waypoints back and erased other sessions' work (measured) |
| Record originals as `Pre*` attributes | Zero-instance undo data; selective revert per operation |
| Snapshot terrain before bulk writes | A regeneration overwrote other work; hundreds of rock placements were unrecoverable |
| Terrain colours are global | Darkening one zone's grass changed every zone; the workaround removed grass blades |
| Never fill large areas with terrain water | A large sea stalled joining (measured) |
| Read current source before writing | Stale local copies overwrite newer work |
| Clone-require to read module state | `require` in the command bar returns a cached copy |
| Prove no references before deleting | Including dynamic names, ObjectValues and comments |
| Budget script size | Two modules crossed 200,000 characters and could not be saved (measured) |
| One change at a time | Failures stay attributable |
| Backups belong outside the place | In-place backups drove the place to 1.07M instances and 15 fps (measured) |

### Verification
| Lesson | What happened |
|---|---|
| Label every change "Edit-verified" or "play-tested" | Makes test lists and release risk visible |
| Prefer numbers to screenshots | Raycast grids, fit errors, overlap counts, deep-equal refactor checks |
| Compile, scan for use-before-definition, clone-require | Caught runtime crashes that compiled fine |
| Edit mode has blind spots | No physics, no rate emitters, no ViewportFrame animation |
| Avoid quadratic pattern searches over sources | A `[^\n]*X` search pinned a core on a long single-line module |
| Keep calls short and heavy jobs offline | About 18 parallel bake processes froze Studio for about 25 minutes (measured) |
| `ipairs` stops at the first nil | A phone page list silently skipped the armour page |
| Unbounded wait loops freeze clients | A `while true` waiting on a destroyed parent froze the UI on click |
| Report the measured effect of a tuning change | An attack-tempo change flagged its own +41% outlier |

### Pipelines and assets
| Lesson | What happened |
|---|---|
| Five stages: source, export, install, place, verify | A weapon took about 1 to 1.5 hours end to end (measured) |
| Write an id map for every upload | Prevents lost, invented or confused ids |
| Install to a library, place from the library | Reinstalls and reverts stay mechanical |
| Keep blockouts as colliders under art | Collision unchanged by art swaps (1,620-ray check, measured) |
| Separate identity from appearance | About fifty enemy looks replaced in a day, fit error 0.000 (measured) |
| Render icons from game models with a hide list | Icons stay true to what players see |
| Measure every sound's loudness; ban rejected ids | Hundreds of unmeasured ids played unlevelled (measured) |
| Importer axis conventions in code | GLBs arrive turned 180 degrees; clips needed an axis fix |
| Never trust toolbox scripts | A sandboxed copied script could not require config |

### Animation and Studio-only traps
| Lesson | What happened |
|---|---|
| Runtime-registered keyframe clips work only in Studio | Dozens of kits' weapon-part moves would not animate live |
| Publish or bake every clip before release | Hundreds of clips stayed "publish before live" for weeks |
| Keyframe instances dominate instance counts | Baking cut ReplicatedStorage from 392k to 107k (measured) |
| Preload clips when a kit loads | First use of an ability was about 5 seconds late |

### Performance and join
| Lesson | What happened |
|---|---|
| ReplicatedStorage is the join cost | Over 100k instances replicated before `game.Loaded` (measured) |
| A loading screen hides the wait; it does not shorten it | The team's own conclusion after measuring |
| Measure join time per device from the first publish | Custom analytics events for loaded, ready, play |
| Defer non-essential kits | Menu kit, armour, pets, drops moved off the join path |
| Streaming properties are Studio-only | Scripts cannot set them; a person must |
| Studio speed is team speed | 15 fps and 18 GB at 1.07M instances (measured) |
| Representation beats deletion | Buffers in attributes instead of thousands of keyframe instances |
| Cull per-enemy work off-screen | Enemy animation had distance LOD but no off-screen cull |
| Require kit code lazily | Tens of megabytes of kit source were required at client start (measured) |

### UI and phones
| Lesson | What happened |
|---|---|
| Scaling the desktop UI is not a phone layout | Text and taps shrank below usable sizes |
| Zoom-and-pan is a stopgap | Shipped for one day, retired on schedule |
| Design phone panels at one fixed height | W x 430 units; W 764 to 930 on target phones (measured) |
| Automate text, tap, gap and overlap checks | About two dozen screens, 0 overlaps at 2 phone sizes (measured) |
| Respect the top-bar inset | Elements sat half under the Roblox top bar |
| Change input for phones, not just layout | Sprint on move; bigger touch ability bar |
| Player-facing updates are headlines | Too-specific patch notes were rewritten |

### Combat, enemies and balance
| Lesson | What happened |
|---|---|
| Migrate systems zone by zone with flags | The old combat script yielded zones to the new service |
| Inventory side effects before migrating | Hit sounds vanished because the new service never fired the old remote |
| Size enemies by target height with clamps | Several global scale changes in a few days before this settled |
| Tie enemy damage to player health when health scales | 40 to 100+ hits to die before a damage floor (measured) |
| Keep entry gates clear of spawns | Probability ramp toward the next gate |
| Weighted picks must use real weights | A "1 in 3" item dropped at about 1 in 370 (measured) |
| Price upgrades in minutes of income | Survives later economy changes |
| Derive numbers from targets | Drop pacing, enemy size and progression speed churned without them |

### Release and data
| Lesson | What happened |
|---|---|
| Edit-only changes do nothing for players | "Publish to ship" on most entries for weeks |
| Kill switch every replacing feature | Old paths restorable with one flag |
| Versioned stores make wipes reversible | Three store bumps; rename back to restore |
| Keep receipts and settings outside versioned stores | Wipes never touched purchase history |
| Product ids at 0 hide the shop | Cards with id 0 were hidden for weeks |
| Old servers keep old code | Restart outdated servers after data or remote changes |
| Confirm saves succeed | Cloud saves timed out and the place reopened at an older version (measured) |

### Documentation
| Lesson | What happened |
|---|---|
| Four documents, four jobs | Map, changelog, decisions, systems notes |
| Later entries win; mark superseded ones | A 300 KB notes file stayed usable |
| Quote the owner | Decisions keep their scope and strength |
| Generate data-heavy notes from the place | Hand tables of enemies went stale |
| Every entry has a revert line | Reverts nobody can find are not reverts |
| Tooling must earn its upkeep | A knowledge graph was switched off for routine work |

### The five that matter most
If you keep only five:

1. **Never undo in a shared place; record originals instead.**
2. **Play-test on a schedule; label everything else "Edit-verified".**
3. **Keep backups and imported sources out of the place.**
4. **Measure join time and ReplicatedStorage size from the first publish.**
5. **Settle pacing targets in player minutes before rebuilding the world.**
