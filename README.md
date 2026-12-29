[readme (2).md](https://github.com/user-attachments/files/36949772/readme.2.md)
# Wuanyx UI Library

A lightweight **Roblox Luau** UI library focused on fast startup (**FastBoot**), low memory overhead, and a clean **Black & White Monochrome** design.

- **Core Version:** `3.1.0` (`source.lua`)
- **Highlights:**
  - **Minimal Monochrome Design:** Dark surfaces with crisp white accents (white active tab indicator, white button press outline, fixed white toggle knob, and no subtitle divider bar).
  - **True Lazy Real-Instance Virtualization:** Sections with `virtualized = true` mount genuine UI controls only while visible and reuse parked slots through a bounded LRU cache to handle thousands of items smoothly.
  - **Built-in Key System:** Borderless, icon-free draggable black-and-white popup with a `-` collapse button (`KEY` floating pill), `RightShift` toggle shortcut, and support for `key`, `keys`, `keyUrl`, and custom `validator` functions.
  - **Multi-Device Ready:** Mouse and touch support out of the box (`mobileSupport = true`).
  - **Configuration Management:** JSON save / load / export / import, optional `autoSave`, and `ResetDefaults()`.
  - **Memory Safety & Diagnostics:** Scoped error capture (`GetErrors()`), automatic teardown on re-execution (`teardown`), and full cleanup via `UI:Destroy()`.

---

## Recommended Repository Layout

```text
wuanyx-ui-lib/
├── source.lua        # Core library (rename from source (43).lua)
├── example.lua       # Full showcase demo of all UI features
├── README.md         # Documentation
├── CHANGELOG.md      # Version history
├── CONTRIBUTING.md   # Contribution & performance guidelines
├── LICENSE           # MIT License
└── .gitignore
```

---

## Quick Start

Replace `<USERNAME>`, `<REPO>`, and `<BRANCH>` with your GitHub repository details after uploading `source.lua`:

```lua
local SOURCE_URL = "https://raw.githubusercontent.com/<USERNAME>/<REPO>/<BRANCH>/source.lua"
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

> **Note:** Make sure the filename in `SOURCE_URL` (`source.lua` or `loadersource.lua`) matches the exact file uploaded to your branch.

---

## Constructor Options: `Wuanyx.new(options)`

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `title` | `string` | `"Venyx"` | Main window title |
| `subtitle` | `string` | `"FastBoot 3.1.0"` | Subtitle text under the title |
| `author` | `string` | `nil` | Optional author caption |
| `performanceMode` | `string` | `"Normal"` | `"Normal"`, `"Performance"`, or `"Ultra"` |
| `mobileSupport` | `boolean` | `false` | Enables responsive touch-friendly scaling |
| `autoSleep` | `boolean` | `true` | Skips layout and theme work while UI is hidden |
| `autoPrewarm` | `boolean` | `false` | Prewarms lazy tabs after initial load |
| `autoVirtualizeThreshold` | `number` | `30` | Threshold hint for large section optimization |
| `teardown` | `boolean` | `true` | Destroys any previous instance on re-execution |
| `profile` | `boolean \| string` | enabled | Set to `false` to hide the bottom-left player card |
| `keySystem` | `table` | `nil` | Key System configuration (see below) |
| `configuration` | `table` | `nil` | `{ folder, fileName, autoSave, autoLoad }` |

---

## Built-in Key System (`options.keySystem` / `UI:ShowKeySystem`)

Supports four verification methods:

1. **Single Fixed Key (`key`):** Simple and fast for private testing.
2. **Multiple Keys (`keys`):** Array of accepted key strings.
3. **Remote Key File (`keyUrl`):** Reads valid key(s) from a raw URL (e.g. GitHub Raw or Pastebin).
4. **Custom Validator (`validator`):** Receives `inputKey`, returns `true/false, message`.

```lua
keySystem = {
    title = "Wuanyx • Key System",
    subtitle = "Enter your key to unlock the UI.",
    key = "WUANYX-2026",
    -- keys = { "KEY-1", "KEY-2" },
    -- keyUrl = "https://raw.githubusercontent.com/<USER>/<REPO>/<BRANCH>/keys.txt",
    -- validator = function(inputKey) return inputKey == "ABC", "Status message" end,
    getKeyUrl = "", -- leave empty or paste your key/Discord link
    remember = true,
    folder = "WuanyxUI",
    fileName = "saved_key.txt",
    toggleKey = Enum.KeyCode.RightShift,
    showToggleButton = true,
    revealMain = true,
    onSuccess = function(verifiedKey)
        print("Unlocked with:", verifiedKey)
    end,
    onFail = function(msg)
        print("Verify failed:", msg)
    end,
}
```

---

## Controls Reference

### Core Controls

| Method | Description |
| :--- | :--- |
| `section:addLabel(text)` | Single-line text label |
| `section:addParagraph(title, desc)` | Titled paragraph block |
| `section:addSeparator()` | Horizontal divider line |
| `section:addButton(opts, callback)` | Clickable button (supports `cooldown`, white press outline) |
| `section:addHoldButton(opts, cb)` | Press-and-hold confirmation button |
| `section:addToggle(opts, default, cb)` | On/Off switch (knob stays white in both states) |
| `section:addMobileSupportToggle(opts, def, cb)` | Quick toggle for mobile scaling |
| `section:addTextbox(opts, default, cb)` | Text input box |
| `section:addKeybind(opts, key, cb, changedCb)` | Rebindable key shortcut |
| `section:addSlider(opts, def, min, max, cb)` | Numeric range slider |
| `section:addDropdown(opts, list, def, cb)` | Single-select dropdown |
| `section:addSearchDropdown(title, list, def, cb)` | Searchable dropdown |
| `section:addMultiDropdown(title, list, defs, cb)` | Multi-select dropdown |

### Extended Controls

| Method | Description |
| :--- | :--- |
| `section:addColorPicker(opts, defColor, cb)` | Color selector |
| `section:addProgressBar(opts, value, cb)` | Progress indicator bar |
| `section:addRangeSlider(opts, dMin, dMax, min, max, cb)` | Dual-handle `[min, max]` slider |
| `section:addSegmentedControl(opts, items, def, cb)` | Segmented pill switcher |
| `section:addStepper(opts, def, min, max, step, cb)` | `-` / `+` value stepper |
| `section:addXYPad(opts, defX, defY, cb)` | 2D XY coordinate pad |
| `section:addRadioGroup(opts, items, def, cb)` | Single-choice radio list |
| `section:addNumberInput(opts, def, min, max, cb)` | Numeric input with optional unit |
| `section:addStat(opts, value, color)` | Compact stat readout |
| `section:addBadge(opts, text, status, cb)` | Status dot + pill badge |
| `section:addPlayerPicker(opts, def, cb)` | Server player selector |
| `section:addConsole(opts)` | Built-in log viewer (`Log`, `Clear`, `GetLines`) |
| `section:addVirtualList(opts, items, rowH, render)` | Virtualized custom row list |

### Control Handle Helpers

- `handle:AddInfo("Description")` — Adds an info (`i`) tooltip button.
- `handle:AddGear(function(sub) ... end)` — Adds a gear button for sub-options.
- `handle:OnChange(fn)` — Fires whenever the control value changes.
- `handle:Get()` / `handle:Set(val, silent)` / `handle:Update(opts)`.
- `handle:AddCleanup(item)` / `handle:Destroy()`.
- `handle:MoveUp()` / `MoveDown()` / `MoveToTop()` / `MoveToBottom()` / `MoveTo(idx)`.

---

## Notifications, Dialogs & Window Helpers

- `UI:Notify({ title, text, duration })` — Corner notification card.
- `UI:Toast({ title, subtitle, duration })` — Lightweight slide-in toast.
- `UI:Confirm(title, message, callback)` — Yes/No confirmation overlay.
- `UI:Popup({ title, content, options })` — Multi-button dialog modal.
- `UI:ShowLoadingScreen(options)` — Startup loading screen.
- `UI:addHomeTab(options)` — Adds a built-in overview home tab.
- `UI:FilterCurrentPage(query)` — Filters controls on the active page.
- `UI:toggle(visible)` / `UI:ToggleMinimise()` / `UI:ToggleMaximise()`.
- `UI:OpenSettings()` / `UI:CloseSettings()`.

---

## Themes & Presets

Includes 7 built-in presets: `default`, `classic`, `cobalt`, `ember`, `amethyst`, `frost`, `rose`.

```lua
UI:ChangeTheme("default") -- Apply a preset
UI:setTheme("Background", Color3.fromRGB(12, 14, 18))
UI:resetTheme()
```

---

## Config & Headless State

```lua
-- Headless state decoupled from UI Instances (ideal for lazy tabs)
UI:SetState("AutoSaveFlag", true)
local val = UI:GetState("AutoSaveFlag", false)
UI:OnStateChanged("AutoSaveFlag", function(newVal)
    print("State changed:", newVal)
end)

-- JSON config persistence
UI:SaveConfig()
UI:SaveConfigDebounced(nil, 0.5)
UI:LoadConfig()
UI:ResetDefaults()

-- Lua table export / import
local snapshot = UI:ExportConfig()
UI:ImportConfig(snapshot)
```

---

## Performance & Diagnostics

- **Virtualized Section:**
  ```lua
  local VirtualSec = LabPage:addSection({
      title = "Virtualized Controls",
      virtualized = true,
      viewportHeight = 250,
  })
  VirtualSec:ClearVirtual()
  ```
- **Lazy Tab:**
  ```lua
  local LazyPage = UI:addPage({ title = "Heavy Tab" })
  LazyPage:setLazyBuilder(function(page)
      local s = page:addSection({ title = "Loaded on Demand" })
      s:addLabel("Built only when this tab is first opened.")
  end)
  ```
- **Metrics & Error Log:**
  ```lua
  local stats = UI:GetPerfStats()
  local errors = UI:GetErrors()
  UI:ClearErrors()
  UI:SetPerformanceMode("Performance") -- "Normal" | "Performance" | "Ultra"
  UI:SetLowGpu(true)
  UI:SetReducedMotion(true)
  ```

---

## Notes

- **Wuanyx UI Library** is intended for UI development, internal debug panels, and Roblox Luau interface testing.
- Never hardcode private/admin API keys directly in public client-side scripts.
- Released under the **MIT License** — see [LICENSE](https://www.google.com/search?q=LICENSE) for details.
