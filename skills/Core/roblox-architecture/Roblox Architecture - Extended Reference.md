---
title: Roblox Architecture - Extended Reference
source: fwjelaa vault 0.1.0 by fwjelaa, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); facts dated 2026-10; condensed
---

# Roblox Architecture - Extended Reference

Condensed from the fwjelaa vault. One heading per source note; search a heading and read that section only. `A -> B` means problem -> fix. Repo files and the matching quick note win over this.

## Entity Component Systems
- Avoid: ECS for the whole game including UI and data -> Use it for simulation subsystems
- Avoid: Replicating every component -> Classify components: server-only, replicated, client-only
- Avoid: Systems in arbitrary order -> One explicit ordered list
- The subsystem has enough entities or behaviour combinations to justify an ECS.
- Systems run in one explicit order and never yield.
- Each component is classified for replication; late joiners get a snapshot.

## Frameworks - Knit Matter and Others
- Avoid: Starting a new game on an archived framework -> Plain modules or a maintained option
- Avoid: Treating framework client methods as safe -> Middleware: validation and rate limits on every exposed method
- Avoid: Mixing frameworks and loose scripts -> Pick one structure and migrate fully
- The project has a written structure convention and one exemplar system.
- Every dependency is pinned, reviewed and actively maintained (or small enough to own).
- The client-server boundary is visible in names, and every exposed method passes middleware.

## Project Structure and Bootstrapping
- Avoid: Many loose Scripts -> One entry point, modules
- Avoid: `PlayerAdded` without the existing-players loop -> Handle both
- Avoid: Systems yield in `init` -> Yield only in `start`
- One server entry, one client entry, everything else modules.
- Deterministic two-phase bootstrap with error isolation and timing.
- Remotes created by the server and published after all systems registered.

## Server Lifecycle and Shutdown
- Avoid: One sequential save loop in `BindToClose` -> Parallel saves with a deadline
- Avoid: `BindToClose` and `PlayerRemoving` saving the same profile… -> Per-player save serialisation; idempotent saves
- Avoid: Relying on soft-shutdown teleports to protect data -> Save first; teleports can be disabled
- One `BindToClose` handler saves everyone in parallel and waits for in-flight saves, with a deadline under 30 s.
- Per-player saves are serialised and idempotent; profiles are session-locked.
- `ServerRestartScheduled` warns players and triggers early saves.
