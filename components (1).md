# UI Components Reference

Complete reference for all controls, overlays, and handle helpers in **Wuanyx UI Library v3.1.0** ([`source.lua`](https://github.com/Skibidi-beep232/wuanyxUI/blob/main/source.lua)).

---

## Table of Contents

- [Core Controls](#core-controls)
- [Extended Controls](#extended-controls)
- [Overlays & Dialogs](#overlays--dialogs)
- [Control Handle Helpers](#control-handle-helpers)
- [Section & Page Helpers](#section--page-helpers)

---

## Core Controls

### `addLabel(text)`
Single-line text label.
```lua
local lbl = Sec:addLabel("Status: Idle")
lbl:Set("Status: Ready")
```

### `addParagraph(titleOrOptions, description)`
Titled multi-line description block.
```lua
Sec:addParagraph("Welcome", "Clean monochrome UI with FastBoot initialization.")
```

### `addSeparator()`
Subtle horizontal divider between control groups.
```lua
Sec:addSeparator()
```

### `addButton(titleOrOptions, callback)`
Clickable button with press feedback (white outline flash) and optional cooldown.
```lua
Sec:addButton({
    title = "Refresh",
    cooldown = 0.5,
    callback = function()
        print("Clicked!")
    end,
})
```

### `addHoldButton(titleOrOptions, durationOrCallback, callback)`
Press-and-hold confirmation button for destructive or reset actions.
```lua
Sec:addHoldButton({
    title = "Hold to Reset",
    duration = 0.8,
    confirmText = "Keep holding...",
    doneText = "Reset Done!",
    callback = function()
        UI:ResetDefaults()
    end,
})
```

### `addToggle(titleOrOptions, defaultValue, callback)`
Boolean switch. The toggle knob remains white in both ON and OFF states.
```lua
Sec:addToggle({
    title = "Enable Option",
    default = false,
    flag = "EnableOption",
    callback = function(state)
        print("State:", state)
    end,
})
```

### `addMobileSupportToggle(titleOrOptions, defaultValue, callback)`
Convenience toggle directly controlling touch/mobile scaling.
```lua
Sec:addMobileSupportToggle({
    title = "Mobile Support",
    default = true,
    flag = "MobileSupport",
})
```

### `addTextbox(titleOrOptions, defaultValue, callback)`
Text input field. `callback` receives `(text, focusLost)`.
```lua
Sec:addTextbox({
    title = "Window Title",
    default = "Wuanyx UI",
    flag = "WindowTitle",
    callback = function(text, focusLost)
        if focusLost and text ~= "" then
            UI:setTitle(text)
        end
    end,
})
```

### `addKeybind(titleOrOptions, key, callback, changedCallback)`
Rebindable keyboard shortcut control.
```lua
Sec:addKeybind({
    title = "Toggle UI",
    key = Enum.KeyCode.RightControl,
    flag = "ToggleUIKey",
    callback = function()
        UI:toggle()
    end,
})
```

### `addSlider(titleOrOptions, defaultValue, minValue, maxValue, callback)`
Numeric slider with configurable range and step.
```lua
Sec:addSlider({
    title = "Opacity %",
    default = 80,
    min = 0,
    max = 100,
    step = 1,
    flag = "Opacity",
    callback = function(val)
        print("Opacity:", val)
    end,
})
```

### `addDropdown(titleOrOptions, list, defaultValue, callback)`
Single-selection dropdown menu.
```lua
Sec:addDropdown("Quality", { "Low", "Medium", "High", "Ultra" }, "High", function(choice)
    print("Quality:", choice)
end)
```

### `addSearchDropdown(title, list, defaultValue, callback)`
Dropdown with real-time search filtering (row reuse with zero rebuild churn).
```lua
Sec:addSearchDropdown("Theme", { "default", "classic", "cobalt", "ember", "amethyst", "frost", "rose" }, "default", function(name)
    UI:ChangeTheme(name)
end)
```

### `addMultiDropdown(title, list, defaultValues, callback)`
Multi-select dropdown returning an array of selected items.
```lua
Sec:addMultiDropdown("Modules", { "Stats", "Console", "Toasts" }, { "Stats" }, function(selected)
    print("Selected:", #selected)
end)
```

---

## Extended Controls

### `addColorPicker(titleOrOptions, defaultColor, callback)`
Full HSV color picker popup.
```lua
Sec:addColorPicker({
    title = "Accent Color",
    default = Color3.fromRGB(255, 255, 255),
    flag = "CustomAccent",
    callback = function(color)
        UI:setTheme("ModernAccent", color)
    end,
})
```

### `addProgressBar(titleOrOptions, initialValue, callback)`
Visual progress indicator updated via `:Set(percent, silent)`.
```lua
local bar = Sec:addProgressBar("Load Progress", 45)
bar:Set(80, true)
```

### `addRangeSlider(titleOrOptions, defaultMin, defaultMax, minValue, maxValue, callback)`
Dual-thumb slider returning `(minVal, maxVal)`.
```lua
Sec:addRangeSlider({
    title = "Value Range",
    defaultMin = 20,
    defaultMax = 75,
    min = 0,
    max = 100,
    step = 1,
    flag = "ValueRange",
    callback = function(minV, maxV)
        print(minV, "->", maxV)
    end,
})
```

### `addSegmentedControl(titleOrOptions, items, defaultValue, callback)`
Compact horizontal pill switcher.
```lua
Sec:addSegmentedControl({
    title = "Mode",
    items = { "Normal", "Performance", "Ultra" },
    default = "Normal",
    flag = "PerfMode",
    callback = function(mode)
        UI:SetPerformanceMode(mode)
    end,
})
```

### `addStepper(titleOrOptions, defaultValue, minValue, maxValue, stepValue, callback)`
Increment/decrement (`-` / `+`) numeric control.
```lua
Sec:addStepper({
    title = "Step Count",
    default = 10,
    min = 0,
    max = 100,
    step = 5,
    flag = "StepCount",
    callback = function(val) print(val) end,
})
```

### `addNumberInput(titleOrOptions, defaultValue, minValue, maxValue, callback)`
Direct numeric input box with optional unit selector (`GetUnit` / `SetUnit`).
```lua
Sec:addNumberInput({
    title = "Refresh Interval",
    default = 1,
    min = 0.5,
    max = 10,
    flag = "RefreshInterval",
    callback = function(val) print(val) end,
})
```

### `addRadioGroup(titleOrOptions, items, defaultValue, callback)`
Single-choice radio button group (`Get`, `Set`, `Refresh`).
```lua
Sec:addRadioGroup({
    title = "Alignment",
    items = { "Left", "Center", "Right" },
    default = "Left",
    flag = "Alignment",
    callback = function(val) print(val) end,
})
```

### `addXYPad(titleOrOptions, defaultX, defaultY, callback)`
Interactive 2D coordinate selector returning normalized `(x, y)`.
```lua
Sec:addXYPad({
    title = "XY Preview",
    defaultX = 0.5,
    defaultY = 0.5,
    flag = "XYPreview",
    callback = function(x, y)
        print(string.format("%.2f, %.2f", x, y))
    end,
})
```

### `addStat(titleOrOptions, initialValue, valueColor)`
Compact key-value readout for live metrics (FPS, Ping, Instance counts).
```lua
local fpsStat = Sec:addStat({ title = "FPS", value = "60" })
fpsStat:Set("144")
```

### `addBadge(titleOrOptions, badgeText, statusOrColor, actionCallback)`
Status indicator dot with colored pill badge.
```lua
local badge = Sec:addBadge({ title = "State", text = "Running", status = "running" })
badge:Set("Ready", "ok")
```

### `addPlayerPicker(titleOrOptions, defaultPlayer, callback)`
Live server player selector (`Get`, `GetPlayer`, `Set`, `Refresh`).
```lua
Sec:addPlayerPicker({
    title = "Select Player",
    flag = "SelectedPlayer",
    excludeLocal = false,
    callback = function(player, name)
        print(name, player)
    end,
})
```

### `addConsole(titleOrOptions)`
Embedded scrollable log console (`Log`, `Clear`, `GetLines`).
```lua
local consoleBox = Sec:addConsole({ title = "Logs" })
consoleBox:Log("[Wuanyx] Initialized.")
```

### `addVirtualList(titleOrOptions, items, rowHeight, renderRow)`
Virtualized custom row list for large string/object datasets (`SetItems`, `GetItems`).
```lua
local vList = Sec:addVirtualList("Items", { "Item 1", "Item 2" }, 28, function(row, item)
    -- populate row frame
end)
```

---

## Overlays & Dialogs

| Method | Description |
| :--- | :--- |
| `UI:Notify({ title, text, duration })` | Corner notification card |
| `UI:Toast({ title, subtitle, duration })` | Slide-in toast banner |
| `UI:Confirm(title, message, callback)` | Yes / No confirmation dialog |
| `UI:Popup({ title, content, options })` | Custom multi-button modal |
| `UI:ShowLoadingScreen(options)` | Startup loading overlay |
| `UI:ShowKeySystem(options)` | Built-in monochrome Key System popup |

---

## Control Handle Helpers

Most controls return a `handle` supporting:

- `handle:Get()` / `handle:Set(value, silent)` — Read or update value without re-firing callback when `silent = true`.
- `handle:Update(options)` — Dynamically patch control properties.
- `handle:OnChange(fn)` — Attach an additional change listener.
- `handle:AddInfo("description")` — Adds an `i` tooltip button.
- `handle:AddGear(function(sub) ... end)` — Adds a gear popover for sub-controls.
- `handle:Pin()` / `Unpin()` / `TogglePin()` / `IsPinned()` — Pin state helpers.
- `handle:MoveUp()` / `MoveDown()` / `MoveToTop()` / `MoveToBottom()` / `MoveTo(index)` — Reorder inside section.
- `handle:AddCleanup(item)` / `handle:Destroy()` — Explicit teardown and connection cleanup.

---

## Section & Page Helpers

- **Section:** `SetCollapsed(bool)`, `ToggleCollapsed()`, `ClearVirtual()`, `Resize(immediate)`, `getModule(info)`
- **Page:** `addSubTab(opts)`, `setLazyBuilder(fn)`, `BuildNow()`, `ToggleSubTabs(state)`, `setOrderPos(pos)`, `Resize(immediate)`
- **UI:** `addHomeTab(opts)`, `SelectPage(pageOrTitle)`, `FilterCurrentPage(query)`, `OpenSettings()`, `CloseSettings()`, `toggle(visible)`, `ToggleMinimise()`, `ToggleMaximise()`
