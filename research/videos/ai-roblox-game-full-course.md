---
title: "How to Make a Roblox Game with AI: FULL 2 Hour Course"
tags:
  - research/video
  - ai-tools
---

# AI Roblox game course (fwjelaa)

- Source: fwjelaa, https://www.youtube.com/watch?v=z6HJrng9Zr4
- Date: 2026-11-02 · Length: 1:34:38 · Studied: 2026-12-10 (full auto transcript)
- TL;DR: six tutorials in one: Claude Code + Studio MCP + Blender MCP + skills, then maps, models, UI, animation, VFX, each shown without vs with his skill. Rated 6/10: practical, but the fwjelaa vault is already condensed into `skills/`, lots of filler, one sponsored part (ForgeGUI).

## Setup for autonomous work
- Studio: AI Assistant > Settings > MCP servers > enable Studio as MCP server.
- Publish the place first; then Game Settings > Security: allow HTTP requests + enable Studio access to API services.
- Open Cloud API key (Creator Dashboard > All tools > API keys) so Claude uploads meshes, textures, animations, audio itself.
- Blender MCP add-on (ahujasid/blender-mcp): install from disk, enable, N panel > connect. Fully restart Claude, then ask it to connect both MCPs.
- Skills: hand Claude a zip or GitHub link and ask it to review the code, install it and add a slash command. Token savers he uses: caveman, ponytail.
- Opus on high/extra-high for quality; $20 plan works, just slower. Images from ChatGPT (Claude can't generate them).

## Maps
- Same horror-office prompt: bare Claude gave "slabs thrown together"; with his map skill: props, lighting, multiple floors, rain, sound, scares, first-person lock, flashlight. A skill's value is enforcing details the bare model skips.

## Models (three routes)
- Studio parts: fine for blocky/cube pets, weak for detail.
- Claude Design: most detail, slow (5+ min), outputs GLB to import; good for hero assets.
- Blender "picture to model" skill: studies the reference by pixels, writes a Python build script, renders, compares with the picture, fixes until it matches, bakes, exports. 40 models from 40 references in ~20-30 min.

## UI, animation, VFX
- ForgeGUI (sponsored, MCP): master prompt + game screenshots + design tokens; ran ~1 h, replicated a full UI kit incl. mobile check and button wiring; ~100k credits.
- Animation: an MP4 reference video got a decent Taekwondo M1 set even without his skill. Video references beat images for motion.
- VFX: ChatGPT reference image, then Studio VFX tools; refine mid-run ("everything must keep moving").

## Ads claim
- ~$200 of ads to reach the engaged-player gate; says it is being lowered to 100. Brain says 250: verify before budgeting.

## Mistakes to avoid
- Giving the API key "all possible permissions" (his advice). Use least-privilege keys; see [[skills/Tools/roblox-cloud/Roblox Cloud|Roblox Cloud]].
- First-prompt models as final; always fine-tune.
- Running unreviewed zip skills.

## Apply to Fractnet (our application, not the video's claims)
- Add the publish + HTTP + API-services steps to the template's Studio setup docs.
- Animation tasks: supply a reference video, not stills.
- Models: prefer a build-render-compare-fix loop against the reference; check whether our modeling skill already does this.
- Rule: review any third-party skill before install; scoped keys only.

Return to [[research/README|Research Index]].
