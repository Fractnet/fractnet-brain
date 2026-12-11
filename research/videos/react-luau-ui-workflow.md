---
title: How Modern Roblox UI Actually Works
tags: [research/video]
---
# React Luau UI workflow
- Source: Leif, https://www.youtube.com/watch?v=Ezk3vEOvv8o
- Date: 2026-01-03 · Length: 14:55 · Studied: 2026-12-11 (full auto transcript)
- TL;DR: intro to React Luau for game UI: root mount, createElement, props, useState, useEffect, refs, bindings, live previews in UI Labs stories, and game state kept in an external store (Charm). Rated 6/10: the API basics are in our React Lua notes; the workflow parts (stories, bindings for animation, local vs external state split) are useful for agents.

## Setup
- Packages React + ReactRoblox (Wally or inserted). Client script mounts: make a ScreenGui container, `ReactRoblox.createRoot(container)`, `root:render(App)`.
- `local e = React.createElement` alias; args are type (instance class string or component), props, children.
- Elements are lightweight descriptions, not instances.
- Components take typed props; return several children inside `React.Fragment`, not a bare table.

## State and effects
- `useState` for UI-local state (menu open, selected tab); setter triggers a re-render.
- `useEffect(fn, deps)`: subscriptions and timers, return a cleanup function; empty table for no deps; no deps array runs every render (bug).
- `useRef` for values outside rendering and to grab the real instance via the `ref` prop (e.g. `CaptureFocus`).
- `useBinding` for per-frame values (rotation, tweens): updates the property without a re-render. useState per frame is costly. He uses Ripple for springs and tweens.
- Rule: state that only changes how UI looks lives in React; game data (coins, inventory, settings) lives in an external reactive store (he uses Charm) that components subscribe to.

## Live previews
- UI Labs plugin: a story module returns a function that mounts into the given parent and returns an unmount cleanup. Edits re-render live without pressing Play.

## Mistakes to avoid
- useEffect with no dependency array.
- Game data held in component state.
- Animating via useState.

## Apply to Fractnet (our application, not the video's claims)
- If a game uses React Luau: one UI Labs story per screen, so agents can screenshot and check UI in edit mode (fits ui-review).
- Bindings + a spring lib for UI animation; Charm (or similar) for game state; verify current package versions before adding.
- Proposed brain change: add bindings, stories and the local/external state rule to the React Lua quick note.

Return to [[research/README|Research Index]].
