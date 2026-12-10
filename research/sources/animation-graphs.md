---
title: "[Full Release] Animation Graphs: Create Complex Character Motion Visually"
tags: [research/source]
---
# Animation Graphs: visual blending, parameters, replication
- Source: NeoShr3dder (Roblox staff), https://devforum.roblox.com/t/full-release-animation-graphs-create-complex-character-motion-visually/4739840 + docs https://create.roblox.com/docs/animation/graph-editor
- Date: 2026-07-15 · Type: DevForum announcement + Creator Hub doc · Studied: 2026-12-10
- TL;DR: Animation Graphs left beta: node graphs (Blend, Select, Mask, layering) authored in Studio, run live, driven from code by `AnimationTrack:SetParameter`. Rated 8/10: replaces hand-written locomotion/blend code; entirely new to the brain.

## What it is
- Open via Avatar tab > Create Graph (rig with an Animator; editor no longer needs a rig to open). Graph and clip share one asset type: `LoadAnimation` on a graph id works like a clip.
- Nodes: Clip, Sequence, Random Sequence, Blend1D/Blend2D (Blend1D extrapolates past bounds; both have phase sync), Select / Priority Select, Mask (joint subset, e.g. upper-body wave), Over / Add / Subtract (weight sliders), state machine (own doc page), Graph Output.
- Parameters: Number, Boolean, String, Enum; set with `track:SetParameter("WalkSpeed", 16)`. Green pins let a parameter override any node property. Luau Expressions derive values from existing parameters at no replication cost.
- Transitions: only Linear and CubicV2 curves. `WaitFor` = Finished or Trigger; `When` = Finished or BeforeFinished (blend overlaps the tail). Per-input overrides beat node defaults.
- Marker events bubble up weighted by blend influence; weight 0 silences them; still read via `GetMarkerReachedSignal`. Bug fixed: markers on the last keyframe didn't fire.
- Custom rigs and AnimationController targets supported; works alongside Adaptive Animation.

## Hard limits (graph fails to load)
- 256 nodes · nesting depth 16 · 32 inputs per Blend2D · names and string values ≤ 50 chars · 64 states per state machine · 8 outgoing transitions per state.
- Soft limit: 16 parameters per graph (more hurts prediction and the Server Authority budget).

## Replication and the Animate script
- "Create Animate script" makes Animate (ModuleScript) + RunClient (LocalScript) + RunServer (Script). Attributes: GraphName, CharacterName, SourceAssetId, IsServerAuthority, PreviewInStudio.
- Mode is frozen from `Workspace.AuthorityMode` when the Animate script is created (inferred: changing the setting later doesn't update it).
- Automatic mode: owning client drives player graphs, server drives NPCs; SetParameter replicates, coalesced last-writer-wins per frame. Others see it one send interval + latency late.
- Server mode: server simulates and replicates params + internal state (elapsed time, selections, transition progress, loop counts, RNG seeds); owning client predicts via `PredictionMode`. Player + Server: call SetParameter on both RunServer and RunClient.
- Cut bandwidth: numbers/booleans over strings; short names; synchronized blendspaces send one playback time only if every clip loops, speed 1, not reversed, not trimmed.

## Workflow notes
- Must publish to get an asset id; PreviewInStudio=true loads the unpublished graph (not supported in Server mode). Publishing the game can auto-publish graphs.
- Live debug: nodes light up in Play Solo and server mode; read-only during playtest; editor attaches to one matching instance (no choice).
- Team Create pin replication and publish conflicts were fixed for full release.

## New vs the brain
- New: nothing in skills/ mentions Animation Graphs, SetParameter, Blend1D/2D or graph limits. [[skills/Gameplay/roblox-animation-vfx/Roblox Animation and VFX|Animation and VFX]] still assumes script-driven priority/weight blending.
- Fits existing Server Authority guidance (BindToSimulation, query tracks not cached refs); see [[research/sources/server-authority-release|Server Authority release]] for its 8-tracks-per-Animator limit.

## Mistakes to avoid
- Creating the Animate script before choosing AuthorityMode.
- String parameters or many overlapping params in Server mode (bandwidth, 16 soft cap).
- Trimmed or speed-scaled clips inside blendspaces you want synchronized.
- Setting SetParameter every Stepped frame without throttling (doc sample does this).

## Apply to Fractnet (our application, not the source's claims)
- Prototype the next character's locomotion as one graph: Blend1D on speed, Mask upper-body for tool/attack layers, 3-5 parameters.
- Decide AuthorityMode first, then generate the Animate script; record the choice in the repo's standards.
- Keep a parameter-name constants module shared by client/server scripts.

Return to [[research/README|Research Index]].
