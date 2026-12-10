---
title: Roblox Game Design - Core Concepts Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Game Design - Core Concepts Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Accessibility Contrast
- Roblox players read UI on small phone screens, outdoors, at low brightness, on TVs across a room, and with all kinds of vision.
- Busy 3D backgrounds break any ratio. HUD text floats over a world that changes every second: sky, snow, lava.
- Colour is not contrast. Red on green can have nearly the same brightness and becomes invisible for many colour-blind players.
- Never carry meaning by colour alone. Rarity, team and status need a second cue: a shape, an icon, a label or a pattern.

## Anticipation
- In games anticipation does two jobs. For the player's own actions it adds feel, but every frame of wind-up is input delay.
- Player anticipation must be short. Rule of thumb: keep wind-up on player attacks under about 100 ms for light actions; longer…
- Anticipation can hide latency. Start the wind-up on the client the instant the player presses, and send the request at the…
- Enemy telegraphs must outlast latency plus reaction time.

## Click-Through Rate
- Discovery is a competition for attention on a small tile: an icon or thumbnail, a title and a few stats.
- CTR is only half the funnel. A misleading thumbnail can raise CTR and then lose players in the first minute, which hurts more…
- CTR depends on placement. The same icon gets a different CTR in search (players looking for it) than in a recommendation row…
- Small differences need large samples. A change from 4.0 to 4.3 percent needs many thousands of impressions per variant before…

## Core Loop
- Roblox players decide fast. Many leave within the first minute or two if nothing satisfying has happened, and the platform's discovery systems watch how long players stay and whether they return. A clear, fast, rewarding core loop is what those first minutes are made of. Most successful Roblox games have a loop the player completes for the first time within 30 to 60 seconds (rule of thumb from studying top games).
- The loop must be fun with zero upgrades.
- Every loop needs a visible "next". The player should always see the next upgrade, zone or item and roughly how far away it is.
- Feedback is part of the loop, not decoration.

## Data Schema Versioning
- Player data lives for years, and players come back after long breaks.
- Migrations run on load, forever. You cannot migrate every record in advance (there is no practical way to iterate all players'…
- Never edit a shipped migration. If migration 4 to 5 had a bug, add migration 5 to 6 that repairs it.
- Old servers meet new data. During a rolling update, an old server can load a record that a new server already upgraded.

## Dependency Injection in Luau
- Roblox code tends to reach straight for globals: `DataStoreService:GetDataStore(…)` inside the inventory module, `os.time()`…
- DI in Luau needs no framework. A function parameter is enough.
- Inject what varies or what is slow. Time, randomness, persistence, HTTP and remotes are the usual candidates.
- Defaults keep call sites simple. Accept an optional dependency table and fall back to the real services, so production code…

## Deterministic Simulation
- Determinism lets you send *seeds and inputs* instead of *state*: generate a whole dungeon on every client from one number, replay a bug from a recorded input log, or run a 2D minigame on the client and verify it on the server by replaying it. It saves bandwidth and makes tests reproducible. It also has hard limits on Roblox, and assuming determinism where it does not exist causes desync bugs.
- Use a fixed timestep. Stepping a simulation with the frame's `dt` gives different results at 30 and 60 fps.
- One `Random` object per stream. If combat and loot draw from the same generator, adding one extra combat roll shifts every…
- Sort before iterating. When iterating a dictionary matters for the result, collect keys into an array and sort them first.

## Draw Calls
- Phones are the bottleneck. A mid-range phone that draws a million triangles comfortably can stall at a few hundred unbatched draw calls (rule of thumb). Roblox batches automatically where it can: copies of the same mesh with the same material and textures can be drawn together through instancing (Roblox docs, "Improve performance", as of October 2026, describes this in general terms; exact batching rules are not documented in detail). Your job is to give the engine things it can batch.
- Unique meshes and unique textures break batching.
- Colour changes are usually cheap; texture changes are not.
- Transparency costs extra. Transparent and semi-transparent surfaces are sorted and drawn separately, often unbatched, and…

## Easing
- Real objects do not start or stop instantly, so linear motion reads as mechanical.
- "Out" means the slow part is at the end.
- Entrances and exits should not mirror. Exits are usually shorter (rule of thumb: about 70 to 80 percent of the entrance…
- Strong curves need shorter durations. Exponential and Quint Out spend most of the time in a tiny tail; at 0.5 s they feel…

## Event Bus
- Roblox games grow by adding systems that react to the same moments: a kill updates quests, achievements, analytics, a kill feed and a sound. Without a bus, the combat code ends up calling six modules directly, every new feature edits combat, and require cycles appear. A bus keeps the dependency pointing one way.
- Use a pure-Luau signal, not BindableEvents, inside one context.
- A bus is not a network. A server-side bus does not reach clients.
- Too much indirection hides flow. If everything is an event, nobody can follow what happens when a player buys an item.

## Expected Value
- Almost every reward on Roblox is random: drops, eggs, crates, spins, fishing, crits.
- EV is what the economy feels; variance is what the player feels.
- EV of what? "Value" must be one unit: coins, power, or time saved.
- Luck boosts rarely double EV. A "2x luck" that doubles the chance of the top tier only raises EV by that tier's share of the…

## Faucets and Sinks
- Roblox games run for months or years with players who play many hours a day.
- Measure per player-hour, not in total. Total coins in the world always grows with the player count.
- Faucets scale with progress unless you stop them.
- Good sinks feel like rewards. Spending on a cosmetic, an upgrade or a gamble the player chose feels good.

## Feature Flags
- Publishing a Roblox update means servers restart or migrate, and rolling back means publishing again.
- Flags must be read by the server and pushed to clients.
- Decide the bucket deterministically. For "10 percent of players", hash the UserId with the flag name so a player stays in the…
- Changes arrive at different times. Servers poll separately, so for a minute some servers have the flag on and others off.

## Frame Budget
- Roblox clients run on everything from gaming PCs to old phones that are already hot.
- Your share is far smaller than the whole budget.
- Spikes matter more than averages. A game averaging 10 ms with a 60 ms hitch every second feels worse than a steady 20 ms.
- Frame rate is not fixed at 60. Players can raise the frame cap in settings, so a PC may run at 120 or 240 fps (4 to 8 ms per…

## Hit-Stop
- Roblox combat games are crowded and fast, and most hits happen at a distance where detail is lost.
- Freeze local time, never the world. On Roblox you cannot pause the server for one player.
- Clock-timed systems drift during a stop.
- Frame rate quantises the stop. At 30 fps a 50 ms stop is one or two frames depending on timing, so light stops flicker between…

## Idempotency
- Roblox systems retry. `ProcessReceipt` is called again for the same purchase until your callback returns `PurchaseGranted`, including after server crashes and in later sessions (Roblox docs, "Developer products", as of October 2026). DataStore calls fail and get retried. Players double-click buttons, and remotes can arrive twice when a client fires them twice. Any of these turns a non-idempotent grant into duplicated currency, which is the most common way economies break.
- Idempotency needs a stable key. For purchases the key is `receiptInfo.PurchaseId`.
- The key must be saved in the same write as the effect.
- The ledger must be bounded. A list of every PurchaseId forever grows without limit.

## Input Buffering
- Players press early, especially in combos and platforming.
- The buffer window must be short enough never to surprise.
- Buffer one action, latest wins (usually).
- Some actions should not buffer. Interacting with the wrong target or opening a menu after a fight are worse than a missed press.

## Instance Count
- Instances are cheap individually and expensive in bulk.
- Invisible instances count. Welds, Attachments, empty Folders, disabled scripts, unused Values and hidden UI templates add up.
- Copies multiply everything. A tree model with 30 parts placed 500 times is 15,000 instances.
- Streaming reduces what the client holds, not what the server holds.

## Object Pooling
- Creating an instance, parenting it into the world and later destroying it costs CPU, memory churn and, on the server, replication to every client. In a fast weapon or a big particle moment that churn becomes a frame spike. Pooling turns it into a cheap property change.
- Pool on the client for visuals. Most pooled things (tracers, hit sparks, damage numbers) should exist only on the client.
- Reset everything on reuse. A pooled part keeps its old Transparency, Color, attached emitters' state and attributes.

## Onboarding Funnel
- New players arrive from discovery with low commitment and many alternatives one click away.
- Start the funnel before gameplay. "Loaded" and "first input" are steps.
- Steps must be ordered and each logged once.
- The biggest drop is not always the one to fix.

## Pity Timer
- Collection and RNG games live on rolls, eggs and drops.
- Pity changes the real odds. With a hard guarantee at 90 and a base 1 percent chance, the effective rate is noticeably higher…
- Hard pity versus soft pity. Hard pity is a guarantee at roll N.
- The counter must be saved. A pity counter held only in server memory resets when the player rejoins, which players notice and…

## Power Curve
- Roblox games, especially simulators, RPGs and tycoons, are built on visible numbers going up.
- Time to next step is the real number. Cost divided by income gives seconds to the next upgrade.
- Exponential income demands exponential costs.
- Walls are a design choice. A deliberate steepening before a rebirth or a new zone tells the player "change strategy".

## Rate Limiting
- Inbound. Remotes have no per-game rate limit you can configure.
- Outbound. Roblox limits you.
- A token bucket beats a cooldown. A cooldown ("one per 0.5 s") rejects an honest double-tap.
- Gameplay cooldowns and abuse limits are different layers.

## Replication Boundary
- Most "works in Studio, breaks live" bugs are a value on the wrong side of this line: a LocalScript sets an attribute and the server never sees it, a server script expects a client-made part to exist, a client edits a Value object and believes it saved. Knowing exactly what crosses, and in which direction, removes a whole debugging category.
- (Roblox docs, "Replication" and "Network ownership", as of October 2026.)
- Streaming changes "replicated" into "replicated if near".
- Remote arguments are copies, not references.

## Retention Cohorts
- Retention is the clearest signal of whether players like a game, and it compounds: a game that keeps more of each day's new players grows even with the same traffic. Many developers treat D1 as the headline number because it reacts fastest to changes in onboarding and the first session.
- Compare cohorts, not totals. Total daily players mixes new and returning players and moves with traffic.
- Traffic source changes the cohort. Players from a sponsored ad, a viral video or a front-page placement behave differently.
- D1 measures the first session; D7 and D30 measure the game.

## Safe Area
- Most Roblox players are on phones, and phones are where screen edges lie.
- Backgrounds should ignore the safe area; content should respect it.
- Thumb reach is a second safe area. On phones the bottom corners are easiest to reach and the top centre is hardest.
- Orientation changes the shape. A notch is on the left or right depending on which way the phone is turned.

## Server Authority
- Every client runs code the player controls.
- Authority is per piece of state, not per game.
- Authority does not mean the client waits.
- Display copies are not inputs. The client may hold a copy of prices or odds for the UI, but the server must never read those…

## Session Length
- Roblox's recommendation systems consider engagement (Recommended For You now weighs retention over 28 days), and Creator Rewards, which replaced Premium Payouts on July 24, 2025, pay for qualifying users who spend at least 10 minutes in your game (Roblox docs, as of October 2026). Longer sessions usually also mean more chances to reach the next goal and more chances to buy something. It is easy to conclude that longer is always better. It is not.
- Average hides the shape. An average of 15 minutes can be half the players leaving at 1 minute and the other half staying 29.
- Length bought with friction is fake. Long walks, slow timers and forced waits raise session length and lower satisfaction and…
- Natural stopping points help retention. A game that offers a satisfying place to stop ("quest done, come back tomorrow for the…

## Session Lock
- A player can be in two servers at once for a few seconds: teleporting between places, rejoining quickly after a crash, or joining a friend while the old server is still running `BindToClose`. Without a lock, both servers load the same data, both modify it, and whichever saves last overwrites the other. Depending on order that is lost progress or duplicated items (sell in server A, keep in server B). DataStoreService has no built-in lock (Roblox docs, as of October 2026); you build it with `UpdateAsync` or use a profile library that does.
- The lock is only as good as the write that takes it.
- Locks need expiry. A server that crashes never releases.
- Expiry has a trade-off. Too short and a slow but alive server loses its lock mid-session (a duplicate source).

## Skinning Weights
- Roblox supports skinned meshes driven by `Bone` instances, used for creatures, custom characters, layered clothing and soft props.
- Extra influences are dropped, not merged gracefully.
- Weights must sum to 1. Unnormalised weights shrink or inflate vertices when bones move.
- Joints need edge loops. No weight painting saves a joint with one edge loop at the elbow.

## Streaming Radius
- Streaming lets big worlds run on phones and makes joins faster, because a client never holds the whole map.
- The radius is a target, not a guarantee.
- Bigger radius is not "safer". It raises memory and network cost on every device.
- Model streaming modes change the unit of streaming.

## Telemetry Events
- Roblox gives you built-in channels: `AnalyticsService` has methods for economy events, progression events, funnel steps and custom events that appear in the Creator Dashboard (Roblox docs, "Analytics" and `AnalyticsService`, as of October 2026). Errors appear in the error report pages. Anything beyond that you send yourself, usually to an external service through `HttpService`, which brings privacy and rate-limit duties.
- Decide the questions first. "Log everything" produces data nobody reads.
- Names and fields are a schema. Rename an event and your charts break.
- Log on the server. Client-logged events can be forged and are lost when the client crashes.

## Texel Density
- Roblox's texture specifications page says textures up to 4096 by 4096 are supported, while the same page describes texture…
- Pick a target per asset class, not one number for everything.
- Big surfaces should tile. A 200-stud wall cannot get good density from one unique texture, even a 4K one.
- Scaling a mesh in Studio scales its density down.

## Thumbnail Contrast
- Experience icons appear tiny on phones, in rows of similar tiles, often on a dark theme.
- Test at real size. Shrink the icon to about 100 pixels wide and view it next to ten competitors' icons.
- Value contrast beats colour. Two different hues of the same brightness blur together, especially for colour-blind viewers.
- One subject, big. A character or object filling 50 to 70 percent of the frame (rule of thumb from studying top games) reads; a…

## Triangle Budget
- Roblox enforces hard limits per mesh: a MeshPart import is limited to 20,000 triangles, and UGC avatar items have their own lower limits (Roblox docs, mesh and UGC requirements, as of October 2026). Below the hard limit, the real constraint is the scene on a low-end phone, where many copies of moderately heavy meshes add up fast. Roblox also generates lower levels of detail for meshes automatically, which helps at distance but not up close.
- Budget the scene, then split it. Decide what the slowest target device can draw at once, subtract UI, characters and effects…
- Copies multiply. A 2,000-triangle bush placed 400 times is 800,000 triangles if all are visible.
- Silhouette needs triangles; flat faces do not.

## Tween vs Spring
- `TweenService` makes tweens one line, so most Roblox UI uses them for everything.
- Springs must be stepped with `dt` and stay stable at low frame rates.
- A spring's "duration" is a consequence. Designers think in seconds; expose frequency (how fast) and damping ratio (1 = no…
- Tweens on the server replicate every step.

## Variance
- Players experience variance, not averages.
- Streaks are more common than people think.
- Variance shrinks with repetition. Over N independent rolls the average's standard deviation falls with the square root of N.
- Variance is a tool for pacing. Low variance for the core income (players can plan), high variance for bonus moments (players…
