---
title: All Of Object Oriented Programming In Lua(u) in 23 Minutes
tags: [research/video]
---
# Luau OOP: private fields, inheritance, overloading
- Source: KatanaBladeHD, https://www.youtube.com/watch?v=adKVnh_VWu4
- Date: 2026-03-23 · Length: 23:14 · Studied: 2026-12-11 (full auto transcript)
- TL;DR: beginner-to-intermediate OOP walkthrough. Constructor, `:` methods and `__index` are already in our patterns notes; the extra bits are a weak-keyed table for private fields, a clear "private is not security" point, and faking overloads. Rated 4/10.

## What adds to the brain
- `__index` as a function receives `(t, key)`; returning `t[key]` inside it recurses into a stack overflow (use `rawget`).
- Closure-private fields (local inside the constructor plus a per-object accessor) copy a function per object; he calls it a memory waste.
- Shared private store: module-level `privates[self] = { coins = 10 }`, read in methods via `privates[self]`. A plain table leaks every object's privates forever; `setmetatable({}, { __mode = "k" })` lets GC collect them after the object is gone (only after a GC cycle, so not instantly).
- Private fields guard against accidental overwrites only. Server tables are invisible to clients either way; client tables are readable and writable by exploiters either way.
- Inheritance: subclass table with metatable `{ __index = Base }`, `Sub.__index = Sub`, constructor calls `Base.new` then re-sets the metatable to `Sub`. Same-named method on the subclass overrides.
- Luau has no overloading; branch on `select("#", ...)` or `typeof(arg)` instead.
- Don't use OOP for throwaway code; designing the class takes time.

## Mistakes to avoid
- Forgetting to `return self` from the constructor.
- Writing fields directly from outside instead of through a method that centralises checks.

## Apply to Fractnet (our application, not the video's claims)
- Our [[skills/Core/roblox-luau-patterns/Roblox Luau Patterns|Luau Patterns]] rules still win: composition over inheritance, typed `self` via `typeof(setmetatable(...))`, one metatable per type.
- If a class truly needs hidden state, prefer a weak-keyed module table over closures; note that large weak tables slow GC (see Performance reference). Usually a leading underscore plus types is enough.
- Proposed one-liner for the patterns reference: "`__index` functions use `rawget` to avoid recursion."

Return to [[research/README|Research Index]].
