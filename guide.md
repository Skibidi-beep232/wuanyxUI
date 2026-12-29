# Wuanyx UI Library — User Guide

Step-by-step guide to building fast, clean, and maintainable Roblox Luau interfaces with **Wuanyx UI Library v3.1.0**.

---

## 1. Loading the Library

Always load from the `main` branch raw URL (or pin a commit SHA for production stability):

```lua
local SOURCE_URL = "https://raw.githubusercontent.com/Skibidi-beep232/wuanyxUI/main/source.lua"
local body = game:HttpGet(SOURCE_URL .. "?t=" .. tostring(os.time()))
local fn, err = loadstring(body)
assert(fn, "[Wuanyx] Load failed: " .. tostring(err))
local Wuanyx = fn()
```

---

## 2. Creating Your Window

```lua
local UI = Wuanyx.new({
    title = "My Hub",
    subtitle = "v1.0",
    author = "YourName",
    performanceMode = "Normal", -- "Normal" | "Performance" | "Ultra"
    mobileSupport = true,
    teardown = true,            -- cleans up previous instance on re-run
    autoSleep = true,           -- pauses layout/theme work when hidden
    configuration = {
        folder = "MyHubConfig",
        fileName = "settings.json",
        autoSave = true,
        autoLoad = false,
    },
})
```

To hide the bottom-left player profile card, pass `profile = false`.

---

## 3. Organizing Tabs, Sub-Tabs & Lazy Pages

Use **lazy pages** for heavy tabs so startup remains instantaneous:

```lua
UI:addHomeTab({ title = "Home" })

local MainPage = UI:addPage({ title = "Main" })
local CoreSec = MainPage:addSection({ title = "Core", collapsible = true })
CoreSec:addLabel("Always mounted immediately.")

local HeavyPage = UI:addPage({ title = "Heavy Tab" })
HeavyPage:setLazyBuilder(function(page)
    local sec = page:addSection({ title = "Built On Demand" })
    sec:addLabel("Only created the first time this tab is opened.")
end)
```

---

## 4. Key System

The built-in monochrome Key System popup is **borderless**, **icon-free**, **draggable**, and can be collapsed to a floating `KEY` pill via the `-` button or toggled anytime with `RightShift`.

### Option A — Fixed Key
```lua
keySystem = {
    title = "Wuanyx • Key System",
    subtitle = "Enter your key to unlock.",
    key = "WUANYX-2026",
    remember = true,
    folder = "WuanyxUI",
    fileName = "saved_key.txt",
    toggleKey = Enum.KeyCode.RightShift,
    showToggleButton = true,
}
```

### Option B — Multiple Keys
```lua
keySystem = {
    title = "Wuanyx • Key System",
    keys = { "KEY-ALPHA", "KEY-BETA" },
    remember = true,
}
```

### Option C — Remote Raw Key File
```lua
keySystem = {
    title = "Wuanyx • Key System",
    keyUrl = "https://raw.githubusercontent.com/<USER>/<REPO>/main/keys.txt",
    remember = true,
}
```

### Option D — Custom Validator
```lua
keySystem = {
    title = "Wuanyx • Key System",
    getKeyUrl = "https://example.com/getkey",
    validator = function(inputKey)
        if inputKey == "VALID-KEY" then
            return true, "Key verified!"
        end
        return false, "Invalid key."
    end,
}
```

> **Security Tip:** Never put secret admin/private API keys directly inside client-side scripts.

---

## 5. Themes & Monochrome Accents

Built-in presets: `default`, `classic`, `cobalt`, `ember`, `amethyst`, `frost`, `rose`.

```lua
UI:ChangeTheme("default")
UI:setTheme("Background", Color3.fromRGB(12, 14, 18))
UI:resetTheme()
```

Note: In `v3.1.0`, the active tab indicator, button press outline, and toggle knob are locked to crisp **white** (`#FFFFFF`), and the topbar subtitle accent bar is removed.

---

## 6. Headless State & Config Persistence

Use `flag` on controls to bind them automatically to config export/import and headless state:

```lua
-- Listen even if the tab is lazy / not yet opened
UI:OnStateChanged("DemoFeature", function(value)
    print("DemoFeature changed:", value)
end)

UI:SetState("DemoFeature", true)
local isEnabled = UI:GetState("DemoFeature", false)

-- Disk JSON config
UI:SaveConfig()
UI:SaveConfigDebounced(nil, 0.5)
UI:LoadConfig()
UI:ResetDefaults()

-- Manual table export / import
local data = UI:ExportConfig()
UI:ImportConfig(data)
```

---

## 7. Virtualized Sections (Thousands of Controls)

Enable `virtualized = true` for sections that hold hundreds or thousands of controls:

```lua
local VirtualSec = LabPage:addSection({
    title = "Virtualized Controls",
    virtualized = true,
    viewportHeight = 250,
})

for i = 1, 1000 do
    VirtualSec:addToggle({
        title = "Toggle " .. i,
        default = false,
        flag = "VToggle_" .. i,
    })
end

-- Clear all virtual items cleanly
VirtualSec:ClearVirtual()
```

---

## 8. Performance Tuning & Troubleshooting

```lua
-- Adjust frame budget & overscan dynamically
UI:SetPerformanceMode("Performance") -- "Normal" | "Performance" | "Ultra"
UI:SetLowGpu(true)
UI:SetReducedMotion(true)

-- Batch bulk additions
UI:BeginBatch()
-- ...add many controls...
UI:EndBatch()

-- Inspect diagnostics
local stats = UI:GetPerfStats()
print(stats.InstanceCount, stats.ActiveVirtualRows)

local errs = UI:GetErrors()
for _, entry in ipairs(errs) do
    warn(entry)
end
UI:ClearErrors()
```

If something breaks after updating, make sure your executor is not serving a cached version by appending `"?t=" .. tostring(os.time())` to `SOURCE_URL`.
