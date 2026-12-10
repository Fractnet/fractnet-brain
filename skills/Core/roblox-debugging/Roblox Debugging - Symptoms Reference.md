---
title: Roblox Debugging - Symptoms Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Debugging - Symptoms Reference

Find a bug by what you see. Grep for the words you would use ("black screen", "twice", "T-pose", "rollback"). Each line: `symptom | likely cause | fix`. Confirm the cause before changing code.

## Camera
- black screen after getting hit, teleporting or a big hitch, only a rejoin fixes it | Camera spring exploded on a long frame and writes a NaN CFrame every frame | Clamp dt, sub-step, reset on NaN and guard the camera write
- camera shake or recoil effect never shows up | Step bound before or at Camera priority, so the default camera overwrites it | Bind with BindToRenderStep at Enum.RenderPriority.Camera.Value + 1
- view keeps zooming out more and more while sprinting | FieldOfView += applied every frame | Track and replace your own FOV contribution instead of adding each frame
- camera slowly tilts up or turns a bit after every hit or dash | Additive pitch or yaw offset not undone before the camera step | Undo at Camera.Value - 1, re-apply after; offsets use translation and roll only
- FOV ends up stuck or a degree off after a while | Several systems write FieldOfView; exponential decays never reach 0 | One FOV owner summing effects; finite envelopes that end at exactly 0
- camera stuck and player cannot look around after a cutscene or death | CameraType left Scriptable; restore not hooked to Died or CharacterRemoving | Restore on every exit path, hook both events, add a watchdog
- setting the camera from a server script does nothing | The camera is client-side; server writes have no effect | Send a remote and set it on the client
- camera flips or spins when looking straight up or down | lookAt up vector parallel to the direction; Euler gimbal lock | Use an alternative up vector; keep scalar yaw and pitch state
- camera ends up inside a pillar or wall during an ultimate | No wall raycast, or arena props in the camera lane | Raycast from the eyes; keep camera lanes clear
- players feel sick or complain of nausea | Constant camera roll, shake and flashes | Rare, short, optional shake; caps and a reduced-motion setting

## Lighting, sky and rendering
- two surfaces flicker where parts overlap (z-fighting) | Coplanar faces of two parts | Offset one by 0.01 to 0.05 studs, or delete the hidden face
- fog settings do nothing | An Atmosphere in Lighting makes Fog properties ignored | Tune Atmosphere.Density and Haze, or remove the Atmosphere
- everything glows, even plain white walls | Bloom Threshold below 1 with bright surfaces | Bloom Threshold 1.5 to 2; let VFX Brightness exceed it
- screen stays blurry after closing a menu | BlurEffect not tied to the menu's lifetime | Destroy the blur in the menu's cleanup
- indoors is as bright as outdoors | GlobalShadows off, or Ambient above OutdoorAmbient | Turn shadows on; keep Ambient at or below OutdoorAmbient per channel
- metal looks like grey plastic | EnvironmentSpecularScale left at 0 | Raise EnvironmentSpecularScale toward 1 for scenes with metal
- looks great on PC, flat and muddy on phone | Look depends on shadows; phones below quality 4 have none | Build contrast from colour shifts and ambient tint; test at lowest quality
- lighting looks different from yesterday or wrong at Play start | An Edit preview left Lighting or Atmosphere changed | Snapshot and restore around every preview
- day/night or zone lighting flickers at borders | Two scripts write ClockTime, Ambient or other Lighting properties | One owner per Lighting property, blend weights
- my screen effect (blur, colour grade) shows for every player | Effect parented to Lighting from the server | Parent personal effects to CurrentCamera on the client
- image sharp in Studio, blurry on phone | Lower texture quality on low-memory devices | Expected; design for it and compare px per stud
- Lighting.Technology = Enum.Technology.Future errors from a script, and Technology no longer shows in Properties | Unified Lighting deprecated Technology (not scriptable) | Set LightingStyle and PrioritizeLightingQuality in Studio: Future = Realistic + on, ShadowMap = Soft + on, Voxel = Soft + off

## UI, text, layout and mobile
- text looks bolder or wraps differently than the design (GothamBlack) | Gotham fonts were removed and now map to Montserrat | Use Font.new or Font.fromName with a current family; re-fit text measured for Gotham
- "10" reads as "1" plus a blob, letters look filled in | UIStroke too thick closes the glyph counters | Stroke at or below 7% of text size for rounded fonts
- text flickers or lags when it pulses | Tweening UIStroke.Thickness re-renders glyph sizes every frame | Pulse a UIScale instead
- text sizes inconsistent and ignore the player's text size setting | TextScaled used everywhere | Fixed TextSize for content; reserve TextScaled
- CanvasGroup content looks blurry or pixelated | CanvasGroups render to a texture with resolution limits | Use CanvasGroups only where needed
- setting ZIndex = 100 on a button does nothing | Sibling ZIndexBehavior: the button's ancestor is under another branch | Raise the ancestor, or move the button
- popup or modal sometimes appears under the HUD | Two ScreenGuis with equal DisplayOrder; ZIndex does not cross ScreenGuis | Set explicit DisplayOrder on every ScreenGui
- chat message Text is an empty string, custom chat UI, chat tags (PrefixText), OnIncomingMessage or Player.Chatted stop working | TextChatService.PlatformIntegratedChat is Enabled (opt-in since October 2026; every game opted in February 2027 with an opt-out; only option for custom chat from May 2027) | Commands as TextChatCommand; custom chat UI as a TextChannelWindow whose Target is a TextChannel; native prefixes are planned
- players can't chat in a custom whisper or party channel, or private messages reach players who shouldn't get them (direct chat permission) | Custom direct channel without the permission check required since January 30, 2025 | Filter members with TextChatService:CanUsersDirectChatAsync and call TextChannel:SetDirectChatRequester(requester)
- check if two players can chat, or put players who can talk together in the same match or team | Pairwise checks scale badly; age groups decide who can chat | CanUsersChatAsync(fromUserId, toUserId) for one pair; TextChatService:GetChatGroupsAsync(players) for a lobby (same group ID = can chat; enable Chat & Voice Groups APIs)
- some players never see each other's chat messages | Age-based chat: an age check (facial age estimation, or ID) puts each user in under 9, 9-12, 13-15, 16-17, 18-20 or 21+, and by default a group chats only with its own group and the groups directly above and below; under-16s never with adults | Do not make gameplay depend on chat; Trusted Connections (13+) widen it
- top bar or chat covers my button | UI inside the inset area (ScreenInsets None or IgnoreGuiInset) | Keep interactive UI in the device-safe area
- clicking a button does nothing in one area | Invisible GuiObject with Active = true sits on top | Find the overlay; set Active = false on decorative frames
- clicks in the 3D world never register | Full-screen frame with Active = true sinks them | Active = false on decorative full-screen frames
- button ignores every click and tap | Interactable false, hidden ancestor, disabled ScreenGui, or off screen | Check Interactable, every ancestor's Visible and ScreenGui.Enabled
- close X button cut in half, top half not tappable | ClipsDescendants on the header or panel clips art and input | Clip only the inner content frame
- phone text is unreadably tiny | One global UIScale with no lower clamp | Give the UIScale a floor
- tweening Position of a list item does nothing | Child is positioned by a UIListLayout or grid | Animate an inner frame, never the layout slot
- panel opens then vanishes when reopened quickly | Hiding on Tween.Completed without checking state | Check Enum.PlaybackState.Completed and the current intent
- text steps and siblings jitter during a pop animation | Tweening Size for a pop | Tween a UIScale
- UI shows the value from join and never updates | Value read once in setup, never subscribed | Listen for changes while the UI is open
- UI right for the first character, wrong after respawn | Listeners bound to the old character's Humanoid | Re-bind on respawn
- menus reset every time the player respawns | ScreenGuis in StarterGui folders or with ResetOnSpawn on | ResetOnSpawn = false for persistent UI, no folders in StarterGui
- menus look fine on PC but are cut off at the screen edge on phones, with tiny text | Offset sizes with no safe-area handling or scale floor | Scale-based layout with constraints, safe-area insets and a UIScale floor
- scripted text stays in the old language after the player changes language | Translated once with a Translator; LocaleId changes are ignored | Re-translate on the translator's LocaleId change; FormatByKey with parameters
- pet name, sign or guild name shows as hashtags (####) | That is the filter's output for blocked words, or a per-viewer result shown to everyone | Expected; store the raw text, filter on show with GetNonChatStringForBroadcastAsync for public text
- every message or name comes back as an empty string | TextFilterResult:GetChatForUserAsync is deprecated and returns "" | Route chat through TextChatService; use GetNonChatStringForBroadcastAsync or GetNonChatStringForUserAsync for names and signs

## Input and controls
- custom input or menu context fights the default character controls, or code calling PlayerModule:GetControls() breaks | Default player scripts converted to the Input Action System (Workspace.PlayerScriptsUseInputActionSystem; default Enabled planned for early 2027) | Give your InputContext a higher Priority and Sink to block lower contexts; forked player scripts need StarterPlayer.CreateDefaultPlayerModule Disabled
- world clicks or attacks fire while the shop is open | Input handler ignores gameProcessedEvent | Return early when gameProcessedEvent is true
- ContextActionService action never fires | Another higher-priority binding returned Sink | Check binding priorities and return values
- gamepad player stuck when a menu opens, nothing selected | Nothing set GuiService.SelectedObject | Select the primary button when the menu opens
- gamepad selection escapes the menu into the HUD | Selection free to move anywhere selectable | GuiService:AddSelectionParent or SelectionGroup on the menu
- pressing an ability on console opens a nearby shop | ProximityPrompt default ButtonX shared with the ability | Remap every prompt's GamepadKeyCode
- Tab does not open the player list | PlayerList CoreGui disabled | Bind Tab to toggle it or your own list
- camera snaps into shift-lock when sprinting | Sprint and mouse lock both bound to Shift | Move sprint, or disable the option and provide your own lock
- character keeps attacking after alt-tab | No input End event arrived | Reset held state on WindowFocusReleased
- input handlers multiply after each respawn | Character or GUI scripts re-run; old connections leaked | Disconnect on removal; ResetOnSpawn = false for persistent UI
- "I pressed jump on the edge" | No coyote time | Coyote window on walk-offs only
- my F key does nothing during a Studio test | Studio shortcuts swallow game keys | Adjust "Respect Studio shortcuts when game has focus" or rebind
- ClickDetector does nothing on console (works on PC and phone) | Gamepad needs the centre dot on the part plus the bound ButtonR2, and nothing on screen says so | Use a ProximityPrompt for important actions, or add a visible hint

## Animation and rigs
- animation works in Studio but nothing plays on a live server | Id came from RegisterKeyframeSequence, which is Studio-only | Publish the clip, or play it with a Lua keyframe player
- animation plays for me but not in the group game | Animation asset owned by a different user or group than the experience | Re-upload or publish under the experience owner
- nothing plays on a custom rig | No Animator under the Humanoid or AnimationController | Create the Animator on the server
- some limbs never move | Pose names do not match the rig's Part1 names, or no joint | Rename parts or retarget the clip; add missing Motor6Ds
- animation plays but the character does not move | Keys only on weight-0 placeholders or the top-level root pose | Key the child joints with weight 1
- animations stop playing after many uses | 256-track limit from calling LoadAnimation per use | Cache tracks per Animator
- NPC animates for one player only | NPC clip played from a LocalScript | Play NPC tracks on the server, or drive every client from attributes
- first use of an attack animation is seconds late | Animation asset loads on first play | Preload with ContentProvider:PreloadAsync on equip; load tracks early
- right arm sticks straight out when holding a tool | Default Animate toolnone hold | Fade toolnone to about 0 or replace its id
- pose looks like a mix of two animations | Both tracks at the same priority, weights averaged | Distinct priorities or a proper crossfade
- animation stuck on its first frame | Play called every frame | Call Play only on state change
- joint spins the long way round or flips randomly | Key-to-key turn over about 120 degrees, or exactly 180 | Add an in-between key; offset 180 degree keys by 0.5
- forearm spins for one frame in the middle of a swing | Euler lerp across the 180-degree boundary | Wrapped delta, or convert to CFrame and Lerp
- T-pose or rest flash in the middle of a move | Identity keys written by a tool | Remove identity keys; QA for rest flash
- markers fire twice, double damage or double VFX | Full-body and upper-body copies of the clip both fire markers | Tag upper-body copies and skip them in listeners
- feet slide while walking | Playback rate not matched to ground speed | rate = speed / GroundSpeed, per clip
- procedural Motor6D offset has no effect | Written in PreRender or Heartbeat and overwritten by the next animation step | Write Motor6D.Transform in PreSimulation
- late joiner sees enemies in T-pose or the wrong clip | Animation state was only sent as an event | Attributes with clip name plus server start time
- death animation never plays, body falls apart | BreakJointsOnDeath left true | Set BreakJointsOnDeath = false before death
- skinned mesh crumples at shoulders and hips, fine in Blender | More than 4 bone influences per vertex | Limit Total 4, Normalize All, re-export
- blade twists inside the hand during swings | Grip correction spring active during attacks | Lock the grip during attack clips

## VFX, particles, beams and highlights
- particle effect dark in caves and grey in shade | LightInfluence 1 (Studio insert default) | Set LightInfluence 0 explicitly
- particle burst is invisible | Lifetime 0, or emitter destroyed right after Emit | Lifetime above 0; delay cleanup
- particle effect does nothing in Edit mode | Rate emission does not run in Edit | Test in Play, or temporarily emit bursts
- beam or trail shows a solid coloured slab | Texture not loaded, or invalid id | Preload; new uploads need about a minute
- beam is missing entirely | One attachment missing, same attachment twice, or not in Workspace | Two distinct attachments in Workspace
- streak across the body when a weapon trail turns on | Trail not cleared before enabling | Trail:Clear() then enable
- trail wraps the character like a sheet | Trail on through a wide sweep or the wind-up | Window the trail on markers, or crescents for sweeps over 120 degrees
- effect looks like a white blob | All additive, no dark layer, big bright sprites | Add a dark contrast layer; set brightness by area
- effect blank the first time it plays | Textures not preloaded or freshly uploaded | Preload with the owner; wait out new uploads
- VFX works in Studio, not in the live game | Built on EditableImage/EditableMesh or unapproved assets | Bake offline; check asset permissions
- sparks appear before the blade arrives after hit-stop | Plain freeze hit-stop with wall-clock VFX | Catch-up hit-stop
- new Highlights or hit flashes stop appearing | Highlight slot limit reached, often by disabled highlights | Destroy unused highlights; pool and cap them
- enemies visible through walls with an outline | Highlight DepthMode default AlwaysOnTop | Use Occluded unless intended
- glowing particle does not light the floor | LightEmission is blending, not lighting | Add one small PointLight
- attack telegraph missing on phones or low settings | Gameplay effect culled or scaled as decoration | Flag gameplay effects; simplify, never skip
- particle effect shorter or sparser than its settings, worse on phones | Lifetime capped at 20 s; Rate capped at 400/s (100/s on mobile) | Use more emitters or Emit bursts

## Audio
- sound is silent in the live game only | Experience lacks permission to the audio asset | Upload under the experience owner; test live
- first hit sound after joining is late or silent | Sound not preloaded | Preload combat sounds at spawn; pool instances
- every player hears my UI and feedback sounds | Sounds played from the server | Play feedback sounds on clients
- SoundGroup volume has no effect | Sound parented under the group but not assigned | Set Sound.SoundGroup
- distant fights audible across the whole map | Default 10,000-stud max distance | Per-category max distances
- hit sounds feel late or floaty | Sound files have 30 to 80 ms lead-ins; started on the beat | Start at beat minus peak time, or trim
- looping sound never stops and gets louder | ipairs over a cleanup list stops at a nil | track() helper that skips nil, or table.pack(...).n
- hollow, doubled sound in fast combos | Same sound overlapping itself | One voice per key per source, pitch variance
- 3D sound silent with the new Audio API | No AudioListener, or listener not wired to output | Create and wire a listener
- music stems drift out of sync | Stems started one by one or with task.delay | Play(atTime) on mixer time
- attacker hears every hit twice | Server echo of a locally predicted hit not suppressed | Per-target echo window

## Physics, movement and network ownership
- driven car stutters or jitters when ownership changes, or exploiters teleport a car they drive | Frequent ownership switches or server ownership add jitter; a client-owned car's physics and Touched events are client-controlled | Set the driver as owner once on sit, SetNetworkOwnershipAuto on exit, SetNetworkOwner(nil) only for critical parts; the server validates checkpoints, lap times, speed and position
- NPCs jitter or freeze briefly when players come close | NPC on automatic network ownership flipping between clients | SetNetworkOwner(nil) after spawn
- players get flung or launched when spawning or teleporting | Overlapping collision at the moment of spawn or teleport | Spawn above ground; check overlap with GetPartsInPart
- character slides and cannot stop | Heavy attached parts; Massless missing on accessories or weapons | Set Massless on attached visuals; check HipHeight
- character stuck in PlatformStand or a physics state after an ability | Ability did not restore Humanoid state on every exit path | Restore state on death and interruption too
- character tips over or walks oddly while holding a big prop | Welded prop became the AssemblyRootPart | Massless = true on the prop, or raise RootPriority on the root
- knockback on players is late or missing | Server applies the impulse to a client-owned character | Server decides; the owning client applies it
- character slides forever after a dash | Mover constraint never destroyed | task.delay cleanup plus cleanup on death
- LinearVelocity or other mover does nothing, no error | Mover has no attachment | Assert Attachment0 exists and is parented
- dash pushes through thin walls or launches other players | Mover with no force limit | ForceLimitsEnabled plus mass-scaled MaxForce
- SetStateEnabled has no effect on a player | Called on the server for a client-owned character | Run it on the client
- character floats above or sinks into the ground | HipHeight wrong after scaling or a custom rig | Recompute HipHeight from the rest model
- NPC freezes on a blocked waypoint | Waiting on MoveToFinished forever | Per-waypoint timeout
- pathfinding returns NoPath | Goal inside a part, or the player's root while jumping | Project the goal down onto the floor
- PhysicsService collision group calls show deprecation warnings | Collision groups moved to WorldRoot (September 2026); old calls forward to Workspace | Call RegisterCollisionGroup and CollisionGroupSetCollidable on workspace or the WorldModel
- zone exit is detected late or never | TouchEnded used for zone exits | Spatial queries on a timer or server region checks

## Combat and hitboxes
- hitscan raycast almost never hits, even point-blank | Direction passed as a unit vector: the direction's length is the ray's length, so .Unit casts 1 stud | Pass (target - origin) or dir * range (max ray length 15,000 studs) and check the result for nil
- sword hits randomly miss or hit twice | Touched-based sword hitbox | Spatial query at the swing's hit time
- one swing deals 15x damage on R15 characters | Damage applied per part hit | Dedupe by character model per swing
- hits register late on the server | Server waits the full hit time after receipt | Subtract clamped one-way latency
- "it hit me outside the circle" | Telegraph and hit shapes differ | One shared shape module
- hits land before or after the blade visually | Animation retimed, hit data not | Test that data hit time equals the marker time
- hits feel like they land at the end of the animation | Feedback waits for a server round trip | Play hit feel locally at the contact frame
- damage numbers change after appearing | Damage numbers predicted locally | Show numbers only from the server
- shields block swings but not abilities | Several separate damage paths | One damage core with one hurt function
- clicks get eaten in a combo | Early presses dropped | One-press buffer of 0.1 to 0.2 s
- attacks animate but do nothing on bad Wi-Fi | Strict server cooldown vs jittered arrival | Grace and rolling-rate checks
- player frozen forever after an error | Unfreeze depended on a delayed callback | Freeze end timestamp that expires by itself
- slows get stuck or wrong WalkSpeed restored | Effects write WalkSpeed or Health directly | Modifiers plus one owner that recomputes
- enemy keeps attacking through stun | Interrupts duplicated per state, one forgot stagger | Global transitions in a parent state
- bullets miss or tunnel through walls | Unanchored part plus Touched used for bullets | Simulated point with swept casts
- punches or hits feel weak and floaty, nothing seems to connect | No hit-stop, shake or reaction driven by hit strength | Hit-stop and screen shake scaled by one hit-strength value, plus hit reactions

## Remotes, networking and replication
- server threads hang forever on InvokeClient | Malicious or crashed client never returns | Use an event plus a reply event with a timeout
- effects get stuck on because the "stop" never arrived | Unreliable remote used for state changes | Reliable remote or attribute for state
- unreliable remote messages silently vanish | Payload over 1,000 bytes is dropped | Smaller payloads or a reliable remote
- remote or click handler fires twice, two objects react to one event | Class created twice; old one never destroyed | Destroy method that disconnects everything
- one-shot handler runs twice | Connect plus self-disconnect under Deferred events | Use Once
- my change works for me but reverts on rejoin, others see old values | Client changed leaderstats or an attribute locally | Send a request; the server changes it
- effects out of sync by seconds between players | Timers built on os.clock() across client and server | Use workspace:GetServerTimeNow()
- late joiners see the wrong state | State sent as one-off events | Attributes or properties set by the server
- remote handler errors because children are not there yet | Handler assumes children have replicated | Pass the data in the remote or react to ChildAdded
- entities flicker in and out at range | Single interest radius | Enter and leave hysteresis
- private values visible on other players' clients | Data stored as attributes on the character or Player | PlayerGui holder or FireClient to the owner
- server and client "share" a module table but values differ | Each side runs its own copy of the module | Use remotes or attributes
- methods missing on an object after sending it to the client | Metatables dropped through remotes | Send plain data; rebuild objects client-side
- exploiter fires a remote thousands of times a second to farm money | No per-player rate limit or argument validation | One guard per remote: rate limit first, then type, range and NaN checks
- party or friends in the lobby get split across different match servers | One TeleportAsync moves only players in this server; no shared reservation | Generate one ReservedServerId (GUID) per party, share it server-side, teleport the group together
- ReserveServerAsync, ReservedServerAccessCode or ShouldReserveServer shows as deprecated, or how to teleport a party to a reserved server now | Reserved servers moved to developer-generated IDs (docs October 29, 2026) | TeleportOptions.ReservedServerId = HttpService:GenerateGUID(false), then TeleportAsync; the first teleport creates the server, reusing the ID joins it; VIP servers use VipServerId
- TeleportPartyAsync, TeleportToPlaceInstance or client TeleportService:Teleport marked deprecated | All deprecated in favour of server-side TeleportAsync (docs August 2026) | Client fires a remote; server validates and calls TeleportAsync with TeleportOptions
- aim or movement stream makes the same player's hits and purchases arrive late | Every RemoteEvent from one client shares about 500 calls per second; a per-frame stream uses it up | Move the stream to an UnreliableRemoteEvent (separate pool) at 10 to 20 Hz; keep hits and purchases reliable
- position or value read back from a buffer is slightly different from what was written | f32 fields keep less precision than a Luau number | Compare with a tolerance, or writef64 where exact values matter
- HttpService requests start failing on busy servers | Over 500 external requests per minute per server (Open Cloud calls have a separate 2500/min) | Batch and queue analytics; keys from HttpService:GetSecret; check Success and StatusCode
- cross-server messages go missing when many servers publish to one topic | Over the 40 + 80 x servers per minute received-per-topic limit, or a message over 1 kB | Shard topics; send ids, not payloads

## DataStores, data loss and dupes
- player's whole save replaced by defaults, data lost on rejoin | A nil load after an error treated as a new player | Distinguish "no data" from "call failed"; kick or retry
- progress rolled back by minutes or hours | Save never reached the store, or a stale overwrite | Read that key's version history
- occasional rollbacks and duplicated items after server hops, teleports or quick rejoins | GetAsync then SetAsync for player data, no session lock | Load and lock in one UpdateAsync (job id plus timestamp); lock expires and is refreshed by autosave; every save checks ownership; leave-save releases it; BindToClose saves in parallel
- player cannot load after a server crash, works a few minutes later | Stuck session lease | Read the lease; never clear it by hand while the owner may live
- save looks like it failed when checked right after | GetAsync 4 second cache | Re-read with UseCache = false
- saves take 10 to 30 s then error 301 to 306 | Throttling and a full request queue | Buffer in memory and autosave; log budgets; no instant retries
- DataStore errors ending in GameServerThrottled or ExperienceThrottled | Over this server's per-type limit, or over the experience budget shared with Open Cloud | Back off with jitter; raise the server limit with SetRateLimitForRequestType at startup; throttle Open Cloud jobs
- save fails with 104 CantStoreValue | Vector3 or CFrame saved directly | Save plain numbers instead of Roblox types
- "Callbacks cannot yield" error when saving | Yield inside the UpdateAsync transform | Compute everything before calling UpdateAsync
- Studio test sessions overwrite real player saves | Studio API access on the live game with no guard | Separate test experience, or a Studio-only test key
- last players lose progress when the server shuts down or updates | No BindToClose, or saving one by one inside it; PlayerRemoving saves cut off at shutdown | BindToClose saves everyone in parallel, each DataStore call in pcall with retry, and yields until all finish (skip it in Studio with RunService:IsStudio())
- data bleeds between players, new players edit each other's data | One shared DEFAULT table | Return a fresh default table for every player
- items duplicated after trades or crashes | Missing lease or fencing, or a trade race | Version history and audit log; server-owned trades with immediate saves
- items duplicated by spamming a button | Yield between check and write in the handler | Mark state before yielding; synchronous commit
- data reset did nothing for an online player | Session save wrote the old data back | Kick, wait for lock release, then remove
- data restore gets overwritten | Restored with SetAsync while the player was online | Restore only while the player is offline and unlocked
- one player's saves throttle while the server's request budget looks fine | Per-key write throughput (4 MB per minute, rounded up per KB) exceeded by a large profile | Save less often or shrink the profile
- MemoryStore SetAsync or AddAsync errors on the expiration argument | Expiration above 3,888,000 s (45 days) | Clamp expirations to 45 days

## Monetization and receipts
- player paid Robux but got nothing | PurchaseGranted returned before saving, or profile failed to load | Save first, then return PurchaseGranted; never grant into an unloaded profile
- one system's developer products never grant | Two scripts assign ProcessReceipt; only the last wins | One owner script that dispatches by product
- purchase granted twice | Grant without checking PurchaseId, or receipt records removed | Save the PurchaseId with the grant; never touch receipt stores
- BindReceiptHandler errors when a second script registers | A handler already exists for that receipt type and product ID, or a second catch-all | One filtered handler per product, one catch-all per receipt type
- ProcessReceipt stops firing for some products after adding BindReceiptHandler | Bound handlers take precedence; only unmatched developer product receipts fall through | Move those products' grants into the bound handler, or filter it to its own product IDs
- items granted to players who cancelled the prompt | Granting in PromptProductPurchaseFinished | Grant in ProcessReceipt only
- Store-tab purchase stuck until the player rejoins | NotProcessedYet returned while the profile was still loading | Wait for the profile to load before answering
- shown price is wrong for some players | Hard-coded prices ignore regional, test and Plus pricing | Look prices up with GetProductInfoAsync
- game pass perk missing after respawn | Character-based pass benefits not reapplied | Reapply benefits on every spawn
- shown odds do not add up to 100% | Tier odds shown instead of final outcomes | Flatten tiers into item odds
- displayed odds do not match what players roll | Display table separate from the roll table | One source of truth; roll from the flattened table
- Creator Rewards Daily Engagement pays less than expected | Only Active Spenders count (USD 9.99+ qualifying purchases in 60 days, not new or reactivated) who play 10+ minutes, with your game among the first 3 they launch that day | 5 Robux per qualifying user per day; grow retained spenders
- Creator Rewards Audience Expansion pays nothing for players you brought in | The user must be new or reactivated, join via your Share Link (or first session that day via direct link or search) and play 10+ minutes; game averages 100+ DAU; owner ID-verified | Pays 35% of that user's first USD 100 of qualifying purchases in their first 60 days, held 60 days
- US 18+ DevEx rate (0.0054 USD per Robux) missing from some revenue | It counts only spend by age-checked 18+ US buyers on passes, developer products, subscriptions, private servers and Paid Access, in games meeting the R15 avatar rule; avatar items never qualify | Check eligibility in the Creator Dashboard; the standard rate is 0.0038
- analytics revenue disagrees with payouts | Revenue computed from config prices | Use receipt amounts (CurrencySpent)
- Robux coin pack must still grant if the player leaves or the server crashes mid-purchase | Granting outside ProcessReceipt, or returning PurchaseGranted before saving | Grant and save inside ProcessReceipt; return NotProcessedYet while the player is not in the server; PurchaseGranted only after the save
- PromptPremiumPurchase or Player.MembershipType marked deprecated, Premium perks miss Roblox Plus members | Premium replaced by Roblox Plus (April 2026) | PromptRobloxSubscriptionPurchase(player) for the upsell, Player.HasRobloxSubscription for the check
- selling a crate or loot box for Robux with random rewards | Paid random items need disclosed odds | Show final-outcome odds before purchase, from the same table the server rolls
- players go too long without a rare drop and want a bad-luck guarantee | Independent rolls with no pity counter | Pity counter kept with the drop table and saved per player
- purchase not granted until the player rejoins or buys again | ProcessReceipt returned NotProcessedYet (player absent or save failed); Roblox re-sends only on rejoin or the next purchase | Keep it pending; grant idempotently by PurchaseId when the receipt returns

## Performance, memory and lag
- lag that grows over hours of uptime | Leak: per-player tables or connections never cleaned up | Measure a memory slope after warm-up; explicit teardown on PlayerRemoving
- memory grows every round or every spawn | Short-lived object connected to a long-lived signal | Disconnect on teardown; cleanup bag
- memory not freed after removing UI or objects | Parent = nil with live connections | Call Destroy instead
- periodic hitches with nothing obvious happening | Garbage collection from per-frame allocations | Reuse tables; fewer closures and threads
- hitch every few seconds in long fights | Effects cloned and destroyed per hit | Pools with a cap
- frame cost grows with the number of objects | One connection or Heartbeat per object | One shared loop over a set
- server spikes every few frames with many NPCs | All NPC brains think every frame on the same frame | 10 Hz brains, distance gating, staggering
- fine alone, lags in a full server | No onlooker share or global VFX cap | Governor with a global cap; onlookers at half or less
- FPS dies when looking at foliage | Overlapping alpha cards, DoubleSided transparency | Modelled clumps, opaque styles, fewer overlaps
- low triangle count but still slow | Draw calls from unique meshes and textures | Reuse meshes; clone in Studio, do not re-import
- frame spikes when many animated NPCs are on screen | Every rig updates every frame | Distance and screen animation LOD
- very long join times | Hundreds of thousands of Pose instances in ReplicatedStorage | Thin, stub and publish clips
- game smooth at first, laggy after 15 minutes on phones | Thermal throttling | Quality governor all session; test after 15 to 20 minutes
- memory looks huge in Studio | Studio numbers include Studio itself | Measure on the real device
- lag scales with player count | Large attributes on Player rewritten often | Owner-only containers, deltas, lower frequency
- game hitches or frame spikes every few seconds and you can't tell which script | Guessing instead of measuring | Capture 30 to 90 frames in the MicroProfiler on the affected device and find the family

## Scripts, errors and load order
- "Infinite yield possible" warning | Wrong name, never created, streamed out, or server-only | Fix the path; pass a timeout; shared things in ReplicatedStorage
- WaitForChild waits forever after respawn | Waiting on the old character or GUI | Re-acquire the parent on respawn
- first player in Studio gets nothing on join | PlayerAdded connected without looping existing players | Handle players already present as well
- edits to a module have no effect in a test | Cached require in the same VM or the command bar | Clone the ModuleScript and require the clone; restart the test
- "Unable to assign property Source" | Script source over the 200,000-character cap | Split into child modules
- script refuses to compile after adding one line | 200 active locals in the main chunk | Split into modules or group locals in tables
- "attempt to call a nil value (global)" on a rare path | Local function used above its declaration | Reorder or forward-declare
- every button prints the same name | Shared outer loop variable captured | Per-iteration local
- AwardBadge, GetProductInfo, LoadCharacter, PlayerOwnsAsset or IsInGroup warning: deprecated (Script Analysis) | 46 yielding methods renamed with Async on January 14, 2026; old names still work | Use the same name + Async (AwardBadgeAsync, GetProductInfoAsync, LoadCharacterAsync) in pcall; group rank via GroupService:GetRolesInGroupAsync
- LocalScript does nothing | LocalScript placed in Workspace or ReplicatedStorage | Put it in a Starter container, or use a Client RunContext Script
- client code runs twice | Client-context Script inside a Starter container | Use a LocalScript there, or move it to ReplicatedStorage
- pcall returned true but an error still printed | Error happened in a spawned thread or handler | Report back from the thread
- output flooded with dozens of errors | Later errors are consequences of the first | Fix the first error, not the latest
- part disappears or flies to huge coordinates | NaN from .Unit of a zero vector or divide by zero | Guard magnitude; validate inputs
- methods missing on a table received through a BindableEvent or BindableFunction, or a script hangs at require or Invoke | Bindable arguments are copied (metatable dropped); cyclic require or Invoke with no handler yields forever | Share objects through a required ModuleScript; keep requires one-directional
- SetAttribute throws on a name that looks fine | Space or symbol in the name, over 100 characters, or an RBX prefix | Letters, digits and . - / _ only
- coin or pickup awards several times from one step | Touched fires once per body part with no debounce | Set a taken flag before awarding; map the part to a player and ignore non-characters

## Studio, tooling, plugins and MCP agents
- AI client cannot see Studio's built-in MCP server | Server not enabled, or client not restarted | Assistant > ... > Manage MCP Servers > Enable Studio as MCP server; it runs locally over stdio and every tool call takes a studio_id
- Studio frozen for minutes during a script search | Leading [^\n]* or .- patterns in gmatch over big sources | Plain find first, or split into lines
- Studio unresponsive during bulk edits | Long job with no yielding | task.wait() every ~50 ms; paged jobs
- hours of edits vanished | Worked in an AutoRecovery copy | Check game.PlaceId before working
- a fix disappears after another agent's change | Two agents writing one module | Single owner per area
- agent edits silently revert recent work | Edit based on a stale read | Fresh read and a changed-since-read check
- screenshot comes back black | Edit-mode captures are black when Studio is not focused | Never accept a black screenshot as evidence; check numbers
- MCP tools fail or hit the wrong Studio after a restart | Cached studio_id; the id changes on every restart | Call list_roblox_studios first each session
- MCP server does not show up after editing the config | Host not restarted | Restart the host, and Studio
- plugin actions fire twice after a reload | Plugin connections never cleaned | One Janitor cleaned on Unloading
- plugin cannot record undo again until reload | Recording never finished on an error path | Cancel the recording on every failure path
- teammates' work rolled back after pressing undo | Undo in a shared Team Create session | Snapshots instead of undo
- Rojo deleted the hand-built map on connect | $path on Workspace without ignoring unknown instances | Map code containers only, or $ignoreUnknownInstances: true
- every Studio test feels laggy | Network emulation left on | Zero it after network tests
- tuned values lost when pressing Stop | Values tuned during a play test | Copy, Stop, paste; or tune attributes in Edit

## Building, importing and modelling
- model 100x too big or too small after FBX import from Blender | FBX exported at default settings (unit-scale mismatch), or several scale fixes stacked | Apply Scalings: FBX Unit Scale with all other scales 1.0 (alternatives: export scale 0.01 or scene Unit Scale 0.01, one method only); GLB needs none
- Mirror or Bevel modifiers missing after GLB import: half the mesh, sharp edges | glTF Apply Modifiers is off by default | Turn on Apply Modifiers: Armature is skipped so skinning survives, but shape keys are not exported
- model faces backwards after GLB import | Front modelled toward +Y in Blender | Model the front toward -Y
- holes or black faces in Studio, fine in Blender | Flipped normals hidden by Blender's back-face rendering | Face Orientation overlay; Recalculate Outside
- rotated, skewed parts or wrong pivots after import | Unapplied transforms | Apply rotation and scale before export
- one prop imports as dozens of MeshParts | Several material slots on one object | One material per mesh; atlas or trim sheet
- mesh import fails or is rejected | Mesh over 20,000 triangles | Split by material or part, or decimate
- dents look like bumps, lighting looks inverted | DirectX normal map | Flip the green channel to OpenGL
- some pieces look blurry next to sharp ones | Inconsistent texel density | Checker texture, shared density target
- changing Material on a MeshPart does nothing | TextureID wins over Material | Clear TextureID first
- changing CollisionFidelity by script does nothing | Cannot change it on a loaded part | Properties window, or CreateMeshPartAsync
- players snag and jitter walking on mesh floors | Visual mesh used as the floor collider | Primitive box colliders
- ground raycasts hit props, props stacked on props | Decoration blocks queries; exclude-list ground cast | CanQuery false on decoration; include-list ground casts
- assets will not load in the group game | Uploaded under the wrong creator | Upload under the experience owner
- terrain turned bright purple | Custom terrain material deleted while still in use | Replace it first, then delete
- recolouring grass in one area changes the whole place | Terrain material colours are global | Use a different material
- weapon held at the wrong point | Origin at the pommel or bounding-box centre | Origin at the grip centre

## Streaming and loading
- long join times and high client memory on mobile, StreamingEnabled off | The whole world replicates at join | StreamingEnabled on (default for new places); keep StreamingMinRadius 64 and StreamingTargetRadius 1024, ModelStreamingBehavior Improved, StreamOutBehavior Opportunistic; Atomic for models that must arrive whole, Persistent sparingly; client scripts use WaitForChild or PersistentLoaded
- "attempt to index nil" in a LocalScript on join | Direct indexing into Workspace with streaming on | WaitForChild with timeout, Atomic models, tags
- player falls through the floor after a teleport | Destination not streamed in yet | RequestStreamAroundAsync before moving
- interactable only works after walking near it twice | Setup ran once at start and missed late arrivals | Use the tag added signal
- effects keep playing on objects far away | References to streamed-out parts never cleaned | Tag removed signal and AncestryChanged
- memory keeps growing on phones with streaming | LowMemory never streams out until pressure | StreamOutBehavior Opportunistic
- world pops in when turning around | StreamingTargetRadius too small for the view | Raise the target radius, or hide edges with fog and LOD
- half-built buildings pop in | Nonatomic building models | ModelStreamingMode Atomic
- MeshPart RenderFidelity Precise is ignored; meshes still lose detail at a distance in the published game | Workspace.MeshStreamingAndImprovedLoDs is Enabled (cloud LoDs and mesh streaming), which ignores RenderFidelity | Check that Workspace property first; budget triangles at the source
- loading screen never goes away for some players | WaitForChild without timeout on a streamed instance | Timeouts plus a watchdog
- other players hang frozen in mid-air after spawning | Their client has not started simulating yet | Expected; spawn on the ground, optional cosmetic fade
- players stuck after a join fix | Server anchored roots and missed the unanchor | Never anchor to hide join poses

## Security and exploits
- exploiters one-shot bosses | Client computes damage and sends it | Server computes damage from server-side stats
- exploiters read anti-cheat thresholds, odds or prices | Server modules or secrets in ReplicatedStorage | Move them to ServerScriptService or ServerStorage
- exploiters place items anywhere or pass range checks | NaN passes every comparison | Check x == x and integers
- remote amount (gold, trade offer, bet, price) passes a typeof number check and range check but is NaN or inf | NaN is type "number" and every comparison with it is false | math.isfinite(x) before range checks against server-held values; treat every remote argument after the Player as attacker-controlled
- players buy shop items for free or with someone else's coins | Price, balance or player id read from the remote payload | Send only an item id; the caller is OnServerEvent's first argument; the server reads price and balance, then updates the UI with FireClient or an attribute (never InvokeClient)
- a remote lets someone pay or hurt any player | Payload userId used as identity | Use the injected sender player
- remote spam becomes server CPU load | Expensive lookup before the rate limit | Rate limit first
- honest players kicked on bad connections | Kicking on a single violation | Suspicion scores and a consequence ladder
- players flagged for speed after the game teleports them | Server moves have no exemption | Route every server move through one helper
- wall-climbing exploits | FloorMaterial used as "grounded" | Verify with a server raycast
- other clients spammed or crashed by relayed effects | Raw client arguments relayed with FireAllClients | Validate, rate-limit, relay server-built values
- backdoor or spam appeared after inserting a free model | Toolbox model inserted into the live place | Scratch place first; read every script
- key gameplay item moved across the map by an attacker | Unowned prop on automatic network ownership | Server ownership or anchoring
- debug or admin remotes abused in live servers | Debug remotes left in production | Studio gate plus allowlist, or remove them
- players flying, speeding or noclipping through the map | Server never checks client-owned movement | Server movement checks with conservative thresholds and exemptions for server moves

## Publishing and live issues
- works in Studio, broken in the live game | Real latency, devices, asset permissions, streaming and teleports differ live | Find the server and moment; check load-order races
- game not available to Roblox Kids (5-8) or Roblox Select (9-15) accounts, only 16+ players can join | All-ages requirements not met: Kids allows only Minimal or Mild labels, Select up to Moderate; creator ID-verified with 2SV plus Roblox Plus or Premium (2+ months) or the refundable per-game fee; game still in its 16+ trial evaluation; social hangouts, sensitive-issue and free-form drawing games excluded by default | Check the Audience Reach dashboard and the current requirements page
- players never see my change | Save treated as Publish | Publish, then restart servers when needed
- players on mixed versions for hours after an update | Old servers keep running the old version | Restart outdated servers
- old servers write data in the old format | Data format change shipped without restarting servers | Restart outdated servers; migrations tolerant both ways
- publish overwrote the wrong place | Plain Publish used when changing the start place | Publish As and choose the current start place
- live players get test behaviour | Test flags left on | IsStudio guard on every flag; boot warning
- badge never awarded although the server code runs | Badge disabled, already owned, player left, or place outside the badge's experience | Check GetBadgeInfoAsync IsEnabled and ownership in pcall; award from the server while the player is present
- teleports fail when testing in Studio | Teleports are unsupported in Studio | Publish and test live
- Discord link or social handles no longer show in game, AllowedExternalLinkReferences is always empty | In-game social links ended early 2026; the field is legacy | Put links on the game page (shown to age-checked 16+); in game say "see our game page"
- live bug reports cannot be matched to a server | No job id or version in logs | Log JobId and place version
- error report fragments into thousands of unique errors | Error messages contain ids and numbers | Normalise numbers, ids and quotes before reporting

## Animation troubleshooting (symptom | cause | confirm | fix)

### A. Nothing plays
- A1 | Works in Studio, nothing on a live server | Id came from `RegisterKeyframeSequence` (Studio-only) | `track.Animation.AnimationId` is a hash or `active://` | Publish, or play the KS with a Lua player (Lua Keyframe Player)
- A2 | Works in your place, not in the game | Asset owned by a different user or group than the experience | Client output shows a failed asset load | Re-upload under the experience owner (Animation Asset Permissions and Groups)
- A3 | Nothing plays on a custom rig | No `Animator` under the Humanoid or AnimationController | `FindFirstChildOfClass("Animator")` is nil | Create the Animator on the server
- A4 | `LoadAnimation` errors | Rig not under Workspace (or a WorldModel) | Error mentions the clip provider | Parent the rig to Workspace first
- A5 | Some limbs never move | Pose names do not match `Part1` names on this rig | Compare the KS dump with the joint list | Rename parts or retarget the clip (Retargeting Animations Between Rigs)
- A6 | Limb never moves, names match | That part has no joint (welded or unjointed) | No Motor6D/AnimationConstraint with that `Part1` | Add the joint; clip keys for missing joints are inert
- A7 | Clip plays on R15, nothing on R6 (or reverse) | Clip authored for the other rig type | Pose names (`Torso` vs `UpperTorso`) | Author per rig type
- A8 | `track.Length` stays 0 | Not loaded: wrong owner, deleted asset, Studio-only id live | `Length` after 3 s | See A1, A2
- A9 | Freshly registered KS plays nothing in Studio | Registration not loaded yet | `Length == 0` right after `LoadAnimation` | Wait for `Length > 0`, then play (Testing Animations in Studio)
- A10 | Track exists, plays, rig does not move | Every key is on weight-0 placeholders, or the top-level root pose | KS dump shows no weighted poses below the root | Key child joints with weight 1
- A11 | Stubbed clip plays nothing in the real Animator | Stub has no Poses; data lives in an attribute | KS has only named/marker keyframes, no Poses | Play through the Lua player, or restore the original (Baked Clip Stubs and Archiving)
- A12 | Nothing plays after many uses | 256-track warning: `LoadAnimation` per use | GPAT or output warning | Cache tracks per Animator
- A13 | NPC animates for one player only | Played from a LocalScript | Other client and server see nothing | Play NPC tracks on the server, or drive every client from attributes (Enemy Animation State Protocol)
- A14 | Character clip played by the server is jittery or missing for the owner | Owner's client also plays tracks and overrides | GPAT on the owner | Play character clips from the owning client
- A15 | Plays in Play mode, nothing in Edit | Edit has no animation step and no physics | n/a | Use `StepAnimations` from the command bar or a plugin
- A16 | Edit preview: `Transform` changes, parts do not move | `Transform` does not move parts without simulation | Parts' `CFrame` unchanged | Compute FK and pose anchored copies, or test in Play
- A17 | Whole kit stops working after adding a clip | Clip name shadows a child the code looks up (`Origin`, `FX`) | Print `ClassName` of the found child | Rename the clip; keep clips in a subfolder
- A18 | Weapon part clips never play live | Weapon rig clips registered via KSP | Same as A1 | Lua rig player or published `<Clip>Id` (Weapon Rig Player)

### B. Plays, but late, cut short or overridden
- B1 | First use seconds late, later uses fine | Asset loads on first play | `AnimationPlayed` log on time, `Length` 0 | Preload on equip with `ContentProvider:PreloadAsync`; load tracks early
- B2 | Plays but a limb is held elsewhere | Higher-priority track keys that joint | Solo the track | Lower the other layer, or remove its keys on that joint
- B3 | Right arm sticks straight out with a Tool | Default Animate `toolnone` hold | GPAT shows `toolnone` | Fade it to about 0 or replace its id (The Default Animate Script)
- B4 | Attack plays but legs keep running | Attack clip does not key the legs (by design or by accident) | KS dump | Intended for upper-body moves; key legs if full-body
- B5 | Pose is a mix of two clips | Same priority, weights averaged | GPAT shows both at one priority | Distinct priorities or a proper crossfade
- B6 | Half-T-pose when a layer is at partial weight | Lowest layer blends toward rest | Nothing below keys the joint | Keep a full-weight base layer under partial layers
- B7 | Clip restarts every frame, frozen at frame 0 | `Play` called every frame | `TimePosition` stuck near 0 | Call `Play` only on state change
- B8 | Clip frozen mid-move | Hit-stop set speed 0 and never restored, or speed from `Length` 0 | `Speed` is 0 in GPAT | Token-based hit-stop restore; compute speed after load
- B9 | Clip stops early without anyone calling Stop | Another system's "stop all tracks" helper | `Stopped` fires; search `:Stop(` | Stop by name or by owner only
- B10 | Clip stops but keeps moving for a moment | `Stop` fade continues time | Expected (measured) | Use a shorter fade; do cleanup on `Ended`
- B11 | Clip ends then slides back to idle | One-shot end holds then fades over 0.3 s (measured) | Last frame far from idle | End clips within about 75 degrees of the idle
- B12 | Turning `Looped` off does nothing for a while | Applies at the next loop | Docs | `Stop` the track instead
- B13 | Setting `TimePosition` is ignored | Set before `Play` | Docs | `Play` first, then set it
- B14 | `AdjustWeight` after `Stop` does nothing | Docs: needs `Play` again | n/a | Use `AdjustWeight(0)` to hide, not `Stop`
- B15 | Equip flourish cut instantly | A carry layer at Action2 or higher cancels it | Flourish cancel rule fires | Carry at Action; flourishes at Action2
- B16 | Speed fit to a window is wrong | `AdjustSpeed(Length / window)` while `Length` was 0 | Speed is 0 or inf | Wait for load first
- B17 | Ability waits a beat before reacting | Code waits `task.wait(x)` instead of the marker | Timing log | Drive from `GetMarkerReachedSignal`

### C. Wrong-looking motion
- C1 | Joint spins the long way or flips | Key-to-key turn over about 120 degrees | KS dump angles | Add an in-between key (the reference pipeline caps segments at 120)
- C2 | Joint randomly flips one way or the other | Exactly 180 degree key | Dump shows 180.0 | Split or offset by 0.5 degrees
- C3 | Easing feels backwards | Legacy `Cubic` | Dump shows `Cubic` | Use `CubicV2`
- C4 | Easing on the wrong span | Easing placed on the destination key | Dump | Easing belongs on the key that starts the span
- C5 | Big turns differ from Blender or Moon previews | Animator blends rotation vectors, previews slerp | A/B diff | Smaller key gaps; predict with the Animator model
- C6 | Constant key behaves unlike expected | Constant In/Out/InOut differ (measured) | Test each | Pick one direction and verify (Open Questions)
- C7 | T-pose or rest flash mid-move | Identity keys written by a tool | Arm joints pass near 0 degrees between strong poses | Remove identity keys; QA "rest flash"
- C8 | Pose pops when one clip hands to the next | Clip's last pose far from the next clip's first | Compare end/start poses | End near the idle (75 deg), start within 90
- C9 | Arms pass through the torso | Authored pose or solver chose an elbow inside the body | Filmstrip; arm QA | Re-solve with clearance (Pipeline - Arm IK Baking and QA)
- C10 | Elbow flips between frames | Solver changed elbow swivel branch | QA "elbow swivel flip" over 30 deg/frame | Temporal smoothing (Viterbi) over the clip
- C11 | Wrist snaps | Wrist turned over 30 degrees in one 60 Hz frame | QA metric | Spread over frames; let the arm aim the blade
- C12 | Blade goes through the body | Long pommel or hand too close to the torso | Model the 20% of blade behind the grip | Keep the hand further out; push grips out of body boxes
- C13 | Shoulder looks dislocated | Translation over 0.05 studs on an arm joint | Dump shows positions on arm poses | Arm keys rotation-only
- C14 | "Chicken wing" elbow | Elbow raised high while hand hangs below | QA chicken-wing metric | Prefer elbow down/out/back (Elbow Poles Swivel and Joint Limits)
- C15 | Hits feel weightless | Linear spans, no anticipation or settle | QA "linear spans" | Ease wind-ups In and strikes Out, add settle (Combat Animation Craft)
- C16 | Motion is mushy at speed | Too few keys on a fast arc; rotation-vector chords cut corners | Hand path corners | Denser in-betweens on strikes (0.045 s spacing used)
- C17 | Markers fire twice | Full-body and upper-body copy both playing | Two tracks in GPAT | Ignore upper-body duplicates in listeners
- C18 | Marker never fires | Marker on a keyframe a tool dropped, or name typo | KS dump markers | Tools must keep marker keyframes; compare names exactly
- C19 | Marker fires on the wrong machine | Listener only on one side | Log on owner and observer | Listen on every client that needs the FX

### D. Feet, ground and scale
- D1 | Feet slide while walking | Playback rate not matched to ground speed | Measure slip | `rate = speed / GroundSpeed`; per-clip GroundSpeed (Locomotion Systems)
- D2 | Feet slide only at sprint | Rate clamp (1.5x) below what sprint needs | Speed / GroundSpeed exceeds the clamp | Separate run clip with a longer stride, or foot IK
- D3 | Feet hover on a big character | Root offsets not scaled for body-scaled characters | `Model:GetScale()` is 1 | Store root offsets at game scale (Scale and Animation)
- D4 | Feet sink on a scaled model | Clip already at game scale played on `ScaleTo` rig (double scale) | `GetScale()` not 1 | Author at scale 1 for model-scaled rigs
- D5 | Feet through the floor in crouches | Root drop deeper than about 1 stud | Floor clearance check | Keep drops shallow (root y at least -1.0) or solve legs
- D6 | Death pose sinks into slopes | Clip not ground-fitted | Lowest-part height per frame | Ground fitting plus a runtime clamp (Ground Fitting Pipeline)
- D7 | Root motion ignored | Root keyed on the top-level root pose | Dump | Key the first child
- D8 | Body plays turned 180 degrees from the root | Importer axis correction on the root pose | Head faces opposite LookVector | Axis fix (Enemy Import Axis Fix)
- D9 | Root travel mirrored forward/back | Importer mirrored one axis on a rig | Compare with Blender | Flip that axis on the first child pose
- D10 | Character slides during an attack | Movement speed not scaled during swings | Measure | Scale move speed during attacks (0.55 to 0.9 used)
- D11 | Enemy walk looks frantic | Clip stride shorter than move speed implies | Stride vs def speed | Slow the move speed or re-author the walk; do not speed the clip
- D12 | Big enemy walk looks floaty | Clip speed not adjusted for scale | n/a | Slow by about `0.85 / sqrt(scale)` (used in the reference project)

### E. Procedural and IK
- E1 | Procedural offset has no effect | Written in `PreRender`/`Heartbeat`, overwritten by the next animation step | Move the write | Write in `PreSimulation`
- E2 | Procedural offset slowly winds up | `Transform = Transform * offset` on frames the Animator did not rewrite | Throttled Animator or unkeyed joint | Keep your own base; check `EvaluationThrottled`
- E3 | Procedural joint snaps back to rest when a clip stops | Clip stopped writing; your code was relative to it | n/a | Blend your layer explicitly
- E4 | Head turns the wrong way | Rig's C0 axes differ from assumed | Flip a sign and test | Derive axes from the joint frame
- E5 | IK hand lags a frame behind the body | Reading `Part.CFrame` in `PreSimulation` (still last frame's) | Compare with FK | Compute the parent chain by FK from the root
- E6 | IK elbow inverts | Hinge sign or pole wrong | Elbow bends backwards | Fix hinge axis sign per limb (Two-Bone IK Math)
- E7 | IK snaps at full reach | Target past chain length | Distance > upper + lower | Clamp reach slightly short of straight
- E8 | IKControl does nothing | Missing ChainRoot/EndEffector/Target/Type, or not under Humanoid/AnimationController with Animator | Check properties | Set all four (IKControl Reference)
- E9 | IKControl at weight 0 still affects the pose | SmoothTime/Pole still apply (Docs) | n/a | Use `Enabled = false`
- E10 | Accessory does not follow a procedural head | Accessory part not welded | n/a | Weld it to the head

### F. Replication and multiplayer
- F1 | Others do not see my Lua-driven animation | Script writes do not replicate | Second client | Relay state; every client runs the same player
- F2 | Late joiner sees enemies in T-pose or wrong clip | State was only an event | Join mid-fight | Attributes with clip name plus server start time
- F3 | Late joiner sees a one-shot from its start | Start offset ignored | n/a | Start at `(GetServerTimeNow() - t0) * speed`
- F4 | Others see my flourish at the wrong time | Relay without timestamps | Compare clocks | Send start time, not "play now"
- F5 | Server hit lands before the visual | Server uses marker time without latency allowance | Log | Server hit at marker minus a small lead (0.06 s used) and telegraphs at least 0.4 s
- F6 | Others see the weapon in the wrong hand pose | Grip offsets computed only on the owner | Second client | Compute grip from shared data on every client

### G. Performance
- G1 | Long join times | Hundreds of thousands of Pose instances in ReplicatedStorage | Count descendants | Thin, stub, publish (Performance and Memory)
- G2 | Studio slows to 15 fps | Place over about 1M instances (measured) | Instance count | Archive importer saves and backups out of the place
- G3 | Frame spikes with many NPCs | Every rig updates every frame | MicroProfiler | Distance and screen LOD (Animation LOD)
- G4 | Memory grows each equip | Tracks loaded per equip, connections never disconnected | Dev Console `Animation` memory | Cache tracks; disconnect on unequip
- G5 | Script will not save | `Source` over 200,000 characters | Error "Unable to assign property Source" | Split into child modules
- G6 | Hit flashes stop appearing | Over the Highlight limit (255 now, 31 in older docs) | Count | Pool Highlights (cap at 8 used)
- G7 | Far enemies' markers stop firing | LOD stopped advancing time | n/a | Always advance time and fire events; skip only writes

### H. Tooling and Studio
- H1 | Edited module behaves like the old version | `require` cache in Studio plugin context | Add a print | Clone the ModuleScript, require the clone, destroy it
- H2 | Requiring a destroyed clone hangs | Module uses `WaitForChild` on children that went away | n/a | Require before destroying, or avoid `WaitForChild` in tool modules
- H3 | Test rig from `CreateHumanoidModelFromDescription` will not animate in Edit | No Motor6Ds (measured) | Joint list empty | Build joints from RigAttachment pairs
- H4 | `StepAnimations` errors in a script | Plugin-only security | Docs | Run it from the command bar or a plugin
- H5 | `StepAnimations(0)` does not advance | `dt` must be > 0 (measured) | n/a | Step with `1/60`
- H6 | Camera stuck after a scripted capture | `CameraType` left `Scriptable` | n/a | Set `Custom` after captures
- H7 | Imported model not found | Several imports all named `Scene` | n/a | Find by content (a uniquely named part)
- H8 | Baking tool refuses to install | Source clip changed since it was dumped (fingerprint) | Tool says REFUSED | Re-dump, re-bake
- H9 | Re-baked clip got worse | Baked a baked clip | `ProBaked` attribute present | Rebuild from the safety copy
- H10 | A/B test shows the Animator "off" on one clip | Clip is a stub (A/B falls back to Lua) | Stub check | Restore originals before A/B

### See also

### Connected notes

### Related
