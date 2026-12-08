---
title: React Lua Reference
last_reviewed: 2026-11-12
sources:
  - https://github.com/jsdotlua/react-lua
  - https://github.com/jsdotlua/react-lua/blob/main/docs/api-reference/react.md
  - https://github.com/jsdotlua/react-lua/blob/main/docs/api-reference/react-roblox.md
  - https://github.com/jsdotlua/react-lua/blob/main/docs/migrating-from-legacy/convert-legacy-conventions.md
tags:
  - roblox/packages
  - react-lua
  - reference
---

# React Lua Reference

> Navigation: [[roblox-brain/Packages/react-lua/React Lua|React Lua]] | [[roblox-brain/Packages/Packages|Packages]]

Use this reference only when the [[roblox-brain/Packages/react-lua/React Lua|quick note]] is insufficient.

## Package boundary

React Lua separates the platform-independent component API from the Roblox renderer:

- `React` owns elements, components, hooks, context, refs, fragments, memoization, and event/change keys.
- `ReactRoblox` renders React elements into Roblox instances and owns roots and portals.

Read the repository before choosing require paths. Wally, pesde, generated package folders, aliases, and monorepo layouts can expose the same packages differently. Keep `React` and `ReactRoblox` on compatible repository-pinned versions and preserve the lockfile. Do not introduce a version upgrade as a side effect of unrelated UI work.

## Root lifecycle

Create one deliberate root for each independently owned UI tree. The owner that creates the root must unmount it.

```luau
--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Packages = ReplicatedStorage:WaitForChild("Packages")
local React = require(Packages.React)
local ReactRoblox = require(Packages.ReactRoblox)

type AppProps = {
    title: string,
}

type Cleanup = () -> ()

local function App(props: AppProps): React.ReactNode
    return React.createElement("TextLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(320, 64),
        Text = props.title,
    })
end

local function _mountApp(playerGui: PlayerGui): Cleanup
    local container = Instance.new("Folder")
    container.Name = "ReactRoot"
    container.Parent = playerGui

    local root = ReactRoblox.createRoot(container)
    root:render(React.createElement(App, {
        title = "Ready",
    }))

    return function()
        root:unmount()
        container:Destroy()
    end
end
```

Adapt the package path to the repository. Keep the root handle with the lifecycle owner; do not create a new root on every state change.

## Components and props

Components describe UI from props, state, and context. Rendering must not connect signals, start tasks, mutate external state, or create unrelated instances.

- Type component props with a focused domain type.
- Keep props immutable.
- Prefer explicit props over a broad configuration table.
- Derive values during render when the calculation is cheap and deterministic.
- Do not copy props into state unless the component intentionally owns a separate editable value.
- Keep server-owned state outside the component tree and expose only the client-facing view model or request API.

Children can be passed as the third argument to `React.createElement`. Use stable names or keys when child identity must survive insertion, removal, or reordering.

## State and hooks

Hooks are called only at the top level of function components or custom hooks. Never call a hook inside a condition, loop, callback, or nested helper.

Use:

- `useState` for local values that affect rendering;
- `useReducer` when related state transitions benefit from one explicit transition function;
- `useRef` for mutable values or instances that should not trigger rendering;
- `useContext` for stable tree-wide dependencies that would otherwise require excessive prop forwarding;
- `useEffect` for synchronization with Roblox systems outside React;
- `useMemo` and `useCallback` only when stable identity or an expensive calculation materially matters.

State updates should use the functional form when the next value depends on the previous value.

## Effects and cleanup

An effect synchronizes the component with something outside React. It is not a general place for derived values that could be calculated during rendering.

```luau
local function InputTypeLabel(): React.ReactNode
    local UserInputService = game:GetService("UserInputService")
    local inputType, setInputType = React.useState(UserInputService:GetLastInputType())

    React.useEffect(function()
        local connection = UserInputService.LastInputTypeChanged:Connect(setInputType)

        return function()
            connection:Disconnect()
        end
    end, {})

    return React.createElement("TextLabel", {
        Text = inputType.Name,
    })
end
```

The dependency list must include every render value used by the effect unless the value is intentionally stable. An empty list means the effect does not depend on changing render values. Cleanup runs before the effect is replaced and when the component unmounts.

## Roblox events and property changes

Use React's keyed event and change props instead of connecting them during rendering:

```luau
return React.createElement("TextButton", {
    Text = "Confirm",

    [React.Event.Activated] = function()
        props.onActivated()
    end,

    [React.Change.AbsoluteSize] = function(button: TextButton)
        props.onSizeChanged(button.AbsoluteSize)
    end,
})
```

Callbacks crossing a trust boundary still require server validation. A React event handler is client presentation logic, not authority.

## Refs

Use `useRef` when an imperative Roblox API requires the underlying instance or when mutable data must survive renders without causing a render.

```luau
local textBoxRef = React.useRef(nil)

return React.createElement("TextBox", {
    ref = textBoxRef,
})
```

Check the current ref before calling instance methods. Do not use refs as a parallel state system.

## Portals

`ReactRoblox.createPortal(children, container)` preserves the logical React tree while rendering the instances under another Roblox container. Use portals for overlays, shared screen layers, or world-space containers owned outside the component's normal instance parent.

The portal target must have a clear owner and lifetime. A portal does not transfer cleanup responsibility for the target container.

## Context

Use context for stable dependencies or state shared across a meaningful subtree. Keep contexts domain-specific. Avoid a single global context containing unrelated services and mutable state, because it hides dependencies and broadens re-render impact.

## Rendering performance

- Profile before adding memoization.
- Keep state near the smallest subtree that consumes it.
- Avoid rebuilding large child tables or context values unnecessarily when identity affects memoized consumers.
- Use stable keys derived from domain identity.
- Virtualize or page genuinely large collections rather than rendering every item.
- Avoid effects that immediately mirror props into state and trigger a second render.
- Test repeated mount and unmount cycles for leaked connections, tasks, roots, and instances.
- Validate on the smallest supported mobile layout and with gamepad focus, not only desktop mouse input.

## Roact migration

For new React Lua work, use `React` and `ReactRoblox` directly. `RoactCompat` exists to support incremental migration but does not expose the full modern API such as hooks.

| Legacy concept | React Lua |
| --- | --- |
| `Roact.mount` | `ReactRoblox.createRoot` then `root:render` |
| `Roact.update` | Render new elements or update component state/props |
| `Roact.unmount` | `root:unmount()` |
| `Roact.Portal` | `ReactRoblox.createPortal` |
| `Roact.createFragment` | `React.Fragment` |

Migrate one owned tree at a time. Preserve behavior and tests before replacing compatibility boundaries.

## Review checklist

- The repository's existing package manager, aliases, lockfile, and versions were inspected.
- `React` and `ReactRoblox` are used directly for new work.
- Root creation and unmounting have one clear lifecycle owner.
- Components render without side effects.
- Props and public callbacks have clear Luau contracts.
- Hooks are unconditional and dependency lists are complete.
- Every effect cleans up connections, tasks, and owned resources.
- Lists use stable domain keys.
- Memoization exists only where identity or measured performance requires it.
- Roblox event handlers do not bypass server authority.
- Mobile, gamepad, repeated mount/unmount, and relevant runtime behavior were tested.

