
# Performance & Architecture Features

**Wuanyx UI Library v3.1.0** ([`source.lua`](https://github.com/Skibidi-beep232/wuanyxUI/blob/main/source.lua)) is engineered for fast startup, smooth scrolling, and low memory usage across desktop and mobile devices.

---

## Core Highlights

| Area | Feature | Benefit |
| :--- | :--- | :--- |
| **Virtualization** | True Lazy Real-Instance Virtualization + LRU Cache | Renders genuine UI controls only while visible, handling thousands of items without lag or fake imitation rows. |
| **Startup** | Lazy Tabs (`_lazyBuilder`) & Chunked Prewarm | Builds heavy pages only when first opened, keeping initial launch responsive. |
| **Memory** | Weak-Key Tables & O(1) Connection Hash Sets | Prevents memory leaks when controls or themes are destroyed or refreshed. |
| **Input** | Lazy Drag Listeners | Binds `InputChanged`/`InputEnded` only during active drags — zero idle listener overhead. |
| **GPU & Layout** | Auto-Sleep & Dirty-Flag Coalescing | Skips layout/theme work while hidden (`Visible = false`) and merges resize requests to 1 pass per frame. |
| **Garbage Collection** | Zero-Allocation Filtering & Row Reuse | Reuses existing dropdown/animation instances instead of cloning and destroying on every keystroke or click. |
| **Theming** | Per-Key Weak `_themeBuckets` | `setTheme()` updates only the affected instances in O(K) time instead of scanning the entire UI tree. |
| **Stability** | Re-Execute Teardown & Scoped Error Log | Cleans up previous instances automatically on re-run and isolates callback errors via `GetErrors()`. |

---

## Deep Dive

### 1. True Lazy Real-Instance Virtualization
Sections created with `virtualized = true` register lightweight descriptors instead of building thousands of Instances immediately:
- Only controls inside (and slightly around) the visible viewport are mounted as **real Wuanyx controls** with original styling and animations.
- Scrolled-off slots are parked in a bounded **LRU cache** (`Visible = false`) so scrolling back reuses existing instances instead of destroying and rebuilding them.
- Live control values are preserved automatically when rows are parked or unmounted.
- Virtual scrolling pauses automatically while dragging sliders, range sliders, or XY pads inside a virtualized viewport.

```lua
local VirtualSec = LabPage:addSection({
    title = "Virtualized Controls",
    virtualized = true,
    viewportHeight = 250,
})
```

### 2. FastBoot Lazy Tabs & Headless State
Heavy tabs can be deferred until the user actually clicks them using `setLazyBuilder(fn)`. Paired with the decoupled headless state store (`SetState`, `GetState`, `OnStateChanged`) and `_pendingConfig`, saved config values apply smoothly even before a tab is built.

### 3. O(1) Connections & Leak-Free Cleanup
- `ui._connections` uses a hash set (`{ [RBXScriptConnection] = true }`) instead of linear `table.remove` scans.
- `_themeObjects` and `_themeBuckets` use weak keys (`__mode = "k"`), allowing garbage collection of destroyed Instances automatically.
- `UI:Destroy()` and `VirtualSec:ClearVirtual()` explicitly disconnect tracked events and clear control registries.

### 4. Smart Input & Rendering Budgets
- **Lazy Input:** Slider, XY pad, and popup drag listeners attach only while pressed and disconnect on release.
- **Auto-Sleep:** When the window is collapsed (`self._main.Visible = false`), layout passes and theme repaints pause until the UI is reopened.
- **Performance Modes:** Switch dynamically between `"Normal"`, `"Performance"`, and `"Ultra"` via `UI:SetPerformanceMode(mode)` to adjust frame budget and virtual overscan.
- **Low-GPU & Reduced Motion:** Toggle lightweight rendering with `UI:SetLowGpu(true)` and `UI:SetReducedMotion(true)`.

### 5. Zero-Allocation Search, Memoization & Lazy Dropdowns
- Dropdowns with more than **32 items** operate lazily and reuse option rows via `_rebindOption` on refresh/update.
- Search filtering toggles visibility without destroying/recreating option Instances on every keystroke.
- Text measurement uses a memoized cache (capped at **1,024** entries) and asset resolution deduplicates requests via LRU caching.
- Button press animations reuse a single `UIStroke` overlay rather than calling `Instance:Clone()`.

### 6. Clean Monochrome UX & Key System
- Pure black-and-white design with white active tab indicator, white button press outline flash, fixed white toggle knob, and no subtitle accent bar.
- Built-in draggable, icon-free, borderless **Key System** (`UI:ShowKeySystem`) with `-` minimize toggle (`KEY` floating pill), `RightShift` shortcut, and optional remembered key persistence.

### 7. Safe GUI Parenting & Diagnostics
- Automatically selects the safest available GUI parent in order: explicit `options.Parent` → `gethui()` / `get_hidden_gui()` → `CoreGui` (outside Studio) → `LocalPlayer.PlayerGui`.
- Monitor runtime health anytime with `UI:GetPerfStats()`, `UI:GetErrors()`, and `UI:ClearErrors()`.

---

## Benchmarks & Live Testing

Open the **Perf Lab** and **Monitor** tabs in [example.lua](https://www.google.com/search?q=example.lua) to test **500 / 1,000 / 5,000 / 10,000** virtualized controls and watch live FPS, Ping, UI Instance count, active virtual rows, and error count in your target environment.
