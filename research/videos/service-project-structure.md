---
title: How PRO Devs Set Up Roblox Games
tags: [research/video]
---
# Service-based project structure
- Source: Leif, https://www.youtube.com/watch?v=F3ASTJuO82A
- Date: 2025-08-29 · Length: 11:08 · Studied: 2026-12-11 (full auto transcript)
- TL;DR: one singleton service per game slice (client + server halves, shared utils), startup scripts that init all services, remotes created in code, classes, categorised modules, a UI initializer, and a core package set. Rated 5/10: solid and close to our architecture notes; small gains are the typed-self trick and his package list.

## Structure
- `Shared/Services/<Name>/` holds the client half and shared utils; server halves under ServerScriptService so exploiters can't download them. Some services are one-sided.
- Service = singleton module, no constructor; `Init()` for non-yielding setup; explicit names (`BuildServiceClient`).
- Typing: drop `:` methods, pass `self` with a defined type, union member fields onto the type, cast the returned module for IntelliSense (old solver issue; may be moot on the new solver).
- One client and one server startup script: loop `Init()` over services, or init manually when order matters.
- Remotes made in code by a small wrapper (or Blink, Zap, ByteNet); none placed by hand.
- Client asks ("can I build here?"), server validates (example: 5 s cooldown) and acts.
- Classes in `Classes/` (shared and server); assets in `ReplicatedStorage/Assets`; modules grouped as core, game, math, platform.
- UI: React, Fusion or Vide; middle ground is a top-level UI module with Menus/HUD folders, one module per feature, initialised from the client startup.
- Packages he uses everywhere: Signal, Charm, Sift, a DataService with client replication, Janitor (via Wally).
- He built a VS Code tool that keeps a service's client and server files together and maps them to the right containers (GitHub, unreviewed).

## Mistakes to avoid
- Server code in ReplicatedStorage; hand-placed RemoteEvents; client-authoritative actions.

## Apply to Fractnet (our application, not the video's claims)
- Mostly matches [[skills/Core/roblox-architecture/Roblox Architecture|Architecture]]; keep our "split only for evidence" rule over his one-folder-per-service default.
- Check our template's typed-module pattern still works under the new solver before adopting his self-typing.
- His package list is a fair default to compare with the template's Wally file.

Return to [[research/README|Research Index]].
