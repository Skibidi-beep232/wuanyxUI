

A Roblox Luau UI-library project with a Venyx-style page/section API, a dark interface, mobile layout support, and a collection of reusable controls.

> **Project/rebrand note:** This documentation uses the display name **Wuanyx UI**. The current upstream implementation still contains legacy `Venyx` identifiers and its loader points at the original repository. This pack does not alter or redistribute the implementation files. Before publishing a renamed runtime, make sure you have the project owner's permission and update the implementation's repository URL and branding consistently.

## Features documented by the current example and loader

- Pages and sections for organizing controls.
- Buttons, toggles, textboxes, keybinds, color pickers, sliders, and progress bars.
- Standard, searchable, and multi-select dropdowns.
- Notifications and confirmation dialogs.
- Theme accent changes.
- Mobile window scaling and touch dragging.
- Configuration export/import; file-based save/load where the runtime supports the required file APIs.
- Lazy-loaded extended controls and service helpers.

The exact available controls depend on the implementation files in the release you use. See [Components](docs/COMPONENTS.md) and [API](docs/API.md).

## Repository layout

The current lazy-loader expects the implementation modules to sit together in the repository root:

| File | Role |
|---|---|
| `loadersource.lua` | Entry point; loads the core module and installs lazy-loading stubs. |
| `core.lua` | Core UI, window, page, section, and base-control implementation. |
| `extra.lua` | Extended section controls. |
| `service.lua` | UI services such as notifications, configuration, theme, state, and performance helpers. |
| `virtual.lua` | Virtual-list implementation. |
| `example.lua` | Example usage of the public API. |
| `docs/` | Installation and API documentation. |

This documentation pack contains the documentation and a rebranded example only. It intentionally does **not** include the restricted implementation modules.

## Quick start

1. Put the authorized implementation files (`loadersource.lua`, `core.lua`, `extra.lua`, `service.lua`, and `virtual.lua`) in the root of your repository.
2. In `loadersource.lua`, set `BASE_URL` to the raw URL prefix of **your** repository. For example:

   ```lua
   local BASE_URL = "https://raw.githubusercontent.com/OWNER/REPOSITORY/refs/heads/main/"
   ```

3. Set `RAW_SOURCE_URL` in [`example.lua`](example.lua) to the raw URL of your `loadersource.lua`.
4. Run the example only in an environment where `game:HttpGet` and `loadstring` are supported and permitted. These APIs are not available in a normal Roblox Studio `LocalScript` by default.

See [Installation](docs/INSTALLATION.md) for details and limitations.

## Minimal usage

```lua
local RAW_SOURCE_URL = "https://raw.githubusercontent.com/OWNER/REPOSITORY/refs/heads/main/loadersource.lua"

local source = game:HttpGet(RAW_SOURCE_URL)
local chunk, compileError = loadstring(source)
assert(chunk, "Wuanyx loader compile failed: " .. tostring(compileError))

local Wuanyx = chunk()
assert(type(Wuanyx) == "table" and type(Wuanyx.new) == "function", "Wuanyx API was not returned")

local UI = Wuanyx.new({
    title = "Wuanyx UI",
    mobileSupport = true,
})

local page = UI:addPage("Home")
local section = page:addSection("General")

section:addButton("Test notification", function()
    UI:Notify("Wuanyx", "The UI is running.", 3)
end)
```

## Documentation

- [Installation](docs/INSTALLATION.md)
- [API reference](docs/API.md)
- [Components](docs/COMPONENTS.md)
- [Themes](docs/THEMES.md)
- [Example walkthrough](docs/EXAMPLES.md)
- [Changelog](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md)
- [Security](SECURITY.md)
- [Support](SUPPORT.md)

## Compatibility notes

- The loader is a client-side script loader, not a server-side security boundary.
- `mobileSupport` refers to the library window's responsive scaling and touch dragging. It does not replace Roblox's default mobile movement controls.
- Portable config transfer is provided by `ExportConfig` and `ImportConfig`. File-based save/load depends on runtime-provided `writefile`/`readfile` APIs.
- Keep the implementation's module filenames in sync with the loader. The lazy loader fetches `core.lua`, and on demand may fetch `extra.lua`, `service.lua`, and `virtual.lua`.
- The source's `CACHE_VERSION` is a cache revision. Do not assume it is the public release version.

## Attribution and license

The existing repository marks the implementation as a closed-source distribution and reserves all rights. Do not replace that notice with MIT or another open-source license unless the rights holder explicitly authorizes the change. See [`LICENSE.txt`](LICENSE.txt) and [`LICENSE-NOTES.md`](LICENSE-NOTES.md).

The original project reference is available at <https://github.com/Skibidi-beep232/venyxmoded>.
