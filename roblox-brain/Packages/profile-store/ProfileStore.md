---
name: profile-store
description: Compact ProfileStore lifecycle and data-safety guidance for Roblox projects.
last_reviewed: 2026-11-12
tags:
  - roblox/packages
  - profile-store
  - persistence
---

# ProfileStore

> Navigation: [[roblox-brain/Packages/Packages|Packages]] | [[roblox-brain/Packages/profile-store/ProfileStore Reference|Reference]]

- Inspect the pinned source, require path, store name, key format, template, wrapper, and existing lifecycle before editing.
- Keep ProfileStore server-only. Clients receive validated projections, never profiles or save authority.
- Create the store with `ProfileStore.New`, then start each key once with `StartSessionAsync`.
- Pass a `Cancel` predicate that stops loading when the player leaves. Treat a `nil` result as failure; never create an unsaved fallback profile.
- After starting: `AddUserId`, run explicit migrations, `Reconcile`, connect `OnSessionEnd`, confirm the player remains, then expose the profile.
- `Reconcile` fills missing string-keyed template fields; it does not replace schema migrations.
- Mutate `Profile.Data` only while `Profile:IsActive()` is true. For critical changes, check and mutate without yielding between them.
- Call `EndSession` whenever ownership ends. `OnSessionEnd` invalidates the profile and is too late for final mutations.
- Do not use `{ Steal = true }` for normal player loads; it bypasses dupe protection.
- Rely on auto-save and `EndSession` for ordinary persistence. Use `Save()` only for justified critical moments because it costs an `UpdateAsync` call.
- Use `ProfileStore.Mock` for isolated tests and explicitly end every mock session.
- Use `MessageAsync` only for critical durable delivery; it costs writes on the sender and active receiver.
- Do not use ProfileStore for ordered leaderboards or rapidly written global state.

## Conditional route

| Additional concern | Load |
| --- | --- |
| Schemas, migrations, serialization, budgets, or broader persistence design | [[roblox-brain/Core/roblox-data/Roblox Data|Player Data]] |
| Failure policy, retries, cancellation, or outage handling | Repo `docs/standards/errors.md` |

Open the reference above only for a specific API, lifecycle, testing, messaging, or migration detail missing here.
