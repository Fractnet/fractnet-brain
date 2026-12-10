---
title: Roblox Game Design - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Game Design - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Balancing with Spreadsheets and Data
- Avoid: Typing derived numbers by hand -> Formulas from inputs; only inputs are typed
- Avoid: Balancing on averages for random rewards -> Percentiles from simulation
- Avoid: Tables whose probabilities do not sum to 1 -> A check column; for paid items, displayed % must total 100%
- One sheet with Inputs, Ladder, Items, Rarity, Sources and Sinks, Scenarios.
- Minutes-per-step plotted; spikes flagged automatically.
- Prices expressed as minutes of income at the unlocking zone.

## Boss Fight Design Patterns
- Avoid: Fixed boss health -> Scale to group damage; target TTK
- Avoid: Tracking attacks that never lock -> Commit at least 0.45 s before the hit
- Avoid: Burst skips phases -> Health floors at each threshold
- One sentence each: what the fight tests, teaches and gates.
- Every attack has a tell, a commit point and a punish window meeting minimums.
- Attacks drawn from phase pattern bags, filtered by range and cooldown, no repeats.

## Core Loops and Session Design
- Avoid: Designing systems before the verb feels good -> Prototype the verb alone first
- Avoid: Long intro cutscene -> The reference project disabled its 27 s intro; start with the verb
- Avoid: One currency for everything -> One primary currency per loop layer (cash, gems, materials)
- The loop fits in one sentence with real verbs.
- The first reward lands within 30 seconds of control.
- Every output has at least one sink that changes the verb.

## Ethical Design and Player Trust
- Avoid: "Everyone does it" as the justification -> The parent test
- Avoid: Odds typed by hand -> Odds computed from the rolling code
- Avoid: Timers on permanent prices -> Real end dates only
- Can a player see exactly what they get, in plain words, before paying?
- Is every price shown in Robux (or with a Robux equivalent)?
- Are any odds shown as real percentages computed from the code, updated for active boosts?

## First-Time User Experience and Onboarding
- Avoid: Text walls ("Welcome to the world of…") -> One line, one target, one pointer
- Avoid: Teaching every system up front -> Teach the core loop; teach the rest just in time
- Avoid: Combat in the first 20 seconds with full-strength enemies -> Weakened, owned tutorial enemies, or no combat until the loop is clear
- Control within about 10 s of join; no unskippable cutscene.
- First verb by 30 s, first big reward by 40 s.
- Core loop closed three or more times in 5 minutes.

## Probability and Statistics for Designers
- Avoid: Treating 1 in N as "within N tries" -> Plan with the 90th and 99th percentile tries; add pity
- Avoid: Additive stacking without a cap -> Cap and show the cap, or switch to independent stacking
- Avoid: "+20%" meaning relative -> Word as x1.2 or show final values
- Every chance in config has its "90 percent of players by try N" number written next to it.
- Stacking model (additive, independent, relative) is chosen per stat and stated in the UI.
- Builds with breakpoints are compared by simulation, not by expected value.

## Progression and Pacing Design
- Avoid: Matching cost and reward multipliers exactly -> Let T rise slowly, then drop at milestones
- Avoid: Tuning curves only in the first 10 steps -> Check the end of every ladder; anchor and solve for the base
- Avoid: Linear rebirth multiplier against exponential rebirth cost -> Geometric multiplier slightly below the cost growth
- T(n) plotted for the whole ladder, sawtooth confirmed.
- Each curve anchored to a design target and solved, not guessed.
- Rebirth time per rebirth rises gently, with new multiplier sources planned.

## Rarity Ladders and Drop Pacing Math
- Avoid: Pacing on the mean -> Pace on the median and the p90
- Avoid: Ignoring the tail -> Pity, tokens or fragments
- Avoid: Constant-rate pacing -> Model luck-weighted rolls per phase
- Ladder ratios chosen deliberately (smaller at the bottom, larger at the top).
- Median, p90 and p99 waits computed for every tier, in hours, per play phase.
- Next unreached tier has a median wait of one to two sessions at each stage.

## Retention and Return Hooks
- Avoid: Trusting the client clock -> Server `os.time()` only
- Avoid: Paying before marking the claim -> Mark, save, then pay
- Avoid: Fixed rewards that ignore progress -> Scale soft rewards to the player's stage
- At least one "ready" thing on every join, never more than one automatic pop-up at a time.
- Daily reward: server-timed, mark-then-pay, saved at once, throttled, grace considered.
- Timers capped per day; AFK policy decided.

## Social Design and Multiplayer Play
- Avoid: Social features that need 10 players in a server of 3 -> Design for low density first; scale up with events
- Avoid: Last-hit takes all -> Credit every meaningful contributor
- Avoid: PvP everywhere by default -> Opt-in arena, normalised damage
- At least three rungs of the social ladder.
- Rare moments visible to the whole server.
- Hub designed as the social centre; density checked.

## Time-to-Kill Math and a Weapon Balance Sheet
- Avoid: Balancing by paper DPS -> Balance on STK and TTK at breakpoints
- Avoid: Forgetting the first shot is free -> `(STK - 1) / fireRate`
- Avoid: One range only -> Bands from close to long
- Sheet computes STK and TTK per band for body, head and mixed.
- Breakpoints marked; outliers highlighted against class medians.
- Target TTK chosen for the audience and device mix.

## Procedure: tutorial

### Principles that change outcomes
Teach by doing
- The first meaningful action lands within about 10 to 20 seconds of control (Rule of thumb; the vault FTUE note targets first verb by 30 s at the latest).
- One verb per step, one goal on screen, one pointer. Two pointers means the player follows neither.
- Show, then let them do it. Objective text is 8 words or fewer (Rule of thumb), names the control for the current device, and never covers the play area.
- No slideshows. Tips appear when the situation happens (first time the backpack fills, first time near a trader), not in a queue at spawn.
- Hints wait. Show extra help only after the player has been stuck for several seconds (6 to 10 s is a sensible start; tune it with data). Progress resets the timer.

Reward early and often
- First reward inside the first minute, big and unmistakable (sound, number pop, short celebration). Every step pays something visible, even if small.
- The whole core loop happens once in the first session, and ideally several times in the first five minutes.
- If a step asks the player to buy something, guarantee they can afford it (top up to exactly the price).
- Then reveal depth gradually: HUD buttons appear as their step begins; locked features are shown with a lock and a price, not hidden.
- The end of the tutorial hands over a next goal (a quest, a gate with a price, a goal chain). "Tutorial complete" with nothing next is where players stall.

Respect players
- Skippable for returning accounts immediately and for new players after the first step, with a short confirm. A server skip grants what the steps would have paid.
- Resumable: progress is saved per step id on the server; a rejoin continues where they left; finished steps never show again; new steps added later show only to players who lack them.
- No unskippable cutscene longer than a few seconds. No purchase prompts, daily-reward pop-ups or community prompts while onboarding runs.
- Never gate social play behind the tutorial: friends can join, talk and play together from second one.
- Stop guiding once the player shows competence (they did it without the hint): drop the beam, keep the objective.

Platform and accessibility
- Control names come from the device the player is using now (touch, gamepad, keyboard), and update when they switch. Read bindings from the Input Action System when the game uses it.
- Prompts sit inside safe areas (`ScreenGui.ScreenInsets`), readable on a small phone, touch targets at least about 44 px.
- Colour plus shape or text for every cue (beam plus outline plus words). Respect `GuiService.ReducedMotionEnabled`: no pulsing, no moving textures. Caption any voiced line.

Measure and iterate
- Funnel every step on the server with `AnalyticsService:LogOnboardingFunnelStepEvent(player, step, stepName)`; step 1 is "Joined", the last is "Finished". Use `LogFunnelStepEvent` with a versioned funnel name ("Tutorial_v3") when you reorder steps.
- Log skips and hint displays as custom events (one event name, the step id in a custom field).
- Fix the largest drop first, one change at a time, cohorted by join date. A/B small things: hint delay, step order, reward size.
- Targets to start from (Rule of thumb, replace with your own data): each early step keeps 90% or more of the players who reached it; time to first reward under 60 s; tutorial finished by 70% or more of players who started it; whole tutorial under 3 minutes.

### Guidance tools: when to use each
| Tool | Use when | Avoid when |
|---|---|---|
| Beam from feet to target | Target is off-screen or across the map | Target is already in view (clutter) |
| `Highlight` (Occluded) | Interactable in view among many look-alikes | Many targets at once (one per step; Roblox caps active highlights) |
| `ProximityPrompt` hint | The verb is "walk up and press" | The action is a HUD button |
| HUD button pulse or hand | Target is a GUI button | World targets (point in the world instead) |
| Camera nudge | Player must notice something behind them, once | Repeatedly, or for players with Reduced Motion |
| NPC demo / ghost player | Verb is physical (jump timing, combo) | Text would do; never block input while it plays |
| Level design (show, try, test) | Obby, horror, platforming | Economy steps the space cannot show |

### Before you call it done
- Run `references/ftue-checklist.md` and score with `../quality-score/rubrics/tutorial.md` (8.5 bar, blind reviewers for the judged criteria).
- Run the fwjelaa checker on all new Luau (0 errors).
- Describe the result in positive, constructive terms: what the player will do and feel, and the next improvement to try.

## Procedure: FTUE checklist (time each line on a fresh account)

### Before the first input
- [ ] Join to control in about 10 s or less; a custom loading screen leaves on ready or a hard timeout.
- [ ] The player spawns facing the first target; the walk to it is under about 10 seconds.
- [ ] No cutscene, or one that is skippable and under about 5 s.
- [ ] No pop-ups (daily reward, favourite, group, events, purchases) until the tutorial is finished.

### First 60 seconds
- [ ] First objective visible within a second or two of control; 8 words or fewer; names the control for this device.
- [ ] First meaningful action under 20 s from control.
- [ ] First reward under 60 s, with sound, a number pop and a short celebration.
- [ ] One goal and one pointer on screen; the pointer lands exactly on the target.
- [ ] Nothing covers the middle of the screen; the player can always move.

### First five minutes
- [ ] The whole core loop completed at least once (ideally three or more times).
- [ ] The player has seen a number go up, made one choice, and spent something that changed their verb.
- [ ] Any purchase the tutorial asks for is guaranteed affordable.
- [ ] HUD items appear as their step begins; locked features show a lock and a price.
- [ ] The end hands over a next goal (quest, gate, goal chain); the moment of completion feels like a celebration.

### Respect
- [ ] Skip offered immediately to returning accounts, after the first step to new ones, with a short confirm.
- [ ] Skip grants what the steps would have paid; replaying from Settings pays nothing twice.
- [ ] Rejoin mid-tutorial resumes the same step; finished steps never reappear.
- [ ] Dying mid-step respawns quickly and the step still works.
- [ ] Friends can join and play together at any time; a social step, if any, is optional.
- [ ] Guidance fades once the player shows they know the action.

### Devices and accessibility
- [ ] Phone (about 375 px wide): text readable, nothing under the notch or core buttons, targets about 44 px or more.
- [ ] Gamepad: glyphs match the real bindings; the HUD target can be reached with selection.
- [ ] Switching device mid-step updates the prompt text.
- [ ] Every cue uses colour plus shape or words; Reduced Motion turns off pulses and moving textures.
- [ ] Any voiced line has captions.

### Data
- [ ] Funnel steps logged on the server: Joined, each step, Finished. Step numbers stable; versioned name when reordered.
- [ ] Skip and hint shown logged as custom events with the step id in a field.
- [ ] A dated note of what changed in this version, so funnel cohorts can be compared.

## Procedure: tutorial step design patterns

How to turn a design into `FwjelaaTutorial` steps. Each pattern: when to use it, the step fields, and what to watch. The vault note `05 UI and UX/Tutorial Step Design Patterns - Teach by Doing.md` covers the reasoning in more depth.

### Writing a step
- **Objective = verb + object (+ why).** "Sell your coins at the green pad". 8 words or fewer. Tokens like `{INTERACT}` become "Press E", "Tap" or "Press X".
- **Hint = the missing piece, not a repeat.** If the objective says what, the hint says where or how: "Follow the gold path".
- **One signal per step**, sent by the server system that already knows it happened (currency change, hatch, kill). Never a client "I finished".
- **Goal counts stay small**: 1 for a new verb, 3 to 10 for a repeat that builds rhythm.

### Pattern 1: Do it once (new verb)
`signal`, `goal = 1`, `target`, `guide = "always"`. The default. Pay a small reward on completion.

### Pattern 2: Do it a few times (rhythm)
`goal = 3..10`, `highlight = false` when there are many targets (beam to the nearest only). The progress counter in the banner is the reward between hits.

### Pattern 3: Try first, help later
`guide = "whenStuck"`, `hintAfter = 6..10`. For verbs most players find alone (walking to a big glowing door). Guidance appears only for those who need it, so competent players never feel led.

### Pattern 4: Already done
`isComplete = function(player) ... end` on the server. For steps a returning player, a trade or a gift may have satisfied (owns a pet, has a tool). The step completes itself on activation or `:Refresh(player)`.

### Pattern 5: Contextual (just in time)
`trigger = function(player) ... end` on the server, plus `requires`. The step activates only when the situation happens (backpack full, first time near the trader). Call `:Refresh(player)` when that state changes. Use for every tip that is not part of the first loop.

### Pattern 6: HUD button step
`guide = "none"` plus `reveal = { "UpgradeButton" }`. The client pulses or points at the button; the world beam stays off. If the button opens a menu that only the client knows about, use `clientSignal = "OpenedShop"` and keep any reward server-side elsewhere.

### Pattern 7: Social, never a gate
`optional = true`, `clientSignal = "InviteOpened"`, no reward from the client. The server completes it for real when a friend is in the server (`:Complete(player, "friends")`).

### Pattern 8: Server-decided moment
No `signal`; the server calls `:Complete(player, id)` when a scripted moment ends (a short cutscene, a boss intro). Keep the moment skippable.

### Pattern 9: Affordable purchase
The step before a purchase has `reward = "TopUp"`; the reward hook tops currency up to exactly the price. The player never fails a step because of the economy.

### Ordering the graph
- List steps in teaching order; the first active step is the one on screen.
- `requires` must point to earlier steps (the module asserts this).
- Parallel steps (two `requires` on the same parent) are allowed; only the first is shown, so keep parallel branches rare.

### Changing steps after launch
- Never reuse an id for a different step. Add new ids; map removed ones with `renamed = { old = "new" }`.
- New steps show only to players who lack them. Finished players see only new steps that pass their `trigger`.
- Reordering changes funnel meaning: set `funnelName = "Tutorial_v2"` and compare cohorts.

### Anti-patterns
| Pattern | Better |
|---|---|
| A "Next" button slideshow at spawn | Contextual steps with triggers |
| Client fires "StepDone" | Server signal from the system that knows |
| Two steps active with two beams | One focused step; others wait |
| Hint visible from second zero | `hintAfter` and `guide = "whenStuck"` |
| Step that needs a drop from combat | Teach on safe ground or guarantee the drop |
| "Tutorial complete" as the last screen | `onFinished` hands over the next goal |
