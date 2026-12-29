
# Wuanyx UI Library

A fast, lightweight **Roblox Luau** UI library featuring **FastBoot** lazy initialization, **True Lazy Real-Instance Virtualization**, a built-in **Monochrome Key System**, and a clean **Black & White** aesthetic.

- **Repository:** [Skibidi-beep232/wuanyxUI](https://github.com/Skibidi-beep232/wuanyxUI)
- **Core Library:** [`source.lua`](https://github.com/Skibidi-beep232/wuanyxUI/blob/main/source.lua) (`v3.1.0`)
- **Documentation:** [UI Components](COMPONENTS.md) · [User Guide](GUIDE.md) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [License](https://www.google.com/search?q=LICENSE)

---

## Features

- **Minimal Monochrome UI:** Dark surfaces with crisp white accents (white active tab indicator, white button press outline, fixed white toggle knob, and no subtitle accent bar).
- **True Lazy Real-Instance Virtualization:** Sections configured with `virtualized = true` mount genuine controls only while visible and reuse parked slots via a bounded LRU cache.
- **Built-in Key System:** Borderless, icon-free draggable popup with a `-` collapse button (`KEY` floating pill), `RightShift` toggle key, disk caching (`remember`), and support for `key`, `keys`, `keyUrl`, and custom `validator` callbacks.
- **Mobile & Desktop Ready:** Mouse and touch support enabled with `mobileSupport = true`.
- **Headless State & Config Persistence:** JSON save / load / export / import, `autoSave`, `ResetDefaults()`, and state listeners decoupled from Instances.
- **Fault Isolation & Diagnostics:** Automatic re-execution `teardown`, error capture (`GetErrors()`), performance metrics (`GetPerfStats()`), and clean teardown via `UI:Destroy()`.

---

## Quick Start

```lua
local SOURCE_URL = "https://raw.githubusercontent.com/Skibidi-beep232/wuanyxUI/main/source.lua"
local body = game:HttpGet(SOURCE_URL .. "?t=" .. tostring(os.time()))
local fn, err = loadstring(body)
assert(fn, "[Wuanyx] Load failed: " .. tostring(err))
local Wuanyx = fn()

local UI = Wuanyx.new({
    title = "Wuanyx UI",
    subtitle = "v3.1.0",
    performanceMode = "Normal", -- "Normal" | "Performance" | "Ultra"
    mobileSupport = true,
})

local MainPage = UI:addPage({ title = "Main" })
local Sec = MainPage:addSection({ title = "Basic", collapsible = true })

Sec:addToggle({
    title = "Demo Toggle",
    default = false,
    flag = "DemoToggle",
    callback = function(state)
        print("Toggle:", state)
    end,
})

Sec:addButton({
    title = "Say Hello",
    callback = function()
        UI:Notify({ title = "Wuanyx UI", text = "Hello world!", duration = 2.5 })
    end,
})
```

---

## Repository Structure

```text
wuanyxUI/
├── source.lua        # Core single-file library (v3.1.0)
├── example.lua       # Complete runnable showcase
├── README.md         # Overview & quick start
├── COMPONENTS.md     # Full UI components & handle API reference
├── GUIDE.md          # Step-by-step usage guide
├── CHANGELOG.md      # Release history
├── CONTRIBUTING.md   # Contribution & performance guardrails
├── LICENSE           # MIT License
└── .gitignore
```

---

## Constructor Options: `Wuanyx.new(options)`

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `title` | `string` | `"Venyx"` | Main window title |
| `subtitle` | `string` | `"FastBoot 3.1.0"` | Subtitle text beneath the title |
| `author` | `string` | `nil` | Optional author caption |
| `performanceMode` | `string` | `"Normal"` | `"Normal"`, `"Performance"`, or `"Ultra"` |
| `mobileSupport` | `boolean` | `false` | Enables responsive touch scaling |
| `autoSleep` | `boolean` | `true` | Pauses layout/theme work while UI is hidden |
| `autoPrewarm` | `boolean` | `false` | Prewarms lazy pages after startup |
| `autoVirtualizeThreshold` | `number` | `30` | Threshold hint for large section optimization |
| `teardown` | `boolean` | `true` | Destroys any previous instance on re-execution |
| `profile` | `boolean \| string` | enabled | Set `false` to hide the bottom-left player card |
| `keySystem` | `table` | `nil` | Built-in Key System options ([see Guide](https://www.google.com/search?q=GUIDE.md%23key-system)) |
| `configuration` | `table` | `nil` | `{ folder, fileName, autoSave, autoLoad }` |

---

## Documentation Links

- **[UI Components Reference (`COMPONENTS.md`)](COMPONENTS.md)** — Every core control, extended control, overlay/dialog, and handle helper with examples.
- **[User Guide (`GUIDE.md`)](GUIDE.md)** — Detailed walkthrough for tabs, lazy pages, Key System, themes, configs, headless state, virtualization, and troubleshooting.
- **[Showcase Script (example.lua)](https://www.google.com/search?q=example.lua)** — Ready-to-run demo featuring Home tab, Core Controls, Extended Controls, Monitor, and Perf Lab.
- **[Changelog (`CHANGELOG.md`)](CHANGELOG.md)** — Version history and changes.
- **[Contributing (`CONTRIBUTING.md`)](CONTRIBUTING.md)** — Performance rules and PR checklist.

---

## License

Released under the [MIT License](https://www.google.com/search?q=LICENSE). Intended for Roblox Luau UI development, internal debug tools, and interface testing.
