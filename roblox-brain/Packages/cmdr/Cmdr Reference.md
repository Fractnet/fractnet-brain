---
title: Cmdr Reference
last_reviewed: 2026-11-12
sources:
  - https://github.com/evaera/Cmdr
  - https://github.com/evaera/Cmdr/blob/master/docs/03-setup.md
  - https://github.com/evaera/Cmdr/blob/master/docs/04-commands.md
  - https://github.com/evaera/Cmdr/blob/master/docs/05-hooks.md
  - https://github.com/evaera/Cmdr/blob/master/docs/52-customtypes.md
tags:
  - roblox/packages
  - cmdr
  - reference
---

# Cmdr Reference

> Navigation: [[roblox-brain/Packages/Packages|Packages]] | [[roblox-brain/Packages/cmdr/Cmdr|Quick note]]

Read only the section needed for the current task.

## Fit and boundaries

Cmdr provides a command console, argument parser, registry, hooks, autocomplete, and client/server command flow. It is useful for deliberate administration, debugging, and developer tooling. It does not provide the project's authorization policy, domain validation, audit storage, or safe transactional behavior.

Keep domain operations in their owning services. A command should adapt parsed Cmdr input into a narrow service call rather than becoming a second implementation of game logic.

## Installation and bootstrap

Inspect the repository's package manager, pinned version, Rojo mapping, and current require path. Do not move Cmdr or edit its source merely to match a generic example.

Server setup must require the main Cmdr module and register the selected commands, hooks, and types through `Cmdr.Registry`. Register default commands only when their groups have been reviewed and are actually wanted. Current Cmdr does not register them automatically.

Client setup must require the generated `CmdrClient` module from `ReplicatedStorage`. `SetActivationKeys` controls how the console is shown; it grants no permission.

Cmdr automatically handles the client replication it needs after server registration. Keep project-owned command, hook, and type modules outside Cmdr's package and `BuiltInCommands` folders.

## Command structure

Each command definition is a ModuleScript returning metadata. Its server implementation is a separate ModuleScript with the same base name plus `Server`, such as `Teleport.luau` and `TeleportServer.luau`. Cmdr does not replicate the server implementation to clients.

```luau
--!strict

return {
    Name = "teleport",
    Aliases = { "tp" },
    Description = "Teleports players to a target player.",
    Group = "Admin",
    Args = {
        {
            Type = "players",
            Name = "from",
            Description = "Players to teleport",
        },
        {
            Type = "player",
            Name = "to",
            Description = "Destination player",
        },
    },
}
```

Keep definitions declarative. Use `Name`, optional `Aliases`, `Description`, a policy-oriented `Group`, and an explicit `Args` array. Even commands without arguments should use `Args = {}` to avoid interface inconsistencies.

The server module returns one function. Cmdr passes the command context first, followed by parsed argument values in definition order.

```luau
--!strict

type CommandContext = {
    Executor: Player,
}

return function(context: CommandContext, targetPlayers: { Player }): string
    local executor = context.Executor

    for _, targetPlayer in targetPlayers do
        if targetPlayer ~= executor then
            targetPlayer:LoadCharacter()
        end
    end

    return "Respawned the selected players."
end
```

Adapt context types to the installed version or the repository's Cmdr type declarations. Parsed arguments improve ergonomics but do not prove that an action is currently authorized or valid.

## Authority and permissions

Register at least one server `BeforeRun` hook before live commands can run. Current Cmdr blocks live commands without one, except commands in the `DefaultUtil` and `UserAlias` groups.

```luau
--!strict

type CommandContext = {
    Executor: Player,
    Group: string?,
}

local PUBLIC_GROUPS: { [string]: boolean } = {
    DefaultUtil = true,
    Help = true,
}

return function(registry: any): ()
    registry:RegisterHook("BeforeRun", function(context: CommandContext): string?
        local group = context.Group
        if group and PUBLIC_GROUPS[group] then
            return nil
        end

        if context.Executor.UserId == game.CreatorId then
            return nil
        end

        return "You cannot use this command."
    end)
end
```

Replace the example policy with the project's server-owned role or permission service. Prefer a default-deny policy: explicitly allow public groups and authorized principals, then reject everything else. A command's `Group` is only a label supplied to hooks.

Hooks are blocking. Do not yield for group, rank, HTTP, or persistence lookups in the hot path. Resolve permission state before command execution, retain it in the owning service, and deny access while state is unknown or stale beyond the project's tolerance.

Client `BeforeRun` hooks can avoid unnecessary requests and improve feedback, but exploiters can bypass them. `BeforeCommandRegister` can hide commands from UI and autocomplete, but hiding is cosmetic. Always repeat critical authorization on the server.

## Execution lifecycle

For a server-backed command, execution proceeds through:

1. Client `BeforeRun` hooks.
2. Client `Data` gathering.
3. Optional `ClientRun`.
4. Server `BeforeRun` hooks.
5. The server implementation.
6. Server `AfterRun` hooks.
7. Client `AfterRun` hooks.

If `ClientRun` returns a string, execution remains client-only and server hooks do not run. If it returns `nil`, execution falls through to the server implementation. Reserve client-only commands for effects the client is already allowed to perform, such as local presentation changes.

`Data` gathers client-only information for a server command. Its value is client-supplied and must be range-, shape-, state-, and permission-validated before use.

## Arguments and custom types

Use existing Cmdr types when their parsed output matches the domain. Custom types can centralize transformation, validation, parsing, and autocomplete for repeated domain inputs.

A type module returns a registration function and calls `registry:RegisterType`. The pipeline is:

1. `Transform` converts raw text into an intermediate value.
2. `Validate` checks that intermediate value.
3. `Autocomplete` supplies client suggestions.
4. `Parse` produces the value passed to the command.

`Parse` is required; the other stages are optional. Use `ValidateOnce` only for validation that must wait until submission, especially a slow or yielding lookup. Register custom types on both server and client when autocomplete and live validation are needed.

Argument parsing is not an authority check. A parsed `Player`, identifier, amount, or instance still requires server-side domain validation immediately before mutation.

## Hooks and auditing

Hook callbacks run by ascending priority; lower numeric priorities run first. The first halting return stops later hooks in that phase.

- `BeforeRun` returns a string to stop execution or `nil` to continue.
- `AfterRun` runs after the implementation and can replace the displayed response by returning a string.
- `BeforeCommandRegister` can hide a command client-side and requires Cmdr v1.13.0 or newer.

Use server `AfterRun` for bounded audit events when needed. Record stable command identifiers, executor identifiers, validated targets, result status, and timestamps. Avoid raw payloads, secrets, large values, and unrestricted logs. Do not depend on `AfterRun` to prevent an action that has already occurred.

## Default commands

`Cmdr.Registry:RegisterDefaultCommands()` exposes the shipped suite. Review it as a capability grant, not a setup checkbox. Prefer registering an explicit subset of groups or filtering definitions when only utilities or help are needed.

Default groups include administrative, debugging, utility, and help commands. Their availability still depends on server authorization. Custom commands with a matching name or alias override the default command, so check collisions deliberately.

Never add a generic command that evaluates arbitrary code or mutates unrestricted instances, data keys, attributes, or service state. Prefer one narrow command per intentional operation.

## Domain integration

A safe command implementation should:

1. Receive already parsed arguments.
2. Confirm the executor is authorized for the exact operation.
3. Validate targets and current state through the owning service.
4. Apply bounded, replay-aware domain behavior.
5. Return a short user-safe result.
6. Emit a structured server audit event when the action warrants it.

Do not let command modules own player data, moderation state, round state, inventories, or permission caches. Commands are adapters into those owners.

## Review checklist

- The installed Cmdr version, source, mapping, and require paths were inspected.
- Cmdr package source and `BuiltInCommands` remain unmodified.
- Server and client bootstrap occur once in established initialization paths.
- Only required custom and default commands are registered.
- Every restricted command is covered by a default-deny server `BeforeRun` policy.
- Hooks do not yield and permission state has a defined unavailable-state policy.
- Definitions and `<Command>Server` implementations are separated.
- Client-only execution changes only client-owned state.
- `Data`, client hooks, and hidden commands are treated as untrusted or cosmetic.
- Parsed arguments are validated again at the domain boundary.
- Custom types are registered on the required sides and avoid duplicated parsing.
- Command modules call existing services instead of duplicating domain logic.
- Responses and audit records do not expose secrets or sensitive payloads.
- No arbitrary execution or unrestricted mutation command exists.
- Unauthorized, malformed, stale-state, repeated, and abusive-frequency runs are tested where relevant.
