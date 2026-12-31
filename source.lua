-- Venyx Modded (Single-File Merged Build)
-- Merged from latest: core.lua + service.lua + virtual.lua + extra.lua
-- Fixed: virtual dropdown popup UIScale math + diagnostic warnings.

--[[
    Venyx Modded UI Library 3.1.0 - FastBoot & Memory Edition

    -- [OPT-ARCHITECTURE] GUIDE FOR FUTURE AI / DEVELOPERS:
    --   Tags used throughout this file:
    --     [OPT:MEMORY]  -> Weak tables, O(1) connection hash sets, leak-free cleanup
    --     [OPT:CPU]     -> Cached TweenInfo, fast safeFire (no table.pack), no pcall in makeText
    --     [OPT:GC]      -> Zero-allocation Dropdown filtering, reusable venyxPop overlay (no Clone)
    --     [OPT:GPU]     -> Set Visible=false when collapsed, avoid unnecessary startup tweens
    --     [OPT:INPUT]   -> Lazy InputChanged/InputEnded bound ONLY during active drag (0 idle cost)
    --     [OPT:FIX]     -> Non-jumping Textbox focus anchor, Keybind cleanup, dead-code removal
    --     [OPT:AI-NOTE] -> Guardrails so future edits do NOT regress memory/FPS optimizations
    --
    --   [OPT:AI-NOTE] Rules to preserve when adding features:
    --     1. NEVER use table.remove linear scans on ui._connections; keep it as a hash set.
    --     2. NEVER store Instances strongly in _themeObjects; keep weak-key table (__mode = "k").
    --     3. NEVER bind UserInputService.InputChanged/InputEnded globally per control; bind lazily on drag (main window drag uses a single guarded listener).
    --     4. NEVER call Instance:Clone() + ClearAllChildren() inside click/hover animations.
    --     5. NEVER destroy & recreate Dropdown option Instances on every search keystroke.
    --     6. Keep self._main.Visible = false whenever collapsed so hidden UI stops GPU draw calls.
    --     7. Coalesce Section:Resize() and Page:Resize() via dirty flags (1 layout pass per frame).
    --     8. Keep hidden pages & collapsed UI asleep (defer Resize & theme work until shown).
    --     9. Use per-key weak-keyed _themeBuckets so setTheme() touches ONLY affected instances.
    --    10. Keep Dropdown lazy (>32 items) and reuse rows via _rebindOption on Refresh/Update.
    --    11. Keep lazy tabs (_lazyBuilder) + _pendingConfig + headless _state decoupled from Instances.
    --    12. Use TextMetrics memoization (cap 1024) and LRU AssetResolver deduplication (no blocking I/O).
    --    13. For Textbox & Keybind pills: AnchorPoint=(1,0.5) MUST pair with Position=(1,-10,0.5,0).
    --        Never use (1,-110,0.5,-8) (that was a legacy offset bug that shifts pills left & to top).

    PURPOSE:
      Paste this complete file into Pastefy (or host it as a raw .lua file).
      The file returns the Venyx API table and does NOT create a demo window.

    EXECUTOR USAGE:
      local Venyx = loadstring(game:HttpGet("YOUR_RAW_SOURCE_URL"))()
      local UI = Venyx.new("My Hub")

    API STYLE:
      local Page = UI:addPage("Main")
      local Section = Page:addSection("Controls")
      Section:addButton("Click", function() print("Clicked") end)

    This is an independently authored Venyx-inspired UI library. It does not
    download, include, or execute the original Venyx source code. It provides
    a familiar API style and a dark visual theme, but is not an official release.

    GUI parenting:
      - Explicit options.Parent is used when supplied.
      - Executor gethui()/get_hidden_gui() is preferred when available.
      - CoreGui is the next fallback outside Studio.
      - LocalPlayer.PlayerGui is the final fallback.

    IMPORTANT:
      Client-side UI libraries run locally. Executor-specific APIs are optional
      and are only used for GUI parenting and file persistence where available.
]]

local Venyx = {}
Venyx.__index = Venyx
Venyx.Version = "3.1.0"
Venyx.Name = "Venyx Modded"
Venyx.Build = "FastBoot-310-Virtualized"
Venyx.SourceBytes = 0

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local TextService = game:GetService("TextService")
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local StatsService = game:GetService("Stats")

local UI = {}
UI.__index = UI
local Page = {}
Page.__index = Page
local Section = {}
Section.__index = Section

-- [DESIGN] Venyx Obsidian-Blue Default Palette:
-- Deep matte Venyx blacks with subtle cool undertone + refined modern blue accent (#3B82F6).
-- [DESIGN] Unified semantic status & neutral UI tokens (replaces scattered RGB literals).
local SEMANTIC = {
    Success = Color3.fromRGB(68, 214, 118),
    Warn = Color3.fromRGB(245, 176, 65),
    Danger = Color3.fromRGB(235, 87, 87),
    Info = Color3.fromRGB(88, 166, 255),
    Idle = Color3.fromRGB(145, 152, 165),
    Placeholder = Color3.fromRGB(136, 144, 158),
    RingIdle = Color3.fromRGB(96, 104, 118),
    BannerBlue = Color3.fromRGB(36, 74, 138),
    Hairline = Color3.fromRGB(255, 255, 255),
}

local function applyHairlineStroke(target, transparency, color)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or SEMANTIC.Hairline
    stroke.Thickness = 1
    stroke.Transparency = transparency ~= nil and transparency or 0.9
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = target
    return stroke
end

local tween -- forward declaration so bindSubtleHover captures the local tween
local function bindSubtleHover(ui, target, handle)
    if not ui or not target or not handle or not handle._track then return end
    local prop = (target:IsA("ImageButton") or target:IsA("ImageLabel")) and "ImageColor3" or "BackgroundColor3"
    handle:_track(target.MouseEnter:Connect(function()
        if not handle._destroyed and target.Parent then
            local hoverCol = handle._customHoverColor or handle._customBgColor or ui.Theme.LightContrast
            tween(target, 0.12, { [prop] = hoverCol }, nil, nil, ui)
        end
    end))
    handle:_track(target.MouseLeave:Connect(function()
        if not handle._destroyed and target.Parent then
            local baseCol = handle._customBgColor or ui.Theme.DarkContrast
            tween(target, 0.14, { [prop] = baseCol }, nil, nil, ui)
        end
    end))
end

local DEFAULT_THEME = {
    Background = Color3.fromRGB(12, 14, 18),
    Glow = Color3.fromRGB(2, 4, 10),
    Accent = Color3.fromRGB(7, 8, 11),
    LightContrast = Color3.fromRGB(19, 23, 30),
    DarkContrast = Color3.fromRGB(9, 11, 15),
    TextColor = Color3.fromRGB(238, 243, 252),
    ModernAccent = Color3.fromRGB(255, 255, 255),
}

-- [OPT:UX] Built-in Venyx theme presets (applied via O(K) _themeBuckets).
local THEME_PRESETS = {
    default = DEFAULT_THEME,
    classic = {
        Background = Color3.fromRGB(24, 24, 24),
        Glow = Color3.fromRGB(0, 0, 0),
        Accent = Color3.fromRGB(10, 10, 10),
        LightContrast = Color3.fromRGB(20, 20, 20),
        DarkContrast = Color3.fromRGB(14, 14, 14),
        TextColor = Color3.fromRGB(255, 255, 255),
        ModernAccent = Color3.fromRGB(104, 166, 185),
    },
    cobalt = {
        Background = Color3.fromRGB(18, 22, 32),
        Glow = Color3.fromRGB(8, 16, 36),
        Accent = Color3.fromRGB(12, 16, 26),
        LightContrast = Color3.fromRGB(28, 34, 48),
        DarkContrast = Color3.fromRGB(15, 19, 28),
        TextColor = Color3.fromRGB(238, 244, 255),
        ModernAccent = Color3.fromRGB(88, 156, 255),
    },
    ember = {
        Background = Color3.fromRGB(28, 20, 18),
        Glow = Color3.fromRGB(36, 10, 6),
        Accent = Color3.fromRGB(18, 12, 10),
        LightContrast = Color3.fromRGB(40, 28, 24),
        DarkContrast = Color3.fromRGB(22, 15, 13),
        TextColor = Color3.fromRGB(255, 242, 235),
        ModernAccent = Color3.fromRGB(240, 118, 68),
    },
    amethyst = {
        Background = Color3.fromRGB(24, 18, 32),
        Glow = Color3.fromRGB(24, 8, 40),
        Accent = Color3.fromRGB(16, 11, 24),
        LightContrast = Color3.fromRGB(36, 26, 48),
        DarkContrast = Color3.fromRGB(20, 14, 28),
        TextColor = Color3.fromRGB(246, 238, 255),
        ModernAccent = Color3.fromRGB(178, 122, 255),
    },
    frost = {
        Background = Color3.fromRGB(20, 28, 32),
        Glow = Color3.fromRGB(10, 28, 34),
        Accent = Color3.fromRGB(13, 19, 23),
        LightContrast = Color3.fromRGB(30, 42, 48),
        DarkContrast = Color3.fromRGB(16, 22, 26),
        TextColor = Color3.fromRGB(236, 250, 255),
        ModernAccent = Color3.fromRGB(102, 214, 232),
    },
    rose = {
        Background = Color3.fromRGB(30, 19, 24),
        Glow = Color3.fromRGB(38, 8, 20),
        Accent = Color3.fromRGB(20, 11, 16),
        LightContrast = Color3.fromRGB(42, 27, 34),
        DarkContrast = Color3.fromRGB(24, 14, 19),
        TextColor = Color3.fromRGB(255, 238, 245),
        ModernAccent = Color3.fromRGB(240, 110, 158),
    },
}

-- [OPT:UX][OPT:FASTBOOT] Extensible icon registry with optional Lucide Icons (spritesheet ImageRect) support.
local LUCIDE_PROVIDER = nil
local LUCIDE_DEFAULT_SIZE = 48
local NAMED_ICONS = { settings = nil, combat = nil, info = nil }
local DEFAULT_TAB_LUCIDE = {
    main = "lucide:home",
    home = "lucide:home",
    components = "lucide:layers",
    monitor = "lucide:activity",
    ["perf lab"] = "lucide:gauge",
    performance = "lucide:gauge",
    combat = "lucide:swords",
    visuals = "lucide:eye",
    player = "lucide:user",
    settings = "lucide:settings",
    config = "lucide:save",
    misc = "lucide:sliders",
    teleport = "lucide:map-pin",
    farm = "lucide:zap",
    info = "lucide:info",
}

local function setLucideProvider(moduleOrFn, defaultSize)
    if type(moduleOrFn) == "table" and type(moduleOrFn.GetAsset) == "function" then
        LUCIDE_PROVIDER = moduleOrFn
    elseif type(moduleOrFn) == "function" then
        LUCIDE_PROVIDER = { GetAsset = moduleOrFn }
    else
        LUCIDE_PROVIDER = nil
    end
    if tonumber(defaultSize) then LUCIDE_DEFAULT_SIZE = tonumber(defaultSize) end
    return LUCIDE_PROVIDER ~= nil
end

local function loadLucideFromUrl(url, defaultSize)
    if type(url) ~= "string" or url == "" then return false, "Invalid Lucide URL" end
    local okHttp, body = pcall(function() return game:HttpGet(url) end)
    if not okHttp or type(body) ~= "string" or #body == 0 then
        return false, "Failed to download Lucide module"
    end
    local fn, compileErr = loadstring(body)
    if type(fn) ~= "function" then return false, "Lucide compile error: " .. tostring(compileErr) end
    local okRun, mod = pcall(fn)
    if not okRun then return false, "Lucide runtime error: " .. tostring(mod) end
    local okSet = setLucideProvider(mod, defaultSize)
    return okSet, okSet and mod or "Lucide module missing GetAsset()"
end

local function registerNamedIcon(name, assetOrSpec)
    if type(name) == "string" and name ~= "" and assetOrSpec ~= nil then
        NAMED_ICONS[name:lower()] = assetOrSpec
    end
end

local function resolveNamedIcon(value)
    if type(value) == "string" then
        local found = NAMED_ICONS[value:lower()]
        if found ~= nil then return found end
    end
    return value
end

local CLASSIC_ASSETS = {
    Main = "rbxassetid://4641149554",
    Glow = "rbxassetid://5028857084",
    Pages = "rbxassetid://5012534273",
    TopBar = "rbxassetid://4595286933",
    Module = "rbxassetid://5028857472",
    SliderCircle = "rbxassetid://4608020054",
}
local CLASSIC_SLICE = Rect.new(2, 2, 298, 298)
local CLASSIC_PANEL_SLICE = Rect.new(4, 4, 296, 296)

local VALID_THEME_KEYS = {
    Background = true,
    Glow = true,
    Accent = true,
    LightContrast = true,
    DarkContrast = true,
    TextColor = true,
    ModernAccent = true,
}

-- [OPT:CPU][OPT:SCALE] Rate-limited callback runner without table.pack allocation.
-- Prevents console/CPU lockups if a user callback throws repeatedly during drags.
local _lastWarnTime = 0
local _warnedSources = {}
local _warnedOrder = {}
local MAX_WARNED_SOURCES = 64
local _suppressedWarns = 0
local function safeFire(callback, ...)
    if type(callback) ~= "function" then return end
    local ok, err = pcall(callback, ...)
    if not ok then
        local now = os.clock()
        local errKey = tostring(err)
        _warnedSources = _warnedSources or {}
        _warnedOrder = _warnedOrder or {}
        if not _warnedSources[errKey] or (now - _warnedSources[errKey] >= 1.5) then
            local suffix = _suppressedWarns > 0 and (" (+" .. tostring(_suppressedWarns) .. " suppressed)") or ""
            warn("[Venyx Modded] Callback error: " .. errKey .. suffix)
            if _warnedSources[errKey] == nil then
                _warnedOrder[#_warnedOrder + 1] = errKey
                while #_warnedOrder > MAX_WARNED_SOURCES do
                    local oldest = table.remove(_warnedOrder, 1)
                    if oldest ~= nil then _warnedSources[oldest] = nil end
                end
            end
            _warnedSources[errKey] = now
            _lastWarnTime = now
            _suppressedWarns = 0
        else
            _suppressedWarns += 1
        end
    end
end

-- [OPT:MEMORY][OPT:CPU] O(N) compaction helpers (avoids repeated table.remove shifts).
local function disconnectMany(list)
    if type(list) ~= "table" then return end
    for i = 1, #list do
        local conn = list[i]
        list[i] = nil
        if conn and type(conn.Disconnect) == "function" then pcall(conn.Disconnect, conn) end
    end
end

local function destroySubtrees(list)
    if type(list) ~= "table" then return end
    for i = 1, #list do
        local obj = list[i]
        list[i] = nil
        if obj and typeof(obj) == "Instance" and obj.Parent then pcall(obj.Destroy, obj) end
    end
end

-- [OPT:GC][OPT:SCALE] Generic bounded ObjectPool for reusable UI rows/elements.
local function createObjectPool(factory, resetFn, maxSize)
    local pool = {}
    local cap = tonumber(maxSize) or 64
    return {
        acquire = function(...)
            local obj = table.remove(pool)
            if obj then
                if resetFn then resetFn(obj, ...) end
                return obj
            end
            return factory(...)
        end,
        release = function(obj)
            if obj == nil then return end
            if #pool < cap then
                pool[#pool + 1] = obj
            elseif typeof(obj) == "Instance" then
                pcall(obj.Destroy, obj)
            end
        end,
        clear = function()
            for i = #pool, 1, -1 do
                local obj = pool[i]
                pool[i] = nil
                if typeof(obj) == "Instance" then pcall(obj.Destroy, obj) end
            end
        end,
        size = function() return #pool end,
    }
end

-- [OPT:CPU][OPT:SCALE] TextMetrics memoization cache (bounded at 1024 entries).
local TEXT_METRICS_CAP = 1024
local TEXT_METRICS_CACHE = {}
local TEXT_METRICS_ORDER = {}
local TEXT_METRICS_HEAD = 1

local function measureTextBounds(text, fontSize, fontEnum, maxWidth)
    local s = tostring(text or "")
    local sz = tonumber(fontSize) or 12
    local fn = fontEnum or Enum.Font.Gotham
    local mw = tonumber(maxWidth) or 10000
    local key = tostring(fn.Name) .. "|" .. tostring(sz) .. "|" .. tostring(mw) .. "|" .. s
    local cached = TEXT_METRICS_CACHE[key]
    if cached then return cached end
    local ok, size = pcall(function()
        return TextService:GetTextSize(s, sz, fn, Vector2.new(mw, 10000))
    end)
    local result = ok and size or Vector2.new(#s * sz * 0.55, sz + 2)
    TEXT_METRICS_CACHE[key] = result
    TEXT_METRICS_ORDER[#TEXT_METRICS_ORDER + 1] = key
    if #TEXT_METRICS_ORDER - TEXT_METRICS_HEAD + 1 > TEXT_METRICS_CAP then
        local oldest = TEXT_METRICS_ORDER[TEXT_METRICS_HEAD]
        TEXT_METRICS_ORDER[TEXT_METRICS_HEAD] = nil
        TEXT_METRICS_HEAD += 1
        if oldest then TEXT_METRICS_CACHE[oldest] = nil end
        if TEXT_METRICS_HEAD > 256 then
            local nextOrder = {}
            for i = TEXT_METRICS_HEAD, #TEXT_METRICS_ORDER do
                nextOrder[#nextOrder + 1] = TEXT_METRICS_ORDER[i]
            end
            TEXT_METRICS_ORDER = nextOrder
            TEXT_METRICS_HEAD = 1
        end
    end
    return result
end

-- [OPT:IO][OPT:MEMORY] Cache-first AssetResolver with deduplicated HTTP requests,
-- bounded LRU cache (16 entries), weak pending icon map, and optional getcustomasset disk cache.
local ASSET_LRU_MAX = 16
local ASSET_CONTENT_CACHE = {}
local ASSET_LRU_ORDER = {}
local ASSET_PENDING_REQUESTS = {}
local ASSET_PENDING_ICONS = setmetatable({}, { __mode = "k" })
local ASSET_CACHE_FOLDER = "VenyxAssets"
local ASSET_CACHE_HITS = 0
local ASSET_CACHE_MISSES = 0
local INSTANCE_UI_MAP = setmetatable({}, { __mode = "k" }) -- [OPT:FASTBOOT] Weak Instance -> UI owner map

local function touchAssetLru(key)
    for i = #ASSET_LRU_ORDER, 1, -1 do
        if ASSET_LRU_ORDER[i] == key then
            table.remove(ASSET_LRU_ORDER, i)
            break
        end
    end
    ASSET_LRU_ORDER[#ASSET_LRU_ORDER + 1] = key
    while #ASSET_LRU_ORDER > ASSET_LRU_MAX do
        local evict = table.remove(ASSET_LRU_ORDER, 1)
        if evict then ASSET_CONTENT_CACHE[evict] = nil end
    end
end

local function ensureAssetFolder()
    if type(isfolder) == "function" and type(makefolder) == "function" then
        local ok, exists = pcall(isfolder, ASSET_CACHE_FOLDER)
        if ok and not exists then pcall(makefolder, ASSET_CACHE_FOLDER) end
    end
end

local function resolveAssetAsync(cacheKey, urlOrId, targetInstance, propertyName, onSettled)
    if targetInstance and propertyName then ASSET_PENDING_ICONS[targetInstance] = cacheKey end
    local cached = ASSET_CONTENT_CACHE[cacheKey]
    if cached then
        ASSET_CACHE_HITS += 1
        touchAssetLru(cacheKey)
        if targetInstance and targetInstance.Parent and ASSET_PENDING_ICONS[targetInstance] == cacheKey then
            pcall(function() targetInstance[propertyName] = cached end)
            ASSET_PENDING_ICONS[targetInstance] = nil
        end
        if type(onSettled) == "function" then onSettled(cached, nil) end
        return cached
    end
    if type(urlOrId) ~= "string" then
        if type(onSettled) == "function" then onSettled(nil, "invalid_url") end
        return nil
    end
    if urlOrId:match("^rbxassetid://") or urlOrId:match("^rbxthumb://") then
        ASSET_CACHE_HITS += 1
        ASSET_CONTENT_CACHE[cacheKey] = urlOrId
        touchAssetLru(cacheKey)
        if targetInstance and targetInstance.Parent and ASSET_PENDING_ICONS[targetInstance] == cacheKey then
            pcall(function() targetInstance[propertyName] = urlOrId end)
            ASSET_PENDING_ICONS[targetInstance] = nil
        end
        if type(onSettled) == "function" then onSettled(urlOrId, nil) end
        return urlOrId
    end
    -- Executor local disk cache via getcustomasset
    local customAsset = getcustomasset or getsynasset
    local diskPath = ASSET_CACHE_FOLDER .. "/" .. tostring(cacheKey):gsub("[^%w_%-%.]", "_")
    if type(customAsset) == "function" and type(isfile) == "function" then
        local okExists, exists = pcall(isfile, diskPath)
        if okExists and exists then
            local okAsset, assetUri = pcall(customAsset, diskPath)
            if okAsset and assetUri then
                ASSET_CACHE_HITS += 1
                ASSET_CONTENT_CACHE[cacheKey] = assetUri
                touchAssetLru(cacheKey)
                if targetInstance and targetInstance.Parent and ASSET_PENDING_ICONS[targetInstance] == cacheKey then
                    pcall(function() targetInstance[propertyName] = assetUri end)
                    ASSET_PENDING_ICONS[targetInstance] = nil
                end
                if type(onSettled) == "function" then onSettled(assetUri, nil) end
                return assetUri
            end
        end
    end
    -- Deduplicate concurrent HTTP downloads via pending waiter list
    if ASSET_PENDING_REQUESTS[cacheKey] then
        ASSET_CACHE_HITS += 1
        local waiters = ASSET_PENDING_REQUESTS[cacheKey]
        waiters[#waiters + 1] = {
            inst = targetInstance,
            prop = propertyName,
            cb = onSettled,
        }
        return nil
    end
    ASSET_CACHE_MISSES += 1
    ASSET_PENDING_REQUESTS[cacheKey] = {}
    task.spawn(function()
        local resolved = nil
        local err = nil
        local okHttp, body = pcall(function() return game:HttpGet(urlOrId) end)
        if okHttp and type(body) == "string" and #body > 0 then
            if type(customAsset) == "function" and type(writefile) == "function" then
                ensureAssetFolder()
                if pcall(writefile, diskPath, body) then
                    local okAsset, uri = pcall(customAsset, diskPath)
                    if okAsset and uri then
                        resolved = uri
                    else
                        err = "customasset_failed"
                    end
                else
                    err = "writefile_failed"
                end
            else
                err = "no_customasset_api"
            end
        else
            err = "http_failed"
        end
        local waiters = ASSET_PENDING_REQUESTS[cacheKey]
        ASSET_PENDING_REQUESTS[cacheKey] = nil
        if resolved then
            ASSET_CONTENT_CACHE[cacheKey] = resolved
            touchAssetLru(cacheKey)
            if targetInstance and targetInstance.Parent and ASSET_PENDING_ICONS[targetInstance] == cacheKey then
                pcall(function() targetInstance[propertyName] = resolved end)
                ASSET_PENDING_ICONS[targetInstance] = nil
            end
        end
        if type(onSettled) == "function" then onSettled(resolved, err) end
        if waiters then
            for i = 1, #waiters do
                local w = waiters[i]
                if resolved and w.inst and w.inst.Parent and ASSET_PENDING_ICONS[w.inst] == cacheKey then
                    pcall(function() w.inst[w.prop] = resolved end)
                    ASSET_PENDING_ICONS[w.inst] = nil
                end
                if type(w.cb) == "function" then w.cb(resolved, err) end
            end
        end
    end)
    return nil
end

-- [OPT:IO][OPT:SCALE] Lazy-load external helper modules with timeout & memory cache.
local LAZY_MODULE_CACHE = {}
local function loadModuleLazy(url, timeoutSeconds)
    if type(url) ~= "string" or url == "" then return nil, "Invalid URL" end
    if LAZY_MODULE_CACHE[url] ~= nil then return LAZY_MODULE_CACHE[url] end
    local limit = tonumber(timeoutSeconds) or 5
    local done, okRes, val = false, false, nil
    task.spawn(function()
        local ok, result = pcall(function()
            local srcText = game:HttpGet(url)
            local chunk, compileErr = loadstring(srcText)
            if not chunk then error(compileErr) end
            return chunk()
        end)
        okRes, val = ok, result
        done = true
    end)
    local start = os.clock()
    while not done and (os.clock() - start) < limit do
        task.wait()
    end
    if not done then return nil, "Timeout" end
    if not okRes then return nil, tostring(val) end
    LAZY_MODULE_CACHE[url] = val
    return val
end

-- [OPT:AI-NOTE] Public exports MUST stay BELOW the local declarations above,
-- otherwise Luau evaluates them as nil globals at load time.
Venyx.measureText = measureTextBounds
Venyx.createPool = createObjectPool
Venyx.loadModule = loadModuleLazy
Venyx.Themes = THEME_PRESETS
Venyx.registerIcon = registerNamedIcon
Venyx.resolveIcon = resolveNamedIcon
Venyx.setLucide = setLucideProvider
Venyx.loadLucide = loadLucideFromUrl

local function safeCall(callback, ...)
    if type(callback) ~= "function" then return true end
    local result = table.pack(pcall(callback, ...))
    if not result[1] then
        warn("[Venyx Modded] Callback error: " .. tostring(result[2]))
        return false, result[2]
    end
    return true, table.unpack(result, 2, result.n)
end

local function create(className, parent, properties)
    local object = Instance.new(className)
    for property, value in pairs(properties or {}) do
        object[property] = value
    end
    if parent then object.Parent = parent end
    return object
end

-- Resolve a GUI parent without requiring Roblox Studio/ModuleScript setup.
-- gethui/get_hidden_gui are optional executor APIs; every access is protected.
local function collectGuiParents(explicitParent)
    local parents = {}
    local seen = {}

    local function add(parent)
        if typeof(parent) == "Instance" and not seen[parent] then
            seen[parent] = true
            table.insert(parents, parent)
        end
    end

    add(explicitParent)

    local okHidden, hiddenParent = pcall(function()
        if type(gethui) == "function" then return gethui() end
        if type(get_hidden_gui) == "function" then return get_hidden_gui() end
        return nil
    end)
    if okHidden then add(hiddenParent) end

    local okCore, coreGui = pcall(function()
        return game:GetService("CoreGui")
    end)
    local player = Players.LocalPlayer
    local playerGui
    if player then
        pcall(function()
            playerGui = player:WaitForChild("PlayerGui", 5)
        end)
    end

    if RunService:IsStudio() then
        add(playerGui)
        if okCore then add(coreGui) end
    else
        if okCore then add(coreGui) end
        add(playerGui)
    end

    return parents
end

local function createScreenGui(parentOverride, properties)
    local gui = Instance.new("ScreenGui")
    for property, value in pairs(properties or {}) do
        local ok, err = pcall(function()
            gui[property] = value
        end)
        if not ok then
            gui:Destroy()
            error("Could not set ScreenGui property " .. tostring(property) .. ": " .. tostring(err))
        end
    end

    local failures = {}
    for _, parent in ipairs(collectGuiParents(parentOverride)) do
        local ok, err = pcall(function()
            gui.Parent = parent
        end)
        if ok then return gui end
        table.insert(failures, tostring(err))
    end

    gui:Destroy()
    error("Venyx could not parent its ScreenGui. Tried gethui/CoreGui/PlayerGui. " .. table.concat(failures, " | "))
end

-- [OPT:CPU] Cache TweenInfo objects to avoid allocating a new struct on every hover/click/drag.
local TWEEN_INFO_CACHE = {}
local function getTweenInfo(duration, style, direction)
    local d = duration or 0.18
    local s = style or Enum.EasingStyle.Quad
    local dir = direction or Enum.EasingDirection.Out
    local key = tostring(d) .. "|" .. s.Name .. "|" .. dir.Name
    local info = TWEEN_INFO_CACHE[key]
    if not info then
        info = TweenInfo.new(d, s, dir)
        TWEEN_INFO_CACHE[key] = info
    end
    return info
end

-- [OPT:FASTBOOT][OPT:MEMORY][OPT:GPU] Per-UI tween tracking & reduced-motion (no shared globals!).
local function registerTweenOwner(object, ui)
    if object and ui then INSTANCE_UI_MAP[object] = ui end
end

local function resolveTweenOwner(object, explicitUi)
    if explicitUi then return explicitUi end
    local cur = object
    local hops = 0
    while cur and hops < 8 do
        local owner = INSTANCE_UI_MAP[cur]
        if owner then return owner end
        cur = cur.Parent
        hops += 1
    end
    return nil
end

tween = function(object, duration, properties, style, direction, explicitUi)
    if not object or not object.Parent then return nil end
    local owner = resolveTweenOwner(object, explicitUi)
    local reduced = owner and owner._reducedMotion == true or false
    local perfMode = owner and owner._performanceMode or "Normal"
    local effDuration = duration
    if perfMode == "Performance" and effDuration and effDuration > 0 then effDuration = effDuration * 0.5 end
    if reduced or (effDuration and effDuration <= 0) then
        for property, value in pairs(properties) do
            pcall(function()
                object[property] = value
            end)
        end
        return nil
    end
    local okCreate, animation = pcall(function()
        return TweenService:Create(object, getTweenInfo(effDuration, style, direction), properties)
    end)
    if not okCreate or not animation then
        local now = os.clock()
        if now - _lastWarnTime >= 0.5 then
            warn("[Venyx] Tween skipped on " .. tostring(object.Name) .. ": " .. tostring(animation))
            _lastWarnTime = now
        end
        return nil
    end
    if owner and owner._tweens then owner._tweens[animation] = true end
    pcall(function() animation:Play() end)
    return animation
end

-- Venyx-style sliced module surface used by the original Button and Toggle.
-- The visual behavior is implemented independently while retaining the
-- original library's image-slice dimensions, colors and interaction timing.
local VENYX_MODULE_IMAGE = "rbxassetid://5028857472"
local VENYX_MODULE_SLICE = Rect.new(2, 2, 298, 298)

local function createVenyxModule(parent, name, height, imageColor)
    return create("ImageButton", parent, {
        Name = name,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, height or 30),
        ZIndex = 2,
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = imageColor,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
    })
end

-- The original Venyx button uses a centered, expanding image copy as its
-- click response. Keep the same 10px shrink and 0.2s expansion timing.
-- [OPT:GC] Reusable pop overlay instead of Instance:Clone() + ClearAllChildren() + Destroy()
-- Eliminates GC spikes and layout churn on every button click.
local function venyxPop(object, shrink)
    if not object or not object.Parent then return end

    local offset = shrink or 10
    local pop = object:FindFirstChild("VenyxPop")
    if not pop then
        pop = create("ImageLabel", object, {
            Name = "VenyxPop",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = object.Image,
            ImageColor3 = object.ImageColor3,
            ScaleType = object.ScaleType,
            SliceCenter = object.SliceCenter,
            ZIndex = object.ZIndex,
            Visible = false,
        })
    else
        pop.ImageColor3 = object.ImageColor3
    end

    local targetSize = object.Size
    pop.Size = UDim2.new(targetSize.X.Scale, targetSize.X.Offset - offset, targetSize.Y.Scale, targetSize.Y.Offset - offset)
    pop.Visible = true
    object.ImageTransparency = 1
    tween(pop, 0.2, { Size = targetSize })

    task.delay(0.2, function()
        if object and object.Parent then object.ImageTransparency = 0 end
        if pop and pop.Parent then pop.Visible = false end
    end)
end

local function normalizeTitle(value, fallback)
    if type(value) == "table" then return tostring(value.title or fallback or "Untitled"), value end
    return tostring(value or fallback or "Untitled"), {}
end

local function trimNumber(value)
    return tonumber(string.format("%.6f", value)) or value
end

-- Format slider values with a Luau-compatible format string.
-- Luau's string.format does not support C's dynamic precision token (%.*f).
local function formatSliderValue(value, precision)
    local number = tonumber(value) or 0
    local digits = math.floor(math.clamp(tonumber(precision) or 0, 0, 6))
    local formatString = "%" .. "." .. tostring(digits) .. "f"
    local ok, formatted = pcall(string.format, formatString, number)
    if ok then return formatted end
    return tostring(number)
end

-- Roblox ImageLabel/ImageButton assets must resolve to Roblox content IDs.
-- Numbers and numeric strings are accepted; arbitrary web URLs are not.
local function normalizeImageAsset(value)
    if type(value) == "number" then
        if value > 0 then return "rbxassetid://" .. tostring(math.floor(value)) end
        return nil
    end
    if type(value) ~= "string" then return nil end
    value = value:match("^%s*(.-)%s*$") or ""
    if value == "" then return nil end
    if value:match("^rbxassetid://") or value:match("^rbxthumb://") or value:match("^rbxasset://") then
        return value
    end
    if value:match("^%d+$") then return "rbxassetid://" .. value end
    return nil
end

-- [OPT:UX] Resolve any icon input into { Image, ImageRectOffset?, ImageRectSize? }:
--   - "rbxassetid://..." / numeric ID
--   - Named icon in NAMED_ICONS (registered via Venyx.registerIcon)
--   - "lucide:<name>" (via Venyx.setLucide / Venyx.loadLucide)
--   - Spritesheet table { Image/Url, ImageRectOffset, ImageRectSize }
local function resolveIconAsset(value, sizeOverride)
    if value == nil then return nil end
    if type(value) == "string" then
        local resolved = resolveNamedIcon(value)
        if resolved ~= value then return resolveIconAsset(resolved, sizeOverride) end
        local lucideName = value:match("^lucide:([%w_%-]+)$")
        if lucideName and LUCIDE_PROVIDER then
            local fn = LUCIDE_PROVIDER.GetAsset
            if type(fn) == "function" then
                local reqSize = tonumber(sizeOverride) or tonumber(LUCIDE_DEFAULT_SIZE) or 48
                local sheetSize = (reqSize >= 128) and 256 or (tonumber(LUCIDE_DEFAULT_SIZE) or 48)
                -- Dot call first (latte-soft/lucide-roblox & lucide-roblox-direct take (iconName, iconSize) without self)
                local ok, asset = pcall(fn, lucideName, sheetSize)
                if not ok or asset == nil then
                    ok, asset = pcall(fn, lucideName)
                end
                if (not ok or asset == nil) and type(LUCIDE_PROVIDER) == "table" then
                    ok, asset = pcall(fn, LUCIDE_PROVIDER, lucideName, sheetSize)
                end
                if ok and type(asset) == "table" then
                    local img = normalizeImageAsset(asset.Url or asset.Image or asset.Id or asset.url or asset.image or asset.id)
                    if img then
                        return {
                            Image = img,
                            ImageRectOffset = asset.ImageRectOffset or asset.offset,
                            ImageRectSize = asset.ImageRectSize or asset.rectSize or asset.size,
                        }
                    end
                elseif ok and (type(asset) == "string" or type(asset) == "number") then
                    local img = normalizeImageAsset(asset)
                    if img then return { Image = img } end
                end
            end
        end
        local direct = normalizeImageAsset(value)
        if direct then return { Image = direct } end
        return nil
    elseif type(value) == "number" then
        local direct = normalizeImageAsset(value)
        return direct and { Image = direct } or nil
    elseif type(value) == "table" then
        local img = normalizeImageAsset(value.Image or value.Url or value.Id or value.image or value.url)
        if img then
            return {
                Image = img,
                ImageRectOffset = value.ImageRectOffset or value.offset,
                ImageRectSize = value.ImageRectSize or value.rectSize or value.size,
            }
        end
    end
    return nil
end

local function applyIconProps(imageLabel, spec)
    if not imageLabel or not spec then return false end
    local img = spec.Image or ""
    if img == "" then return false end
    imageLabel.Image = img
    if typeof(spec.ImageRectOffset) == "Vector2" then
        imageLabel.ImageRectOffset = spec.ImageRectOffset
    else
        imageLabel.ImageRectOffset = Vector2.zero
    end
    if typeof(spec.ImageRectSize) == "Vector2" then
        imageLabel.ImageRectSize = spec.ImageRectSize
    else
        imageLabel.ImageRectSize = Vector2.zero
    end
    return true
end

Venyx.getIcon = resolveIconAsset

-- [OPT:UX] Apply a Lucide icon to an ImageLabel with optional text fallback on a parent/sibling TextButton.
local function createIconVisual(parent, lucideName, fallbackText, sizePx, color, transparency, zIndex, nameOverride)
    local iconSpec = resolveIconAsset("lucide:" .. tostring(lucideName), 48)
    if iconSpec then
        local img = create("ImageLabel", parent, {
            Name = nameOverride or "LucideIcon",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(0, sizePx, 0, sizePx),
            BackgroundTransparency = 1,
            ImageColor3 = color,
            ImageTransparency = transparency or 0,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = zIndex or 6,
        })
        if applyIconProps(img, iconSpec) then
            return img, true
        end
        img:Destroy()
    end
    local lbl = create("TextLabel", parent, {
        Name = nameOverride or "FallbackGlyph",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, sizePx + 2, 0, sizePx + 2),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = fallbackText or "•",
        TextColor3 = color,
        TextTransparency = transparency or 0,
        TextSize = math.max(9, sizePx - 1),
        ZIndex = zIndex or 6,
    })
    return lbl, false
end

-- [OPT:CPU] Removed per-label pcall closure allocation in makeText().
local function makeText(parent, text, size, color, font, alignment)
    local zIndex = (parent and parent:IsA("GuiObject")) and (parent.ZIndex + 1) or 2
    return create("TextLabel", parent, {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = font or Enum.Font.Gotham,
        Text = tostring(text or ""),
        TextColor3 = color or Color3.fromRGB(255, 255, 255),
        TextSize = size or 12,
        TextXAlignment = alignment or Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = zIndex,
    })
end

local function makeHandle(section, title, root, valueType, explicitFlag)
    local ui = section.page.library
    ui._controlIndex = ui._controlIndex + 1
    local clean = tostring(title or "Control"):gsub("[^%w_%-]", "_")
    local hasExplicit = type(explicitFlag) == "string" and explicitFlag ~= ""
    local key
    if hasExplicit then
        key = explicitFlag
    else
        local pName = tostring(section.page and section.page.title or "Page"):gsub("[^%w_%-]", "_")
        local sName = tostring(section.title or "Section"):gsub("[^%w_%-]", "_")
        section._keyCounts = section._keyCounts or {}
        local base = pName .. "::" .. sName .. "::" .. clean
        local n = (section._keyCounts[base] or 0) + 1
        section._keyCounts[base] = n
        key = n == 1 and base or (base .. "_" .. tostring(n))
    end
    local handle = {
        Instance = root,
        Options = {},
        ConfigKey = key,
        _section = section,
        _type = valueType or "Value",
        _connections = {}, -- [OPT:MEMORY] Hash set { [RBXScriptConnection] = true }
        _destroyed = false,
    }
    ui._controls[key] = handle
    handle.Options.title = tostring(title or "Control")
    handle._pinned = false
    handle._baseLayoutOrder = #section._handles + 1
    if root and root:IsA("GuiObject") then root.LayoutOrder = handle._baseLayoutOrder end
    table.insert(section._handles, handle)

    function handle:GetKeybind()
        local name = ui._controlKeybinds and ui._controlKeybinds[self.ConfigKey]
        if type(name) == "string" and name ~= "" then
            local ok, kc = pcall(function() return Enum.KeyCode[name] end)
            return ok and kc or name
        end
        return nil
    end

    function handle:SetKeybind(keyOrName)
        if ui._loadControlKeybinds then ui:_loadControlKeybinds() end
        ui._controlKeybinds = ui._controlKeybinds or {}
        if keyOrName == nil or keyOrName == "" or keyOrName == Enum.KeyCode.Unknown then
            ui._controlKeybinds[self.ConfigKey] = nil
        else
            local kn = typeof(keyOrName) == "EnumItem" and keyOrName.Name or tostring(keyOrName)
            ui._controlKeybinds[self.ConfigKey] = kn
        end
        if ui._saveControlKeybinds then ui:_saveControlKeybinds() end
        if ui._ensureGlobalKeybindDispatcher then ui:_ensureGlobalKeybindDispatcher() end
        return self
    end

    local _kbInteractive = valueType ~= "Label" and valueType ~= "Paragraph" and valueType ~= "Separator"
        and valueType ~= "Badge" and valueType ~= "Stat" and valueType ~= "Console" and valueType ~= "VirtualList"
    if _kbInteractive and root and root:IsA("GuiObject") then
        handle._connections[root.InputBegan:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton2 and ui.OpenControlKeybindPicker then
                ui:OpenControlKeybindPicker(handle)
            end
        end)] = true
    end

    function handle:IsPinned()
        return self._pinned == true
    end

    function handle:SetPinned(pinned)
        local nextPin = pinned == true
        if self._pinned == nextPin then return self end
        self._pinned = nextPin
        if root and root:IsA("GuiObject") then
            if nextPin then
                ui._pinOrderCounter = (ui._pinOrderCounter or 0) + 1
                root.LayoutOrder = -1000 + ui._pinOrderCounter
                local marker = root:FindFirstChild("VenyxPinMarker")
                if not marker then
                    marker = create("Frame", root, {
                        Name = "VenyxPinMarker",
                        BackgroundColor3 = ui.Theme.ModernAccent,
                        BorderSizePixel = 0,
                        Position = UDim2.new(0, 1, 0, 4),
                        Size = UDim2.new(0, 2, 1, -8),
                        ZIndex = (root.ZIndex or 2) + 4,
                    })
                    create("UICorner", marker, { CornerRadius = UDim.new(1, 0) })
                    ui:_bindTheme(marker, "BackgroundColor3", "ModernAccent")
                end
                marker.Visible = true
            else
                root.LayoutOrder = self._baseLayoutOrder or 1
                local marker = root:FindFirstChild("VenyxPinMarker")
                if marker then marker.Visible = false end
            end
        end
        if self._section and self._section.Resize then self._section:Resize() end
        return self
    end

    function handle:TogglePin()
        return self:SetPinned(not self._pinned)
    end

    function handle:Pin()
        return self:SetPinned(true)
    end

    function handle:Unpin()
        return self:SetPinned(false)
    end


    -- [OPT:MEMORY] O(1) hash-set tracking eliminates O(N^2) reverse linear scan on disconnect.
    function handle:_track(connection)
        if connection then
            self._connections[connection] = true
            ui._connections[connection] = true
        end
        return connection
    end

    function handle:_disconnect()
        for connection in pairs(self._connections) do
            pcall(function()
                connection:Disconnect()
            end)
            ui._connections[connection] = nil
        end
        table.clear(self._connections)
    end

    function handle:OnChange(fn)
        if type(fn) ~= "function" then return self end
        local prev = self._callback
        if type(prev) == "function" then
            self._callback = function(...)
                prev(...)
                return fn(...)
            end
        else
            self._callback = fn
        end
        return self
    end

    function handle:AddCleanup(item)
        if item == nil then return self end
        if self._destroyed then
            if type(item) == "function" then
                pcall(item)
            elseif typeof(item) == "RBXScriptConnection" then
                pcall(function() item:Disconnect() end)
            elseif typeof(item) == "Instance" then
                pcall(function() if item.Parent then item:Destroy() end end)
            elseif type(item) == "table" then
                if type(item.Disconnect) == "function" then pcall(item.Disconnect, item)
                elseif type(item.Destroy) == "function" then pcall(item.Destroy, item)
                elseif type(item.Cancel) == "function" then pcall(item.Cancel, item) end
            end
            return self
        end
        self._cleanups = self._cleanups or {}
        self._cleanups[#self._cleanups + 1] = item
        return self
    end

    function handle:Destroy()
        if self._destroyed then return end
        self._destroyed = true
        if self._cleanups then
            for i = #self._cleanups, 1, -1 do
                local item = self._cleanups[i]
                self._cleanups[i] = nil
                if type(item) == "function" then
                    pcall(item)
                elseif typeof(item) == "RBXScriptConnection" then
                    pcall(function() item:Disconnect() end)
                elseif typeof(item) == "Instance" then
                    pcall(function() if item.Parent then item:Destroy() end end)
                elseif type(item) == "table" then
                    if type(item.Disconnect) == "function" then pcall(item.Disconnect, item)
                    elseif type(item.Destroy) == "function" then pcall(item.Destroy, item)
                    elseif type(item.Cancel) == "function" then pcall(item.Cancel, item) end
                end
            end
        end
        if self._gearClose then
            if ui._activeGearClose == self._gearClose then ui._activeGearClose = nil end
            pcall(self._gearClose)
            self._gearClose = nil
        end
        if self._gearSection and self._gearSection._handles then
            for i = #self._gearSection._handles, 1, -1 do
                local subH = self._gearSection._handles[i]
                if subH and subH.Destroy then pcall(subH.Destroy, subH) end
            end
            self._gearSection._destroyed = true
            self._gearSection = nil
        end
        if self._gearDrawer then
            if ui._overlays then ui._overlays[self._gearDrawer] = nil end
            if self._gearDrawer.Parent then self._gearDrawer:Destroy() end
            self._gearDrawer = nil
        end
        self:_disconnect()
        if ui._controls[self.ConfigKey] == self then ui._controls[self.ConfigKey] = nil end
        for index = #self._section._handles, 1, -1 do
            if self._section._handles[index] == self then
                table.remove(self._section._handles, index)
                break
            end
        end
        for index = #self._section.modules, 1, -1 do
            if self._section.modules[index] == self.Instance then
                table.remove(self._section.modules, index)
                break
            end
        end
        if self.Instance and self.Instance.Parent then self.Instance:Destroy() end
        task.defer(function() if self._section and not self._section._destroyed then self._section:Resize() end end)
    end

    -- [OPT:UX] Element reordering within its parent section (updates LayoutOrder in O(N) only when called).
    local function syncSectionOrder()
        local list = section and section._handles
        if not list then return end
        for idx = 1, #list do
            local h = list[idx]
            if h and h.Instance then h.Instance.LayoutOrder = idx end
        end
    end

    function handle:MoveTo(targetIndex)
        local list = section and section._handles
        if not list or #list <= 1 then return self end
        local curIdx = nil
        for i = 1, #list do
            if list[i] == self then curIdx = i; break end
        end
        if not curIdx then return self end
        local clamped = math.max(1, math.min(#list, math.floor(tonumber(targetIndex) or curIdx)))
        if clamped ~= curIdx then
            table.remove(list, curIdx)
            table.insert(list, clamped, self)
            syncSectionOrder()
        end
        return self
    end

    function handle:MoveToTop() return self:MoveTo(1) end
    function handle:MoveToBottom()
        local list = section and section._handles
        return self:MoveTo(list and #list or 1)
    end
    function handle:MoveUp()
        local list = section and section._handles
        if not list then return self end
        for i = 1, #list do
            if list[i] == self then return self:MoveTo(i - 1) end
        end
        return self
    end
    function handle:MoveDown()
        local list = section and section._handles
        if not list then return self end
        for i = 1, #list do
            if list[i] == self then return self:MoveTo(i + 1) end
        end
        return self
    end

    -- [OPT:UX][OPT:SCALE] Expandable inline Gear sub-settings attached to ANY control row
    -- (e.g., toggle:AddGear(function(sub) sub:addToggle(...); sub:addDropdown(...) end)).
    -- Lazy-built on first click so unused controls pay ZERO Instance/RAM cost.
    local function getAccessoryRightOffset(target, slotKind)
        local t = target._type
        local nm = target.Instance and target.Instance.Name or ""
        if t == "Boolean" then
            -- Toggle switch track sits at (1, -50, 0.5, -8) width 40; -54 puts Gear snugly 4px left of switch.
            return -54
        elseif t == "Button" or t == "HoldButton" then
            -- Far right inside Button row with clean 8px margin.
            return -8
        elseif t == "Color3" then
            return -62
        elseif nm == "Dropdown" or nm == "MultiDropdown" then
            return -28
        elseif t == "Paragraph" or t == "Console" or t == "VirtualList" or t == "Label" then
            return -8
        elseif t == "Range" or t == "Stepper" or t == "Segmented" or t == "Stat" or t == "Badge" then
            return -8
        elseif t == "KeyCode" then
            return -108
        end
        return -116
    end

    local function getGearPositionAndAnchor(target)
        local t = target._type
        local nm = target.Instance and target.Instance.Name or ""
        local xOff = getAccessoryRightOffset(target, "gear")
        -- Tall / multi-row widgets: keep Gear pinned cleanly at the top-right header row
        if t == "Paragraph" or t == "Console" or t == "VirtualList" or nm == "ParagraphTextbox" then
            return UDim2.new(1, -8, 0, 6), Vector2.new(1, 0)
        elseif nm == "Dropdown" or nm == "MultiDropdown" then
            return UDim2.new(1, -28, 0, 15), Vector2.new(1, 0.5)
        elseif t == "Range" or t == "Stepper" or t == "Segmented" then
            return UDim2.new(1, -8, 0, 14), Vector2.new(1, 0.5)
        end
        return UDim2.new(1, xOff, 0.5, 0), Vector2.new(1, 0.5)
    end

    -- [OPT:UX] Floating Gear Popover (overlaps adjacent UI cleanly with smooth fade+slide).
    function handle:AddGear(builderFn)
        if type(builderFn) ~= "function" or not self.Instance then return self end
        if self._gearBtn then return self end

        local gPos, gAnchor = getGearPositionAndAnchor(self)
        local gZ = math.max(8, (self.Instance.ZIndex or 2) + 6)
        local gearBtn = create("ImageButton", self.Instance, {
            Name = "ExpandGear",
            AnchorPoint = gAnchor,
            Position = gPos,
            Size = UDim2.new(0, 18, 0, 18),
            BackgroundColor3 = ui.Theme.LightContrast,
            BackgroundTransparency = 0.42,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Image = "",
            ZIndex = gZ,
        })
        create("UICorner", gearBtn, { CornerRadius = UDim.new(0, 4) })
        ui:_bindTheme(gearBtn, "BackgroundColor3", "LightContrast")
        local gIcon, gIconIsImg = createIconVisual(
            gearBtn, "settings", "⚙", 12, ui.Theme.TextColor, 0.08, gZ + 1, "Icon"
        )
        if gIconIsImg then
            ui:_bindTheme(gIcon, "ImageColor3", "TextColor")
        else
            ui:_bindTheme(gIcon, "TextColor3", "TextColor")
        end

        local subOpen = false
        local popover = nil
        local subBuilt = false
        local outsideConn = nil
        local animToken = 0
        self._gearBtn = gearBtn

        local function closePopover()
            if not subOpen then return end
            subOpen = false
            animToken += 1
            local tok = animToken
            if outsideConn then
                ui:_disconnectTracked(outsideConn)
                outsideConn = nil
            end
            tween(gIcon, 0.2, gIconIsImg and { Rotation = 0, ImageColor3 = ui.Theme.TextColor } or { Rotation = 0, TextColor3 = ui.Theme.TextColor }, nil, nil, ui)
            if popover and popover.Parent then
                tween(popover, 0.16, { BackgroundTransparency = 1 }, nil, nil, ui)
                task.delay(0.17, function()
                    if tok == animToken and not subOpen and popover and popover.Parent then
                        popover.Visible = false
                    end
                end)
            end
        end
        self._gearClose = closePopover

        local function positionPopover()
            if not popover or not popover.Parent or not gearBtn.Parent then return end
            local absPos = gearBtn.AbsolutePosition
            local absSize = gearBtn.AbsoluteSize
            local cam = Workspace.CurrentCamera
            local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
            local popW = 216
            local popH = math.max(40, popover.AbsoluteSize.Y)
            local targetX = absPos.X + absSize.X + 8
            if targetX + popW > vp.X - 10 then targetX = math.max(10, absPos.X - popW - 8) end
            local targetY = math.clamp(absPos.Y - 6, 10, math.max(10, vp.Y - popH - 10))
            popover.Position = UDim2.new(0, targetX, 0, targetY)
        end

        self:_track(gearBtn.Activated:Connect(function()
            if subOpen then
                closePopover()
                return
            end
            if ui._activeGearClose and ui._activeGearClose ~= closePopover then pcall(ui._activeGearClose) end
            if ui._registerOverlay then ui:_registerOverlay(closePopover) end
            subOpen = true
            ui._activeGearClose = closePopover
            animToken += 1

            if not subBuilt then
                subBuilt = true
                popover = create("Frame", ui._gui, {
                    Name = (self.Instance.Name or "Control") .. "_GearPopover",
                    BackgroundColor3 = ui.Theme.Background,
                    BackgroundTransparency = 0.04,
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, 216, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Visible = false,
                    ZIndex = 45,
                })
                create("UICorner", popover, { CornerRadius = UDim.new(0, 4) })
                applyHairlineStroke(popover, 0.88, SEMANTIC.Hairline)
                create("UIPadding", popover, {
                    PaddingTop = UDim.new(0, 6),
                    PaddingBottom = UDim.new(0, 6),
                    PaddingLeft = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8),
                })
                local subLayout = create("UIListLayout", popover, {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4),
                })
                ui:_bindTheme(popover, "BackgroundColor3", "Background")

                local subSection = setmetatable({
                    page = section.page,
                    title = tostring(title) .. " Settings",
                    _parentSection = section,
                    _parentSectionTitle = tostring(section.title or ""),
                    container = popover,
                    layout = subLayout,
                    outer = popover,
                    modules = {},
                    _handles = {},
                    _destroyed = false,
                    _isGearDrawer = true,
                }, Section)
                function subSection:Resize() end

                ui._overlays = ui._overlays or {}
                ui._overlays[popover] = true
                self._gearDrawer = popover
                self._gearSection = subSection
                safeCall(builderFn, subSection)
            end

            popover.Visible = true
            popover.BackgroundTransparency = 0.5
            positionPopover()
            tween(gIcon, 0.22, gIconIsImg and { Rotation = 90, ImageColor3 = ui.Theme.ModernAccent } or { Rotation = 90, TextColor3 = ui.Theme.ModernAccent }, nil, nil, ui)
            tween(popover, 0.18, { BackgroundTransparency = 0.04 }, nil, nil, ui)

            if outsideConn then ui:_disconnectTracked(outsideConn) end
            outsideConn = ui:_connect(UserInputService.InputBegan, function(inp)
                if not subOpen or not popover or not popover.Parent then return end
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                    local mp = inp.Position
                    local pPos, pSize = popover.AbsolutePosition, popover.AbsoluteSize
                    local gPos, gSize = gearBtn.AbsolutePosition, gearBtn.AbsoluteSize
                    local inPop = mp.X >= pPos.X and mp.X <= pPos.X + pSize.X and mp.Y >= pPos.Y and mp.Y <= pPos.Y + pSize.Y
                    local inGear = mp.X >= gPos.X and mp.X <= gPos.X + gSize.X and mp.Y >= gPos.Y and mp.Y <= gPos.Y + gSize.Y
                    if not inPop and not inGear then closePopover() end
                end
            end)
        end))
        return self
    end
    handle.addGear = handle.AddGear

    -- [OPT:UX] Per-component Info Tooltip ("i" badge; aligned to title text, tooltip centered beside badge).
    function handle:AddInfo(infoText)
        if not infoText or tostring(infoText) == "" or not self.Instance then return self end
        if self._infoBtn then return self end
        local textStr = tostring(infoText)
        local titleLbl = self._titleLabel or self.Instance:FindFirstChild("Title")
        local badgeParent = (titleLbl and titleLbl:IsA("TextLabel") and titleLbl.Parent) or self.Instance

        local infoSpec = resolveIconAsset("lucide:info", 48)
        local infoZ = math.max(6, (titleLbl and titleLbl.ZIndex or 3) + 2)
        local infoBtn = create("TextButton", badgeParent, {
            Name = "InfoBadge",
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(1, getAccessoryRightOffset(self, "info"), 0.5, 0),
            Size = UDim2.new(0, 15, 0, 15),
            BackgroundColor3 = ui.Theme.LightContrast,
            BackgroundTransparency = infoSpec and 1 or 0.15,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Font = Enum.Font.GothamBold,
            Text = infoSpec and "" or "i",
            TextColor3 = ui.Theme.TextColor,
            TextSize = 9,
            ZIndex = infoZ,
        })
        create("UICorner", infoBtn, { CornerRadius = UDim.new(1, 0) })
        ui:_bindTheme(infoBtn, "BackgroundColor3", "LightContrast")
        if infoSpec then
            local infoIcon = create("ImageLabel", infoBtn, {
                Name = "InfoIcon",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(0, 13, 0, 13),
                BackgroundTransparency = 1,
                ImageColor3 = ui.Theme.TextColor,
                ImageTransparency = 0.25,
                ScaleType = Enum.ScaleType.Fit,
                ZIndex = infoZ + 1,
            })
            if applyIconProps(infoIcon, infoSpec) then
                ui:_bindTheme(infoIcon, "ImageColor3", "TextColor")
                ui:_connect(infoBtn.MouseEnter, function() infoIcon.ImageTransparency = 0 end)
                ui:_connect(infoBtn.MouseLeave, function() infoIcon.ImageTransparency = 0.25 end)
            else
                infoIcon:Destroy()
                infoBtn.Text = "i"
                infoBtn.BackgroundTransparency = 0.15
                ui:_bindTheme(infoBtn, "TextColor3", "TextColor")
            end
        else
            ui:_bindTheme(infoBtn, "TextColor3", "TextColor")
        end
        self._infoBtn = infoBtn

        local function positionBadge()
            if not infoBtn.Parent then return end
            if self._gearBtn then
                local gp, ga = getGearPositionAndAnchor(self)
                self._gearBtn.AnchorPoint = ga
                self._gearBtn.Position = gp
            end
            if not (titleLbl and titleLbl:IsA("TextLabel")) then
                infoBtn.AnchorPoint = Vector2.new(1, 0.5)
                infoBtn.Position = UDim2.new(1, getAccessoryRightOffset(self, "info"), 0.5, 0)
                return
            end
            local okSz, sz = pcall(function()
                return TextService:GetTextSize(
                    titleLbl.Text,
                    titleLbl.TextSize,
                    titleLbl.Font,
                    Vector2.new(260, 40)
                )
            end)
            local textW = (okSz and sz) and sz.X or (#titleLbl.Text * 6.5)
            local tPos = titleLbl.Position
            local tSize = titleLbl.Size
            local tAnchor = titleLbl.AnchorPoint

            -- Always compute the exact vertical center of the title label regardless of Scale/Offset combo
            local parentH = (badgeParent.AbsoluteSize and badgeParent.AbsoluteSize.Y > 0) and badgeParent.AbsoluteSize.Y or 30
            local yScale = tPos.Y.Scale
            local yOff = tPos.Y.Offset
            if tSize.Y.Scale > 0 then
                yScale = yScale + (0.5 - tAnchor.Y) * tSize.Y.Scale
                yOff = yOff + (0.5 - tAnchor.Y) * tSize.Y.Offset
            elseif tSize.Y.Offset > 0 then
                yOff = yOff + (0.5 - tAnchor.Y) * tSize.Y.Offset
            end
            -- Guard against top-anchored tall containers where title spans height
            local centerPx = yScale * parentH + yOff
            if centerPx < 8 then centerPx = 14 end

            -- Centered text (e.g. Button / HoldButton) places badge cleanly inside right edge, vertically centered
            if titleLbl.TextXAlignment == Enum.TextXAlignment.Center then
                infoBtn.AnchorPoint = Vector2.new(1, 0.5)
                infoBtn.Position = UDim2.new(1, -10, 0.5, 0)
                return
            end

            -- Left-aligned text places badge snugly 6px after the end of the text
            local xScale = tPos.X.Scale
            local xOff = tPos.X.Offset + math.ceil(textW) + 6
            local parentW = (badgeParent.AbsoluteSize and badgeParent.AbsoluteSize.X > 0) and badgeParent.AbsoluteSize.X or 280
            local maxRight = math.max(40, parentW - 24)
            local estX = xScale * parentW + xOff
            if estX > maxRight then
                xScale = 0
                xOff = maxRight - 14
            end
            infoBtn.AnchorPoint = Vector2.new(0, 0.5)
            infoBtn.Position = UDim2.new(xScale, math.floor(xOff + 0.5), 0, math.floor(centerPx + 0.5))
        end

        positionBadge()
        if titleLbl and titleLbl:IsA("TextLabel") then
            self:_track(titleLbl:GetPropertyChangedSignal("Text"):Connect(positionBadge))
        end
        if badgeParent:IsA("GuiObject") then
            self:_track(badgeParent:GetPropertyChangedSignal("AbsoluteSize"):Connect(positionBadge))
        end

        local tip, tipStroke, tipLbl
        local tipOpen = false
        local tok = 0
        local padX, padY = 9, 6
        local maxContentW = 210

        local function hideTip()
            if not tipOpen then return end
            tipOpen = false
            tok += 1
            local myTok = tok
            if ui._activeTooltip == hideTip then ui._activeTooltip = nil end
            if tip and tip.Parent then
                tween(tip, 0.12, { BackgroundTransparency = 1 }, nil, nil, ui)
                if tipLbl then tween(tipLbl, 0.1, { TextTransparency = 1 }, nil, nil, ui) end
                if tipStroke then tween(tipStroke, 0.1, { Transparency = 1 }, nil, nil, ui) end
                task.delay(0.13, function()
                    if myTok == tok and not tipOpen and tip and tip.Parent then tip.Visible = false end
                end)
            end
        end

        local function showTip()
            if tipOpen or ui._destroyed then return end
            if ui._activeTooltip and ui._activeTooltip ~= hideTip then pcall(ui._activeTooltip) end
            ui._activeTooltip = hideTip
            tipOpen = true
            tok += 1

            local okText, textSz = pcall(function()
                return TextService:GetTextSize(textStr, 11, Enum.Font.Gotham, Vector2.new(maxContentW, 300))
            end)
            local contentW = math.clamp((okText and textSz) and math.ceil(textSz.X) or 160, 40, maxContentW)
            local contentH = math.max(14, (okText and textSz) and math.ceil(textSz.Y) or 16)
            local tipW = contentW + padX * 2
            local tipH = contentH + padY * 2

            if not tip then
                tip = create("Frame", ui._gui, {
                    Name = "VenyxInfoTooltip",
                    BackgroundColor3 = ui.Theme.Background,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, tipW, 0, tipH),
                    Visible = false,
                    ZIndex = 48,
                })
                create("UICorner", tip, { CornerRadius = UDim.new(0, 4) })
                tipStroke = applyHairlineStroke(tip, 1, SEMANTIC.Hairline)
                tipLbl = makeText(tip, textStr, 11, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
                tipLbl.Position = UDim2.new(0, padX, 0, padY)
                tipLbl.Size = UDim2.new(0, contentW, 0, contentH)
                tipLbl.TextWrapped = true
                tipLbl.TextYAlignment = Enum.TextYAlignment.Center
                tipLbl.TextTransparency = 1
                tipLbl.ZIndex = 49
                ui:_bindTheme(tip, "BackgroundColor3", "Background")
                -- Keep tooltip border neutral (no blue accent outline)
                ui:_bindTheme(tipLbl, "TextColor3", "TextColor")
                ui._overlays = ui._overlays or {}
                ui._overlays[tip] = true
            else
                tip.Size = UDim2.new(0, tipW, 0, tipH)
                tipLbl.Size = UDim2.new(0, contentW, 0, contentH)
                tipLbl.Text = textStr
            end

            -- Position right outside the RIGHT edge of the main menu window, vertically centered to the component frame.
            -- Falls back to the LEFT edge only if the right side would clip off-screen.
            local compObj = (self.Instance and self.Instance:IsA("GuiObject")) and self.Instance or infoBtn
            local compPos = compObj.AbsolutePosition
            local compSize = compObj.AbsoluteSize
            local menuObj = (ui._main and ui._main:IsA("GuiObject")) and ui._main or compObj
            local menuPos = menuObj.AbsolutePosition
            local menuSize = menuObj.AbsoluteSize
            local cam = Workspace.CurrentCamera
            local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
            local gap = 8
            local x = menuPos.X + menuSize.X + gap
            if x + tipW + 8 > vp.X then
                local leftX = menuPos.X - tipW - gap
                if leftX >= 8 then
                    x = leftX
                else
                    x = math.max(8, vp.X - tipW - 8)
                end
            end
            local compCenterY = compPos.Y + compSize.Y * 0.5
            local y = math.clamp(compCenterY - tipH * 0.5, 8, math.max(8, vp.Y - tipH - 8))
            tip.Position = UDim2.new(0, math.floor(x + 0.5), 0, math.floor(y + 0.5))
            tip.BackgroundTransparency = 0.65
            tipLbl.TextTransparency = 0.6
            tipStroke.Transparency = 0.8
            tip.Visible = true
            tween(tip, 0.14, { BackgroundTransparency = 0.04 }, nil, nil, ui)
            tween(tipLbl, 0.14, { TextTransparency = 0 }, nil, nil, ui)
            tween(tipStroke, 0.14, { Transparency = 0.9 }, nil, nil, ui)
        end

        self:_track(infoBtn.MouseEnter:Connect(showTip))
        self:_track(infoBtn.MouseLeave:Connect(hideTip))
        self:_track(infoBtn.Activated:Connect(function()
            if tipOpen then hideTip() else showTip() end
        end))
        local origDestroy = self.Destroy
        function self:Destroy()
            if tipOpen then hideTip() end
            if tip and tip.Parent then
                if ui._overlays then ui._overlays[tip] = nil end
                tip:Destroy()
            end
            origDestroy(self)
        end
        return self
    end
    handle.addInfo = handle.AddInfo

    function handle:Update(options)
        options = options or {}
        if options.title and self._setTitle then self:_setTitle(options.title) end
        if options.value ~= nil and self.Set then
            self:Set(options.value)
        elseif options.default ~= nil and self.Set then
            self:Set(options.default)
        end
        if options.callback ~= nil then self._callback = options.callback end
        return self
    end

    return handle
end

-- [OPT:MEMORY] O(1) connection hash set on UI.
function UI:_connect(signal, callback)
    if not signal or type(signal.Connect) ~= "function" or type(callback) ~= "function" then
        return nil
    end
    local ok, connection = pcall(function()
        return signal:Connect(function(...)
            safeFire(callback, ...)
        end)
    end)
    if not ok or not connection then
        return nil
    end
    self._connections[connection] = true
    return connection
end

-- [OPT:MEMORY][OPT:SCALE] Per-key weak-keyed _themeBuckets: { [themeKey] = { [Instance] = property } }.
-- Updating one theme color touches ONLY instances bound to that key (O(K) instead of O(N)).
-- Also maintains _themeObjects count via weak keys for GetPerfStats().
function UI:_closeActiveOverlay(exceptFn)
    if self._activeOverlayClose and self._activeOverlayClose ~= exceptFn then
        local fn = self._activeOverlayClose
        self._activeOverlayClose = nil
        pcall(fn)
    end
end

function UI:_registerOverlay(closeFn)
    if not self._antiOverlay then return end
    if self._activeOverlayClose and self._activeOverlayClose ~= closeFn then
        local prev = self._activeOverlayClose
        self._activeOverlayClose = nil
        pcall(prev)
    end
    self._activeOverlayClose = closeFn
end

function UI:_clearOverlay(closeFn)
    if self._activeOverlayClose == closeFn then
        self._activeOverlayClose = nil
    end
end

function UI:_bindTheme(object, property, themeKey)
    if not object or not themeKey then return end
    INSTANCE_UI_MAP[object] = self
    local color = self.Theme[themeKey]
    if color then
        pcall(function()
            object[property] = color
        end)
    end
    local bindings = self._themeObjects[object]
    if not bindings then
        bindings = {}
        self._themeObjects[object] = bindings
    end
    local prevKey = bindings[property]
    if prevKey and prevKey ~= themeKey then
        local prevBucket = self._themeBuckets[prevKey]
        if prevBucket and prevBucket[object] == property then prevBucket[object] = nil end
    end
    bindings[property] = themeKey

    local bucket = self._themeBuckets[themeKey]
    if not bucket then
        bucket = setmetatable({}, { __mode = "k" })
        self._themeBuckets[themeKey] = bucket
    end
    bucket[object] = property
end

function UI:_tween(object, duration, properties, style, direction)
    return tween(object, duration, properties, style, direction, self)
end

function UI:_applyThemeBucket(themeKey, color)
    local bucket = self._themeBuckets[themeKey]
    if not bucket then return end
    for object, property in pairs(bucket) do
        if not object or not object.Parent then
            bucket[object] = nil
        else
            pcall(function()
                object[property] = color
            end)
        end
    end
end

function UI:setTheme(themeKey, color)
    if type(themeKey) == "table" then
        color = themeKey.color3 or themeKey.color
        themeKey = themeKey.theme
    end
    if not VALID_THEME_KEYS[themeKey] then
        warn("[Venyx Modded] Unknown theme key: " .. tostring(themeKey))
        return false
    end
    if typeof(color) ~= "Color3" then
        warn("[Venyx Modded] Theme value must be a Color3")
        return false
    end

    self.Theme[themeKey] = color
    -- [OPT:SCALE] If UI is hidden & AutoSleep is on, defer theme repaint until UI reopens.
    if self._collapsed and self._autoSleep then
        self._dirtyThemeKeys[themeKey] = true
        return true
    end
    self:_applyThemeBucket(themeKey, color)
    return true
end

function UI:resetTheme()
    for key, color in pairs(DEFAULT_THEME) do
        self:setTheme(key, color)
    end
end

-- Optional asset slots for a restrained modern layer over the Classic Venyx UI.
-- GridTexture must be uploaded to Roblox first and passed as an asset ID.
function UI:_refreshGridTexture()
    if self._gridTexture and self._gridTexture.Parent then self._gridTexture:Destroy() end
    self._gridTexture = nil

    local settings = self._assetSettings or {}
    local image = normalizeImageAsset(settings.GridTexture)
    if not image or not self._navRoot or not self._navRoot.Parent then return false end

    local transparency = math.clamp(tonumber(settings.GridTransparency) or 0.945, 0.80, 0.99)
    local tileSize = math.clamp(math.floor(tonumber(settings.GridTileSize) or 32), 12, 128)
    local texture = create("ImageLabel", self._navRoot, {
        Name = "VenyxModernGridTexture",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 1),
        Image = image,
        ImageColor3 = self.Theme.ModernAccent,
        ImageTransparency = transparency,
        ScaleType = Enum.ScaleType.Tile,
        TileSize = UDim2.fromOffset(tileSize, tileSize),
        ZIndex = 3,
    })
    self:_bindTheme(texture, "ImageColor3", "ModernAccent")
    self._gridTexture = texture
    return true
end

function UI:_refreshHeaderDecoration()
    if self._headerDecoration and self._headerDecoration.Parent then self._headerDecoration:Destroy() end
    self._headerDecoration = nil

    local settings = self._assetSettings or {}
    local image = normalizeImageAsset(settings.HeaderDecoration)
    local topbar = self._topbar
    if not image or not topbar or not topbar.Parent then
        if self._titleLabel and self._titleLabel.Parent then
            self._titleLabel.Size = UDim2.new(1, -24, 1, 0)
        end
        return false
    end

    local transparency = math.clamp(tonumber(settings.HeaderTransparency) or 0.94, 0.82, 0.99)
    local decoration = create("ImageLabel", topbar, {
        Name = "VenyxHeaderDecoration",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.new(0, 104, 0, 34),
        Image = image,
        ImageColor3 = self.Theme.ModernAccent,
        ImageTransparency = transparency,
        ScaleType = Enum.ScaleType.Stretch,
        Active = false,
        Selectable = false,
        ZIndex = 6,
    })
    self:_bindTheme(decoration, "ImageColor3", "ModernAccent")
    self._headerDecoration = decoration

    if self._titleLabel and self._titleLabel.Parent then self._titleLabel.Size = UDim2.new(1, -128, 1, 0) end
    return true
end

function UI:_setButtonIcon(handle, value)
    if not handle or handle._destroyed or not handle.Instance or not handle.Instance.Parent then
        return false
    end

    local iconSpec = resolveIconAsset(value)
    local button = handle.Instance
    local label = handle._titleLabel or button:FindFirstChild("Title")

    if not iconSpec then
        if handle._iconImage and handle._iconImage.Parent then handle._iconImage:Destroy() end
        handle._iconImage = nil
        if label and label:IsA("TextLabel") then
            label.Position = UDim2.new(0, 0, 0, 0)
            label.Size = UDim2.new(1, 0, 1, 0)
            label.TextXAlignment = Enum.TextXAlignment.Center
        end
        return true
    end

    if handle._iconImage and handle._iconImage.Parent then
        applyIconProps(handle._iconImage, iconSpec)
    else
        handle._iconImage = create("ImageLabel", button, {
            Name = "Icon",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 10, 0.5, -7),
            Size = UDim2.new(0, 14, 0, 14),
            Image = iconSpec.Image,
            ImageColor3 = self.Theme.ModernAccent,
            ImageTransparency = 0.08,
            ZIndex = 4,
        })
        applyIconProps(handle._iconImage, iconSpec)
        self:_bindTheme(handle._iconImage, "ImageColor3", "ModernAccent")
    end

    if label and label:IsA("TextLabel") then
        label.Position = UDim2.new(0, 30, 0, 0)
        label.Size = UDim2.new(1, -38, 1, 0)
        label.TextXAlignment = Enum.TextXAlignment.Left
    end
    return true
end

function UI:_setPageIcon(_page, _value)
    return false -- Icons disabled for text-only UI
end

function UI:setAssets(options)
    if type(options) ~= "table" then return false end
    self._assetSettings = self._assetSettings or {}

    if options.GridTexture ~= nil then self._assetSettings.GridTexture = options.GridTexture end
    if options.GridTransparency ~= nil then
        self._assetSettings.GridTransparency = options.GridTransparency
    end
    if options.GridTileSize ~= nil then self._assetSettings.GridTileSize = options.GridTileSize end
    if options.HeaderDecoration ~= nil then
        self._assetSettings.HeaderDecoration = options.HeaderDecoration
    end
    if options.HeaderTransparency ~= nil then
        self._assetSettings.HeaderTransparency = options.HeaderTransparency
    end
    if options.PageIcons ~= nil and type(options.PageIcons) == "table" then
        self._assetSettings.PageIcons = options.PageIcons
    end
    if options.ButtonIcons ~= nil and type(options.ButtonIcons) == "table" then
        self._assetSettings.ButtonIcons = options.ButtonIcons
    end

    self:_refreshGridTexture()
    self:_refreshHeaderDecoration()

    for _, page in ipairs(self.pages) do
        if not page._explicitIcon then
            local pageIcon = self._assetSettings.PageIcons and self._assetSettings.PageIcons[page.title]
            if pageIcon ~= nil then self:_setPageIcon(page, pageIcon) end
        end
    end

    for _, handle in pairs(self._controls) do
        if handle and handle._type == "Button" and not handle._iconExplicit then
            local buttonIcon = self._assetSettings.ButtonIcons and self._assetSettings.ButtonIcons[handle.Options.title]
            self:_setButtonIcon(handle, buttonIcon)
        end
    end
    return self
end

UI.SetAssets = UI.setAssets

function UI:_makePanel(parent, name, height)
    local row = create("ImageLabel", parent, {
        Name = name or "VenyxRow",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, height or 30),
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = self.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        ZIndex = 2,
    })
    self:_bindTheme(row, "ImageColor3", "DarkContrast")
    return row
end

function UI:_registerControlValue(handle, getter, setter)
    handle.Get = getter
    handle.Set = setter
    return handle
end

function UI:addPage(titleOrOptions, icon)
    local title, options = normalizeTitle(titleOrOptions, "Page")
    if type(titleOrOptions) ~= "table" then options.icon = icon end

    local explicitIcon = options.icon ~= nil
    local pageIcon = options.icon
    if pageIcon == nil and self._assetSettings and self._assetSettings.PageIcons then
        pageIcon = self._assetSettings.PageIcons[title]
    end

    local pageBuilder = type(options.builder) == "function" and options.builder or nil
    local isLazy = pageBuilder ~= nil and options.eager ~= true
    local page = setmetatable({
        library = self,
        title = title,
        icon = pageIcon,
        _explicitIcon = explicitIcon,
        sections = {},
        _destroyed = false,
        _lazyBuilder = isLazy and pageBuilder or nil,
        _built = not isLazy,
    }, Page)

    function page:_ensureBuilt()
        if self._destroyed or self._built or type(self._lazyBuilder) ~= "function" then return false end
        local builder = self._lazyBuilder
        self._lazyBuilder = nil
        self._built = true
        local ui = self.library
        if ui then ui:BeginBatch() end
        local ok, err = pcall(builder, self)
        if ui then ui:EndBatch() end
        if not ok then
            warn("[Venyx FastBoot] Lazy page build failed (" .. tostring(self.title) .. "): " .. tostring(err))
        end
        -- Apply any pending config values targeting flags registered on this newly built page
        if ui and ui._pendingConfig and next(ui._pendingConfig) then
            for flag, value in pairs(ui._pendingConfig) do
                local ctrl = ui._controls[flag]
                if ctrl and ctrl.Set then
                    pcall(ctrl.Set, ctrl, value)
                    ui._pendingConfig[flag] = nil
                end
            end
        end
        return ok
    end

    local nav = create("TextButton", self._nav, {
        Name = "Page_" .. title,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 26),
        Text = "",
        ZIndex = 4,
        LayoutOrder = #self.pages + 1,
    })

    local navTitle = makeText(nav, title, 12, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    navTitle.Name = "Title"
    navTitle.AnchorPoint = Vector2.new(0, 0.5)
    navTitle.Position = UDim2.new(0, 14, 0.5, 0)
    navTitle.Size = UDim2.new(1, -20, 1, 0)
    navTitle.TextTruncate = Enum.TextTruncate.AtEnd
    navTitle.TextTransparency = 0.65
    navTitle.ZIndex = 5
    self:_bindTheme(navTitle, "TextColor3", "TextColor")

    page._pinStarBtn = nil

    -- A single, narrow accent marker adds a modern state cue without changing
    -- the original 26px navigation row or its ImageSlice-based visual language.
    local indicator = create("Frame", nav, {
        Name = "ActiveIndicator",
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 5, 0.5, -7),
        Size = UDim2.new(0, 2, 0, 14),
        ZIndex = 6,
    })

    local resolvedPageIcon = pageIcon
    if resolvedPageIcon == nil then
        resolvedPageIcon = DEFAULT_TAB_LUCIDE[tostring(title or ""):lower()]
    end
    local image = nil
    if resolvedPageIcon ~= nil then
        local iconSpec = resolveIconAsset(resolvedPageIcon, 14)
        if iconSpec then
            image = create("ImageLabel", nav, {
                Name = "Icon",
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 12, 0.5, 0),
                Size = UDim2.new(0, 14, 0, 14),
                BackgroundTransparency = 1,
                ImageColor3 = self.Theme.TextColor,
                ImageTransparency = 0.64,
                ScaleType = Enum.ScaleType.Fit,
                ZIndex = 5,
            })
            if applyIconProps(image, iconSpec) then
                self:_bindTheme(image, "ImageColor3", "TextColor")
                navTitle.Position = UDim2.new(0, 31, 0.5, 0)
                navTitle.Size = UDim2.new(1, -37, 1, 0)
                page.iconImage = image
            else
                image:Destroy()
                image = nil
            end
        end
    end

    local content = create("ScrollingFrame", self._main, {
        Name = "Page_" .. title,
        Active = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 134, 0, 56),
        Size = UDim2.new(1, -142, 1, -66),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingEnabled = true,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = self.Theme.DarkContrast,
        Visible = false,
        ZIndex = 2,
    })
    self:_bindScrollGuard(content)
    self:_bindTheme(content, "ScrollBarImageColor3", "DarkContrast")
    local list = create("UIListLayout", content, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 10) })

    page.button = nav
    page.titleLabel = navTitle
    page.iconImage = image
    page.indicator = indicator
    page.container = content
    page.layout = list
    table.insert(self.pages, page)

    self:_connect(nav.Activated, function()
        self:SelectPage(page)
    end)
    self:_connect(list:GetPropertyChangedSignal("AbsoluteContentSize"), function()
        page:Resize()
    end)
    -- Removed duplicate page:_ensureBuilt() & spurious _built = true override (kept L1724 version with _pendingConfig).
    function page:setLazyBuilder(fn)
        if type(fn) ~= "function" then return self end
        self._lazyBuilder = fn
        self._built = false
        if self.library and self.library.focusedPage == self then
            self:_ensureBuilt()
        elseif self.library and self.library._schedulePrewarm then
            self.library:_schedulePrewarm()
        end
        return self
    end
    function page:_buildLazy()
        return self:_ensureBuilt()
    end
    function page:BuildNow()
        return self:_ensureBuilt()
    end

    if pageBuilder then
        if isLazy then
            page:setLazyBuilder(pageBuilder)
        else
            self:BeginBatch()
            safeCall(pageBuilder, page)
            self:EndBatch()
        end
    end

    -- [OPT:UX][OPT:SCALE] Add an indented collapsible Sub-Tab under this parent tab in the sidebar.
    function page:addSubTab(subTitleOrOptions, subIcon)
        local subTitle, subOpts = normalizeTitle(subTitleOrOptions, "Sub Tab")
        if type(subTitleOrOptions) ~= "table" then subOpts.icon = subIcon end
        self._subTabs = self._subTabs or {}
        if self._subExpanded == nil then self._subExpanded = true end
        subOpts.title = subTitle
        subOpts.icon = subOpts.icon
        local subPage = self.library:addPage(subOpts)
        subPage._parentPage = self
        subPage.button.LayoutOrder = (self.button.LayoutOrder or 1)
        if subPage.iconImage and subPage.iconImage.Parent then
            subPage.iconImage.Position = UDim2.new(0, 22, 0.5, 0)
            subPage.iconImage.Size = UDim2.new(0, 12, 0, 12)
            subPage.titleLabel.Position = UDim2.new(0, 39, 0.5, 0)
            subPage.titleLabel.Size = UDim2.new(1, -45, 1, 0)
        else
            subPage.titleLabel.Position = UDim2.new(0, 24, 0.5, 0)
            subPage.titleLabel.Size = UDim2.new(1, -30, 1, 0)
        end
        subPage.titleLabel.TextSize = 11
        subPage.button.Size = UDim2.new(1, 0, 0, 22)
        subPage.button.Visible = self._subExpanded

        -- Compact child toggle chevron on parent tab button (created once)
        if not self._subChevron then
            local chev = create("ImageLabel", self.button, {
                Name = "SubChevron",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -6, 0.5, 0),
                Size = UDim2.new(0, 16, 0, 16),
                BackgroundTransparency = 1,
                Image = "rbxassetid://5012539403",
                ImageColor3 = self.library.Theme.TextColor,
                ImageTransparency = 0.1,
                Rotation = self._subExpanded and 0 or -90,
                ZIndex = 6,
            })
            self.library:_bindTheme(chev, "ImageColor3", "TextColor")
            self._subChevron = chev

            local chevBtn = create("TextButton", self.button, {
                Name = "SubChevronHitbox",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -2, 0.5, 0),
                Size = UDim2.new(0, 28, 1, 0),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 7,
            })
            self.library:_connect(chevBtn.Activated, function()
                self:ToggleSubTabs()
            end)
        end

        local parentTitle = self.button and self.button:FindFirstChild("Title")
        if parentTitle and parentTitle:IsA("TextLabel") then
            parentTitle.Size = (self.iconImage and self.iconImage.Parent) and UDim2.new(1, -56, 1, 0) or UDim2.new(1, -38, 1, 0)
        end

        table.insert(self._subTabs, subPage)
        if self.library._repackNav then self.library:_repackNav() end
        return subPage
    end

    function page:IsPinned()
        return false
    end

    function page:SetPinned(_pinned)
        self._pinned = false
        return self
    end

    function page:TogglePin()
        return self
    end
    page.addSubPage = page.addSubTab

    function page:ToggleSubTabs(forceState)
        if not self._subTabs then return false end
        if forceState ~= nil then
            self._subExpanded = forceState == true
        else
            self._subExpanded = not self._subExpanded
        end
        local expanded = self._subExpanded
        if self._subChevron then tween(self._subChevron, 0.18, { Rotation = expanded and 0 or -90 }) end
        self._subAnimToken = (self._subAnimToken or 0) + 1
        local tok = self._subAnimToken
        for _, sp in ipairs(self._subTabs) do
            local btn = sp.button
            if btn and btn.Parent then
                btn.ClipsDescendants = true
                if expanded then
                    btn.Size = UDim2.new(1, 0, 0, 0)
                    btn.Visible = true
                    if sp.titleLabel then
                        sp.titleLabel.TextTransparency = 1
                        tween(sp.titleLabel, 0.2, { TextTransparency = (self.library.focusedPage == sp) and 0 or 0.65 })
                    end
                    tween(btn, 0.2, { Size = UDim2.new(1, 0, 0, 22) })
                else
                    if sp.titleLabel then tween(sp.titleLabel, 0.14, { TextTransparency = 1 }) end
                    tween(btn, 0.16, { Size = UDim2.new(1, 0, 0, 0) })
                    task.delay(0.17, function()
                        if tok == self._subAnimToken and not self._subExpanded and btn and btn.Parent then
                            btn.Visible = false
                        end
                    end)
                end
            end
        end
        return self._subExpanded
    end

    if #self.pages == 1 then self:SelectPage(page) end
    if isLazy and self._autoPrewarm and self._schedulePrewarm then self:_schedulePrewarm() end
    return page
end

function UI:_repackNav()
    local order = 0
    -- Pass 1: pinned top-level tabs
    for _, p in ipairs(self.pages) do
        if not p._parentPage and p._pinned then
            order += 1
            if p.button then p.button.LayoutOrder = order end
            if p._subTabs then
                for _, sp in ipairs(p._subTabs) do
                    order += 1
                    if sp.button then sp.button.LayoutOrder = order end
                end
            end
        end
    end
    -- Pass 2: normal top-level tabs
    for _, p in ipairs(self.pages) do
        if not p._parentPage and not p._pinned then
            order += 1
            if p.button then p.button.LayoutOrder = order end
            if p._subTabs then
                for _, sp in ipairs(p._subTabs) do
                    order += 1
                    if sp.button then sp.button.LayoutOrder = order end
                end
            end
        end
    end
    return self
end

function UI:SelectPage(pageOrTitle)
    if self._activeGearClose then pcall(self._activeGearClose); self._activeGearClose = nil end
    if self._closeActiveOverlay then self:_closeActiveOverlay() end
    if self._settingsOverlayOpen and self.CloseSettings then self:CloseSettings() end
    local selected = pageOrTitle
    if type(pageOrTitle) == "table" and pageOrTitle.page then
        selected = pageOrTitle.page
    elseif type(pageOrTitle) ~= "table" then
        selected = nil
        for _, candidate in ipairs(self.pages) do
            if candidate.title == tostring(pageOrTitle) then
                selected = candidate
                break
            end
        end
    end
    if not selected or selected.library ~= self or selected._destroyed then return false end
    if self._settingsOverlayOpen then self:CloseSettings() end
    if self.focusedPage == selected then return true end
    if selected._ensureBuilt then selected:_ensureBuilt() end

    self._pageSelectionToken = (self._pageSelectionToken or 0) + 1
    local token = self._pageSelectionToken
    local previous = self.focusedPage
    self.focusedPage = selected

    -- Original source2 navigation state: active title is semibold/opaque,
    -- inactive title returns to Gotham with 0.65 transparency.
    for _, page in ipairs(self.pages) do
        local active = page == selected
        page.titleLabel.TextTransparency = active and 0 or 0.65
        page.titleLabel.Font = active and Enum.Font.GothamSemibold or Enum.Font.Gotham
        if page.iconImage then page.iconImage.ImageTransparency = active and 0 or 0.64 end
        if page.indicator then
            tween(page.indicator, 0.12, {
                BackgroundTransparency = active and 0.12 or 1,
            })
        end
    end

    -- [OPT:FASTBOOT] Instant simultaneous page & section switch (zero task.wait blocking!)
    if previous and previous ~= selected then
        previous.lastPosition = previous.container.CanvasPosition.Y
        previous.container.Visible = false
    end

    -- Ensure lazy page is built immediately if user opened it before prewarm finished
    if not selected._built and selected._ensureBuilt then selected:_ensureBuilt() end

    selected.container.Visible = true
    if selected.lastPosition then
        selected.container.CanvasPosition = Vector2.new(0, selected.lastPosition)
    end

    -- Reveal ALL sections simultaneously in parallel with smooth fade-in (zero task.wait blocking!)
    for _, newSection in ipairs(selected.sections) do
        if token ~= self._pageSelectionToken or self._destroyed then return false end
        if newSection.outer and newSection.outer.Parent then
            newSection.outer.ImageTransparency = 0.55
            tween(newSection.outer, 0.2, { ImageTransparency = 0 }, nil, nil, self)
            if newSection.titleLabel then
                newSection.titleLabel.TextTransparency = 0.55
                tween(newSection.titleLabel, 0.2, { TextTransparency = 0 }, nil, nil, self)
            end
            newSection:_flushResize()
        end
    end
    selected:_flushResize()
    if self._onQuickTabChanged then pcall(self._onQuickTabChanged) end
    if not self._firstPageTime then
        self._firstPageTime = os.clock() - (self._initStartClock or os.clock())
    end
    return true
end

UI.selectPage = UI.SelectPage

function Page:addSection(titleOrOptions)
    local title, options = normalizeTitle(titleOrOptions, "Section")
    local collapsible = options.collapsible == true
    local startCollapsed = collapsible and (options.collapsed == true)
    local section = setmetatable({
        page = self,
        title = title,
        modules = {},
        _handles = {},
        _destroyed = false,
        _collapsible = collapsible,
        _collapsed = startCollapsed,
    }, Section)

    local outer = create("ImageLabel", self.container, {
        Name = "Section_" .. title,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -10, 0, 28),
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = self.library.Theme.LightContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_PANEL_SLICE,
        ClipsDescendants = true,
        ZIndex = 2,
    })
    self.library:_bindTheme(outer, "ImageColor3", "LightContrast")

    local content = create("Frame", outer, {
        Name = "Container",
        Active = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 8, 0, 8),
        Size = UDim2.new(1, -16, 0, 0),
        ZIndex = 1,
    })
    local heading = makeText(content, title, 12, self.library.Theme.TextColor, Enum.Font.GothamSemibold)
    heading.Name = "Title"
    heading.Size = UDim2.new(1, 0, 0, 20)
    heading.LayoutOrder = 0
    heading.TextTransparency = 1
    heading.ZIndex = 2
    self.library:_bindTheme(heading, "TextColor3", "TextColor")
    if options.icon ~= nil then
        local secIconSpec = resolveIconAsset(options.icon, 13)
        if secIconSpec then
            local secIcon = create("ImageLabel", heading, {
                Name = "SectionIcon",
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 0, 0.5, 0),
                Size = UDim2.new(0, 13, 0, 13),
                BackgroundTransparency = 1,
                ImageColor3 = self.library.Theme.TextColor,
                ImageTransparency = 0.2,
                ScaleType = Enum.ScaleType.Fit,
                ZIndex = 3,
            })
            if applyIconProps(secIcon, secIconSpec) then
                self.library:_bindTheme(secIcon, "ImageColor3", "TextColor")
                create("UIPadding", heading, { PaddingLeft = UDim.new(0, 18) })
                -- Keep icon anchored left of padded text
                secIcon.Position = UDim2.new(0, -18, 0.5, 0)
                section.iconImage = secIcon
            else
                secIcon:Destroy()
            end
        end
    end

    local layout = create("UIListLayout", content, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) })

    -- [OPT:UX] Optional collapsible header toggle with Lucide chevron-down icon + smooth open/close animation.
    if collapsible then
        local toggleBtn = create("TextButton", heading, {
            Name = "CollapseHitbox",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, -24, 0, 20),
            Position = UDim2.new(0, 0, 0, 0),
            Text = "",
            AutoButtonColor = false,
            ZIndex = 4,
        })
        local chevRight = create("TextButton", heading, {
            Name = "ChevronBtn",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -2, 0.5, 0),
            Size = UDim2.new(0, 18, 0, 18),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            ZIndex = 6,
        })
        local chevron, chevIsImg = createIconVisual(
            chevRight, "chevron-down", startCollapsed and "+" or "–", 14, self.library.Theme.TextColor, 0.12, 7, "Chevron"
        )
        chevron.Rotation = startCollapsed and -90 or 0
        self.library:_bindTheme(chevron, chevIsImg and "ImageColor3" or "TextColor3", "TextColor")
        section._chevron = chevron
        section._chevronIsImg = chevIsImg
        self.library:_connect(toggleBtn.Activated, function()
            section:SetCollapsed(not section._collapsed)
        end)
        self.library:_connect(chevRight.Activated, function()
            section:SetCollapsed(not section._collapsed)
        end)
    end

    -- Section Pin button cleanly placed right next to collapse chevron, with smooth animation
    section._pinned = false
    section._baseLayoutOrder = #self.sections + 1
    outer.LayoutOrder = section._baseLayoutOrder

    local secPinBtn = create("TextButton", heading, {
        Name = "SectionPinBtn",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, collapsible and -23 or -2, 0.5, 0),
        Size = UDim2.new(0, 18, 0, 18),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        ZIndex = 6,
    })
    local secPinVisual, secPinIsImg = createIconVisual(
        secPinBtn, "pin", "•", 12, self.library.Theme.TextColor, 0.72, 7, "PinIcon"
    )
    local secPinTransProp = secPinIsImg and "ImageTransparency" or "TextTransparency"
    local secPinColorProp = secPinIsImg and "ImageColor3" or "TextColor3"
    self.library:_bindTheme(secPinVisual, secPinColorProp, "TextColor")

    function section:IsPinned()
        return self._pinned == true
    end

    function section:SetPinned(pinned)
        local nextPin = pinned == true
        if self._pinned == nextPin then return self end
        self._pinned = nextPin
        local ui = self.page and self.page.library
        if self.outer and self.outer.Parent then
            if nextPin then
                self.page._secPinOrderCounter = (self.page._secPinOrderCounter or 0) + 1
                self.outer.LayoutOrder = -1000 + self.page._secPinOrderCounter
                if self.container and self.container.Parent then
                    self.container.Position = UDim2.new(0, 8, 0, 20)
                    pcall(function()
                        TweenService:Create(self.container, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                            Position = UDim2.new(0, 8, 0, 8)
                        }):Play()
                    end)
                end
                local flash = self.outer:FindFirstChild("WuanyxPinFlash")
                if not flash then
                    flash = create("UIStroke", self.outer, {
                        Name = "WuanyxPinFlash",
                        Color = Color3.fromRGB(255, 255, 255),
                        Thickness = 1,
                        Transparency = 1,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    })
                end
                flash.Transparency = 0.25
                pcall(function()
                    TweenService:Create(flash, TweenInfo.new(0.38, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play()
                end)
            else
                self.outer.LayoutOrder = self._baseLayoutOrder or 1
                if self.container and self.container.Parent then
                    self.container.Position = UDim2.new(0, 8, 0, 2)
                    pcall(function()
                        TweenService:Create(self.container, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                            Position = UDim2.new(0, 8, 0, 8)
                        }):Play()
                    end)
                end
            end
        end
        if secPinVisual and secPinVisual.Parent then
            local targetGoal = {
                Rotation = nextPin and -45 or 0,
                Size = UDim2.new(0, nextPin and 15 or 11, 0, nextPin and 15 or 11),
            }
            targetGoal[secPinTransProp] = nextPin and 0 or 0.72
            tween(secPinVisual, 0.16, targetGoal, Enum.EasingStyle.Back, Enum.EasingDirection.Out, ui)
            task.delay(0.16, function()
                if secPinVisual and secPinVisual.Parent then
                    tween(secPinVisual, 0.14, { Size = UDim2.new(0, 12, 0, 12) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, ui)
                end
            end)
        end
        if self.page and self.page.Resize then self.page:Resize() end
        return self
    end

    function section:TogglePin()
        return self:SetPinned(not self._pinned)
    end

    self.library:_connect(secPinBtn.MouseEnter, function()
        if secPinVisual and secPinVisual.Parent and not section._pinned then
            local g = {}
            g[secPinTransProp] = 0.25
            tween(secPinVisual, 0.14, g, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self.library)
        end
    end)
    self.library:_connect(secPinBtn.MouseLeave, function()
        if secPinVisual and secPinVisual.Parent and not section._pinned then
            local g = {}
            g[secPinTransProp] = 0.72
            tween(secPinVisual, 0.14, g, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self.library)
        end
    end)
    self.library:_connect(secPinBtn.Activated, function()
        section:TogglePin()
    end)

    function section:SetCollapsed(collapsed)
        if not self._collapsible then return self end
        self._collapsed = collapsed == true
        self._collapseAnimToken = (self._collapseAnimToken or 0) + 1
        local tok = self._collapseAnimToken
        local ui = self.page and self.page.library
        if self._chevron then
            if not self._chevronIsImg then
                self._chevron.Text = self._collapsed and "+" or "–"
            end
            tween(self._chevron, 0.22, { Rotation = self._collapsed and -90 or 0 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, ui)
        end
        self._isAnimatingCollapse = true
        local dur = 0.26
        if not self._collapsed then
            local pad = (self.layout and self.layout.Padding.Offset) or 4
            local sumH = (self.titleLabel and self.titleLabel.Size.Y.Offset or 20)
            for _, child in ipairs(self.container:GetChildren()) do
                if child:IsA("GuiObject") and child ~= self.titleLabel then
                    child.Visible = true
                    sumH += child.Size.Y.Offset + pad
                end
            end
            local layoutH = (self.layout and self.layout.AbsoluteContentSize.Y) or 0
            local targetH = math.max(20, layoutH, sumH)
            local startCH = math.max(20, self.container.Size.Y.Offset)
            local startOH = math.max(36, self.outer.Size.Y.Offset)
            self.container.ClipsDescendants = true
            self.outer.ClipsDescendants = true
            self.container.Size = UDim2.new(1, -16, 0, startCH)
            self.outer.Size = UDim2.new(1, -10, 0, startOH)
            pcall(function()
                TweenService:Create(self.container, TweenInfo.new(dur, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Size = UDim2.new(1, -16, 0, targetH)
                }):Play()
                TweenService:Create(self.outer, TweenInfo.new(dur, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Size = UDim2.new(1, -10, 0, math.max(36, targetH + 16))
                }):Play()
            end)
            task.delay(dur + 0.02, function()
                if tok == self._collapseAnimToken and not self._collapsed and not self._destroyed then
                    self._isAnimatingCollapse = false
                    self.container.ClipsDescendants = false
                    self.outer.ClipsDescendants = false
                    if self.page then self.page:Resize() end
                end
            end)
        else
            self.container.ClipsDescendants = true
            self.outer.ClipsDescendants = true
            pcall(function()
                TweenService:Create(self.container, TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Size = UDim2.new(1, -16, 0, 20)
                }):Play()
                TweenService:Create(self.outer, TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Size = UDim2.new(1, -10, 0, 36)
                }):Play()
            end)
            task.delay(0.23, function()
                if tok == self._collapseAnimToken and self._collapsed and not self._destroyed then
                    self._isAnimatingCollapse = false
                    for _, child in ipairs(self.container:GetChildren()) do
                        if child:IsA("GuiObject") and child ~= self.titleLabel then child.Visible = false end
                    end
                    if self.page then self.page:Resize() end
                end
            end)
        end
        return self
    end

    function section:ToggleCollapsed()
        return self:SetCollapsed(not self._collapsed)
    end

    section.container = content
    section.outer = outer
    section.titleLabel = heading
    section.layout = layout
    table.insert(self.sections, section)

    if self.library.focusedPage == self then
        outer.ImageTransparency = 0
        tween(heading, 0.1, { TextTransparency = 0 })
    else
        outer.ImageTransparency = 1
    end

    -- [OPT:FASTBOOT][OPT:VIRTUAL] Virtualized Control Renderer (5,000+ controls, O(log N) binary search, row recycling)
    local autoThresh = tonumber(options.virtualizeThreshold or self.library._autoVirtualizeThreshold) or 30
    -- Keep original real UI unless virtualized = true is explicitly requested
    local autoVirtualAllowed = (options.virtualized == true) and (autoThresh > 0)
    local forceVirtual = (options.virtualized == true)
    section._autoVirtualThreshold = autoThresh
    section._autoVirtualAllowed = autoVirtualAllowed

    local function enableVirtualizedMode()
        if type(Venyx._installVirtual) ~= "function" then
            warn("[Venyx] virtual.lua module not loaded; falling back to standard controls.")
            return
        end
        return Venyx._installVirtual(section, self.library, content, outer, title, options)
    end

    if forceVirtual then
        enableVirtualizedMode()
    else
        section._enableVirtualized = enableVirtualizedMode
    end

    -- [AUTO-CULLING > 30] Automatically hide off-screen REAL UI controls without touching VRow.
    -- Keeps 100% original UI (Dropdown, ColorPicker, HoldButton...) intact while reducing draw calls.
    local CULL_THRESHOLD = 30
    local CULL_OVERSCAN = 180
    local cullQueued = false
    local function refreshRealCulling()
        cullQueued = false
        if section._destroyed or section._isVirtualized or section._collapsed then return end
        local handles = section._handles
        if not handles or #handles <= CULL_THRESHOLD then return end
        local scroll = self.container
        if not scroll or not scroll:IsA("ScrollingFrame") or not scroll.Visible then return end
        local viewTop = scroll.AbsolutePosition.Y - CULL_OVERSCAN
        local viewBottom = scroll.AbsolutePosition.Y + scroll.AbsoluteSize.Y + CULL_OVERSCAN
        for i = 1, #handles do
            local h = handles[i]
            local inst = h and h.Instance
            if inst and inst.Parent then
                if h._searchHidden then
                    if inst.Visible then inst.Visible = false end
                else
                    local y = inst.AbsolutePosition.Y
                    local bottom = y + inst.AbsoluteSize.Y
                    local inView = (bottom >= viewTop) and (y <= viewBottom)
                    if inst.Visible ~= inView then inst.Visible = inView end
                end
            end
        end
    end
    local function queueRealCulling()
        if cullQueued or section._destroyed or section._isVirtualized then return end
        if not section._handles or #section._handles <= CULL_THRESHOLD then return end
        cullQueued = true
        task.defer(refreshRealCulling)
    end
    section._refreshRealCulling = refreshRealCulling
    section._queueRealCulling = queueRealCulling
    if self.container and self.container:IsA("ScrollingFrame") then
        self.library:_connect(self.container:GetPropertyChangedSignal("CanvasPosition"), queueRealCulling)
        self.library:_connect(self.container:GetPropertyChangedSignal("AbsoluteSize"), queueRealCulling)
    end

    section:Resize()
    self.library:_connect(layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
        if not section._destroyed then
            section:Resize()
            queueRealCulling()
        end
    end)
    return section
end

Page.AddSection = Page.addSection

-- [OPT:CPU] Removed redundant task.defer(Resize) here; layout AbsoluteContentSize signal handles it.
local function resolveControlFlag(optionsOrFlag)
    if type(optionsOrFlag) == "table" then
        return optionsOrFlag.flag or optionsOrFlag.Flag
    elseif type(optionsOrFlag) == "string" then
        return optionsOrFlag
    end
    return nil
end

function Section:_makeHandle(title, root, kind, optionsOrFlag)
    local explicitFlag = resolveControlFlag(optionsOrFlag)
    local handle = makeHandle(self, title, root, kind, explicitFlag)
    table.insert(self.modules, root)
    handle._setTitle = function(_, newTitle)
        local titleObject = root:FindFirstChild("Title")
        if titleObject and titleObject:IsA("TextLabel") then titleObject.Text = tostring(newTitle) end
    end
    return handle
end

function Section:addLabel(text)
    local ui = self.page.library
    local row = ui:_makePanel(self.container, "Label", 28)
    local label = makeText(row, tostring(text or ""), 12, ui.Theme.TextColor)
    label.Name = "Title"
    label.Position = UDim2.new(0, 10, 0, 0)
    label.Size = UDim2.new(1, -20, 1, 0)
    ui:_bindTheme(label, "TextColor3", "TextColor")
    local handle = self:_makeHandle(text or "Label", row, "Label")
    function handle:Set(value)
        label.Text = tostring(value or "")
    end
    function handle:Get()
        return label.Text
    end
    function handle:_setTitle(value)
        label.Text = tostring(value)
    end
    return handle
end

function Section:addParagraph(titleOrOptions, description)
    local title, options = normalizeTitle(titleOrOptions, "Paragraph")
    description = description or options.description or ""
    local ui = self.page.library
    local collapsible = options.collapsible ~= false
    local maxBodyH = math.max(36, tonumber(options.maxHeight or options.collapsedHeight) or 56)
    local expandText = tostring(options.expandText or "Show more")
    local collapseText = tostring(options.collapseText or "Show less")
    local expanded = options.expanded == true

    local row = ui:_makePanel(self.container, "Paragraph", 52)
    row.ClipsDescendants = true

    local heading = makeText(row, title, 12, ui.Theme.TextColor, Enum.Font.GothamSemibold)
    heading.Name = "Title"
    heading.Position = UDim2.new(0, 10, 0, 7)
    heading.Size = UDim2.new(1, -20, 0, 16)

    local bodyClip = create("Frame", row, {
        Name = "BodyClip",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Position = UDim2.new(0, 10, 0, 26),
        Size = UDim2.new(1, -20, 0, 18),
    })

    local body = makeText(bodyClip, description, 11, ui.Theme.TextColor, Enum.Font.Gotham)
    body.Name = "Description"
    body.TextTransparency = 0.22
    body.TextWrapped = true
    body.TextYAlignment = Enum.TextYAlignment.Top
    body.Position = UDim2.new(0, 0, 0, 0)
    body.Size = UDim2.new(1, 0, 0, 18)

    local toggleBtn = create("TextButton", row, {
        Name = "ExpandToggle",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamSemibold,
        Text = expandText,
        TextColor3 = ui.Theme.TextColor,
        TextSize = 10,
        TextTransparency = 0.3,
        TextXAlignment = Enum.TextXAlignment.Left,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 10, 1, -6),
        Size = UDim2.new(1, -20, 0, 16),
        Visible = false,
        ZIndex = 3,
    })

    ui:_bindTheme(heading, "TextColor3", "TextColor")
    ui:_bindTheme(body, "TextColor3", "TextColor")
    ui:_bindTheme(toggleBtn, "TextColor3", "TextColor")

    local animToken = 0
    local isOverflow = false
    local lastFullBodyH = 18

    local function syncSectionSize(targetRowH, animate)
        local sec = self
        if not sec or not sec.page or sec._collapsed then return end
        if animate then
            task.delay(0.24, function()
                if not sec._destroyed and not sec._collapsed and sec.page then
                    sec.page:Resize()
                end
            end)
        else
            sec.page:Resize()
        end
    end

    local function fit(animate)
        local width = math.max(100, row.AbsoluteSize.X - 20)
        local bounds = TextService:GetTextSize(body.Text, body.TextSize, body.Font, Vector2.new(width, 4000))
        local fullH = math.max(18, bounds.Y + 2)
        lastFullBodyH = fullH
        body.Size = UDim2.new(1, 0, 0, fullH)

        isOverflow = collapsible and (fullH > maxBodyH + 4)
        toggleBtn.Visible = isOverflow
        toggleBtn.Text = expanded and (collapseText .. " ▲") or (expandText .. " ▼")

        local targetClipH = (isOverflow and not expanded) and maxBodyH or fullH
        local footerH = isOverflow and 22 or 0
        local targetRowH = math.max(52, 26 + targetClipH + 10 + footerH)

        animToken += 1
        local tok = animToken
        if animate then
            tween(bodyClip, 0.22, { Size = UDim2.new(1, -20, 0, targetClipH) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, ui)
            tween(row, 0.22, { Size = UDim2.new(1, 0, 0, targetRowH) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, ui)
            tween(body, 0.16, { TextTransparency = (isOverflow and not expanded) and 0.28 or 0.16 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, ui)
            syncSectionSize(targetRowH, true)
            task.delay(0.23, function()
                if tok == animToken and not row.Parent then return end
            end)
        else
            bodyClip.Size = UDim2.new(1, -20, 0, targetClipH)
            row.Size = UDim2.new(1, 0, 0, targetRowH)
        end
    end

    ui:_connect(toggleBtn.MouseEnter, function()
        tween(toggleBtn, 0.12, { TextTransparency = 0.05 }, nil, nil, ui)
    end)
    ui:_connect(toggleBtn.MouseLeave, function()
        tween(toggleBtn, 0.12, { TextTransparency = 0.3 }, nil, nil, ui)
    end)
    ui:_connect(toggleBtn.Activated, function()
        if not isOverflow then return end
        expanded = not expanded
        fit(true)
    end)

    ui:_connect(row:GetPropertyChangedSignal("AbsoluteSize"), function()
        local width = math.max(100, row.AbsoluteSize.X - 20)
        local bounds = TextService:GetTextSize(body.Text, body.TextSize, body.Font, Vector2.new(width, 4000))
        local fullH = math.max(18, bounds.Y + 2)
        if math.abs(fullH - lastFullBodyH) > 2 then
            fit(false)
        end
    end)
    fit(false)

    local handle = self:_makeHandle(title, row, "Paragraph")
    function handle:Set(value, animate)
        body.Text = tostring(value or "")
        fit(animate ~= false)
    end
    function handle:Get()
        return body.Text
    end
    function handle:SetTitle(value)
        heading.Text = tostring(value or "")
    end
    function handle:SetExpanded(state)
        if not isOverflow then return self end
        expanded = state == true
        fit(true)
        return self
    end
    function handle:IsExpanded()
        return expanded
    end
    return handle
end

function Section:addSeparator()
    local ui = self.page.library
    local line = create("Frame", self.container, {
        Name = "Separator",
        BackgroundColor3 = ui.Theme.LightContrast,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 1),
    })
    ui:_bindTheme(line, "BackgroundColor3", "LightContrast")
    local handle = self:_makeHandle("Separator", line, "Separator")
    return handle
end

function Section:addButton(titleOrOptions, callback)
    local title, options = normalizeTitle(titleOrOptions, "Button")
    callback = callback or options.callback
    local ui = self.page.library

    -- Original Venyx module surface: a 30px ImageButton using the sliced
    -- DarkContrast image rather than a rounded Frame/TextButton combination.
    local button = createVenyxModule(self.container, "Button", 30, ui.Theme.DarkContrast)
    ui:_bindTheme(button, "ImageColor3", "DarkContrast")

    local label = makeText(button, title, 12, ui.Theme.TextColor, Enum.Font.Gotham)
    label.Name = "Title"
    label.Size = UDim2.new(1, 0, 1, 0)
    label.ZIndex = 3
    label.TextTransparency = 0.1
    label.TextXAlignment = Enum.TextXAlignment.Center
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local buttonIconValue = options.icon
    local iconExplicit = options.icon ~= nil
    if buttonIconValue == nil and ui._assetSettings and ui._assetSettings.ButtonIcons then
        buttonIconValue = ui._assetSettings.ButtonIcons[title]
    end

    local handle = self:_makeHandle(title, button, "Button")
    handle._callback = callback
    handle._titleLabel = label
    handle._iconExplicit = iconExplicit
    if options.cooldown ~= nil then handle.Options.cooldown = tonumber(options.cooldown) or 0 end
    if buttonIconValue ~= nil then ui:_setButtonIcon(handle, buttonIconValue) end
    local debounce = false

    function handle:Press()
        if debounce or self._destroyed or not button.Parent then return false end

        debounce = true
        venyxPop(button, 10)

        -- [OPT:UX][OPT:GPU] Lazy bright-green outline flash on click (created on first press).
        local flashStroke = button:FindFirstChild("PressGlowStroke")
        if not flashStroke then
            flashStroke = create("UIStroke", button, {
                Name = "PressGlowStroke",
                Color = Color3.fromRGB(255, 255, 255),
                Thickness = 1.5,
                Transparency = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            })
        end
        flashStroke.Color = Color3.fromRGB(255, 255, 255)
        flashStroke.Transparency = 0
        tween(flashStroke, 0.35, { Transparency = 1 })

        label.TextSize = 0
        tween(label, 0.2, { TextSize = 14 })

        self._lastPressedAt = os.clock()
        if type(self._callback) == "function" then safeCall(self._callback) end

        local cooldown = (type(self.Options) == "table" and tonumber(self.Options.cooldown)) or 0
        task.delay(0.2, function()
            if button.Parent then tween(label, 0.2, { TextSize = 12 }) end
            if cooldown <= 0.2 then debounce = false end
        end)
        if cooldown > 0.2 then
            task.delay(cooldown, function()
                debounce = false
            end)
        end

        return true
    end

    function handle:Update(nextOptions)
        nextOptions = nextOptions or {}
        if nextOptions.title ~= nil then
            label.Text = tostring(nextOptions.title)
            self.Options.title = tostring(nextOptions.title)
            if not self._iconExplicit then
                local mappedIcon = ui._assetSettings and ui._assetSettings.ButtonIcons
                    and ui._assetSettings.ButtonIcons[self.Options.title]
                ui:_setButtonIcon(self, mappedIcon)
            end
        end
        if nextOptions.callback ~= nil then self._callback = nextOptions.callback end
        return self
    end

    bindSubtleHover(ui, button, handle)
    handle:_track(button.MouseButton1Click:Connect(function()
        if ui.IsScrolling and ui:IsScrolling() then return end
        handle:Press()
    end))

    return handle
end

function Section:addToggle(titleOrOptions, defaultValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Toggle")
    if type(titleOrOptions) == "table" then
        defaultValue = options.toggled
        if defaultValue == nil then defaultValue = options.default end
        callback = options.callback
    end

    local ui = self.page.library
    local value = defaultValue == true
    local row = createVenyxModule(self.container, "Toggle", 30, ui.Theme.DarkContrast)
    ui:_bindTheme(row, "ImageColor3", "DarkContrast")

    local label = makeText(row, title, 12, ui.Theme.TextColor, Enum.Font.Gotham)
    label.Name = "Title"
    label.AnchorPoint = Vector2.new(0, 0.5)
    label.Position = UDim2.new(0, 10, 0.5, 1)
    label.Size = UDim2.new(0.5, 0, 1, 0)
    label.ZIndex = 3
    label.TextTransparency = 0.1
    label.TextXAlignment = Enum.TextXAlignment.Left
    ui:_bindTheme(label, "TextColor3", "TextColor")

    -- The original toggle is an image-sliced 40x16 track with an image-sliced
    -- white indicator, not a rounded modern switch or a color-changing pill.
    local track = create("ImageLabel", row, {
        Name = "Button",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -50, 0.5, -8),
        Size = UDim2.new(0, 40, 0, 16),
        ZIndex = 2,
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.LightContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
    })
    ui:_bindTheme(track, "ImageColor3", "LightContrast")

    local knob = create("ImageLabel", track, {
        Name = "Frame",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        -- Start in the original "In" position; the initial state update below
        -- moves it to "Out" when the default value is true.
        Position = UDim2.new(0, 2, 0.5, -6),
        Size = UDim2.new(1, -22, 1, -4),
        ZIndex = 2,
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.TextColor,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
    })

    local handle = self:_makeHandle(title, row, "Boolean", options)
    handle._callback = callback
    handle._defaultValue = value
    local renderToken = 0

    local function render(nextValue)
        renderToken = renderToken + 1
        local thisToken = renderToken
        local destination = nextValue and UDim2.new(0, 20, 0.5, -6)
            or UDim2.new(0, 2, 0.5, -6)

        -- [OPT:UX] Toggle knob smoothly animates to green when ON and back to Theme.TextColor when OFF.
        local targetKnobColor = Color3.fromRGB(255, 255, 255)
        tween(knob, 0.2, {
            Size = UDim2.new(1, -22, 1, -9),
            Position = destination + UDim2.new(0, 0, 0, 2.5),
            ImageColor3 = targetKnobColor,
        })

        task.delay(0.1, function()
            if thisToken ~= renderToken or not knob.Parent then return end
            tween(knob, 0.1, {
                Size = UDim2.new(1, -22, 1, -4),
                Position = destination,
                ImageColor3 = targetKnobColor,
            })
        end)
    end

    local function updateFromCallback(nextTitle, nextValue)
        if nextTitle ~= nil then label.Text = tostring(nextTitle) end
        if nextValue ~= nil then
            value = nextValue == true
            render(value)
        end
    end

    function handle:Get()
        return value
    end

    function handle:Set(nextValue, silent)
        value = nextValue == true
        render(value)
        if not silent then safeCall(self._callback, value) end
        return value
    end

    function handle:updateToggle(nextTitle, nextValue)
        updateFromCallback(nextTitle, nextValue)
        return self
    end

    function handle:Update(nextOptions)
        nextOptions = nextOptions or {}
        if nextOptions.title ~= nil then
            label.Text = tostring(nextOptions.title)
            self.Options.title = tostring(nextOptions.title)
        end
        if nextOptions.callback ~= nil then self._callback = nextOptions.callback end
        if nextOptions.toggled ~= nil then
            self:Set(nextOptions.toggled)
        elseif nextOptions.value ~= nil then
            self:Set(nextOptions.value)
        end
        return self
    end

    -- [OPT:GPU] Snap knob to initial state directly without spawning 2 unnecessary startup tweens.
    knob.Position = value and UDim2.new(0, 20, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
    knob.ImageColor3 = Color3.fromRGB(255, 255, 255)

    handle:_track(row.MouseButton1Click:Connect(function()
        if ui.IsScrolling and ui:IsScrolling() then return end
        handle:Set(not value)
    end))

    return handle
end

-- Convenience control that directly toggles this UI's responsive/touch support.
-- Signature: section:addMobileSupportToggle(title, defaultValue, callback)
-- Or: section:addMobileSupportToggle({ title = "Mobile Support", default = true, callback = fn })
function Section:addMobileSupportToggle(titleOrOptions, defaultValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Mobile Support")
    local ui = self.page.library

    if type(titleOrOptions) == "table" then
        defaultValue = options.default
        if defaultValue == nil then defaultValue = options.toggled end
        callback = options.callback
    end

    if defaultValue == nil then defaultValue = ui._mobileEnabled == true end

    options.title = title
    options.default = defaultValue
    options.toggled = defaultValue
    options.callback = function(enabled)
        ui:EnableMobileSupport(enabled)
        safeCall(callback, enabled)
    end
    local handle = self:addToggle(options)

    ui:EnableMobileSupport(defaultValue == true)
    return handle
end

Section.AddMobileSupportToggle = Section.addMobileSupportToggle

function Section:addTextbox(titleOrOptions, defaultValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Text Box")
    if type(titleOrOptions) == "table" then
        defaultValue = options.default or ""
        callback = options.callback
    end
    local ui = self.page.library
    local value = tostring(defaultValue or "")
    local liveUpdate = options.liveUpdate == true
    local row = ui:_makePanel(self.container, "Textbox", 30)
    local label = makeText(row, title, 11, ui.Theme.TextColor)
    label.Name = "Title"
    label.Position = UDim2.new(0, 10, 0, 0)
    label.Size = UDim2.new(0.48, -10, 1, 0)
    ui:_bindTheme(label, "TextColor3", "TextColor")
    -- [OPT:FIX][OPT:AI-NOTE] Textbox right-pill geometry:
    --   Row height = 30px, pill height = 16px.
    --   With AnchorPoint = (1, 0.5), the pill's RIGHT-CENTER is placed at Position:
    --     X = (1, -10) -> 10px padding from right edge (matches addToggle track).
    --     Y = (0.5, 0) -> exact vertical center (top = 7px, bottom = 23px).
    --   DO NOT use (1, -110, 0.5, -8) with AnchorPoint (1, 0.5):
    --     -110 shifts the box 100px into the middle of the row, and -8 pushes it to Y = 0 (top edge).
    --   ClipsDescendants = true keeps long text inside the rounded pill without overflowing.
    label.TextTruncate = Enum.TextTruncate.AtEnd
    local boxSurface = create("ImageLabel", row, {
        Name = "InputSurface",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 100, 0, 16),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = ui.Theme.LightContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        ZIndex = 4,
    })
    ui:_bindTheme(boxSurface, "ImageColor3", "LightContrast")
    local box = create("TextBox", boxSurface, {
        Name = "Input",
        Position = UDim2.new(0, 4, 0, 0),
        Size = UDim2.new(1, -8, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        Font = Enum.Font.Gotham,
        Text = value,
        PlaceholderText = "Enter text...",
        TextColor3 = ui.Theme.TextColor,
        PlaceholderColor3 = SEMANTIC.Placeholder,
        TextSize = 10,
        TextWrapped = false,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 5,
    })
    ui:_bindTheme(box, "TextColor3", "TextColor")
    local handle = self:_makeHandle(title, row, "String", options)
    handle._callback = callback
    handle._defaultValue = value
    handle._suppressTextCallback = false
    function handle:Get() return box.Text end
    function handle:Set(nextValue, silent)
        self._suppressTextCallback = true
        box.Text = tostring(nextValue or "")
        value = box.Text
        self._suppressTextCallback = false
        if not silent then safeCall(self._callback, box.Text) end
        return box.Text
    end
    function handle:Update(nextOptions)
        nextOptions = nextOptions or {}
        if nextOptions.title then label.Text = tostring(nextOptions.title) end
        if nextOptions.callback then self._callback = nextOptions.callback end
        if nextOptions.default ~= nil then self:Set(nextOptions.default, true) end
        return self
    end
    handle:_track(box.Focused:Connect(function()
        -- [OPT:FIX] Keep Position fixed; only animate width to prevent left-jump.
        tween(boxSurface, 0.2, {
            Size = UDim2.new(0, 200, 0, 16),
        })
        box.TextXAlignment = Enum.TextXAlignment.Left
    end))
    handle:_track(box:GetPropertyChangedSignal("Text"):Connect(function()
        value = box.Text
        if liveUpdate and box:IsFocused() and not handle._suppressTextCallback then safeFire(handle._callback, box.Text) end
    end))
    handle:_track(box.FocusLost:Connect(function(enterPressed)
        value = box.Text
        box.TextXAlignment = Enum.TextXAlignment.Center
        tween(boxSurface, 0.2, {
            Size = UDim2.new(0, 100, 0, 16),
        })
        safeFire(handle._callback, value, true)
    end))
    return handle
end

function Section:addParagraphTextbox(titleOrOptions, defaultValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Paragraph Textbox")
    local placeholder = "Enter text..."
    local boxHeight = 76
    local maxLength = nil
    local onChange = nil
    if type(titleOrOptions) == "table" then
        defaultValue = options.default or ""
        callback = options.callback
        onChange = options.onChange
        placeholder = tostring(options.placeholder or placeholder)
        boxHeight = math.max(48, tonumber(options.height) or 76)
        maxLength = tonumber(options.maxLength)
    end
    local ui = self.page.library
    local value = tostring(defaultValue or "")
    local totalHeight = boxHeight + 28
    local row = ui:_makePanel(self.container, "ParagraphTextbox", totalHeight)
    local label = makeText(row, title, 11, ui.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Left)
    label.Name = "Title"
    label.Position = UDim2.new(0, 10, 0, 6)
    label.Size = UDim2.new(1, -86, 0, 16)
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.ZIndex = 4
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local countLabel = makeText(row, maxLength and (tostring(#value) .. "/" .. tostring(maxLength)) or (tostring(#value) .. " chars"), 9, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Right)
    countLabel.Name = "CharCount"
    countLabel.AnchorPoint = Vector2.new(1, 0)
    countLabel.Position = UDim2.new(1, -10, 0, 7)
    countLabel.Size = UDim2.new(0, 72, 0, 14)
    countLabel.TextTransparency = 0.35
    countLabel.ZIndex = 4
    ui:_bindTheme(countLabel, "TextColor3", "TextColor")

    local surface = create("Frame", row, {
        Name = "InputSurface",
        BackgroundColor3 = ui.Theme.LightContrast,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 10, 0, 24),
        Size = UDim2.new(1, -20, 0, boxHeight),
        ClipsDescendants = true,
        ZIndex = 4,
    })
    create("UICorner", surface, { CornerRadius = UDim.new(0, 4) })
    ui:_bindTheme(surface, "BackgroundColor3", "LightContrast")

    local inputScroll = create("ScrollingFrame", surface, {
        Name = "InputScroll",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 6, 0, 4),
        Size = UDim2.new(1, -12, 1, -8),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = ui.Theme.TextColor,
        ScrollBarImageTransparency = 0.55,
        ZIndex = 5,
    })
    ui:_bindScrollGuard(inputScroll)
    ui:_bindTheme(inputScroll, "ScrollBarImageColor3", "TextColor")

    local box = create("TextBox", inputScroll, {
        Name = "Input",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -4, 0, math.max(boxHeight - 10, 38)),
        AutomaticSize = Enum.AutomaticSize.Y,
        ClearTextOnFocus = false,
        MultiLine = true,
        TextWrapped = true,
        Font = Enum.Font.Gotham,
        Text = value,
        PlaceholderText = placeholder,
        TextColor3 = ui.Theme.TextColor,
        PlaceholderColor3 = SEMANTIC.Placeholder,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        ZIndex = 6,
    })
    ui:_bindTheme(box, "TextColor3", "TextColor")

    local function updateCount(txt)
        countLabel.Text = maxLength and (tostring(#txt) .. "/" .. tostring(maxLength)) or (tostring(#txt) .. " chars")
    end

    local handle = self:_makeHandle(title, row, "String", options)
    handle._callback = callback
    handle._onChange = onChange
    handle._defaultValue = value
    handle._suppressTextCallback = false
    function handle:Get() return box.Text end
    function handle:Set(nextValue, silent)
        self._suppressTextCallback = true
        local t = tostring(nextValue or "")
        if maxLength and #t > maxLength then t = t:sub(1, maxLength) end
        box.Text = t
        value = t
        updateCount(t)
        self._suppressTextCallback = false
        if not silent then safeCall(self._callback, box.Text) end
        return box.Text
    end
    function handle:GetDefault() return self._defaultValue end
    function handle:Reset() return self:Set(self._defaultValue) end

    ui:_connect(box:GetPropertyChangedSignal("Text"), function()
        if handle._suppressTextCallback then return end
        local t = box.Text
        if maxLength and #t > maxLength then
            handle._suppressTextCallback = true
            t = t:sub(1, maxLength)
            box.Text = t
            handle._suppressTextCallback = false
        end
        value = t
        updateCount(t)
        if type(handle._onChange) == "function" then
            safeCall(handle._onChange, t)
        end
    end)
    ui:_connect(box.FocusLost, function()
        if handle._suppressTextCallback then return end
        value = box.Text
        updateCount(value)
        safeCall(handle._callback, value)
    end)
    if type(self.Resize) == "function" then pcall(self.Resize, self) end
    return handle
end
Section.AddParagraphTextbox = Section.addParagraphTextbox
Section.addMultilineTextbox = Section.addParagraphTextbox

function Section:addKeybind(titleOrOptions, key, callback, changedCallback)
    local title, options = normalizeTitle(titleOrOptions, "Keybind")
    local gameProcessedEvent = false
    local holdMode = false
    local holdThreshold = 0.2
    if type(titleOrOptions) == "table" then
        key = options.key or Enum.KeyCode.Unknown
        callback = options.callback
        changedCallback = options.changedCallback
        gameProcessedEvent = options.gameProcessedEvent == true
        holdMode = options.hold == true
        holdThreshold = math.max(0.05, tonumber(options.holdThreshold) or 0.2)
    end
    local ui = self.page.library
    local currentKey = typeof(key) == "EnumItem" and key or Enum.KeyCode.Unknown
    local row = ui:_makePanel(self.container, "Keybind", 30)
    local label = makeText(row, title, 11, ui.Theme.TextColor)
    label.Name = "Title"
    label.Position = UDim2.new(0, 10, 0, 0)
    label.Size = UDim2.new(1, -120, 1, 0)
    ui:_bindTheme(label, "TextColor3", "TextColor")
    -- [OPT:FIX][OPT:AI-NOTE] Keybind right-pill geometry (same rule as Textbox):
    --   Both keySurface and keyButton share AnchorPoint = (1, 0.5) and Position = (1, -10, 0.5, 0)
    --   so the pill stays right-aligned and vertically centered inside the 30px row.
    --   DO NOT use (1, -110, 0.5, -8) here (shifts left and hugs top edge).
    label.TextTruncate = Enum.TextTruncate.AtEnd
    local keyButton = create("TextButton", row, {
        Name = "Key",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 100, 0, 16),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamSemibold,
        Text = currentKey == Enum.KeyCode.Unknown and "None" or currentKey.Name,
        TextColor3 = ui.Theme.TextColor,
        TextSize = 10,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 5,
    })
    local keySurface = create("ImageLabel", row, {
        Name = "KeySurface",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 100, 0, 16),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = ui.Theme.LightContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        ZIndex = 4,
    })
    ui:_bindTheme(keySurface, "ImageColor3", "LightContrast")
    ui:_bindTheme(keyButton, "TextColor3", "TextColor")

    local handle = self:_makeHandle(title, row, "KeyCode", options)
    handle._callback = callback
    handle._defaultValue = currentKey
    handle._changedCallback = changedCallback
    handle._gameProcessedEvent = gameProcessedEvent
    handle._holdMode = holdMode
    handle._holdThreshold = holdThreshold
    handle._holding = false
    handle._holdToken = 0
    function handle:Get() return currentKey end
    -- [OPT:CPU] Maintain O(1) keybind lookup map keyed by Enum.KeyCode.
    local function unbindKeyMap(oldKey)
        if oldKey and oldKey ~= Enum.KeyCode.Unknown and ui._keybindMap then
            local bucket = ui._keybindMap[oldKey]
            if bucket then
                bucket[handle] = nil
                if next(bucket) == nil then ui._keybindMap[oldKey] = nil end
            end
        end
    end
    local function bindKeyMap(newKey)
        if newKey and newKey ~= Enum.KeyCode.Unknown and ui._keybindMap then
            local bucket = ui._keybindMap[newKey]
            if not bucket then
                bucket = {}
                ui._keybindMap[newKey] = bucket
            end
            bucket[handle] = true
        end
    end

    function handle:Set(nextKey, silent)
        local valid = typeof(nextKey) == "EnumItem"
            and (nextKey.EnumType == Enum.KeyCode or nextKey.EnumType == Enum.UserInputType)
        if not valid then nextKey = Enum.KeyCode.Unknown end
        unbindKeyMap(currentKey)
        currentKey = nextKey
        bindKeyMap(currentKey)
        keyButton.Text = currentKey == Enum.KeyCode.Unknown and "None" or currentKey.Name
        if not silent then safeFire(self._changedCallback, currentKey) end
    end
    function handle:Update(nextOptions)
        nextOptions = nextOptions or {}
        if nextOptions.title then label.Text = tostring(nextOptions.title) end
        if nextOptions.callback then self._callback = nextOptions.callback end
        if nextOptions.changedCallback then self._changedCallback = nextOptions.changedCallback end
        if nextOptions.gameProcessedEvent ~= nil then
            self._gameProcessedEvent = nextOptions.gameProcessedEvent == true
        end
        if nextOptions.key then self:Set(nextOptions.key, true) end
        return self
    end
    handle:_track(keyButton.Activated:Connect(function()
        ui._waitingKeybind = handle
        keyButton.Text = "Press key..."
    end))
    -- [OPT:MEMORY] Remove destroyed keybinds from both ui._keybinds and O(1) ui._keybindMap.
    local origKeybindDestroy = handle.Destroy
    function handle:Destroy()
        unbindKeyMap(currentKey)
        for index = #ui._keybinds, 1, -1 do
            if ui._keybinds[index] == self then
                table.remove(ui._keybinds, index)
                break
            end
        end
        origKeybindDestroy(self)
    end
    bindKeyMap(currentKey)
    table.insert(ui._keybinds, handle)
    return handle
end

local function colorToHex(color)
    return string.format("#%02X%02X%02X",
        math.floor(color.R * 255 + 0.5),
        math.floor(color.G * 255 + 0.5),
        math.floor(color.B * 255 + 0.5))
end

local function hexToColor(text)
    local hex = tostring(text or ""):gsub("#", "")
    if #hex ~= 6 or not hex:match("^%x%x%x%x%x%x$") then return nil end
    return Color3.fromRGB(
        tonumber(hex:sub(1, 2), 16),
        tonumber(hex:sub(3, 4), 16),
        tonumber(hex:sub(5, 6), 16))
end

function Section:addSlider(titleOrOptions, defaultValue, minValue, maxValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Slider")
    if type(titleOrOptions) == "table" then
        minValue = options.min
        maxValue = options.max
        defaultValue = options.value
        if defaultValue == nil then defaultValue = options.default end
        callback = options.callback
    end
    local minimum = tonumber(minValue) or 0
    local maximum = tonumber(maxValue) or 100
    if maximum <= minimum then maximum = minimum + 1 end
    -- Luau string.format does not support the C-style dynamic precision form %.*f.
    -- Keep precision as an integer and build a normal format string instead.
    local rawStep = tonumber(options.step)
    local inferredPrecision = 0
    if options.precision == nil and rawStep and rawStep > 0 then
        local s = tostring(rawStep)
        local exp = s:match("[eE]%-?(%d+)")
        if exp and s:find("[eE]%-") then
            inferredPrecision = tonumber(exp) or 0
        else
            local dec = s:match("%.(%d+)")
            if dec then
                dec = dec:gsub("0+$", "")
                inferredPrecision = #dec
            end
        end
    end
    local precision = math.floor(math.max(0, math.min(6, tonumber(options.precision) ~= nil and tonumber(options.precision) or inferredPrecision)))
    local step = math.max(rawStep or (10 ^ -precision), 0.000001)
    local ui = self.page.library
    local value = math.clamp(tonumber(defaultValue) or minimum, minimum, maximum)

    local slider = createVenyxModule(self.container, "Slider", 50, ui.Theme.DarkContrast)
    ui:_bindTheme(slider, "ImageColor3", "DarkContrast")
    local label = makeText(slider, title, 12, ui.Theme.TextColor, Enum.Font.Gotham)
    label.Name = "Title"
    label.Position = UDim2.new(0, 10, 0, 6)
    label.Size = UDim2.new(0.5, 0, 0, 16)
    label.TextTransparency = 0.1
    label.ZIndex = 3
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local valueBox = create("TextBox", slider, {
        Name = "TextBox",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -40, 0, 6),
        Size = UDim2.new(0, 30, 0, 16),
        ZIndex = 3,
        ClearTextOnFocus = false,
        Font = Enum.Font.GothamSemibold,
        Text = tostring(value),
        TextColor3 = ui.Theme.TextColor,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Right,
    })
    ui:_bindTheme(valueBox, "TextColor3", "TextColor")

    local track = create("ImageLabel", slider, {
        Name = "Bar",
        Active = true,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 28),
        Size = UDim2.new(1, -20, 0, 16),
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = ui.Theme.LightContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        ZIndex = 3,
    })
    ui:_bindTheme(track, "ImageColor3", "LightContrast")
    local fill = create("ImageLabel", track, {
        Name = "Fill",
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 0, 0, 4),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = ui.Theme.TextColor,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        ZIndex = 4,
    })
    ui:_bindTheme(fill, "ImageColor3", "TextColor")
    local circle = create("ImageLabel", fill, {
        Name = "Circle",
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Image = CLASSIC_ASSETS.SliderCircle,
        ImageColor3 = ui.Theme.TextColor,
        ImageTransparency = 1,
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, 10, 0, 10),
        ZIndex = 5,
    })
    ui:_bindTheme(circle, "ImageColor3", "TextColor")

    local handle = self:_makeHandle(title, slider, "Number", options)
    handle._callback = callback
    handle._defaultValue = value
    local dragging = false
    local dragType
    local activeTouch
    local function normalize(nextValue)
        local clamped = math.clamp(tonumber(nextValue) or minimum, minimum, maximum)
        local snapped = minimum + math.floor(((clamped - minimum) / step) + 0.5) * step
        return math.clamp(trimNumber(snapped), minimum, maximum)
    end
    local function render(silent, animated)
        local ratio = math.clamp((value - minimum) / (maximum - minimum), 0, 1)
        valueBox.Text = formatSliderValue(value, precision)
        local duration = animated == false and 0 or 0.1
        tween(fill, duration, { Size = UDim2.new(ratio, 0, 0, 4) })
        tween(circle, duration, { ImageTransparency = dragging and 0 or 1 })
        if not silent then safeCall(handle._callback, value) end
    end
    local function setFromX(x)
        local width = math.max(track.AbsoluteSize.X, 1)
        local ratio = math.clamp((x - track.AbsolutePosition.X) / width, 0, 1)
        local prevValue = value
        value = normalize(minimum + ((maximum - minimum) * ratio))
        render(value == prevValue, true)
    end
    -- [OPT:INPUT] Lazy drag listeners: InputChanged/InputEnded are connected ONLY while dragging.
    -- Eliminates idle mousemove callbacks across all sliders.
    local sliderChangedConn, sliderEndedConn
    local function stopSliderDrag()
        dragging, dragType, activeTouch = false, nil, nil
        if sliderChangedConn then sliderChangedConn:Disconnect(); sliderChangedConn = nil end
        if sliderEndedConn then sliderEndedConn:Disconnect(); sliderEndedConn = nil end
    end

    local function startSliderDrag(nextType, touchObj, x)
        stopSliderDrag()
        dragging, dragType, activeTouch = true, nextType, touchObj
        setFromX(x)
        tween(circle, 0.1, { ImageTransparency = 0 })
        sliderChangedConn = UserInputService.InputChanged:Connect(function(changed)
            if not dragging then return end
            if dragType == "Mouse" and changed.UserInputType == Enum.UserInputType.MouseMovement then
                setFromX(changed.Position.X)
            elseif dragType == "Touch" and changed.UserInputType == Enum.UserInputType.Touch
                and changed == activeTouch then
                setFromX(changed.Position.X)
            end
        end)
        sliderEndedConn = UserInputService.InputEnded:Connect(function(ended)
            local isEnd = (dragType == "Mouse" and ended.UserInputType == Enum.UserInputType.MouseButton1)
                or (dragType == "Touch" and ended.UserInputType == Enum.UserInputType.Touch and ended == activeTouch)
            if isEnd then
                stopSliderDrag()
                task.delay(0.5, function()
                    if circle.Parent and not dragging then tween(circle, 0.2, { ImageTransparency = 1 }) end
                end)
            end
        end)
    end

    handle:_track(track.InputBegan:Connect(function(inputObject)
        if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
            startSliderDrag("Mouse", nil, inputObject.Position.X)
        elseif inputObject.UserInputType == Enum.UserInputType.Touch then
            startSliderDrag("Touch", inputObject, inputObject.Position.X)
        end
    end))
    local origSliderDestroy = handle.Destroy
    function handle:Destroy()
        stopSliderDrag()
        origSliderDestroy(self)
    end
    handle:_track(valueBox.FocusLost:Connect(function()
        local parsed = tonumber(valueBox.Text)
        if parsed then
            local prevValue = value
            value = normalize(parsed)
            render(value == prevValue, true)
        else
            render(true, false)
        end
    end))
    function handle:Get() return value end
    function handle:Set(nextValue, silent)
        value = normalize(nextValue)
        render(silent == true, true)
        return value
    end
    function handle:Update(nextOptions)
        nextOptions = nextOptions or {}
        if nextOptions.title then label.Text = tostring(nextOptions.title) end
        if nextOptions.callback ~= nil then self._callback = nextOptions.callback end
        if nextOptions.value ~= nil then self:Set(nextOptions.value) end
        return self
    end
    render(true, false)
    return handle
end

Section.addAnimatedSlider = Section.addSlider

local function parseDropdownArgs(titleOrOptions, list, defaultValue, callback, multiple)
    local title, options = normalizeTitle(titleOrOptions, multiple and "Multi Dropdown" or "Dropdown")
    if type(titleOrOptions) == "table" then
        list = options.list or options.backuplist or {}
        defaultValue = options.default
        callback = options.callback
        multiple = options.multi == true or multiple
    end
    return title, list or {}, defaultValue, callback, multiple
end

function Section:_addDropdown(titleOrOptions, list, defaultValue, callback, multiple, searchable)
    local title, items, default, onChanged, multi = parseDropdownArgs(titleOrOptions, list, defaultValue, callback, multiple)
    multiple = multi
    local ui = self.page.library
    local selected = {}
    if multiple then
        if type(default) == "table" then
            for _, value in ipairs(default) do selected[tostring(value)] = value end
        end
    elseif default ~= nil then
        selected[tostring(default)] = default
    end

    local row = create("Frame", self.container, {
        Name = multiple and "MultiDropdown" or "Dropdown",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 30),
        ClipsDescendants = true,
        ZIndex = 2,
    })
    local header = create("ImageButton", row, {
        Name = "Search",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 30),
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = ui.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        AutoButtonColor = false,
        ZIndex = 3,
    })
    ui:_bindTheme(header, "ImageColor3", "DarkContrast")
    local titleBox = create("TextLabel", header, {
        Name = "TextBox",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -42, 1, 0),
        Font = Enum.Font.Gotham,
        Text = title,
        TextColor3 = ui.Theme.TextColor,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 4,
    })
    ui:_bindTheme(titleBox, "TextColor3", "TextColor")
    local arrow = create("ImageLabel", header, {
        Name = "Arrow",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 10, 0, 10),
        Image = "rbxassetid://5012539403",
        ImageColor3 = ui.Theme.TextColor,
        ZIndex = 4,
    })
    ui:_bindTheme(arrow, "ImageColor3", "TextColor")

    local searchSurface = create("ImageLabel", row, {
        Name = "SearchSurface",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 34),
        Size = UDim2.new(1, 0, 0, 28),
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = ui.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        Visible = false,
        ZIndex = 3,
    })
    ui:_bindTheme(searchSurface, "ImageColor3", "DarkContrast")
    local search = create("TextBox", searchSurface, {
        Name = "Filter",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -20, 1, 0),
        ClearTextOnFocus = false,
        Font = Enum.Font.Gotham,
        Text = "",
        PlaceholderText = searchable and "Search..." or "Select an option...",
        TextColor3 = ui.Theme.TextColor,
        PlaceholderColor3 = SEMANTIC.Placeholder,
        TextSize = 11,
        ZIndex = 4,
    })
    ui:_bindTheme(search, "TextColor3", "TextColor")

    local optionsFrame = create("ScrollingFrame", row, {
        Name = "List",
        Active = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 66),
        Size = UDim2.new(1, 0, 0, 90),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 0,
        Visible = false,
        ZIndex = 3,
    })
    local optionLayout = create("UIListLayout", optionsFrame, {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4),
    })
    -- [OPT:SCALE][OPT:GC] Lazy Dropdown (> 32 items): skips creating option rows until first open,
    -- and reuses existing rows via _rebindOption on Refresh/Update (zero churn).
    local DROPDOWN_LAZY_THRESHOLD = 32
    local optionsBuilt = false
    local opened = false
    local generation = 0
    local optionConnections = {}
    local visibleOptionCount = 0
    local handle = self:_makeHandle(title, row, multiple and "Table" or "String", type(titleOrOptions) == "table" and titleOrOptions or nil)
    handle._callback = onChanged

    local function selectedArray()
        local result = {}
        for _, option in ipairs(items) do
            local value = selected[tostring(option)]
            if value ~= nil then table.insert(result, value) end
        end
        return result
    end
    local function selectionText()
        if multiple then
            local values = selectedArray()
            if #values == 0 then return "None" end
            local result = {}
            for index = 1, math.min(#values, 3) do
                table.insert(result, tostring(values[index]))
            end
            if #values > 3 then table.insert(result, "+" .. tostring(#values - 3)) end
            return table.concat(result, ", ")
        end
        for _, option in ipairs(items) do
            if selected[tostring(option)] ~= nil then return tostring(option) end
        end
        return "None"
    end
    local function updateHeader()
        titleBox.Text = title .. "  |  " .. selectionText()
        tween(arrow, 0.3, { Rotation = opened and 180 or 0 })
    end
    local function fireChanged()
        if multiple then safeCall(handle._callback, selectedArray())
        else safeCall(handle._callback, handle:Get()) end
    end
    local redraw
    local ensureOptionsBuilt
    local setOpen
    local closeSelfOverlay = function()
        if opened and setOpen then setOpen(false) end
    end
    setOpen = function(nextOpen)
        opened = nextOpen == true
        generation = generation + 1
        local current = generation
        updateHeader()
        if opened then
            if not self._isGearDrawer and ui._registerOverlay then
                ui:_registerOverlay(closeSelfOverlay)
            end
            if ensureOptionsBuilt then ensureOptionsBuilt() end
            searchSurface.Visible = true
            if not searchable then
                search.PlaceholderText = "Choose an option..."
            end
            optionsFrame.Visible = true
            searchSurface.Position = UDim2.new(0, 0, 0, 39)
            optionsFrame.Position = UDim2.new(0, 0, 0, 69)
            redraw()
            local visibleRows = math.min(visibleOptionCount, 3)
            local openH = 66 + math.max(1, visibleRows) * 34
            tween(row, 0.22, { Size = UDim2.new(1, 0, 0, openH) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            tween(searchSurface, 0.22, { Position = UDim2.new(0, 0, 0, 34) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            tween(optionsFrame, 0.22, { Position = UDim2.new(0, 0, 0, 66) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            if self and self.Resize then self:Resize(false) end
            task.delay(0.23, function()
                if generation == current and opened and row.Parent then
                    if self and self.Resize then self:Resize(true) end
                    if self and self.page and self.page.Resize then self.page:Resize(true) end
                end
            end)
        else
            if not self._isGearDrawer and ui._clearOverlay then ui:_clearOverlay(closeSelfOverlay) end
            search:ReleaseFocus()
            tween(row, 0.2, { Size = UDim2.new(1, 0, 0, 30) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            task.delay(0.21, function()
                if generation == current and not opened and row.Parent then
                    searchSurface.Visible = false
                    optionsFrame.Visible = false
                    if self and self.Resize then self:Resize(true) end
                    if self and self.page and self.page.Resize then self.page:Resize(true) end
                end
            end)
        end
    end
    -- [OPT:GC] Build dropdown option rows once; search filtering only toggles Visible (0 Instance churn).
    local optionEntries = {}
    local emptyLabel = makeText(optionsFrame, "No results", 11, ui.Theme.TextColor)
    emptyLabel.Size = UDim2.new(1, -12, 0, 24)
    emptyLabel.Position = UDim2.new(0, 8, 0, 0)
    emptyLabel.LayoutOrder = 999999
    emptyLabel.Visible = false
    ui:_bindTheme(emptyLabel, "TextColor3", "TextColor")

    local function clearOptions()
        disconnectMany(optionConnections)
        for _, entry in ipairs(optionEntries) do
            if entry.button and entry.button.Parent then entry.button:Destroy() end
        end
        table.clear(optionEntries)
        optionsBuilt = false
    end

    local function refreshOptionVisuals()
        for _, entry in ipairs(optionEntries) do
            if entry.active then
                local isSelected = selected[entry.textValue] ~= nil
                local prefix = multiple and (isSelected and "[x] " or "[ ] ") or (isSelected and "• " or "")
                entry.label.Text = prefix .. entry.textValue
                local themeKey = isSelected and "LightContrast" or "DarkContrast"
                if entry.themeKey ~= themeKey then
                    entry.themeKey = themeKey
                    entry.button.ImageColor3 = ui.Theme[themeKey]
                    ui:_bindTheme(entry.button, "ImageColor3", themeKey)
                end
            end
        end
    end

    local function rebindOption(entry, index, option)
        local textValue = tostring(option)
        local isSelected = selected[textValue] ~= nil
        local prefix = multiple and (isSelected and "[x] " or "[ ] ") or (isSelected and "• " or "")
        local themeKey = isSelected and "LightContrast" or "DarkContrast"
        entry.option = option
        entry.textValue = textValue
        entry.lowerText = textValue:lower()
        entry.active = true
        entry.button.LayoutOrder = index
        entry.button.Visible = true
        entry.label.Text = prefix .. textValue
        if entry.themeKey ~= themeKey then
            entry.themeKey = themeKey
            entry.button.ImageColor3 = ui.Theme[themeKey]
            ui:_bindTheme(entry.button, "ImageColor3", themeKey)
        end
    end

    local function rebuildOptions()
        local itemCount = #items
        for index = 1, itemCount do
            local option = items[index]
            local entry = optionEntries[index]
            if entry then
                rebindOption(entry, index, option)
            else
                local textValue = tostring(option)
                local isSelected = selected[textValue] ~= nil
                local prefix = multiple and (isSelected and "[x] " or "[ ] ") or (isSelected and "• " or "")
                local themeKey = isSelected and "LightContrast" or "DarkContrast"
                local optionButton = create("ImageButton", optionsFrame, {
                    Name = "Option_" .. tostring(index),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 30),
                    Image = CLASSIC_ASSETS.Module,
                    ImageColor3 = ui.Theme[themeKey],
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = CLASSIC_SLICE,
                    AutoButtonColor = false,
                    LayoutOrder = index,
                    ZIndex = 4,
                })
                ui:_bindTheme(optionButton, "ImageColor3", themeKey)
                local optionText = makeText(optionButton, prefix .. textValue, 11, ui.Theme.TextColor)
                optionText.Position = UDim2.new(0, 10, 0, 0)
                optionText.Size = UDim2.new(1, -20, 1, 0)
                optionText.ZIndex = 5
                ui:_bindTheme(optionText, "TextColor3", "TextColor")
                local newEntry = {
                    button = optionButton,
                    label = optionText,
                    textValue = textValue,
                    lowerText = textValue:lower(),
                    option = option,
                    themeKey = themeKey,
                    active = true,
                }
                optionEntries[index] = newEntry
                table.insert(optionConnections, optionButton.Activated:Connect(function()
                    if not newEntry.active then return end
                    local curText = newEntry.textValue
                    local curOpt = newEntry.option
                    if multiple then
                        if selected[curText] ~= nil then selected[curText] = nil else selected[curText] = curOpt end
                        updateHeader()
                        refreshOptionVisuals()
                        fireChanged()
                    else
                        selected = { [curText] = curOpt }
                        updateHeader()
                        refreshOptionVisuals()
                        setOpen(false)
                        fireChanged()
                    end
                end))
            end
        end
        -- Hide surplus pooled rows without destroying Instances.
        for index = itemCount + 1, #optionEntries do
            local entry = optionEntries[index]
            entry.active = false
            entry.button.Visible = false
        end
        optionsBuilt = true
    end

    ensureOptionsBuilt = function()
        if not optionsBuilt then rebuildOptions() end
    end

    if #items <= DROPDOWN_LAZY_THRESHOLD then rebuildOptions() end

    redraw = function()
        local query = searchable and search.Text:lower() or ""
        local count = 0
        for _, entry in ipairs(optionEntries) do
            if entry.active then
                local matches = (query == "") or (entry.lowerText:find(query, 1, true) ~= nil)
                entry.button.Visible = matches
                if matches then count = count + 1 end
            else
                entry.button.Visible = false
            end
        end
        emptyLabel.Visible = (count == 0)
        visibleOptionCount = count
        optionsFrame.CanvasSize = UDim2.new(0, 0, 0, count * 34 + 4)
        optionsFrame.Size = UDim2.new(1, 0, 0, math.max(24, math.min(count, 3) * 34))
        if opened then tween(row, 0.3, { Size = UDim2.new(1, 0, 0, 66 + math.min(count, 3) * 34) }) end
    end
    handle:_track(header.Activated:Connect(function()
        if ui.IsScrolling and ui:IsScrolling() then return end
        setOpen(not opened)
    end))
    local searchDebounceToken = 0
    handle:_track(search:GetPropertyChangedSignal("Text"):Connect(function()
        if not opened then return end
        searchDebounceToken += 1
        local tok = searchDebounceToken
        task.delay(0.06, function()
            if tok == searchDebounceToken and opened and not handle._destroyed then
                redraw()
            end
        end)
    end))
    function handle:Get()
        if multiple then return selectedArray() end
        for _, option in ipairs(items) do
            if selected[tostring(option)] ~= nil then return option end
        end
        return nil
    end
    function handle:Set(value, silent)
        selected = {}
        if multiple then
            if type(value) == "table" then
                for _, item in ipairs(value) do selected[tostring(item)] = item end
            end
        elseif value ~= nil then
            selected[tostring(value)] = value
        end
        updateHeader()
        refreshOptionVisuals()
        if opened then redraw() end
        if not silent then fireChanged() end
    end
    function handle:Update(nextOptions)
        nextOptions = nextOptions or {}
        if nextOptions.title then title = tostring(nextOptions.title) end
        if nextOptions.callback ~= nil then self._callback = nextOptions.callback end
        if nextOptions.list then
            items = nextOptions.list
            if opened or optionsBuilt or #items <= DROPDOWN_LAZY_THRESHOLD then rebuildOptions() end
        end
        if nextOptions.default ~= nil then self:Set(nextOptions.default, true) end
        updateHeader()
        if opened then redraw() end
        return self
    end
    function handle:Open() setOpen(true) end
    function handle:Close() setOpen(false) end
    local originalDropdownDestroy = handle.Destroy
    function handle:Destroy()
        disconnectMany(optionConnections)
        originalDropdownDestroy(self)
    end
    updateHeader()
    return handle
end

function Section:addDropdown(titleOrOptions, list, defaultValue, callback)
    return self:_addDropdown(titleOrOptions, list, defaultValue, callback, false, true)
end

function Section:addSearchDropdown(title, list, defaultValue, callback)
    return self:_addDropdown(title, list, defaultValue, callback, false, true)
end

function Section:addMultiDropdown(title, list, defaultValues, callback)
    return self:_addDropdown(title, list, defaultValues, callback, true, true)
end

-- [OPT:GC][OPT:SCALE] Circular Ring-Buffer Console (reuses maxLines TextLabels, 0 Instance churn).
function Section:_flushResize()
    self._resizeQueued = false
    if self._destroyed or self._isAnimatingCollapse or not self.outer or not self.outer.Parent or not self.layout then return end
    local page = self.page
    local ui = page and page.library
    if ui and ((ui._batchDepth and ui._batchDepth > 0) or (ui._collapsed and ui._autoSleep) or (ui.focusedPage and ui.focusedPage ~= page and not page._isOverlay)) then
        self._dirtyResize = true
        return
    end
    self._dirtyResize = false
    local contentHeight = self._collapsed and 20 or self.layout.AbsoluteContentSize.Y
    self.container.Size = UDim2.new(1, -16, 0, contentHeight)
    self.outer.Size = UDim2.new(1, -10, 0, math.max(28, contentHeight + 16))
    if page then page:Resize() end
end

function Section:Resize(immediate)
    if immediate then
        self:_flushResize()
        return
    end
    if self._resizeQueued then return end
    self._resizeQueued = true
    task.defer(function()
        if not self._destroyed then self:_flushResize() end
    end)
end

function Section:getModule(info)
    for _, handle in ipairs(self._handles) do
        if handle == info or handle.Instance == info or handle.ConfigKey == info
            or handle.Options.title == info or (handle.Instance and handle.Instance.Name == info) then
            return handle
        end
    end
    for _, module in ipairs(self.modules) do
        if module == info or module.Name == info then
            for _, handle in ipairs(self._handles) do
                if handle.Instance == module then return handle end
            end
        end
    end
    error("No module found under " .. tostring(info))
end

-- Compatibility helpers mirroring source2's public section update methods.
-- They accept a returned control handle, its Instance, ConfigKey or title.
function Section:_resolveModule(moduleOrInfo)
    if type(moduleOrInfo) == "table" and moduleOrInfo.Instance and moduleOrInfo.Update then
        return moduleOrInfo
    end
    return self:getModule(moduleOrInfo)
end

function Section:updateButton(moduleOrInfo, newOpts, ...)
    local handle = self:_resolveModule(moduleOrInfo)
    if handle and handle.Update then
        if newOpts ~= nil then
            handle:Update(newOpts, ...)
        else
            handle:Update(handle.Options)
        end
    end
    return handle
end

function Section:updateToggle(moduleOrInfo, newOpts, ...)
    local handle = self:_resolveModule(moduleOrInfo)
    if handle and handle.Update then
        if newOpts ~= nil then
            handle:Update(newOpts, ...)
        else
            handle:Update(handle.Options)
        end
    end
    return handle
end

function Section:updateTextbox(moduleOrInfo, newOpts, ...)
    local handle = self:_resolveModule(moduleOrInfo)
    if handle and handle.Update then
        if newOpts ~= nil then
            handle:Update(newOpts, ...)
        else
            handle:Update(handle.Options)
        end
    end
    return handle
end

function Section:updateKeybind(moduleOrInfo, newOpts, ...)
    local handle = self:_resolveModule(moduleOrInfo)
    if handle and handle.Update then
        if newOpts ~= nil then
            handle:Update(newOpts, ...)
        else
            handle:Update(handle.Options)
        end
    end
    return handle
end

function Section:updateColorPicker(moduleOrInfo, newOpts, ...)
    local handle = self:_resolveModule(moduleOrInfo)
    if handle and handle.Update then
        if newOpts ~= nil then
            handle:Update(newOpts, ...)
        else
            handle:Update(handle.Options)
        end
    end
    return handle
end

function Section:updateSlider(moduleOrInfo, newOpts, ...)
    local handle = self:_resolveModule(moduleOrInfo)
    if handle and handle.Update then
        if newOpts ~= nil then
            handle:Update(newOpts, ...)
        else
            handle:Update(handle.Options)
        end
    end
    return handle
end

function Section:updateDropdown(moduleOrInfo, newOpts, ...)
    local handle = self:_resolveModule(moduleOrInfo)
    if handle and handle.Update then
        if newOpts ~= nil then
            handle:Update(newOpts, ...)
        else
            handle:Update(handle.Options)
        end
    end
    return handle
end

-- [OPT:SCALE][OPT:CPU] Coalesced & Sleep-Aware Page CanvasSize update.
function Page:_flushResize()
    self._resizeQueued = false
    if self._destroyed or not self.container or not self.container.Parent or not self.layout then return end
    local ui = self.library
    if ui and ((ui._batchDepth and ui._batchDepth > 0) or (ui._collapsed and ui._autoSleep) or (ui.focusedPage and ui.focusedPage ~= self)) then
        self._dirtyResize = true
        return
    end
    self._dirtyResize = false
    self.container.CanvasSize = UDim2.new(0, 0, 0, self.layout.AbsoluteContentSize.Y + 10)
end

function Page:Resize(immediate)
    if immediate then
        self:_flushResize()
        return
    end
    if self._resizeQueued then return end
    self._resizeQueued = true
    task.defer(function()
        if not self._destroyed then self:_flushResize() end
    end)
end

-- [OPT:MEMORY] O(1) disconnect using hash set.
function Venyx.new(options)
    if type(options) == "string" then options = { title = options } end
    options = options or {}
    local player = Players.LocalPlayer
    assert(player, "Venyx.new must be called from a client/client executor context")

    local initStartClock = os.clock()
    local title = tostring(options.title or "Venyx")
    -- [OPT:MEMORY] Scoped Re-execute Teardown with persistent per-script key file.
    -- Stored separately from the main JSON config so ResetDefaults/DeleteConfig won't wipe it.
    local teardownEnabled = options.teardown ~= false
    local function resolveInstanceId()
        if options.instanceId ~= nil and tostring(options.instanceId) ~= "" then
            return tostring(options.instanceId)
        end
        if options.teardownKey ~= nil and tostring(options.teardownKey) ~= "" then
            return tostring(options.teardownKey)
        end
        local baseName = tostring(options.name or title):gsub("[^%w_%-]", "_")
        if baseName == "" then baseName = "Wuanyx" end
        local keyFolder = tostring(options.instanceFolder or ((options.configuration and options.configuration.folder) or "WuanyxInstances"))
        local keyFile = keyFolder .. "/" .. tostring(options.instanceFile or ("instance_" .. baseName .. ".key"))
        local function makeNewKey()
            local okG, guid = pcall(function()
                return HttpService:GenerateGUID(false)
            end)
            if okG and type(guid) == "string" and guid ~= "" then
                return baseName .. "_" .. guid
            end
            return baseName .. "_" .. tostring(os.time()) .. "_" .. tostring(math.random(100000, 999999))
        end
        if options.persistInstanceId ~= false and type(readfile) == "function" and type(writefile) == "function" then
            local okHas, exists = pcall(function()
                return type(isfile) == "function" and isfile(keyFile)
            end)
            if okHas and exists then
                local okR, saved = pcall(readfile, keyFile)
                if okR and type(saved) == "string" then
                    local trimmed = saved:gsub("^%s+", ""):gsub("%s+$", "")
                    if trimmed ~= "" then return trimmed end
                end
            end
            local generated = makeNewKey()
            pcall(function()
                if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder(keyFolder) then
                    makefolder(keyFolder)
                end
                writefile(keyFile, generated)
            end)
            return generated
        end
        local callerSig = baseName
        if type(debug) == "table" and type(debug.info) == "function" then
            local okS, s = pcall(debug.info, 3, "s")
            local okL, l = pcall(debug.info, 3, "l")
            if okS and s then callerSig = callerSig .. ":" .. tostring(s) end
            if okL and l then callerSig = callerSig .. ":" .. tostring(l) end
        end
        return callerSig
    end
    local instanceId = resolveInstanceId()
    local globalEnv = type(getgenv) == "function" and getgenv() or _G
    if type(globalEnv._venyxTeardownEvents) ~= "table" then
        globalEnv._venyxTeardownEvents = {}
    end
    if type(globalEnv._venyxActiveInstances) ~= "table" then
        globalEnv._venyxActiveInstances = {}
    end
    if teardownEnabled and typeof(globalEnv._venyxTeardownEvents[instanceId]) == "Instance" then
        pcall(function() globalEnv._venyxTeardownEvents[instanceId]:Fire() end)
    end
    local otherActiveCount = 0
    for k, active in pairs(globalEnv._venyxActiveInstances) do
        if active and k ~= instanceId then
            otherActiveCount += 1
        end
    end
    globalEnv._venyxActiveInstances[instanceId] = true
    local perfMode = tostring(options.performanceMode or "Normal")
    local perfLower = perfMode:lower()
    local resolvedMode = perfLower == "ultra" and "Ultra" or ((perfLower == "performance" or perfLower == "perf") and "Performance" or "Normal")
    local self = setmetatable({
        Version = Venyx.Version,
        Theme = table.clone(DEFAULT_THEME),
        pages = {},
        focusedPage = nil,
        _controls = {},
        _controlIndex = 0,
        _initStartClock = initStartClock,
        _initTime = nil,
        _firstPaintTime = nil,
        _firstPageTime = nil,
        _fullBuildTime = 0,
        _sourceBytes = tonumber(options.sourceBytes or Venyx.SourceBytes) or 0,
        _performanceMode = resolvedMode,
        _frameBudgetMs = resolvedMode == "Ultra" and 8 or (resolvedMode == "Performance" and 6 or 4),
        _defaultVirtualized = false, -- Keep 100% original UI; virtualized must be explicitly set per section
        _autoVirtualizeThreshold = tonumber(options.autoVirtualizeThreshold) or 30,
        _virtualOverscan = resolvedMode == "Ultra" and 2 or (resolvedMode == "Performance" and 3 or 4),
        _chunkTasks = {},
        _overlays = {},
        _virtualSections = {},
        _errors = {},
        _connections = {}, -- [OPT:MEMORY] Hash set { [RBXScriptConnection] = true }
        _themeObjects = setmetatable({}, { __mode = "k" }), -- [OPT:MEMORY] Weak-keyed instance map
        _themeBuckets = {}, -- [OPT:SCALE] Per-key weak buckets for O(K) setTheme()
        _dirtyThemeKeys = {}, -- [OPT:SCALE] Deferred theme repaints while UI is sleeping
        _autoSleep = options.autoSleep ~= false, -- [OPT:SCALE] Skip layout/theme work while hidden
        _autoPrewarm = (options.autoPrewarm == true), -- [OPT:FASTBOOT] Prewarm lazy pages after initial script load
        _prewarmScheduled = false,
        _prewarmRunning = false,
        _prewarmHandle = nil,
        _batchDepth = 0, -- [OPT:SCALE] Supports BeginBatch()/EndBatch() for massive hubs
        _state = {}, -- [OPT:SCALE] Headless state store decoupled from UI Instances
        _stateListeners = {},
        _pendingConfig = {}, -- [OPT:SCALE] Config queue for unloaded lazy tabs
        _keybinds = {},
        _keybindMap = {}, -- [OPT:CPU] O(1) map { [Enum.KeyCode] = { [handle] = true } }
        _waitingKeybind = nil,
        _tweens = setmetatable({}, { __mode = "k" }), -- [OPT:FASTBOOT][OPT:MEMORY] Per-UI weak-keyed active tweens
        _notifications = {}, -- [OPT:MEMORY] Active stacked notifications inside _notificationHost
        _lowGpu = options.lowGpu == true, -- [OPT:GPU] Disables Glow ImageSlices when enabled
        _locale = tostring(options.locale or "en"),
        _translations = type(options.translations) == "table" and options.translations or {},
        _translator = type(options.translator) == "function" and options.translator or nil,
        _minimised = false,
        _maximised = false,
        _configFolder = (options.configuration and options.configuration.folder) or ("WuanyxConfigs/" .. (tostring(options.name or title):gsub("[^%w_%-]", "_") ~= "" and tostring(options.name or title):gsub("[^%w_%-]", "_") or "Wuanyx")),
        _configFileName = (options.configuration and options.configuration.fileName) or ((tostring(options.name or title):gsub("[^%w_%-]", "_") ~= "" and tostring(options.name or title):gsub("[^%w_%-]", "_") or "Wuanyx") .. "_config.json"),
        _autoSave = options.configuration and options.configuration.autoSave == true or false,
        _autoLoad = options.configuration and options.configuration.autoLoad == true or false,
        _safeMode = (options.safeMode == true),
        _changelog = options.changelog,
        _showChangelogOnOpen = (options.showChangelogOnOpen ~= false),
        _firstTimeGuide = (options.firstTimeGuide ~= false),
        _pingAlertEnabled = (options.pingAlert == true),
        _pingThresholdMs = tonumber(options.pingThresholdMs) or 250,
        _lastSavedTime = nil,
        _lastBackupTime = nil,
        _socialMode = (options.socialMode == true),
        _socialAlias = tostring(options.socialAlias or "Player"),
        _socialAvatar = tostring(options.socialAvatar or ""),
        _socialHideOthers = (options.socialHideOthers == true),
        _socialSavedNames = {},
        _eyeCareEnabled = (options.eyeCare == true),
        _eyeWarmthPct = tonumber(options.eyeWarmthPct) or 35,
        _eyeDimPct = tonumber(options.eyeDimPct) or 20,
        _eyeSoftText = (options.eyeSoftText == true),
        _eyeAutoNight = (options.eyeAutoNight == true),
        _eyeBreakReminder = (options.eyeBreakReminder == true),
        _eyeOverlayGui = nil,
        _eyeWarmFrame = nil,
        _eyeDimFrame = nil,
        _eyeSavedTextColor = nil,
        _reducedMotion = options.reducedMotion == true, -- [OPT:GPU] Snaps tweens instantly when enabled
        _saveDebounceToken = 0,
        _lastSavedJson = nil,
        _destroyed = false,
        _antiOverlay = options.antiOverlay ~= false,
        _respectTopBar = options.respectTopBar ~= false,
        _activeOverlayClose = nil,
        _instanceId = instanceId,
        _mobileEnabled = options.mobileSupport == nil and UserInputService.TouchEnabled or options.mobileSupport == true,
        _toggleKey = options.toggleKey ~= false and (options.toggleKey or Enum.KeyCode.RightShift) or nil,
        _expandedPosition = options.position or (function()
            local ox = (options.autoOffset ~= false) and ((otherActiveCount % 6) * 24) or 0
            local oy = (options.autoOffset ~= false) and ((otherActiveCount % 6) * 20) or 0
            if options.respectTopBar ~= false then
                local okInset, topLeft = pcall(function()
                    return game:GetService("GuiService"):GetGuiInset()
                end)
                if okInset and typeof(topLeft) == "Vector2" then
                    oy = math.max(oy, math.floor(topLeft.Y + 8))
                end
            end
            return UDim2.new(0.25, ox, 0.052435593, oy)
        end)(),
        _collapsed = false,
        _assetSettings = {
            GridTexture = options.assets and options.assets.GridTexture or nil,
            GridTransparency = options.assets and options.assets.GridTransparency or 0.965,
            GridTileSize = options.assets and options.assets.GridTileSize or 36,
            HeaderDecoration = options.assets and options.assets.HeaderDecoration or nil,
            HeaderTransparency = options.assets and options.assets.HeaderTransparency or 0.94,
            PageIcons = options.assets and options.assets.PageIcons or {},
            ButtonIcons = options.assets and options.assets.ButtonIcons or {},
        },
    }, UI)

    -- [OPT:UX] Anti-collision ScreenGui naming, DisplayOrder layering, and smart spawn placement
    local antiCollisionName = options.antiCollisionName ~= false
    local shortTag = ""
    if antiCollisionName and not options.name then
        local okG, guid = pcall(function() return HttpService:GenerateGUID(false) end)
        if okG and type(guid) == "string" and #guid >= 6 then
            shortTag = guid:gsub("-", ""):sub(1, 6)
        else
            shortTag = tostring(math.random(100000, 999999))
        end
    end
    local resolvedGuiName = options.name or (antiCollisionName and ("Wuanyx_" .. shortTag) or title)

    local gui = createScreenGui(options.Parent or options.parent, {
        Name = resolvedGuiName,
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = options.displayOrder or (50 + (otherActiveCount % 10) * 5),
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    self._gui = gui

    -- layerMode: "auto" (default) | "above" | "below"
    local layerMode = tostring(options.layerMode or "auto"):lower()
    if not options.displayOrder and (layerMode == "above" or layerMode == "below") then
        local parentInst = gui.Parent
        if parentInst then
            local maxOrd, minOrd = 50, nil
            local okKids, kids = pcall(function() return parentInst:GetChildren() end)
            if okKids and type(kids) == "table" then
                for _, child in ipairs(kids) do
                    if child ~= gui and child:IsA("ScreenGui") and child.Name ~= "WuanyxInstanceSwitcher" and child.Enabled then
                        local d = child.DisplayOrder or 0
                        if d < 900 then
                            if d > maxOrd then maxOrd = d end
                            if d > 0 and (minOrd == nil or d < minOrd) then minOrd = d end
                        end
                    end
                end
            end
            if layerMode == "above" then
                gui.DisplayOrder = math.clamp(maxOrd + 5, 55, 890)
            elseif layerMode == "below" then
                gui.DisplayOrder = math.clamp((minOrd or 50) - 5, 5, 880)
            end
        end
    end

    -- smartPosition: nudge initial window away from large visible UI frames belonging to other ScreenGuis
    if not options.position and options.smartPosition ~= false then
        pcall(function()
            local cam = Workspace.CurrentCamera
            local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
            local winW, winH = 511, 428
            local topMin = 8
            if options.respectTopBar ~= false then
                local okIn, inset = pcall(function() return game:GetService("GuiService"):GetGuiInset() end)
                if okIn and typeof(inset) == "Vector2" then
                    topMin = math.max(topMin, math.floor(inset.Y + 8))
                end
            end
            local occupied = {}
            local parentInst = gui.Parent
            if parentInst then
                for _, child in ipairs(parentInst:GetChildren()) do
                    if child ~= gui and child:IsA("ScreenGui") and child.Name ~= "WuanyxInstanceSwitcher" and child.Enabled then
                        for _, sub in ipairs(child:GetChildren()) do
                            if sub:IsA("GuiObject") and sub.Visible and sub.AbsoluteSize.X >= 240 and sub.AbsoluteSize.Y >= 180 then
                                table.insert(occupied, {
                                    x1 = sub.AbsolutePosition.X,
                                    y1 = sub.AbsolutePosition.Y,
                                    x2 = sub.AbsolutePosition.X + sub.AbsoluteSize.X,
                                    y2 = sub.AbsolutePosition.Y + sub.AbsoluteSize.Y,
                                })
                            end
                        end
                    end
                end
            end
            if #occupied > 0 then
                local function overlapArea(x, y)
                    local area = 0
                    local x2, y2 = x + winW, y + winH
                    for _, r in ipairs(occupied) do
                        local ix = math.max(0, math.min(x2, r.x2) - math.max(x, r.x1))
                        local iy = math.max(0, math.min(y2, r.y2) - math.max(y, r.y1))
                        area += ix * iy
                    end
                    return area
                end
                local curX = math.floor(vp.X * self._expandedPosition.X.Scale + self._expandedPosition.X.Offset)
                local curY = math.floor(vp.Y * self._expandedPosition.Y.Scale + self._expandedPosition.Y.Offset)
                if overlapArea(curX, curY) > (winW * winH * 0.15) then
                    local maxX = math.max(8, vp.X - winW - 8)
                    local maxY = math.max(topMin, vp.Y - winH - 8)
                    local candidates = {
                        { curX, curY },
                        { maxX, topMin + 12 },
                        { 16, topMin + 12 },
                        { math.floor((vp.X - winW) * 0.5), topMin + 12 },
                        { maxX, maxY },
                        { 16, maxY },
                    }
                    local bestX, bestY, bestArea = curX, curY, overlapArea(curX, curY)
                    for _, c in ipairs(candidates) do
                        local cx = math.clamp(c[1], 8, maxX)
                        local cy = math.clamp(c[2], topMin, maxY)
                        local a = overlapArea(cx, cy)
                        if a < bestArea then
                            bestX, bestY, bestArea = cx, cy, a
                            if a == 0 then break end
                        end
                    end
                    self._expandedPosition = UDim2.fromOffset(bestX, bestY)
                end
            end
        end)
    end
    self._teardownEnv = globalEnv
    self._bugReportConfig = (type(options) == "table" and type(options.bugReport) == "table" and options.bugReport) or {}
    self._autoExecEnabled = (type(options) == "table" and options.autoExec == true) or false
    self._autoExecCode = tostring((type(options) == "table" and (options.autoExecUrl or options.sourceUrl)) or "")
    self._antiAfkEnabled = (type(options) == "table" and options.antiAfk == true) or false
    self._lastScrollAt = 0
    self._scrollGuardWindow = 0.14
    self._antiAfkConn = nil
    self._antiAfkCount = 0
    local _brOpt = (type(options) == "table" and type(options.bugReport) == "table") and options.bugReport or {}
    self._autoReportCrashes = (_brOpt.autoReportCrashes == true)
    self._crashCooldown = math.max(15, tonumber(_brOpt.autoReportCooldown) or 30)
    self._crashSessionCap = math.max(1, tonumber(_brOpt.autoReportMaxPerSession) or 5)
    self._crashCounts = {}
    self._crashSentSignatures = {}
    self._crashAutoSentCount = 0
    self._lastCrashAutoSentAt = nil
    self._lastCrash = nil
    self._crashTripped = {}
    self._discordUrl = tostring(options.discordUrl or options.discord or "")
    self._modalQueue = {}
    self._modalSeq = 0
    self._activeModalId = nil
    self._modalBackdrop = nil
    if type(globalEnv._wuanyxRegistry) ~= "table" then
        globalEnv._wuanyxRegistry = {}
    end
    globalEnv._wuanyxRegistry[instanceId] = {
        id = instanceId,
        title = title,
        subtitle = tostring(options.subtitle or ("FastBoot " .. tostring(Venyx.Version))),
        keybind = (options.toggleKey ~= false) and ((options.toggleKey and options.toggleKey.Name) or "RightShift") or "None",
        ui = self,
        createdAt = os.clock(),
    }
    if type(globalEnv._wuanyxRegistry) == "table" then
        for _, item in pairs(globalEnv._wuanyxRegistry) do
            if item and item.ui and item.ui._syncReopenStack then
                pcall(item.ui._syncReopenStack, globalEnv)
                break
            end
        end
    end
    if teardownEnabled then
        local td = Instance.new("BindableEvent")
        td.Name = "VenyxModdedTeardown_" .. instanceId
        globalEnv._venyxTeardownEvents[instanceId] = td
        self._teardownEvent = td
        self._teardownConn = td.Event:Connect(function()
            self:Destroy()
            if globalEnv._venyxTeardownEvents and globalEnv._venyxTeardownEvents[instanceId] == td then
                globalEnv._venyxTeardownEvents[instanceId] = nil
            end
            pcall(function() td:Destroy() end)
        end)
    end

    local main = create("ImageLabel", gui, {
        Name = "Main",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = self._expandedPosition,
        Size = UDim2.new(0, 511, 0, 428),
        Image = CLASSIC_ASSETS.Main,
        ImageColor3 = self.Theme.Background,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_PANEL_SLICE,
        ClipsDescendants = false,
        ZIndex = 1,
    })
    self:_bindTheme(main, "ImageColor3", "Background")
    self._main = main
    self._scale = create("UIScale", main, { Scale = 1 })
    self._antiStuck = (options.antiStuck ~= false)
    self._antiOffscreen = (options.antiOffscreen ~= false)
    self._antiOverflow = (options.antiOverflow ~= false)
    self._antiSpamNotify = (options.antiSpamNotify ~= false)
    self._notifyCooldown = tonumber(options.notifyCooldown) or 2.0
    self._recentNotifyKeys = {}
    self._antiStuckSaved = nil
    -- Official Roblox Modal button keeps mouse unlocked while UI is visible in First-Person
    self._modalUnlockBtn = create("TextButton", main, {
        Name = "WuanyxModalUnlock",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 0, 0, 0),
        Text = "",
        AutoButtonColor = false,
        Modal = self._antiStuck,
        Visible = true,
        ZIndex = 0,
    })
    if self._antiStuck then task.defer(function() if not self._destroyed and not self._collapsed then pcall(function() self:ApplyAntiStuck() end) end end) end
    task.defer(function()
        if self._destroyed then return end
        if self._antiOverflow then pcall(function() self:ApplyAutoScale() end) end
        if self._antiOffscreen then pcall(function() self:ClampToViewport() end) end
        local cam = Workspace.CurrentCamera
        if cam then
            self:_connect(cam:GetPropertyChangedSignal("ViewportSize"), function()
                if self._destroyed then return end
                if self._antiOverflow then pcall(function() self:ApplyAutoScale() end) end
                if self._antiOffscreen then pcall(function() self:ClampToViewport() end) end
            end)
        end
    end)

    create("ImageLabel", main, {
        Name = "Glow",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, -15, 0, -15),
        Size = UDim2.new(1, 30, 1, 30),
        ZIndex = 0,
        Image = CLASSIC_ASSETS.Glow,
        ImageColor3 = self.Theme.Glow,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(24, 24, 276, 276),
    })
    local glow = main.Glow
    self._mainGlow = glow
    if self._performanceMode == "Ultra" then
        self._lowGpu = true
        self._reducedMotion = true
    elseif self._performanceMode == "Performance" then
        self._lowGpu = true
    end
    if self._lowGpu then glow.Visible = false end
    self:_bindTheme(glow, "ImageColor3", "Glow")
    -- [OPT:FASTBOOT] FirstPaintTime measured right when Window + TopBar + Glow are created
    self._firstPaintTime = os.clock() - self._initStartClock
    self._initTime = self._firstPaintTime

    local pagesRoot = create("ImageLabel", main, {
        Name = "Pages",
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Position = UDim2.new(0, 0, 0, 48),
        Size = UDim2.new(0, 126, 1, -48),
        ZIndex = 3,
        Image = CLASSIC_ASSETS.Pages,
        ImageColor3 = self.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_PANEL_SLICE,
    })
    self:_bindTheme(pagesRoot, "ImageColor3", "DarkContrast")
    self._navRoot = pagesRoot
    -- Optional low-contrast texture layer from a Roblox-uploaded UI Resources asset.
    self:_refreshGridTexture()
    -- [OPT:UX] Compact Sidebar Search bar (filters active tab controls in real time, zero GC).
    local searchBoxBg = create("ImageLabel", pagesRoot, {
        Name = "SidebarSearch",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 6, 0, 8),
        Size = UDim2.new(1, -12, 0, 22),
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = self.Theme.LightContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        ZIndex = 5,
    })
    self:_bindTheme(searchBoxBg, "ImageColor3", "LightContrast")
    local sidebarSearch = create("TextBox", searchBoxBg, {
        Name = "SearchInput",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 8, 0, 0),
        Size = UDim2.new(1, -16, 1, 0),
        ClearTextOnFocus = false,
        Font = Enum.Font.Gotham,
        PlaceholderText = "Search...",
        PlaceholderColor3 = SEMANTIC.Placeholder,
        Text = "",
        TextColor3 = self.Theme.TextColor,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 6,
    })
    self:_bindTheme(sidebarSearch, "TextColor3", "TextColor")
    self._sidebarSearch = sidebarSearch
    self._searchDebounceToken = 0
    self:_connect(sidebarSearch:GetPropertyChangedSignal("Text"), function()
        self._searchDebounceToken += 1
        local tok = self._searchDebounceToken
        task.delay(0.08, function()
            if tok == self._searchDebounceToken and not self._destroyed then
                self:FilterCurrentPage(sidebarSearch.Text)
            end
        end)
    end)

    local nav = create("ScrollingFrame", pagesRoot, {
        Name = "Pages_Container",
        Active = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 36),
        Size = UDim2.new(1, 0, 1, -46),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = self.Theme.LightContrast,
        ScrollingEnabled = true,
        ZIndex = 4,
    })
    local navLayout = create("UIListLayout", nav, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) })
    local function syncNavCanvas()
        nav.CanvasSize = UDim2.new(0, 0, 0, navLayout.AbsoluteContentSize.Y + 12)
    end
    self:_connect(navLayout:GetPropertyChangedSignal("AbsoluteContentSize"), syncNavCanvas)
    self:_bindTheme(nav, "ScrollBarImageColor3", "LightContrast")
    self._nav = nav

    local topbar = create("ImageLabel", main, {
        Name = "TopBar",
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Size = UDim2.new(1, 0, 0, 48),
        ZIndex = 5,
        Image = CLASSIC_ASSETS.TopBar,
        ImageColor3 = self.Theme.Accent,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_PANEL_SLICE,
    })
    self:_bindTheme(topbar, "ImageColor3", "Accent")
    self._topbar = topbar
    local versionStr = tostring(options.version or ("v" .. tostring(Venyx.Version or "3.1.0")))
    local rawTier = options.tier or options.plan or options.badge
    local tierStr = (rawTier ~= nil and tostring(rawTier) ~= "") and string.upper(tostring(rawTier)) or "FREE"

    local function measurePillWidth(txt, fontSize, fontEnum, padX)
        local ok, sz = pcall(function()
            return TextService:GetTextSize(txt, fontSize, fontEnum, Vector2.new(400, 24))
        end)
        local w = (ok and sz and sz.X) or (#txt * (fontSize * 0.62))
        return math.ceil(w) + padX * 2
    end

    local titleHeaderRow = create("Frame", topbar, {
        Name = "TitleHeaderRow",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 12, 0, 7),
        Size = UDim2.new(1, -110, 0, 19),
        ClipsDescendants = false,
        ZIndex = 7,
    })
    local titleLabel = makeText(titleHeaderRow, title, 14, self.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    titleLabel.Name = "Title"
    titleLabel.AnchorPoint = Vector2.new(0, 0.5)
    titleLabel.TextYAlignment = Enum.TextYAlignment.Center
    titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    titleLabel.ZIndex = 7
    self:_bindTheme(titleLabel, "TextColor3", "TextColor")
    self._titleLabel = titleLabel

    local versionBadge = create("Frame", titleHeaderRow, {
        Name = "VersionBadge",
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        Visible = versionStr ~= "",
        ZIndex = 8,
    })
    create("UICorner", versionBadge, { CornerRadius = UDim.new(0, 4) })
    local versionText = makeText(versionBadge, versionStr, 9, Color3.fromRGB(16, 16, 18), Enum.Font.GothamBold, Enum.TextXAlignment.Center)
    versionText.Name = "VersionText"
    versionText.Size = UDim2.fromScale(1, 1)
    versionText.TextYAlignment = Enum.TextYAlignment.Center
    versionText.ZIndex = 9
    self._versionBadge = versionBadge
    self._versionLabel = versionText

    local tierBadge = create("Frame", titleHeaderRow, {
        Name = "TierBadge",
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(30, 32, 38),
        BorderSizePixel = 0,
        Visible = tierStr ~= "",
        ZIndex = 8,
    })
    create("UICorner", tierBadge, { CornerRadius = UDim.new(0, 4) })
    local tierText = makeText(tierBadge, tierStr, 9, Color3.fromRGB(215, 220, 228), Enum.Font.GothamBold, Enum.TextXAlignment.Center)
    tierText.Name = "TierText"
    tierText.Size = UDim2.fromScale(1, 1)
    tierText.TextYAlignment = Enum.TextYAlignment.Center
    tierText.ZIndex = 9
    self._tierBadge = tierBadge
    self._tierLabel = tierText

    local function applyTierStyle(badge, lbl, txt)
        local upper = string.upper(tostring(txt or ""))
        local isPaid = (upper == "PAID" or upper == "PRO" or upper == "VIP" or upper == "PREMIUM")
        badge.Visible = upper ~= ""
        if badge.Visible then
            lbl.Text = upper
            if isPaid then
                badge.BackgroundColor3 = Color3.fromRGB(42, 35, 16)
                lbl.TextColor3 = Color3.fromRGB(245, 200, 75)
            else
                badge.BackgroundColor3 = Color3.fromRGB(30, 32, 38)
                lbl.TextColor3 = Color3.fromRGB(215, 220, 228)
            end
        end
    end

    local function layoutHeaderBadges()
        local curX = 0
        local tStr = tostring(titleLabel.Text or "")
        local tw = math.min(200, math.max(20, measurePillWidth(tStr, 14, Enum.Font.GothamBold, 0) + 2))
        titleLabel.Position = UDim2.new(0, curX, 0.5, 0)
        titleLabel.Size = UDim2.new(0, tw, 0, 18)
        curX = curX + tw + 6

        if versionBadge.Visible then
            local vw = measurePillWidth(tostring(versionText.Text or ""), 9, Enum.Font.GothamBold, 5)
            versionBadge.Position = UDim2.new(0, curX, 0.5, 0)
            versionBadge.Size = UDim2.new(0, vw, 0, 15)
            curX = curX + vw + 5
        end

        if tierBadge.Visible then
            local bw = measurePillWidth(tostring(tierText.Text or ""), 9, Enum.Font.GothamBold, 6)
            tierBadge.Position = UDim2.new(0, curX, 0.5, 0)
            tierBadge.Size = UDim2.new(0, bw, 0, 15)
        end
    end

    applyTierStyle(tierBadge, tierText, tierStr)
    layoutHeaderBadges()
    self._layoutHeaderBadges = layoutHeaderBadges

    function self:SetVersion(ver)
        local s = ver ~= nil and tostring(ver) or ""
        if self._versionBadge and self._versionLabel then
            self._versionBadge.Visible = s ~= ""
            self._versionLabel.Text = s
            if self._layoutHeaderBadges then self._layoutHeaderBadges() end
        end
        return self
    end

    function self:SetTier(tier)
        if self._tierBadge and self._tierLabel then
            applyTierStyle(self._tierBadge, self._tierLabel, tier)
            if self._layoutHeaderBadges then self._layoutHeaderBadges() end
        end
        return self
    end

    -- [OPT:UX] Small subtitle & author caption cleanly separated beneath the TopBar title.
    local subtitleStr = options.subtitle ~= nil and tostring(options.subtitle) or ("FastBoot " .. tostring(Venyx.Version))
    local authorStr = options.author ~= nil and tostring(options.author) or "by Venyx Modded"
    local metaText = subtitleStr
    if authorStr ~= "" then metaText = (metaText ~= "" and (metaText .. "  •  ") or "") .. authorStr end
    local subLabel = makeText(topbar, metaText, 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    subLabel.Name = "Subtitle"
    subLabel.Position = UDim2.new(0, 12, 0, 27)
    subLabel.Size = UDim2.new(1, -98, 0, 15)
    subLabel.TextYAlignment = Enum.TextYAlignment.Top
    subLabel.TextTransparency = 0.25
    subLabel.TextTruncate = Enum.TextTruncate.AtEnd
    subLabel.ZIndex = 7
    self:_bindTheme(subLabel, "TextColor3", "TextColor")
    self._subtitleLabel = subLabel
    self:_refreshHeaderDecoration()

    -- [OPT:UX] Classic Venyx TopBar controls: Settings (⚙), Minimise (–), Maximise (□), Close/Hide (×).
    local function makeTopBtn(name, glyph, rightOffset, textSize)
        local btn = create("TextButton", topbar, {
            Name = name,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, rightOffset, 0.5, 0),
            Size = UDim2.new(0, 22, 0, 22),
            BackgroundColor3 = self.Theme.LightContrast,
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Font = Enum.Font.GothamBold,
            Text = glyph,
            TextColor3 = self.Theme.TextColor,
            TextSize = textSize or 12,
            ZIndex = 9,
        })
        create("UICorner", btn, { CornerRadius = UDim.new(0, 4) })
        self:_bindTheme(btn, "BackgroundColor3", "LightContrast")
        self:_bindTheme(btn, "TextColor3", "TextColor")
        return btn
    end

    -- [OPT:UX] Crisp ImageButton gear icon (replaces raw Unicode glyph that can render poorly).
    -- Redesigned minimalist pure-Frame window controls (no global Settings button, no font glyphs)
    local function attachWinHover(btn, isClose)
        self:_connect(btn.MouseEnter, function()
            tween(btn, 0.12, {
                BackgroundColor3 = isClose and SEMANTIC.Danger or self.Theme.LightContrast,
                BackgroundTransparency = isClose and 0.15 or 0.1,
            }, nil, nil, self)
        end)
        self:_connect(btn.MouseLeave, function()
            tween(btn, 0.14, {
                BackgroundColor3 = self.Theme.LightContrast,
                BackgroundTransparency = 0.55,
            }, nil, nil, self)
        end)
    end

    local minBtn = makeTopBtn("MinimiseBtn", "", -60, 12)
    minBtn.BackgroundTransparency = 0.55
    local minBar = create("Frame", minBtn, {
        Name = "MinBar",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 1),
        Size = UDim2.new(0, 10, 0, 1.5),
        BackgroundColor3 = self.Theme.TextColor,
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
        ZIndex = 10,
    })
    create("UICorner", minBar, { CornerRadius = UDim.new(1, 0) })
    self:_bindTheme(minBar, "BackgroundColor3", "TextColor")
    attachWinHover(minBtn, false)

    local maxBtn = makeTopBtn("MaximiseBtn", "", -34, 12)
    maxBtn.BackgroundTransparency = 0.55
    local maxBox = create("Frame", maxBtn, {
        Name = "MaxBox",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, 9, 0, 9),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 10,
    })
    create("UICorner", maxBox, { CornerRadius = UDim.new(0, 2) })
    local maxStroke = create("UIStroke", maxBox, { Thickness = 1.25, Color = self.Theme.TextColor, Transparency = 0.15 })
    self:_bindTheme(maxStroke, "Color", "TextColor")
    attachWinHover(maxBtn, false)

    local closeBtn = makeTopBtn("CloseBtn", "", -8, 12)
    closeBtn.BackgroundTransparency = 0.55
    for _, rot in ipairs({ 45, -45 }) do
        local xBar = create("Frame", closeBtn, {
            Name = rot > 0 and "CloseBarA" or "CloseBarB",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(0, 10, 0, 1.5),
            BackgroundColor3 = self.Theme.TextColor,
            BackgroundTransparency = 0.1,
            BorderSizePixel = 0,
            Rotation = rot,
            ZIndex = 10,
        })
        create("UICorner", xBar, { CornerRadius = UDim.new(1, 0) })
        self:_bindTheme(xBar, "BackgroundColor3", "TextColor")
    end
    attachWinHover(closeBtn, true)

    self._settingsIcon = nil
    self._maxBtn = maxBtn

    self:_connect(minBtn.Activated, function() self:ToggleMinimise() end)
    self:_connect(maxBtn.Activated, function() self:ToggleMaximise() end)
    self:_connect(closeBtn.Activated, function() self:toggle(false) end)

    -- Subtitle accent bar removed
    self._signatureLine = nil

    local dragArea = create("TextButton", topbar, {
        Name = "DragArea",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.fromScale(1, 1),
        Text = "",
        AutoButtonColor = false,
        ZIndex = 6,
    })
    titleLabel.ZIndex = 7

    -- [OPT:GC] Sized to stack up to 6 notifications cleanly (6 * 60 + 5 * 7 = 395px).
    local notifications = create("Frame", gui, {
        Name = "Notifications",
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -14, 1, -14),
        Size = UDim2.new(0, 300, 0, 410),
        BackgroundTransparency = 1,
        ZIndex = 20,
    })
    self._notificationHost = notifications
    create("UIListLayout", notifications, {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 7),
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
    })

    local reopenButton = create("ImageButton", gui, {
        Name = "ReopenVenyx",
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, -16, 1, -16),
        Size = UDim2.new(0, 38, 0, 30),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = self.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        Visible = false,
        ZIndex = 30,
    })
    local reopenText = makeText(reopenButton, "V", 13, self.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
    reopenText.Size = UDim2.fromScale(1, 1)
    reopenText.TextYAlignment = Enum.TextYAlignment.Center
    reopenText.ZIndex = 31
    self:_bindTheme(reopenButton, "ImageColor3", "DarkContrast")
    self:_bindTheme(reopenText, "TextColor3", "TextColor")
    local editPosStroke = create("UIStroke", reopenButton, {
        Name = "EditPosStroke",
        Color = Color3.fromRGB(255, 255, 255),
        Thickness = 1.5,
        Transparency = 0.25,
        Enabled = false,
    })
    self._editPosStroke = editPosStroke
    self._reopenButton = reopenButton
    self._reopenLabel = reopenText
    self._editTogglePosMode = false
    self._hideToggleButton = (options.hideToggleButton == true)
    self._customReopenPos = nil
    local function syncReopenStack(env)
        local reg = env and env._wuanyxRegistry
        if type(reg) ~= "table" then return 0 end
        local alive = {}
        for id, item in pairs(reg) do
            if item and item.ui and not item.ui._destroyed and item.ui._gui and item.ui._gui.Parent then
                table.insert(alive, item)
            else
                reg[id] = nil
            end
        end
        table.sort(alive, function(a, b)
            return (a.createdAt or 0) < (b.createdAt or 0)
        end)
        local function applyStealthState(uiRef, btn, lbl)
            if not btn or not btn.Parent then return end
            local hidden = (uiRef._hideToggleButton == true and uiRef._editTogglePosMode ~= true)
            btn.ImageTransparency = hidden and 1 or 0
            btn.Active = true
            if lbl then
                lbl.TextTransparency = hidden and 1 or 0
            end
        end
        local totalAlive = #alive
        local collapsedItems = {}
        for _, item in ipairs(alive) do
            if item.ui._wantReopenVisible or item.ui._collapsed then
                table.insert(collapsedItems, item)
            end
        end
        -- Merge all scripts into ONE single floating toggle at bottom-right
        local showIdx = (totalAlive >= 2) and (collapsedItems[1] and collapsedItems[1].ui) or nil
        if totalAlive >= 2 then
            for _, item in ipairs(alive) do
                local uiRef = item.ui
                local btn = uiRef._reopenButton
                local lbl = uiRef._reopenLabel
                if btn and btn.Parent then
                    local targetPos = uiRef._customReopenPos or UDim2.new(1, -16, 1, -16)
                    if uiRef._editTogglePosMode == true then
                        btn.Visible = true
                        btn.Position = targetPos
                        btn.Size = UDim2.new(0, 56, 0, 30)
                        if lbl then lbl.Text = "V · " .. tostring(totalAlive) end
                        if uiRef._editPosStroke then uiRef._editPosStroke.Enabled = true end
                    elseif uiRef == showIdx then
                        btn.Visible = true
                        btn.Position = targetPos
                        btn.Size = UDim2.new(0, 56, 0, 30)
                        if lbl then lbl.Text = "V · " .. tostring(totalAlive) end
                        if uiRef._editPosStroke then uiRef._editPosStroke.Enabled = false end
                    else
                        btn.Visible = false
                        if uiRef._editPosStroke then uiRef._editPosStroke.Enabled = false end
                    end
                    applyStealthState(uiRef, btn, lbl)
                end
            end
        else
            for _, item in ipairs(alive) do
                local uiRef = item.ui
                local btn = uiRef._reopenButton
                local lbl = uiRef._reopenLabel
                if btn and btn.Parent then
                    local shouldShow = (uiRef._wantReopenVisible == true or uiRef._collapsed == true or uiRef._editTogglePosMode == true)
                    btn.Visible = shouldShow
                    btn.Position = uiRef._customReopenPos or UDim2.new(1, -16, 1, -16)
                    if uiRef._editPosStroke then uiRef._editPosStroke.Enabled = (uiRef._editTogglePosMode == true) end
                    applyStealthState(uiRef, btn, lbl)
                    if lbl then
                        local defaultTxt = uiRef._defaultReopenText or "V"
                        lbl.Text = defaultTxt
                        if #defaultTxt > 2 then
                            btn.Size = UDim2.new(0, math.max(38, math.min(140, #defaultTxt * 8 + 20)), 0, 30)
                        else
                            btn.Size = UDim2.new(0, 38, 0, 30)
                        end
                    end
                end
            end
        end
        return totalAlive
    end
    self._syncReopenStack = syncReopenStack

    local reopenDragging = false
    local reopenDragType, reopenActiveTouch, reopenDragStart, reopenStartPos
    self:_connect(reopenButton.InputBegan, function(inputObject)
        if not self._editTogglePosMode then return end
        if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
            reopenDragging = true
            reopenDragType = Enum.UserInputType.MouseButton1
            reopenActiveTouch = nil
            reopenDragStart = inputObject.Position
            reopenStartPos = reopenButton.Position
        elseif inputObject.UserInputType == Enum.UserInputType.Touch and not reopenDragging then
            reopenDragging = true
            reopenDragType = Enum.UserInputType.Touch
            reopenActiveTouch = inputObject
            reopenDragStart = inputObject.Position
            reopenStartPos = reopenButton.Position
        end
    end)
    self:_connect(UserInputService.InputChanged, function(inputObject)
        if not reopenDragging or not self._editTogglePosMode then return end
        local isMatch = (reopenDragType == Enum.UserInputType.MouseButton1 and inputObject.UserInputType == Enum.UserInputType.MouseMovement)
            or (reopenDragType == Enum.UserInputType.Touch and inputObject == reopenActiveTouch)
        if not isMatch then return end
        local delta = inputObject.Position - reopenDragStart
        local nextPos = UDim2.new(
            reopenStartPos.X.Scale, reopenStartPos.X.Offset + delta.X,
            reopenStartPos.Y.Scale, reopenStartPos.Y.Offset + delta.Y
        )
        reopenButton.Position = nextPos
        self._customReopenPos = nextPos
    end)
    self:_connect(UserInputService.InputEnded, function(inputObject)
        if not reopenDragging then return end
        if (reopenDragType == Enum.UserInputType.MouseButton1 and inputObject.UserInputType == Enum.UserInputType.MouseButton1)
            or (reopenDragType == Enum.UserInputType.Touch and inputObject == reopenActiveTouch) then
            reopenDragging = false
            reopenDragType = nil
            reopenActiveTouch = nil
            self._customReopenPos = reopenButton.Position
            if self._antiOffscreen and type(self.ClampToViewport) == "function" then
                pcall(function() self:ClampToViewport() end)
            end
        end
    end)

    self:_connect(reopenButton.Activated, function()
        if self._editTogglePosMode then return end
        local env = self._teardownEnv or (type(getgenv) == "function" and getgenv() or _G)
        local cnt = syncReopenStack(env)
        -- Fallback check in _G if getgenv table differs between scripts
        if cnt < 2 and env ~= _G and type(_G._wuanyxRegistry) == "table" then
            cnt = syncReopenStack(_G)
            if cnt >= 2 then env = _G end
        end
        if cnt >= 2 and type(self.ToggleInstanceSwitcher) == "function" then
            local okSw, errSw = pcall(function()
                self:ToggleInstanceSwitcher()
            end)
            if not okSw then
                warn("[Wuanyx] Instance Switcher error: " .. tostring(errSw))
                self:toggle(true)
            end
        else
            self:toggle(true)
        end
    end)

    local dragging = false
    local dragType, activeTouch, dragStart, startPosition
    self:_connect(dragArea.InputBegan, function(inputObject)
        if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragType = "Mouse"
            dragStart = inputObject.Position
            startPosition = main.Position
        elseif inputObject.UserInputType == Enum.UserInputType.Touch and self._mobileEnabled then
            dragging = true
            dragType = "Touch"
            activeTouch = inputObject
            dragStart = inputObject.Position
            startPosition = main.Position
        end
    end)
    self:_connect(UserInputService.InputChanged, function(inputObject)
        if not dragging then return end
        local valid = (dragType == "Mouse" and inputObject.UserInputType == Enum.UserInputType.MouseMovement)
            or (dragType == "Touch" and inputObject.UserInputType == Enum.UserInputType.Touch and inputObject == activeTouch)
        if valid then
            local delta = inputObject.Position - dragStart
            main.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)
    self:_connect(UserInputService.InputEnded, function(inputObject)
        if dragType == "Mouse" and inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging, dragType = false, nil
        elseif dragType == "Touch" and inputObject.UserInputType == Enum.UserInputType.Touch and inputObject == activeTouch then
            dragging, dragType, activeTouch = false, nil, nil
        end
    end)

    -- [OPT:CPU][OPT:UX] O(1) keybind dispatch supporting Keyboard, MouseButton1-3, and Hold mode.
    local function dispatchKeybindDown(bindEnum, processed)
        local bucket = self._keybindMap[bindEnum]
        if not bucket then return end
        for handle in pairs(bucket) do
            if handle and not handle._destroyed and (processed == (handle._gameProcessedEvent == true)) then
                if handle._holdMode then
                    handle._holdToken = (handle._holdToken or 0) + 1
                    local tok = handle._holdToken
                    handle._holding = false
                    task.delay(handle._holdThreshold or 0.2, function()
                        if not handle._destroyed and handle._holdToken == tok then
                            handle._holding = true
                            safeFire(handle._callback, true)
                        end
                    end)
                else
                    safeFire(handle._callback, bindEnum)
                end
            end
        end
    end

    local function dispatchKeybindUp(bindEnum)
        local bucket = self._keybindMap[bindEnum]
        if not bucket then return end
        for handle in pairs(bucket) do
            if handle and not handle._destroyed and handle._holdMode then
                handle._holdToken = (handle._holdToken or 0) + 1
                if handle._holding then
                    handle._holding = false
                    safeFire(handle._callback, false)
                end
            end
        end
    end

    self:_connect(UserInputService.InputBegan, function(inputObject, processed)
        if self._waitingKeybind then
            local waiting = self._waitingKeybind
            if inputObject.UserInputType == Enum.UserInputType.Keyboard then
                self._waitingKeybind = nil
                if inputObject.KeyCode == Enum.KeyCode.Escape then
                    waiting:Set(Enum.KeyCode.Unknown)
                else
                    waiting:Set(inputObject.KeyCode)
                end
                return
            elseif inputObject.UserInputType == Enum.UserInputType.MouseButton1
                or inputObject.UserInputType == Enum.UserInputType.MouseButton2
                or inputObject.UserInputType == Enum.UserInputType.MouseButton3 then
                self._waitingKeybind = nil
                waiting:Set(inputObject.UserInputType)
                return
            end
        end
        if UserInputService:GetFocusedTextBox() then return end
        if self._keyLocked == true then return end
        if inputObject.UserInputType == Enum.UserInputType.Keyboard then
            if not processed and self._toggleKey and inputObject.KeyCode == self._toggleKey then
                self:toggle()
                return
            end
            dispatchKeybindDown(inputObject.KeyCode, processed)
        elseif inputObject.UserInputType == Enum.UserInputType.MouseButton1
            or inputObject.UserInputType == Enum.UserInputType.MouseButton2
            or inputObject.UserInputType == Enum.UserInputType.MouseButton3 then
            dispatchKeybindDown(inputObject.UserInputType, processed)
        end
    end)

    self:_connect(UserInputService.InputEnded, function(inputObject)
        if inputObject.UserInputType == Enum.UserInputType.Keyboard then
            dispatchKeybindUp(inputObject.KeyCode)
        elseif inputObject.UserInputType == Enum.UserInputType.MouseButton1
            or inputObject.UserInputType == Enum.UserInputType.MouseButton2
            or inputObject.UserInputType == Enum.UserInputType.MouseButton3 then
            dispatchKeybindUp(inputObject.UserInputType)
        end
    end)

    if options.theme then self:ChangeTheme(options.theme) end
    if options.profile ~= false then self:SetProfile(options.profile) end
    -- [OPT:FIX] ReopenVenyx is an ImageButton; set text on child TextLabel (_reopenLabel), never on ImageButton.
    if options.showName and self._reopenLabel then
        local labelStr = options.showIconOnly and "" or tostring(options.showName)
        self._defaultReopenText = labelStr
        self._reopenLabel.Text = labelStr
        self._reopenLabel.TextXAlignment = Enum.TextXAlignment.Center
        if self._reopenButton and not options.showIconOnly and #labelStr > 2 then
            local w = math.max(38, math.min(140, #labelStr * 8 + 20))
            self._reopenButton.Size = UDim2.new(0, w, 0, 30)
        end
    end
    if self._safeMode then
        task.defer(function()
            if not self._destroyed then
                self:Toast({ title = "Safe Mode", subtitle = "Auto-load config skipped; running defaults.", duration = 3 })
            end
        end)
    elseif self._autoLoad and self._configFileName then
        local _, cfgPath = self:GetConfigPath(self._configFileName, self._configFolder)
        task.defer(function()
            if not self._destroyed then self:LoadConfig(cfgPath) end
        end)
    end
    if self._pingAlertEnabled then
        task.defer(function()
            if not self._destroyed then self:SetPingSpikeAlert(true, self._pingThresholdMs) end
        end)
    end
    local function runPostUnlockModals()
        if self._destroyed or self._postUnlockShown then return end
        self._postUnlockShown = true
        if self._firstTimeGuide then pcall(function() self:ShowFirstTimeGuide(false) end) end
        if self._changelog and self._showChangelogOnOpen then pcall(function() self:ShowChangelog() end) end
    end
    self._runPostUnlockModals = runPostUnlockModals
    self._statusBarName = options.showName or options.statusBarName or title
    -- Floating FPS/Ping StatusBar disabled
    self:EnableMobileSupport(self._mobileEnabled)
    if self._antiAfkEnabled then self:SetAntiAfk(true) end
    if options.loadingScreen then
        local lsOpts = type(options.loadingScreen) == "table" and options.loadingScreen or {}
        if self._main then self._main.Visible = false end
        self._loadingScreenHandle = self:ShowLoadingScreen(lsOpts)
    end
    if options.keySystem and type(self.ShowKeySystem) == "function" then
        local ksOpts = type(options.keySystem) == "table" and options.keySystem or {}
        local userOnSuccess = ksOpts.onSuccess
        ksOpts.onSuccess = function(...)
            if type(userOnSuccess) == "function" then
                pcall(userOnSuccess, ...)
            end
            task.delay(0.45, function()
                runPostUnlockModals()
            end)
        end
        if self._main then self._main.Visible = false end
        self:ShowKeySystem(ksOpts)
    else
        task.delay(0.6, runPostUnlockModals)
    end
    return self
end

-- [OPT:UX] Sleek Classic-Venyx Loading Screen with smooth fade/scale & progress bar.
function UI:reorderPageButtons()
    for index, page in ipairs(self.pages) do
        if page.button then page.button.LayoutOrder = index end
    end
end
function Page:setOrderPos(newPosition)
    newPosition = math.floor(tonumber(newPosition) or 1)
    local pages = self.library.pages
    if newPosition < 1 or newPosition > #pages then return false end
    local currentIndex
    for index, page in ipairs(pages) do
        if page == self then currentIndex = index break end
    end
    if not currentIndex then return false end
    table.remove(pages, currentIndex)
    table.insert(pages, newPosition, self)
    self.library:reorderPageButtons()
    return true
end

function UI:setTitle(title)
    title = tostring(title or "Venyx")
    self._titleLabel.Text = title
    if self._layoutHeaderBadges then self._layoutHeaderBadges() end
    if self._gui then self._gui.Name = title end
    return self
end

function UI:GetTheme()
    return table.clone(self.Theme)
end

-- [FAULT-ISOLATION] Keep UI running even if an individual component/method errors at runtime.
local function createNoopHandle(methodName, errMsg)
    local handle = { _isNoop = true, _error = tostring(errMsg), _destroyed = true }
    local mt
    mt = {
        __index = function(_, key)
            if key == "Get" or key == "GetValue" then
                return function() return nil end
            end
            return function() return handle end
        end,
    }
    setmetatable(handle, mt)
    local now = os.clock()
    if now - _lastWarnTime >= 0.5 then
        warn("[Venyx] Skipped broken " .. tostring(methodName) .. ": " .. tostring(errMsg))
        _lastWarnTime = now
    end
    return handle
end

local GUARDED_ADD_FNS = setmetatable({}, { __mode = "k" })
local function guardTableAddMethods(tbl, label)
    if type(tbl) ~= "table" then return end
    for key, fn in pairs(tbl) do
        if type(key) == "string" and key:sub(1, 3):lower() == "add" and type(fn) == "function" and not GUARDED_ADD_FNS[fn] then
            local wrapped
            wrapped = function(self, ...)
                if label == "Section" and self and not self._isVirtualized and self._autoVirtualAllowed and type(self._enableVirtualized) == "function" then
                    local curCount = (self._handles and #self._handles) or 0
                    if curCount >= (self._autoVirtualThreshold or 30) then
                        pcall(self._enableVirtualized)
                        if self._isVirtualized and type(self[key]) == "function" then
                            local okV, resV = pcall(self[key], self, ...)
                            if not okV then
                                return createNoopHandle(label .. ":" .. key, resV)
                            end
                            return resV
                        end
                    end
                end
                local ok, res = pcall(fn, self, ...)
                if not ok then
                    local ownerUi = (label == "Section" and self and self.page and self.page.library) or (label == "Page" and self and self.library) or nil
                    if ownerUi and ownerUi._recordError then ownerUi:_recordError(label .. ":" .. key, res) end
                    return createNoopHandle(label .. ":" .. key, res)
                end
                return res
            end
            GUARDED_ADD_FNS[wrapped] = true
            tbl[key] = wrapped
        end
    end
end

guardTableAddMethods(Section, "Section")
guardTableAddMethods(Page, "Page")


-- [MODULAR 5-FILE SPLIT] Export shared helpers/constants for virtual.lua, extra.lua, service.lua
Venyx._ctx = {
    UI = UI,
    Page = Page,
    Section = Section,
        Players = Players,
        UserInputService = UserInputService,
        SEMANTIC = SEMANTIC,
        applyHairlineStroke = applyHairlineStroke,
        tween = tween,
        safeCall = safeCall,
        create = create,
        VENYX_MODULE_IMAGE = VENYX_MODULE_IMAGE,
        VENYX_MODULE_SLICE = VENYX_MODULE_SLICE,
        normalizeTitle = normalizeTitle,
        makeText = makeText,
        Workspace = Workspace,
        bindSubtleHover = bindSubtleHover,
        CLASSIC_ASSETS = CLASSIC_ASSETS,
        CLASSIC_SLICE = CLASSIC_SLICE,
        safeFire = safeFire,
        measureTextBounds = measureTextBounds,
        createVenyxModule = createVenyxModule,
        TextService = TextService,
        HttpService = HttpService,
        RunService = RunService,
        THEME_PRESETS = THEME_PRESETS,
        CLASSIC_PANEL_SLICE = CLASSIC_PANEL_SLICE,
        VALID_THEME_KEYS = VALID_THEME_KEYS,
        TEXT_METRICS_ORDER = TEXT_METRICS_ORDER,
        TEXT_METRICS_HEAD = TEXT_METRICS_HEAD,
        ASSET_LRU_ORDER = ASSET_LRU_ORDER,
        ASSET_CACHE_HITS = ASSET_CACHE_HITS,
        ASSET_CACHE_MISSES = ASSET_CACHE_MISSES,
        getAssetStats = function() return ASSET_CACHE_HITS, ASSET_CACHE_MISSES end,
        resolveAssetAsync = resolveAssetAsync,
}

function Venyx._applyGuards()
    guardTableAddMethods(Section, "Section")
    guardTableAddMethods(Page, "Page")
end

-- [FRIENDLY API] Short, intuitive aliases & callable constructor (100% backward compatible).
setmetatable(Venyx, {
    __call = function(_, options)
        return Venyx.new(options)
    end,
})

UI.Tab = UI.addPage
UI.Toggle = function(self, ...) return self:toggle(...) end
UI.Save = function(self, ...) return self:SaveConfig(...) end
UI.Load = function(self, ...) return self:LoadConfig(...) end
UI.Errors = function(self) return self:GetErrors() end

Page.Section = Page.addSection
function Page:Lazy(fn)
    if type(self.setLazyBuilder) == "function" then
        return self:setLazyBuilder(fn)
    end
    return self
end

Section.Button = function(self, ...) return self:addButton(...) end
Section.Toggle = function(self, ...) return self:addToggle(...) end
Section.Slider = function(self, ...) return self:addSlider(...) end
Section.Dropdown = function(self, ...) return self:addDropdown(...) end
Section.Input = function(self, ...) return self:addTextbox(...) end
Section.Color = function(self, ...) return self:addColorPicker(...) end
Section.Keybind = function(self, ...) return self:addKeybind(...) end
Section.Label = function(self, ...) return self:addLabel(...) end
Section.Paragraph = function(self, ...) return self:addParagraph(...) end
Section.Divider = function(self, ...) return self:addSeparator(...) end
Section.Player = function(self, ...) return self:addPlayerPicker(...) end


-- [MERGED MODULE] service.lua
do
    local _installService = (function()
-- Venyx Modded (Modular) — service.lua
-- UI services: Notify, Toast, Popup, Confirm, Config Export/Import/Save/Load,
-- Destroy, Performance Modes, Errors, Batch, BuildChunked, Prewarm, Theme/Locale,
-- Settings Overlay, FilterCurrentPage, LoadingScreen, GetPerfStats.
return function(Venyx, ctx)
    ctx = ctx or Venyx._ctx
    local UI = ctx.UI
    local Page = ctx.Page
    local Section = ctx.Section
    local Players = ctx.Players
    local UserInputService = ctx.UserInputService
    local TextService = ctx.TextService
    local HttpService = ctx.HttpService
    local Workspace = ctx.Workspace
    local RunService = ctx.RunService
    local SEMANTIC = ctx.SEMANTIC
    local applyHairlineStroke = ctx.applyHairlineStroke
    local tween = ctx.tween
    local THEME_PRESETS = ctx.THEME_PRESETS
    local CLASSIC_ASSETS = ctx.CLASSIC_ASSETS
    local CLASSIC_SLICE = ctx.CLASSIC_SLICE
    local CLASSIC_PANEL_SLICE = ctx.CLASSIC_PANEL_SLICE
    local VALID_THEME_KEYS = ctx.VALID_THEME_KEYS
    local safeFire = ctx.safeFire
    local TEXT_METRICS_ORDER = ctx.TEXT_METRICS_ORDER
    local TEXT_METRICS_HEAD = ctx.TEXT_METRICS_HEAD
    local measureTextBounds = ctx.measureTextBounds
    local ASSET_LRU_ORDER = ctx.ASSET_LRU_ORDER
    local ASSET_CACHE_HITS = ctx.ASSET_CACHE_HITS
    local ASSET_CACHE_MISSES = ctx.ASSET_CACHE_MISSES
    local resolveAssetAsync = ctx.resolveAssetAsync
    local safeCall = ctx.safeCall
    local create = ctx.create
    local VENYX_MODULE_IMAGE = ctx.VENYX_MODULE_IMAGE
    local VENYX_MODULE_SLICE = ctx.VENYX_MODULE_SLICE
    local makeText = ctx.makeText

function UI:_disconnectTracked(connection)
    if not connection then return end
    pcall(function() connection:Disconnect() end)
    self._connections[connection] = nil
end

function UI:EnableMobileSupport(enabled)
    if self._destroyed then return false end
    self._mobileEnabled = enabled == true

    local function updateScale()
        if not self._main or not self._main.Parent or not self._scale then return end
        local camera = Workspace.CurrentCamera
        if not camera then return end
        if not self._mobileEnabled then
            self._scale.Scale = 1
            self._main.AnchorPoint = Vector2.new(0, 0)
            if not self._collapsed then self._main.Position = self._expandedPosition end
            return
        end
        local viewport = camera.ViewportSize
        local padX = viewport.X < 420 and 8 or 20
        local padY = viewport.Y < 360 and 8 or 20
        local scaleX = math.max(0.1, viewport.X - padX) / 511
        local scaleY = math.max(0.1, viewport.Y - padY) / 428
        self._scale.Scale = math.clamp(math.min(1, scaleX, scaleY), 0.45, 1)
        if viewport.X < 620 or viewport.Y < 500 then
            self._main.AnchorPoint = Vector2.new(0.5, 0.5)
            if not self._collapsed then self._main.Position = UDim2.fromScale(0.5, 0.5) end
        else
            self._main.AnchorPoint = Vector2.new(0, 0)
            if not self._collapsed then self._main.Position = self._expandedPosition end
        end
    end

    self:_disconnectTracked(self._viewportConnection)
    self._viewportConnection = nil
    self:_disconnectTracked(self._cameraConnection)
    self._cameraConnection = nil

    if self._mobileEnabled then
        local function bindCamera()
            self:_disconnectTracked(self._viewportConnection)
            self._viewportConnection = nil
            local camera = Workspace.CurrentCamera
            if camera then
                self._viewportConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
                self._connections[self._viewportConnection] = true
            end
            updateScale()
        end
        self._cameraConnection = Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(bindCamera)
        self._connections[self._cameraConnection] = true
        bindCamera()
    else
        updateScale()
    end
    return true
end

function UI:toggle(visible)
    if self._destroyed or not self._main then return false end
    if self._keyLocked == true then return false end
    if self._toggling then return self._collapsed end
    self._toggling = true
    if visible == nil then visible = self._collapsed end
    if (visible == true and not self._collapsed) or (visible == false and self._collapsed) then
        self._toggling = false
        return not self._collapsed
    end

    if not visible then
        if self._activeGearClose then pcall(self._activeGearClose); self._activeGearClose = nil end
        if self._closeActiveOverlay then self:_closeActiveOverlay() end
    end
    if visible then
        self._collapsed = false
        self._main.Visible = true
        if self._antiStuck then pcall(function() self:ApplyAntiStuck() end) end
        self._wantReopenVisible = false
        self._reopenButton.Visible = (self._editTogglePosMode == true)
        if self._syncReopenStack then pcall(self._syncReopenStack, self._teardownEnv) end
        self._main.ClipsDescendants = false
        -- [OPT:SCALE] Wake-up flush: apply any theme/layout changes queued while UI was sleeping.
        if next(self._dirtyThemeKeys) ~= nil then
            for themeKey in pairs(self._dirtyThemeKeys) do
                self:_applyThemeBucket(themeKey, self.Theme[themeKey])
            end
            table.clear(self._dirtyThemeKeys)
        end
        if self.focusedPage then
            for _, sec in ipairs(self.focusedPage.sections) do
                if sec._dirtyResize then sec:_flushResize() end
            end
            if self.focusedPage._dirtyResize then self.focusedPage:_flushResize() end
        end
        tween(self._main, 0.2, {
            Size = UDim2.new(0, 511, 0, 428),
            Position = self._collapsedPosition or self._expandedPosition,
        })
        task.wait(0.2)
        tween(self._topbar, 0.2, { Size = UDim2.new(1, 0, 0, 48) })
        self._collapsedPosition = nil
    else
        self._collapsedPosition = self._main.Position
        self._main.ClipsDescendants = true
        tween(self._topbar, 0.2, { Size = UDim2.new(1, 0, 1, 0) })
        task.wait(0.2)
        tween(self._main, 0.2, {
            Size = UDim2.new(0, 511, 0, 0),
            Position = self._collapsedPosition + UDim2.new(0, 0, 0, 428),
        })
        task.wait(0.2)
        self._collapsed = true
        -- [OPT:GPU] Hide collapsed window so Roblox stops drawing/laying out hidden UI tree.
        self._main.Visible = false
        pcall(function() self:RestoreAntiStuck() end)
        self._wantReopenVisible = true
        self._reopenButton.Visible = true
        if self._syncReopenStack then pcall(self._syncReopenStack, self._teardownEnv) end
    end
    self._toggling = false
    return not self._collapsed
end

UI.Toggle = UI.toggle

function UI:SetToggleKey(newKey)
    if typeof(newKey) == "EnumItem" and newKey ~= Enum.KeyCode.Unknown then
        self._toggleKey = newKey
    elseif newKey == false or newKey == nil or newKey == Enum.KeyCode.Unknown then
        self._toggleKey = nil
    end
    local env = self._teardownEnv or (type(getgenv) == "function" and getgenv() or _G)
    if type(env._wuanyxRegistry) == "table" then
        for _, item in pairs(env._wuanyxRegistry) do
            if item and item.ui == self then
                item.keybind = (self._toggleKey and self._toggleKey.Name) or "None"
                break
            end
        end
    end
    return self._toggleKey
end

function UI:SetEditTogglePositionMode(enabled)
    self._editTogglePosMode = enabled == true
    if self._editPosStroke then
        self._editPosStroke.Enabled = self._editTogglePosMode
    end
    if self._reopenButton then
        if self._editTogglePosMode then
            self._reopenButton.Visible = true
            self._reopenButton.Position = self._customReopenPos or self._reopenButton.Position
        else
            self._reopenButton.Visible = (self._keyLocked ~= true) and (self._wantReopenVisible == true or self._collapsed == true)
        end
    end
    if self._syncReopenStack then
        pcall(self._syncReopenStack, self._teardownEnv)
    end
    return self._editTogglePosMode
end

function UI:SetDiscordLink(url)
    self._discordUrl = tostring(url or "")
    return self._discordUrl
end

function UI:GetDiscordLink()
    return tostring(self._discordUrl or "")
end

function UI:ResetTogglePosition()
    self._customReopenPos = nil
    if self._reopenButton then
        self._reopenButton.Position = UDim2.new(1, -16, 1, -16)
    end
    if self._syncReopenStack then
        pcall(self._syncReopenStack, self._teardownEnv)
    end
    return true
end

function UI:SetHideToggleButton(enabled)
    self._hideToggleButton = enabled == true
    if self._reopenButton and self._reopenButton.Parent then
        local invisible = (self._hideToggleButton and not self._editTogglePosMode)
        self._reopenButton.ImageTransparency = invisible and 1 or 0
        self._reopenButton.Active = true
        if self._reopenLabel then
            self._reopenLabel.TextTransparency = invisible and 1 or 0
        end
        if invisible and self._editPosStroke then
            self._editPosStroke.Enabled = false
        end
    end
    if self._syncReopenStack then
        pcall(self._syncReopenStack, self._teardownEnv)
    end
    return self._hideToggleButton
end

function UI:IsToggleButtonHidden()
    return self._hideToggleButton == true
end

-- [OPT:UX] Anti-Stuck First-Person Camera Rescue (uses official Modal button + safe camera/mouse restore)
function UI:ApplyAntiStuck()
    if self._destroyed or not self._antiStuck then return false end
    if self._modalUnlockBtn and self._modalUnlockBtn.Parent then
        self._modalUnlockBtn.Visible = true
        self._modalUnlockBtn.Modal = true
    end
    pcall(function() UserInputService.MouseBehavior = Enum.MouseBehavior.Default end)
    pcall(function() UserInputService.MouseIconEnabled = true end)
    -- Keep overriding Shift-Lock / CameraModule LockCenter every frame while UI is open
    if not self._antiStuckConn then
        self._antiStuckConn = self:_connect(RunService.RenderStepped, function()
            if self._destroyed or not self._antiStuck then
                if self._antiStuckConn then
                    self:_disconnectTracked(self._antiStuckConn)
                    self._antiStuckConn = nil
                end
                return
            end
            local uiOpen = self._main and self._main.Parent and self._main.Visible and not self._collapsed
            if uiOpen then
                if self._modalUnlockBtn and self._modalUnlockBtn.Parent then
                    self._modalUnlockBtn.Visible = true
                    self._modalUnlockBtn.Modal = true
                end
                local okB, beh = pcall(function() return UserInputService.MouseBehavior end)
                if okB and beh ~= Enum.MouseBehavior.Default then
                    pcall(function() UserInputService.MouseBehavior = Enum.MouseBehavior.Default end)
                end
                pcall(function() UserInputService.MouseIconEnabled = true end)
            end
        end)
    end
    local lp = Players.LocalPlayer
    if not lp then return false end
    local saved = self._antiStuckSaved
    if not saved then
        local okCam, camMode = pcall(function() return lp.CameraMode end)
        local okMin, minZoom = pcall(function() return lp.CameraMinZoomDistance end)
        local okBeh, mouseBeh = pcall(function() return UserInputService.MouseBehavior end)
        local okIcon, mouseIcon = pcall(function() return UserInputService.MouseIconEnabled end)
        local isLockedFP = (okCam and camMode == Enum.CameraMode.LockFirstPerson)
            or (okBeh and mouseBeh == Enum.MouseBehavior.LockCenter)
        if not isLockedFP then
            local cam = Workspace.CurrentCamera
            local char = lp.Character
            local head = char and char:FindFirstChild("Head")
            if cam and head and (cam.CFrame.Position - head.Position).Magnitude < 1.5 then
                isLockedFP = true
            end
        end
        if isLockedFP then
            self._antiStuckSaved = {
                cameraMode = okCam and camMode or nil,
                minZoom = okMin and minZoom or nil,
                mouseBehavior = okBeh and mouseBeh or nil,
                mouseIconEnabled = okIcon and mouseIcon or nil,
            }
            pcall(function()
                if lp.CameraMode == Enum.CameraMode.LockFirstPerson then
                    lp.CameraMode = Enum.CameraMode.Classic
                end
            end)
            pcall(function()
                if (tonumber(lp.CameraMinZoomDistance) or 0.5) < 4 then
                    lp.CameraMinZoomDistance = 4
                end
            end)
            pcall(function() UserInputService.MouseBehavior = Enum.MouseBehavior.Default end)
            pcall(function() UserInputService.MouseIconEnabled = true end)
            return true
        end
    else
        pcall(function() UserInputService.MouseBehavior = Enum.MouseBehavior.Default end)
        pcall(function() UserInputService.MouseIconEnabled = true end)
        return true
    end
    return false
end

function UI:RestoreAntiStuck()
    if self._antiStuckConn then
        self:_disconnectTracked(self._antiStuckConn)
        self._antiStuckConn = nil
    end
    if self._modalUnlockBtn and self._modalUnlockBtn.Parent then
        self._modalUnlockBtn.Modal = false
    end
    local saved = self._antiStuckSaved
    if not saved then return false end
    self._antiStuckSaved = nil
    local lp = Players.LocalPlayer
    if lp then
        pcall(function()
            if saved.minZoom ~= nil then lp.CameraMinZoomDistance = saved.minZoom end
        end)
        pcall(function()
            if saved.cameraMode ~= nil then lp.CameraMode = saved.cameraMode end
        end)
    end
    pcall(function()
        if saved.mouseBehavior ~= nil then UserInputService.MouseBehavior = saved.mouseBehavior end
    end)
    pcall(function()
        if saved.mouseIconEnabled ~= nil then UserInputService.MouseIconEnabled = saved.mouseIconEnabled end
    end)
    return true
end

function UI:UnlockCameraNow()
    local lp = Players.LocalPlayer
    if self._modalUnlockBtn and self._modalUnlockBtn.Parent then
        self._modalUnlockBtn.Modal = true
    end
    pcall(function() UserInputService.MouseBehavior = Enum.MouseBehavior.Default end)
    pcall(function() UserInputService.MouseIconEnabled = true end)
    if lp then
        local origMin = nil
        pcall(function() origMin = lp.CameraMinZoomDistance end)
        pcall(function() lp.CameraMode = Enum.CameraMode.Classic end)
        pcall(function() lp.CameraMinZoomDistance = 6 end)
        task.delay(0.18, function()
            if lp and origMin ~= nil then
                pcall(function() lp.CameraMinZoomDistance = math.max(0.5, origMin) end)
            end
        end)
    end
    self._antiStuckSaved = nil
    return true
end

function UI:SetAntiStuck(enabled)
    self._antiStuck = enabled == true
    if self._antiStuck then
        if not self._collapsed then
            self:ApplyAntiStuck()
        end
    else
        self:RestoreAntiStuck()
    end
    return self._antiStuck
end

-- [OPT:UX] Anti-Offscreen: clamps Main window and floating reopen button inside viewport bounds
function UI:ClampToViewport()
    if self._destroyed or not self._antiOffscreen then return false end
    local cam = Workspace.CurrentCamera
    if not cam then return false end
    local vp = cam.ViewportSize
    local vw, vh = math.max(320, vp.X), math.max(240, vp.Y)
    local margin = 8

    if self._reopenButton and self._reopenButton.Parent then
        local rb = self._reopenButton
        local absPos = rb.AbsolutePosition
        local absSize = rb.AbsoluteSize
        if absSize.X > 0 and absSize.Y > 0 then
            local dx, dy = 0, 0
            if absPos.X < margin then dx = margin - absPos.X
            elseif absPos.X + absSize.X > vw - margin then dx = (vw - margin) - (absPos.X + absSize.X) end
            if absPos.Y < margin then dy = margin - absPos.Y
            elseif absPos.Y + absSize.Y > vh - margin then dy = (vh - margin) - (absPos.Y + absSize.Y) end
            if dx ~= 0 or dy ~= 0 then
                local p = rb.Position
                rb.Position = UDim2.new(p.X.Scale, p.X.Offset + dx, p.Y.Scale, p.Y.Offset + dy)
                self._customReopenPos = rb.Position
            end
        end
    end

    if self._main and self._main.Parent and self._main.Visible then
        local m = self._main
        local absPos = m.AbsolutePosition
        local absSize = m.AbsoluteSize
        if absSize.X > 0 and absSize.Y > 0 then
            local dx, dy = 0, 0
            if absPos.X < margin then dx = margin - absPos.X
            elseif absPos.X + absSize.X > vw - margin then dx = (vw - margin) - (absPos.X + absSize.X) end
            if absPos.Y < margin then dy = margin - absPos.Y
            elseif absPos.Y + absSize.Y > vh - margin then dy = (vh - margin) - (absPos.Y + absSize.Y) end
            if dx ~= 0 or dy ~= 0 then
                local p = m.Position
                m.Position = UDim2.new(p.X.Scale, p.X.Offset + dx, p.Y.Scale, p.Y.Offset + dy)
            end
        end
    end
    return true
end

function UI:SetAntiOffscreen(enabled)
    self._antiOffscreen = enabled == true
    if self._antiOffscreen then self:ClampToViewport() end
    return self._antiOffscreen
end

-- [OPT:UX] Anti-Overflow (Auto DPI Fit): scales UI down cleanly on small/mobile screens
function UI:ApplyAutoScale()
    if self._destroyed or not self._scale then return 1 end
    if not self._antiOverflow then
        self._scale.Scale = 1
        return 1
    end
    local cam = Workspace.CurrentCamera
    if not cam then return 1 end
    local vp = cam.ViewportSize
    local vw, vh = math.max(320, vp.X), math.max(240, vp.Y)
    local fitScale = math.min(1, (vw - 20) / 511, (vh - 20) / 428)
    fitScale = math.clamp(fitScale, 0.55, 1)
    self._scale.Scale = fitScale
    return fitScale
end

function UI:SetAntiOverflow(enabled)
    self._antiOverflow = enabled == true
    self:ApplyAutoScale()
    if self._antiOffscreen then self:ClampToViewport() end
    return self._antiOverflow
end

function UI:SetAntiSpamNotify(enabled, cooldownSec)
    self._antiSpamNotify = enabled == true
    if cooldownSec ~= nil then
        self._notifyCooldown = math.max(0.2, tonumber(cooldownSec) or 2.0)
    end
    return self._antiSpamNotify
end

-- [OPT:UX] First-Time Guide (shown once unless force=true)
function UI:ShowFirstTimeGuide(force)
    if self._destroyed or not self._gui then return false end
    local folder = tostring(self._configFolder or "WuanyxUI")
    local markerPath = folder .. "/first_time_seen.txt"
    if not force then
        if type(isfile) == "function" then
            local okEx, exists = pcall(isfile, markerPath)
            if okEx and exists then return false end
        else
            if self._firstTimeSeenSession then return false end
        end
    end
    self._firstTimeSeenSession = true
    local keyName = (self._toggleKey and self._toggleKey.Name) or "RightShift"
    self:Popup({
        title = "Welcome to Wuanyx UI",
        content = string.format(
            "Quick guide for first-time users:\n\n• Press %s (or tap the floating toggle pill) to hide/reopen the UI.\n• Open Settings (top-right gear) to customize Keybind, Toggle Position, Optimize modes, Social Mode & Bug Report.\n• Use Config Profiles to save/load settings with automatic .bak backups.",
            keyName
        ),
        options = {
            {
                text = "Don't Show Again",
                style = "primary",
                callback = function()
                    if type(makefolder) == "function" then pcall(makefolder, folder) end
                    if type(writefile) == "function" then pcall(writefile, markerPath, "1") end
                end,
            },
            { text = "Close", style = "neutral" },
        },
    })
    return true
end

-- [OPT:UX] Changelog Popup (shown on open when options.changelog is provided)
function UI:ShowChangelog()
    if self._destroyed or not self._gui then return false end
    local cl = self._changelog
    local title = "Changelog"
    local content = "No changelog notes configured."
    if type(cl) == "string" then
        content = cl
    elseif type(cl) == "table" then
        title = tostring(cl.title or ("Changelog " .. tostring(cl.version or "")))
        if type(cl.entries) == "table" and #cl.entries > 0 then
            local lines = {}
            for i = 1, #cl.entries do
                lines[#lines + 1] = "• " .. tostring(cl.entries[i])
            end
            content = table.concat(lines, "\n")
        elseif type(cl.content) == "string" then
            content = cl.content
        end
    end
    self:Popup({
        title = title,
        content = content,
        options = {
            { text = "Close", style = "primary" },
        },
    })
    return true
end

-- [OPT:UX] Lightweight Ping Spike Alert (checks every 3.0s, 15s alert cooldown)
function UI:SetPingSpikeAlert(enabled, thresholdMs)
    self._pingAlertEnabled = enabled == true
    if thresholdMs ~= nil then
        self._pingThresholdMs = math.max(50, tonumber(thresholdMs) or 250)
    end
    self._pingAlertToken = (self._pingAlertToken or 0) + 1
    local myToken = self._pingAlertToken
    if not self._pingAlertEnabled then return false end
    task.spawn(function()
        local lastAlert = 0
        local StatsSvc = game:GetService("Stats")
        while not self._destroyed and self._pingAlertEnabled and self._pingAlertToken == myToken do
            local okP, pingVal = pcall(function()
                return math.floor(StatsSvc.Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            if okP and type(pingVal) == "number" and pingVal >= self._pingThresholdMs then
                local now = os.clock()
                if now - lastAlert >= 15 then
                    lastAlert = now
                    self:Toast({
                        title = "High Ping Warning",
                        subtitle = string.format("Ping spiked to %d ms (limit %d ms).", pingVal, self._pingThresholdMs),
                        duration = 3,
                    })
                end
            end
            task.wait(3.0)
        end
    end)
    return true
end

-- [OPT:UX] Social Mode (client-side visual privacy: hides/renames self & optionally others + swaps avatar)
function UI:GetSocialDisplayName(plr)
    if not plr then return "Player" end
    local lp = Players.LocalPlayer
    if self._socialMode then
        if plr == lp then
            return (self._socialAlias ~= "" and self._socialAlias or "Player")
        elseif self._socialHideOthers then
            return "Player_" .. tostring(math.abs(tonumber(plr.UserId) or 0) % 10000)
        end
    end
    return tostring(plr.DisplayName or plr.Name or "Player")
end

function UI:_applySocialToProfileCard()
    local card = self._profileCard
    if not card or not card.Parent then return end
    local lp = Players.LocalPlayer
    local displayText = lp and tostring(lp.DisplayName) or "Player"
    local handleText = lp and ("@" .. tostring(lp.Name)) or "@player"
    if self._socialMode then
        displayText = (self._socialAlias ~= "" and self._socialAlias or "Player")
        handleText = "@hidden"
    end
    for _, ch in ipairs(card:GetDescendants()) do
        if ch:IsA("TextLabel") then
            if ch.Name == "DisplayName" or ch.Name == "Name" then
                ch.Text = displayText
            elseif ch.Name == "Username" or ch.Name == "Handle" or ch.Name == "Subtitle" then
                ch.Text = handleText
            end
        elseif ch:IsA("ImageLabel") and (ch.Name == "Avatar" or ch.Name == "Icon") then
            if self._socialMode then
                if self._socialAvatar ~= "" then
                    local img = self._socialAvatar
                    if tonumber(img) then img = "rbxassetid://" .. img end
                    ch.Image = img
                    ch.ImageTransparency = 0
                else
                    ch.ImageTransparency = 0.85
                end
            else
                if self._origAvatarImage then ch.Image = self._origAvatarImage end
                ch.ImageTransparency = 0
            end
        end
    end
end

function UI:_applySocialToPlayers()
    self._socialSavedNames = self._socialSavedNames or {}
    local lp = Players.LocalPlayer
    for _, plr in ipairs(Players:GetPlayers()) do
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            if self._socialMode and (plr == lp or self._socialHideOthers) then
                if self._socialSavedNames[hum] == nil then
                    self._socialSavedNames[hum] = hum.DisplayName
                end
                hum.DisplayName = self:GetSocialDisplayName(plr)
            elseif self._socialSavedNames[hum] ~= nil then
                pcall(function() hum.DisplayName = self._socialSavedNames[hum] end)
                self._socialSavedNames[hum] = nil
            end
        end
    end
end

function UI:SetSocialMode(enabled)
    self._socialMode = enabled == true
    pcall(function() self:_applySocialToProfileCard() end)
    pcall(function() self:_applySocialToPlayers() end)
    return self._socialMode
end

function UI:SetSocialProfile(opts)
    opts = type(opts) == "table" and opts or {}
    if opts.name ~= nil then self._socialAlias = tostring(opts.name) end
    if opts.avatar ~= nil then self._socialAvatar = tostring(opts.avatar) end
    pcall(function() self:_applySocialToProfileCard() end)
    pcall(function() self:_applySocialToPlayers() end)
    return true
end

function UI:SetSocialHideOthers(enabled)
    self._socialHideOthers = enabled == true
    pcall(function() self:_applySocialToPlayers() end)
    return self._socialHideOthers
end

-- [OPT:UX] Eye Care / Night Mode (non-blocking full-screen amber filter & dimmer + optional soft text & break reminder)
function UI:_ensureEyeCareOverlay()
    if self._destroyed then return nil end
    if self._eyeOverlayGui and self._eyeOverlayGui.Parent then
        return self._eyeOverlayGui
    end
    local guiParent = (self._gui and self._gui.Parent) or game:GetService("CoreGui")
    local ok, ov = pcall(function()
        return create("ScreenGui", guiParent, {
            Name = "WuanyxEyeCareOverlay",
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 99999,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        })
    end)
    if not ok or not ov then return nil end
    self._eyeOverlayGui = ov
    self._eyeWarmFrame = create("Frame", ov, {
        Name = "WarmFilter",
        Active = false,
        BackgroundColor3 = Color3.fromRGB(255, 174, 66),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 1,
    })
    self._eyeDimFrame = create("Frame", ov, {
        Name = "DimFilter",
        Active = false,
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 2,
    })
    return ov
end

function UI:_updateEyeCareVisuals()
    if self._destroyed then return end
    local enabled = (self._eyeCareEnabled == true)
    local warmth = math.clamp(tonumber(self._eyeWarmthPct) or 0, 0, 100)
    local dim = math.clamp(tonumber(self._eyeDimPct) or 0, 0, 60)
    if enabled and (warmth > 0 or dim > 0) then
        local ov = self:_ensureEyeCareOverlay()
        if ov then
            ov.Enabled = true
            if self._eyeWarmFrame then
                -- Subtle amber tint (max ~18% opacity so colors stay readable)
                self._eyeWarmFrame.BackgroundTransparency = 1 - ((warmth / 100) * 0.18)
            end
            if self._eyeDimFrame then
                self._eyeDimFrame.BackgroundTransparency = 1 - (dim / 100)
            end
        end
    else
        if self._eyeOverlayGui and self._eyeOverlayGui.Parent then
            self._eyeOverlayGui.Enabled = false
        end
        if self._eyeWarmFrame then self._eyeWarmFrame.BackgroundTransparency = 1 end
        if self._eyeDimFrame then self._eyeDimFrame.BackgroundTransparency = 1 end
    end
end

function UI:SetEyeCare(enabled)
    self._eyeCareEnabled = enabled == true
    self:_updateEyeCareVisuals()
    return self._eyeCareEnabled
end

function UI:SetEyeCareWarmth(pct)
    self._eyeWarmthPct = math.clamp(tonumber(pct) or 0, 0, 100)
    self:_updateEyeCareVisuals()
    return self._eyeWarmthPct
end

function UI:SetEyeCareDim(pct)
    self._eyeDimPct = math.clamp(tonumber(pct) or 0, 0, 60)
    self:_updateEyeCareVisuals()
    return self._eyeDimPct
end

function UI:SetEyeCareSoftText(enabled)
    self._eyeSoftText = enabled == true
    if self._eyeSoftText then
        if not self._eyeSavedTextColor then
            self._eyeSavedTextColor = self.Theme.TextColor
        end
        self:setTheme("TextColor", Color3.fromRGB(212, 207, 199))
        self:SetLowGpu(true)
    else
        if self._eyeSavedTextColor then
            self:setTheme("TextColor", self._eyeSavedTextColor)
            self._eyeSavedTextColor = nil
        end
    end
    return self._eyeSoftText
end

function UI:SetEyeCareAutoNight(enabled)
    self._eyeAutoNight = enabled == true
    self._eyeAutoToken = (self._eyeAutoToken or 0) + 1
    local myToken = self._eyeAutoToken
    if not self._eyeAutoNight then return false end
    task.spawn(function()
        while not self._destroyed and self._eyeAutoNight and self._eyeAutoToken == myToken do
            local okH, hour = pcall(function() return tonumber(os.date("*t").hour) end)
            if okH and hour then
                local isNight = (hour >= 21 or hour < 6)
                if isNight and not self._eyeCareEnabled then
                    self:SetEyeCare(true)
                elseif (not isNight) and self._eyeCareEnabled then
                    self:SetEyeCare(false)
                end
            end
            task.wait(60)
        end
    end)
    return true
end

function UI:SetEyeCareBreakReminder(enabled)
    self._eyeBreakReminder = enabled == true
    self._eyeBreakToken = (self._eyeBreakToken or 0) + 1
    local myToken = self._eyeBreakToken
    if not self._eyeBreakReminder then return false end
    task.spawn(function()
        while not self._destroyed and self._eyeBreakReminder and self._eyeBreakToken == myToken do
            task.wait(1200) -- 20 minutes
            if self._destroyed or not self._eyeBreakReminder or self._eyeBreakToken ~= myToken then break end
            self:Toast({
                title = "Eye Break Reminder",
                subtitle = "Look 20 ft away for 20 seconds to rest your eyes.",
                duration = 5,
            })
        end
    end)
    return true
end

function UI:ResetEyeCare()
    self._eyeAutoNight = false
    self._eyeAutoToken = (self._eyeAutoToken or 0) + 1
    self._eyeBreakReminder = false
    self._eyeBreakToken = (self._eyeBreakToken or 0) + 1
    self:SetEyeCare(false)
    self:SetEyeCareSoftText(false)
    self._eyeWarmthPct = 35
    self._eyeDimPct = 20
    return true
end

-- [OPT:GC][OPT:GPU][OPT:MEMORY] Uses self._notificationHost with max 6 stacked notifications,
-- disconnects button signals on close, skips Glow when _lowGpu is enabled, and clears references.
function UI:Notify(options, text, duration)
    if self._destroyed or self._suppressNotifications then return nil end
    if type(options) ~= "table" then options = { title = options, text = text, duration = duration } end
    options = options or {}
    if self._antiSpamNotify ~= false then
        self._recentNotifyKeys = self._recentNotifyKeys or {}
        local cooldown = tonumber(self._notifyCooldown) or 2.0
        local key = "N|" .. tostring(options.title or "") .. "|" .. tostring(options.text or "")
        local now = os.clock()
        local prev = self._recentNotifyKeys[key]
        if prev and (now - prev) < cooldown then return nil end
        self._recentNotifyKeys[key] = now
    end
    local title = tostring(options.title or "Notification")
    local message = tostring(options.text or options.description or "")
    local callback = options.callback
    local life = tonumber(options.duration)
    if life == nil then life = 4 end

    local host = self._notificationHost or self._gui
    local activeList = self._notifications
    local MAX_STACK = 6
    while #activeList >= MAX_STACK do
        local oldest = table.remove(activeList, 1)
        if oldest and oldest.close then pcall(oldest.close, false, false) end
    end

    local textBounds = TextService:GetTextSize(message, 12, Enum.Font.Gotham, Vector2.new(260, 40))
    local targetWidth = math.clamp(textBounds.X + 64, 220, 300)
    local notification = create("ImageLabel", host, {
        Name = "Notification",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(0, targetWidth, 0, 0),
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = self.Theme.Background,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_PANEL_SLICE,
        ZIndex = 70,
        ClipsDescendants = true,
    })
    self:_bindTheme(notification, "ImageColor3", "Background")

    if not self._lowGpu then
        local glow = create("ImageLabel", notification, {
            Name = "Glow",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, -15, 0, -15),
            Size = UDim2.new(1, 30, 1, 30),
            Image = CLASSIC_ASSETS.Glow,
            ImageColor3 = self.Theme.Glow,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(24, 24, 276, 276),
            ZIndex = 69,
        })
        self:_bindTheme(glow, "ImageColor3", "Glow")
    end

    local heading = makeText(notification, title, 13, self.Theme.TextColor, Enum.Font.GothamSemibold)
    heading.Position = UDim2.new(0, 10, 0, 8)
    heading.Size = UDim2.new(1, -40, 0, 16)
    heading.ZIndex = 73
    local body = makeText(notification, message, 11, self.Theme.TextColor, Enum.Font.Gotham)
    body.Position = UDim2.new(0, 10, 0, 28)
    body.Size = UDim2.new(1, -40, 0, 24)
    body.TextWrapped = true
    body.TextYAlignment = Enum.TextYAlignment.Top
    body.ZIndex = 73
    self:_bindTheme(heading, "TextColor3", "TextColor")
    self:_bindTheme(body, "TextColor3", "TextColor")

    local accept = create("ImageButton", notification, {
        Name = "Accept",
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -26, 0, 8),
        Size = UDim2.new(0, 16, 0, 16),
        Image = "rbxassetid://5012538259",
        ImageColor3 = self.Theme.TextColor,
        ZIndex = 74,
    })
    local decline = create("ImageButton", notification, {
        Name = "Decline",
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -26, 1, -24),
        Size = UDim2.new(0, 16, 0, 16),
        Image = "rbxassetid://5012538583",
        ImageColor3 = self.Theme.TextColor,
        ZIndex = 74,
    })
    self:_bindTheme(accept, "ImageColor3", "TextColor")
    self:_bindTheme(decline, "ImageColor3", "TextColor")

    local entry = { instance = notification }
    table.insert(activeList, entry)

    local active = true
    local acceptConn, declineConn
    local function close(result, callCallback)
        if not active then return end
        active = false
        if acceptConn then acceptConn:Disconnect(); acceptConn = nil end
        if declineConn then declineConn:Disconnect(); declineConn = nil end
        for index = #activeList, 1, -1 do
            if activeList[index] == entry then
                table.remove(activeList, index)
                break
            end
        end
        if callCallback then safeFire(callback, result) end
        if notification.Parent then
            tween(notification, 0.16, { Size = UDim2.new(0, targetWidth, 0, 0) })
            task.delay(0.18, function()
                if notification.Parent then notification:Destroy() end
            end)
        end
    end

    entry.close = close
    acceptConn = accept.Activated:Connect(function() close(true, true) end)
    declineConn = decline.Activated:Connect(function() close(false, true) end)
    self._activeNotification = function() close(false, false) end

    tween(notification, 0.18, { Size = UDim2.new(0, targetWidth, 0, 60) })
    if life and life > 0 then
        task.delay(life, function()
            if active then close(nil, false) end
        end)
    end
    return notification
end

-- [OPT:UX] Unified Modal Queue Manager for Popup & Confirm (prevents double-darkening backdrop & adds red queue bar with dropdown).
function UI:GetModalQueueCount()
    return self._modalQueue and #self._modalQueue or 0
end

function UI:ClearModalQueue()
    self._modalQueue = {}
    self._activeModalId = nil
    if self._modalEscConn then
        pcall(function() self._modalEscConn:Disconnect() end)
        self._modalEscConn = nil
    end
    if self._modalBgConn then
        pcall(function() self._modalBgConn:Disconnect() end)
        self._modalBgConn = nil
    end
    if self._modalBackdrop and self._modalBackdrop.Parent then
        self._modalBackdrop:Destroy()
    end
    self._modalBackdrop = nil
end

function UI:_renderActiveModal()
    if self._destroyed or not self._gui then return end
    self._modalQueue = self._modalQueue or {}
    local queue = self._modalQueue
    if #queue == 0 then
        self._activeModalId = nil
        if self._modalEscConn then
            pcall(function() self._modalEscConn:Disconnect() end)
            self._modalEscConn = nil
        end
        if self._modalBgConn then
            pcall(function() self._modalBgConn:Disconnect() end)
            self._modalBgConn = nil
        end
        local bd = self._modalBackdrop
        self._modalBackdrop = nil
        if bd and bd.Parent then
            tween(bd, 0.14, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, self)
            task.delay(0.16, function()
                if bd and bd.Parent then bd:Destroy() end
            end)
        end
        return
    end

    local entry
    for _, item in ipairs(queue) do
        if item.id == self._activeModalId then entry = item break end
    end
    if not entry then
        entry = queue[1]
        self._activeModalId = entry.id
    end

    -- Ensure single shared backdrop (never stacks darker)
    local backdrop = self._modalBackdrop
    local isNewBackdrop = false
    if not backdrop or not backdrop.Parent then
        isNewBackdrop = true
        backdrop = create("TextButton", self._gui, {
            Name = "VenyxModalBackdrop",
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            AutoButtonColor = false,
            ZIndex = 140,
        })
        self._modalBackdrop = backdrop
        tween(backdrop, self._reducedMotion and 0 or 0.16, { BackgroundTransparency = self._reduceTransparency and 0.15 or 0.45 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, self)
    else
        for _, ch in ipairs(backdrop:GetChildren()) do
            ch:Destroy()
        end
    end

    if self._modalEscConn then
        pcall(function() self._modalEscConn:Disconnect() end)
        self._modalEscConn = nil
    end
    if self._modalBgConn then
        pcall(function() self._modalBgConn:Disconnect() end)
        self._modalBgConn = nil
    end

    local function dismissEntry(targetId)
        for i = #queue, 1, -1 do
            if queue[i].id == targetId then
                table.remove(queue, i)
                break
            end
        end
        if self._activeModalId == targetId then
            self._activeModalId = queue[1] and queue[1].id or nil
        end
        self:_renderActiveModal()
    end

    local showQueueBar = (#queue >= 2)
    local cardW = entry.kind == "Confirm" and 326 or 346
    local cardH = entry.kind == "Confirm" and 164 or 224
    local barGap = 8
    local barH = 26

    -- Single centered wrapper keeps the active dialog crisp & lets QueueBar float cleanly above it
    local modalShiftY = showQueueBar and math.floor((barH + barGap) / 2) or 0
    local card = create("ImageLabel", backdrop, {
        Name = "ModalCard",
        Active = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, modalShiftY),
        Size = UDim2.new(0, cardW, 0, cardH),
        BackgroundTransparency = 1,
        Image = CLASSIC_ASSETS.Main,
        ImageColor3 = self.Theme.Background,
        ImageTransparency = isNewBackdrop and 1 or 0,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_PANEL_SLICE,
        ZIndex = 141,
    })
    self:_bindTheme(card, "ImageColor3", "Background")
    if isNewBackdrop then
        local cardScale = create("UIScale", card, { Scale = 0.93 })
        tween(card, 0.18, { ImageTransparency = 0 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, self)
        tween(cardScale, 0.22, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, self)
    end

    local topOffset = 0
    if showQueueBar then
        -- Floating dark monochrome Queue Manager bar positioned slightly above the popup card (no icons, crisp 4px corners, no harsh white outline)
        local qBar = create("ImageLabel", card, {
            Name = "QueueBar",
            Active = true,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 0, -barGap),
            Size = UDim2.new(1, 0, 0, barH),
            BackgroundTransparency = 1,
            Image = CLASSIC_ASSETS.Module,
            ImageColor3 = self.Theme.DarkContrast,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = CLASSIC_SLICE,
            ZIndex = 145,
        })
        self:_bindTheme(qBar, "ImageColor3", "DarkContrast")

        local activeTitle = tostring(entry.title or (entry.kind == "Confirm" and "Confirm" or "Notice"))
        local qText = makeText(
            qBar,
            string.format("%d pending  •  %s  •  %s", #queue, entry.kind, activeTitle),
            10,
            self.Theme.TextColor,
            Enum.Font.GothamSemibold,
            Enum.TextXAlignment.Left
        )
        qText.Position = UDim2.new(0, 10, 0, 0)
        qText.Size = UDim2.new(1, -86, 1, 0)
        qText.TextTransparency = 0.12
        qText.TextTruncate = Enum.TextTruncate.AtEnd
        qText.ZIndex = 146
        self:_bindTheme(qText, "TextColor3", "TextColor")

        local dropOpen = false
        local dropBtn = create("TextButton", qBar, {
            Name = "QueueDropdownBtn",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -5, 0.5, 0),
            Size = UDim2.new(0, 68, 0, 18),
            BackgroundColor3 = self.Theme.LightContrast,
            BackgroundTransparency = 0.25,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Font = Enum.Font.Gotham,
            Text = "Select v",
            TextColor3 = self.Theme.TextColor,
            TextSize = 10,
            ZIndex = 147,
        })
        create("UICorner", dropBtn, { CornerRadius = UDim.new(0, 4) })
        self:_bindTheme(dropBtn, "BackgroundColor3", "LightContrast")
        self:_bindTheme(dropBtn, "TextColor3", "TextColor")

        local dropPanel = create("ImageLabel", qBar, {
            Name = "QueueDropdownFrame",
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 1, 4),
            Size = UDim2.new(1, 0, 0, math.min(#queue * 26 + 8, 142)),
            BackgroundTransparency = 1,
            Image = CLASSIC_ASSETS.Main,
            ImageColor3 = self.Theme.DarkContrast,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = CLASSIC_PANEL_SLICE,
            Visible = false,
            ZIndex = 152,
        })
        self:_bindTheme(dropPanel, "ImageColor3", "DarkContrast")

        local dropScroll = create("ScrollingFrame", dropPanel, {
            Name = "QueueDropdownList",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 4, 0, 4),
            Size = UDim2.new(1, -8, 1, -8),
            CanvasSize = UDim2.new(0, 0, 0, #queue * 26),
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = self.Theme.LightContrast,
            ZIndex = 153,
        })
        self:_bindScrollGuard(dropScroll)
        self:_bindTheme(dropScroll, "ScrollBarImageColor3", "LightContrast")
        create("UIListLayout", dropScroll, {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2),
        })

        for idx, qItem in ipairs(queue) do
            local isCurrent = (qItem.id == entry.id)
            local itemBtn = create("TextButton", dropScroll, {
                Name = "QueueItem_" .. tostring(idx),
                BackgroundColor3 = self.Theme.LightContrast,
                BackgroundTransparency = isCurrent and 0.1 or 0.65,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Size = UDim2.new(1, 0, 0, 24),
                Text = "",
                LayoutOrder = idx,
                ZIndex = 154,
            })
            create("UICorner", itemBtn, { CornerRadius = UDim.new(0, 4) })
            self:_bindTheme(itemBtn, "BackgroundColor3", "LightContrast")

            local itemTitle = tostring(qItem.title or (qItem.kind == "Confirm" and "Confirm" or "Notice"))
            local itemTxt = makeText(
                itemBtn,
                string.format("%s  •  %s", qItem.kind, itemTitle),
                10,
                self.Theme.TextColor,
                isCurrent and Enum.Font.GothamSemibold or Enum.Font.Gotham,
                Enum.TextXAlignment.Left
            )
            itemTxt.Position = UDim2.new(0, 8, 0, 0)
            itemTxt.Size = UDim2.new(1, -16, 1, 0)
            itemTxt.TextTransparency = isCurrent and 0 or 0.25
            itemTxt.TextTruncate = Enum.TextTruncate.AtEnd
            itemTxt.ZIndex = 155
            self:_bindTheme(itemTxt, "TextColor3", "TextColor")

            self:_connect(itemBtn.Activated, function()
                self._activeModalId = qItem.id
                self:_renderActiveModal()
            end)
        end
        self:_connect(dropBtn.Activated, function()
            dropOpen = not dropOpen
            dropPanel.Visible = dropOpen
            dropBtn.Text = dropOpen and "Select ^" or "Select v"
        end)
    end

    local heading = makeText(card, tostring(entry.title or (entry.kind == "Confirm" and "Confirm" or "Notice")), 14, self.Theme.TextColor, Enum.Font.GothamBold)
    heading.Position = UDim2.new(0, 14, 0, 10 + topOffset)
    heading.Size = UDim2.new(1, -28, 0, 22)
    heading.ZIndex = 142
    self:_bindTheme(heading, "TextColor3", "TextColor")

    if entry.kind == "Confirm" then
        local body = makeText(card, tostring(entry.message or "Are you sure?"), 11, self.Theme.TextColor)
        body.Position = UDim2.new(0, 14, 0, 38 + topOffset)
        body.Size = UDim2.new(1, -28, 0, 56)
        body.TextWrapped = true
        body.TextYAlignment = Enum.TextYAlignment.Top
        body.ZIndex = 142
        self:_bindTheme(body, "TextColor3", "TextColor")

        local function makeChoice(text, x, accepted)
            local button = create("ImageButton", card, {
                Name = text,
                Position = UDim2.new(0, x, 1, -40),
                Size = UDim2.new(0, 140, 0, 27),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Image = CLASSIC_ASSETS.Module,
                ImageColor3 = self.Theme.DarkContrast,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = CLASSIC_SLICE,
                ZIndex = 142,
            })
            local caption = makeText(button, text, 11, self.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Center)
            caption.Size = UDim2.fromScale(1, 1)
            caption.TextYAlignment = Enum.TextYAlignment.Center
            caption.ZIndex = 143
            self:_bindTheme(button, "ImageColor3", "DarkContrast")
            self:_bindTheme(caption, "TextColor3", "TextColor")
            self:_connect(button.Activated, function()
                local cb = entry.callback
                dismissEntry(entry.id)
                safeCall(cb, accepted)
            end)
        end
        makeChoice("Confirm", 14, true)
        makeChoice("Cancel", 172, false)
    else
        local bodyScroll = create("ScrollingFrame", card, {
            Name = "Body",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 14, 0, 36 + topOffset),
            Size = UDim2.new(1, -28, 1, -86 - topOffset),
            CanvasSize = UDim2.new(0, 0, 0, 0),
            ScrollBarThickness = 2,
            ZIndex = 142,
        })
        local bodyLayout = create("UIListLayout", bodyScroll, {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6),
        })
        if entry.boxes and #entry.boxes > 0 then
            for i, b in ipairs(entry.boxes) do
                local box = create("ImageLabel", bodyScroll, {
                    Size = UDim2.new(1, -4, 0, b.description and 44 or 28),
                    BackgroundTransparency = 1,
                    Image = CLASSIC_ASSETS.Module,
                    ImageColor3 = self.Theme.LightContrast,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = CLASSIC_SLICE,
                    LayoutOrder = i,
                    ZIndex = 143,
                })
                local bt = makeText(box, tostring(b.title or ""), 11, self.Theme.TextColor, Enum.Font.GothamSemibold)
                bt.Position = UDim2.new(0, 10, 0, b.description and 4 or 0)
                bt.Size = UDim2.new(1, -20, 0, b.description and 16 or 28)
                bt.ZIndex = 144
                if b.description then
                    local bd = makeText(box, tostring(b.description), 10, self.Theme.TextColor, Enum.Font.Gotham)
                    bd.TextTransparency = 0.25
                    bd.TextWrapped = true
                    bd.Position = UDim2.new(0, 10, 0, 20)
                    bd.Size = UDim2.new(1, -20, 0, 20)
                    bd.ZIndex = 144
                end
            end
        elseif entry.content then
            local bodyText = makeText(bodyScroll, entry.content, 11, self.Theme.TextColor, Enum.Font.Gotham)
            bodyText.TextWrapped = true
            bodyText.AutomaticSize = Enum.AutomaticSize.Y
            bodyText.Size = UDim2.new(1, -6, 0, 0)
            bodyText.ZIndex = 143
        end
        bodyScroll.CanvasSize = UDim2.new(0, 0, 0, bodyLayout.AbsoluteContentSize.Y + 4)

        local footer = create("Frame", card, {
            Name = "Footer",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 14, 1, -12),
            Size = UDim2.new(1, -28, 0, 28),
            ZIndex = 142,
        })
        create("UIListLayout", footer, {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        })
        for i, opt in ipairs(entry.buttons or { { text = "Close", style = "primary" } }) do
            local style = tostring(opt.style or "neutral"):lower()
            local bg = style == "primary" and self.Theme.ModernAccent
                or style == "danger" and Color3.fromRGB(190, 62, 62)
                or self.Theme.LightContrast
            local btn = create("TextButton", footer, {
                Size = UDim2.new(0, 88, 1, 0),
                BackgroundColor3 = bg,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Font = Enum.Font.GothamSemibold,
                Text = tostring(opt.text or "OK"),
                TextColor3 = self.Theme.TextColor,
                TextSize = 11,
                LayoutOrder = i,
                ZIndex = 143,
            })
            create("UICorner", btn, { CornerRadius = UDim.new(0, 4) })
            self:_connect(btn.Activated, function()
                dismissEntry(entry.id)
                if type(opt.callback) == "function" then safeCall(opt.callback) end
            end)
        end
    end

    if entry.dismissable ~= false then
        self._modalBgConn = self:_connect(backdrop.Activated, function()
            dismissEntry(entry.id)
        end)
        self._modalEscConn = self:_connect(UserInputService.InputBegan, function(inp)
            if inp.UserInputType == Enum.UserInputType.Keyboard and inp.KeyCode == Enum.KeyCode.Escape then
                dismissEntry(entry.id)
            end
        end)
    end
end

function UI:Confirm(title, message, callback)
    if self._destroyed or not self._gui then return nil end
    self._modalQueue = self._modalQueue or {}
    self._modalSeq = (self._modalSeq or 0) + 1
    local id = self._modalSeq
    table.insert(self._modalQueue, {
        id = id,
        kind = "Confirm",
        title = tostring(title or "Confirm"),
        message = tostring(message or "Are you sure?"),
        callback = callback,
        dismissable = false,
    })
    if not self._activeModalId then
        self._activeModalId = id
    end
    self:_renderActiveModal()
    return {
        Close = function()
            for i = #self._modalQueue, 1, -1 do
                if self._modalQueue[i].id == id then table.remove(self._modalQueue, i) break end
            end
            if self._activeModalId == id then self._activeModalId = self._modalQueue[1] and self._modalQueue[1].id or nil end
            self:_renderActiveModal()
        end,
        Instance = self._modalBackdrop,
    }
end

local function serializable(value)
    if typeof(value) == "Color3" then
        return { __venyxType = "Color3", r = value.R, g = value.G, b = value.B }
    elseif typeof(value) == "EnumItem" then
        return { __venyxType = "EnumItem", enum = tostring(value.EnumType), name = value.Name }
    elseif type(value) == "table" then
        local copy = {}
        for key, item in pairs(value) do copy[key] = serializable(item) end
        return copy
    end
    return value
end

local function restoreSerializable(value)
    if type(value) ~= "table" then return value end
    if value.__venyxType == "Color3" then
        return Color3.new(value.r or 1, value.g or 1, value.b or 1)
    elseif value.__venyxType == "EnumItem" and type(value.name) == "string" then
        local enumKind = tostring(value.enum or "")
        if enumKind == "KeyCode" or enumKind == "Enum.KeyCode" then
            local ok, item = pcall(function() return Enum.KeyCode[value.name] end)
            if ok and item then return item end
        elseif enumKind == "UserInputType" or enumKind == "Enum.UserInputType" then
            local ok, item = pcall(function() return Enum.UserInputType[value.name] end)
            if ok and item then return item end
        end
        return nil
    end
    local copy = {}
    for key, item in pairs(value) do copy[key] = restoreSerializable(item) end
    return copy
end

-- [OPT:SCALE] Headless State store decoupled from UI Instances (safe for lazy tabs).
function UI:_scheduleAutoSave()
    if not self._autoSave or self._destroyed or self._importingConfig then return end
    local _, cfgPath = self:GetConfigPath(self._configFileName or "VenyxConfig", self._configFolder)
    self:SaveConfigDebounced(cfgPath, 0.4)
end

-- [A3/A4] Single unified path when user changes any control value (updates _state, notifies listeners, schedules autoSave).
function UI:_onControlUserChanged(key, value)
    if self._destroyed or self._importingConfig then return end
    local k = tostring(key or "")
    if k ~= "" then
        self._state[k] = value
        local listeners = self._stateListeners[k]
        if listeners then
            for cb in pairs(listeners) do safeFire(cb, value) end
        end
    end
    self:_scheduleAutoSave()
end

function UI:SetState(flag, value, silent)
    local key = tostring(flag or "")
    if key == "" then return self end
    self._state[key] = value
    self._inSetState = self._inSetState or {}
    if not self._inSetState[key] then
        self._inSetState[key] = true
        local handle = self._controls[key]
        if handle and not handle._destroyed and type(handle.Set) == "function" then
            pcall(function() handle:Set(value, true) end)
        end
        self._inSetState[key] = nil
    end
    if not silent then
        local listeners = self._stateListeners[key]
        if listeners then
            for cb in pairs(listeners) do
                safeFire(cb, value)
            end
        end
        self:_scheduleAutoSave()
    end
    return self
end

function UI:GetState(flag, fallback)
    local key = tostring(flag or "")
    local val = self._state[key]
    if val ~= nil then return val end
    local handle = self._controls[key]
    if handle and not handle._destroyed and type(handle.Get) == "function" then
        local ok, got = pcall(function() return handle:Get() end)
        if ok and got ~= nil then return got end
    end
    return fallback
end

function UI:OnStateChanged(flag, callback)
    local key = tostring(flag or "")
    if key == "" or type(callback) ~= "function" then return function() end end
    local bucket = self._stateListeners[key]
    if not bucket then
        bucket = {}
        self._stateListeners[key] = bucket
    end
    bucket[callback] = true
    return function()
        bucket[callback] = nil
    end
end

local NON_CONFIG_TYPES = {
    Label = true, Paragraph = true, Separator = true, Button = true,
    Stat = true, Badge = true, Console = true, VirtualList = true, HoldButton = true,
}
local function isConfigurableHandle(handle)
    return handle and not handle._destroyed
        and not handle._isSettingsControl
        and not NON_CONFIG_TYPES[handle._type]
end

function UI:ExportConfig()
    local output = { Library = "VenyxModded", Version = self.Version or Venyx.Version, Controls = {}, Sections = {}, PinnedTabs = {}, PinnedControls = {} }
    for _, p in ipairs(self.pages) do
        if not p._parentPage and p._pinned then
            output.PinnedTabs[#output.PinnedTabs + 1] = tostring(p.title)
        end
    end
    for key, handle in pairs(self._controls) do
        if handle and not handle._destroyed and handle._pinned then
            output.PinnedControls[#output.PinnedControls + 1] = tostring(key)
        end
    end
    for _, page in ipairs(self.pages) do
        for _, sec in ipairs(page.sections) do
            if sec._collapsible then
                output.Sections[tostring(page.title) .. "::" .. tostring(sec.title)] = sec._collapsed == true
            end
        end
    end
    -- Preserve pending config for unbuilt lazy tabs.
    for key, value in pairs(self._pendingConfig) do
        output.Controls[key] = serializable(value)
    end
    for key, handle in pairs(self._controls) do
        if isConfigurableHandle(handle) and type(handle.Get) == "function" then
            local ok, value = pcall(function() return handle:Get() end)
            if ok then output.Controls[key] = serializable(value) end
        end
    end
    return output
end

function UI:ImportConfig(config)
    if type(config) ~= "table" or type(config.Controls) ~= "table" then
        return false, "Invalid config format"
    end
    local prevImporting = self._importingConfig
    self._importingConfig = true
    local count = 0
    local okImport, errImport = pcall(function()
        for key, value in pairs(config.Controls) do
            local restored = restoreSerializable(value)
            if restored ~= nil or value == nil then
                local handle = self._controls[key]
                if handle then
                    if isConfigurableHandle(handle) and type(handle.Set) == "function" then
                        local defVal = handle._defaultValue
                        local typeOk = (defVal == nil) or (type(defVal) == "table") or (typeof(restored) == typeof(defVal))
                        if typeOk then
                            local ok = pcall(function() handle:Set(restored, false) end)
                            if ok then
                                self._state[key] = restored
                                self._pendingConfig[key] = nil
                                count = count + 1
                            end
                        end
                    end
                else
                    -- [OPT:SCALE] Queue unloaded lazy-tab flags in _pendingConfig & _state.
                    self._pendingConfig[key] = restored
                    self._state[key] = restored
                end
            end
        end
    end)
    if not okImport then
        self._importingConfig = prevImporting
        return false, tostring(errImport)
    end
    if type(config.Sections) == "table" then
        for _, page in ipairs(self.pages) do
            for _, sec in ipairs(page.sections) do
                local sk = tostring(page.title) .. "::" .. tostring(sec.title)
                if sec._collapsible and config.Sections[sk] ~= nil then
                    sec:SetCollapsed(config.Sections[sk] == true)
                end
            end
        end
    end
    if type(config.PinnedTabs) == "table" then
        local pinSet = {}
        for _, name in ipairs(config.PinnedTabs) do pinSet[tostring(name)] = true end
        for _, p in ipairs(self.pages) do
            if not p._parentPage and p.SetPinned then p:SetPinned(pinSet[tostring(p.title)] == true) end
        end
    end
    if type(config.PinnedControls) == "table" then
        local ctrlSet = {}
        for _, key in ipairs(config.PinnedControls) do ctrlSet[tostring(key)] = true end
        for key, handle in pairs(self._controls) do
            if handle and not handle._destroyed and handle.SetPinned then
                handle:SetPinned(ctrlSet[tostring(key)] == true)
            end
        end
    end
    self._importingConfig = prevImporting
    return true, count
end

-- [OPT:CPU][OPT:IO] Skips redundant disk writes when serialized JSON is unchanged.
function UI:SaveConfig(fileName, force)
    local writer = writefile
    if type(writer) ~= "function" then return false, "writefile is not available in this environment" end
    local okEncode, encoded = pcall(function()
        return HttpService:JSONEncode(self:ExportConfig())
    end)
    if not okEncode then return false, tostring(encoded) end
    if not force and encoded == self._lastSavedJson then return true, "unchanged" end
    local targetPath = fileName
    if targetPath == nil or targetPath == "" then
        local _, cfgPath = self:GetConfigPath(self._configFileName or "VenyxConfig", self._configFolder)
        targetPath = cfgPath
    end
    targetPath = tostring(targetPath)
    if type(makefolder) == "function" then
        local normalized = targetPath:gsub("\\", "/")
        local folderPath = normalized:match("^(.*)/[^/]+$")
        if folderPath and folderPath ~= "" then
            local acc = ""
            for part in folderPath:gmatch("[^/]+") do
                acc = acc == "" and part or (acc .. "/" .. part)
                local exists = false
                if type(isfolder) == "function" then
                    local okCheck, resCheck = pcall(isfolder, acc)
                    exists = okCheck and resCheck == true
                end
                if not exists then pcall(makefolder, acc) end
            end
        end
    end
    -- [OPT:UX] Anti-Lost-Config: keep a .bak backup before overwriting existing config JSON
    if type(readfile) == "function" and type(isfile) == "function" then
        local okEx, exists = pcall(isfile, targetPath)
        if okEx and exists then
            local okPrev, prevContent = pcall(readfile, targetPath)
            if okPrev and type(prevContent) == "string" and prevContent ~= "" then
                local okBak = pcall(writer, targetPath .. ".bak", prevContent)
                if okBak then self._lastBackupTime = os.date("%H:%M:%S") end
            end
        end
    end
    local okWrite, result = pcall(writer, targetPath, encoded)
    if not okWrite then return false, tostring(result) end
    self._lastSavedJson = encoded
    self._lastSavedTime = os.date("%H:%M:%S")
    return true
end

-- [OPT:CPU][OPT:IO] Debounced SaveConfig so rapid Slider/ColorPicker drags write only once.
function UI:SaveConfigDebounced(fileName, delaySeconds)
    self._saveDebounceToken = (self._saveDebounceToken or 0) + 1
    local token = self._saveDebounceToken
    local waitTime = tonumber(delaySeconds) or 0.4
    task.delay(waitTime, function()
        if self._destroyed or token ~= self._saveDebounceToken then return end
        self:SaveConfig(fileName)
    end)
    return true
end

function UI:LoadConfig(fileName)
    local reader = readfile
    if type(reader) ~= "function" then return false, "readfile is not available in this environment" end
    local targetPath = fileName
    if targetPath == nil or targetPath == "" then
        local _, cfgPath = self:GetConfigPath(self._configFileName or "VenyxConfig", self._configFolder)
        targetPath = cfgPath
    end
    local p = tostring(targetPath)
    local okRead, content = pcall(reader, p)
    local okDecode, config = false, nil
    if okRead and type(content) == "string" then
        okDecode, config = pcall(function() return HttpService:JSONDecode(content) end)
    end
    -- [OPT:UX] Anti-Lost-Config: auto-recover from .bak if main file is missing or corrupted
    if not okDecode then
        local bakPath = p .. ".bak"
        local okBakRead, bakContent = pcall(reader, bakPath)
        if okBakRead and type(bakContent) == "string" then
            local okBakDec, bakCfg = pcall(function() return HttpService:JSONDecode(bakContent) end)
            if okBakDec and type(bakCfg) == "table" then
                self:Toast({ title = "Config Recovered", subtitle = "Restored from backup (.bak).", duration = 2.5 })
                return self:ImportConfig(bakCfg)
            end
        end
        return false, okRead and tostring(config) or tostring(content)
    end
    return self:ImportConfig(config)
end

function UI:LoadConfigFromJsonOrUrl(input)
    local raw = tostring(input or ""):match("^%s*(.-)%s*$") or ""
    if raw == "" then return false, "Empty JSON / URL" end
    local jsonText = raw
    if raw:match("^https?://") then
        local okHttp, body = pcall(function() return game:HttpGet(raw) end)
        if not okHttp or type(body) ~= "string" or #body == 0 then
            return false, "Failed to download JSON from URL"
        end
        jsonText = body
    end
    local okDec, decoded = pcall(function() return HttpService:JSONDecode(jsonText) end)
    if not okDec or type(decoded) ~= "table" then
        return false, "Invalid JSON config"
    end
    return self:ImportConfig(decoded)
end

function UI:_ensureResizeHandles()
    if self._resizeHandlesReady or not self._main or not self._main.Parent then return end
    self._resizeHandlesReady = true
    local main = self._main
    local minW, minH = 380, 260
    local holder = create("Folder", main, { Name = "WuanyxResizeHandles" })
    self._resizeHandles = {}

    local function makeDragHandle(name, size, pos, anchor, allowX, allowY, isCorner)
        local h = create("TextButton", main, {
            Name = name,
            AnchorPoint = anchor,
            Position = pos,
            Size = size,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = isCorner and 0.65 or 0.9,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            Visible = false,
            ZIndex = 40,
        })
        if isCorner then
            create("UICorner", h, { CornerRadius = UDim.new(0, 3) })
        end
        self:_connect(h.MouseEnter, function()
            if self._resizeMode then h.BackgroundTransparency = isCorner and 0.25 or 0.65 end
        end)
        self:_connect(h.MouseLeave, function()
            if self._resizeMode then h.BackgroundTransparency = isCorner and 0.65 or 0.9 end
        end)

        local dragging = false
        local dragInput = nil
        local startMouse = nil
        local startSize = nil

        self:_connect(h.InputBegan, function(inp)
            if not self._resizeMode then return end
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragInput = inp
                startMouse = inp.Position
                startSize = Vector2.new(main.Size.X.Offset, main.Size.Y.Offset)
                if startSize.X <= 0 then startSize = main.AbsoluteSize end
            end
        end)
        self:_connect(UserInputService.InputChanged, function(inp)
            if not dragging or not startMouse or not startSize then return end
            if inp.UserInputType == Enum.UserInputType.MouseMovement or inp == dragInput then
                local sc = (self._scale and self._scale.Scale > 0) and self._scale.Scale or 1
                local cam = Workspace.CurrentCamera
                local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
                local maxW = math.max(minW, math.floor((vp.X - 16) / sc))
                local maxH = math.max(minH, math.floor((vp.Y - 16) / sc))
                local dx = (inp.Position.X - startMouse.X) / sc
                local dy = (inp.Position.Y - startMouse.Y) / sc
                local nextW = allowX and math.clamp(math.floor(startSize.X + dx + 0.5), minW, maxW) or startSize.X
                local nextH = allowY and math.clamp(math.floor(startSize.Y + dy + 0.5), minH, maxH) or startSize.Y
                main.Size = UDim2.new(0, nextW, 0, nextH)
                self._baseSize = Vector2.new(nextW, nextH)
                if self._antiOffscreen and self.ClampToViewport then
                    self:ClampToViewport()
                end
            end
        end)
        self:_connect(UserInputService.InputEnded, function(inp)
            if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp == dragInput) then
                dragging = false
                dragInput = nil
            end
        end)
        table.insert(self._resizeHandles, h)
        return h
    end

    makeDragHandle("ResizeRight", UDim2.new(0, 6, 1, -22), UDim2.new(1, 0, 0, 8), Vector2.new(1, 0), true, false, false)
    makeDragHandle("ResizeBottom", UDim2.new(1, -22, 0, 6), UDim2.new(0, 8, 1, 0), Vector2.new(0, 1), false, true, false)
    makeDragHandle("ResizeCorner", UDim2.new(0, 14, 0, 14), UDim2.new(1, -1, 1, -1), Vector2.new(1, 1), true, true, true)
    holder:Destroy()
end

function UI:SetResizeMode(enabled)
    self._resizeMode = enabled == true
    if self._resizeMode then
        self:_ensureResizeHandles()
    end
    if type(self._resizeHandles) == "table" then
        for _, h in ipairs(self._resizeHandles) do
            if h and h.Parent then h.Visible = self._resizeMode end
        end
    end
    return self._resizeMode
end

function UI:ResetWindowSize()
    if self._main and self._main.Parent then
        self._main.Size = UDim2.new(0, 511, 0, 428)
        self._baseSize = Vector2.new(511, 428)
        if self.ClampToViewport then self:ClampToViewport() end
    end
    return self
end

-- [OPT:UX] Quick Settings: sidebar trigger above Player Card + right-hand side preset panel
function UI:_getQuickPresetPath()
    local folder = tostring(self._configFolder or "WuanyxUI")
    return folder, folder .. "/quick_presets.json"
end

function UI:_loadQuickPresets()
    if self._quickPresetsLoaded then return end
    self._quickPresetsLoaded = true
    self._quickPresets = self._quickPresets or {}
    self._quickActiveSnapshots = self._quickActiveSnapshots or {}
    self._quickActiveState = self._quickActiveState or {}
    if type(readfile) ~= "function" then return end
    local _, p = self:_getQuickPresetPath()
    local okR, raw = pcall(readfile, p)
    if okR and type(raw) == "string" and #raw > 0 then
        local okD, dec = pcall(function() return HttpService:JSONDecode(raw) end)
        if okD and type(dec) == "table" then
            self._quickPresets = dec
        end
    end
end

function UI:_saveQuickPresets()
    if type(writefile) ~= "function" then return false end
    local folder, p = self:_getQuickPresetPath()
    if type(isfolder) == "function" and type(makefolder) == "function" then
        pcall(function()
            if not isfolder(folder) then makefolder(folder) end
        end)
    end
    local okE, enc = pcall(function() return HttpService:JSONEncode(self._quickPresets or {}) end)
    if not okE then return false end
    return pcall(writefile, p, enc)
end

function UI:_buildQuickSettingsButton()
    if self._quickBtn and self._quickBtn.Parent then return self._quickBtn end
    if not self._navRoot then return nil end
    local yOff = (self._profileCard and self._profileCard.Parent) and -64 or -4
    local WHITE_BG = Color3.fromRGB(255, 255, 255)
    local HOVER_BG = Color3.fromRGB(230, 234, 240)
    local OPEN_BG  = Color3.fromRGB(214, 220, 230)
    local BLACK_FG = Color3.fromRGB(16, 16, 18)

    local qBtn = create("TextButton", self._navRoot, {
        Name = "QuickSettingsBtn",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 4, 1, yOff),
        Size = UDim2.new(1, -8, 0, 28),
        BackgroundColor3 = WHITE_BG,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        ZIndex = 5,
    })
    create("UICorner", qBtn, { CornerRadius = UDim.new(0, 4) })

    local qIconHolder = create("Frame", qBtn, {
        Name = "IconHolder",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 9, 0.5, 0),
        Size = UDim2.new(0, 14, 0, 14),
        BackgroundTransparency = 1,
        ZIndex = 6,
    })
    createIconVisual(qIconHolder, "zap", "•", 13, BLACK_FG, 0, 7, "QuickIcon")

    local qLbl = makeText(qBtn, "Quick Settings", 11, BLACK_FG, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    qLbl.Position = UDim2.new(0, 27, 0, 0)
    qLbl.Size = UDim2.new(1, -48, 1, 0)
    qLbl.TextTruncate = Enum.TextTruncate.AtEnd
    qLbl.TextTransparency = 0
    qLbl.ZIndex = 6

    local qArrowHolder = create("Frame", qBtn, {
        Name = "ArrowHolder",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -7, 0.5, 0),
        Size = UDim2.new(0, 12, 0, 12),
        BackgroundTransparency = 1,
        ZIndex = 6,
    })
    local qArrow, qArrowIsImg = createIconVisual(qArrowHolder, "chevron-right", ">", 12, BLACK_FG, 0.35, 7, "QuickArrow")

    self:_connect(qBtn.MouseEnter, function()
        tween(qBtn, 0.12, { BackgroundColor3 = HOVER_BG }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        tween(qArrow, 0.12, { [qArrowIsImg and "ImageTransparency" or "TextTransparency"] = 0 }, nil, nil, self)
    end)
    self:_connect(qBtn.MouseLeave, function()
        tween(qBtn, 0.14, { BackgroundColor3 = self._quickOpen and OPEN_BG or WHITE_BG }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        tween(qArrow, 0.14, { [qArrowIsImg and "ImageTransparency" or "TextTransparency"] = self._quickOpen and 0 or 0.35 }, nil, nil, self)
    end)
    self:_connect(qBtn.MouseButton1Down, function()
        tween(qBtn, 0.08, { Size = UDim2.new(1, -12, 0, 26), Position = UDim2.new(0, 6, 1, yOff - 1) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
    end)
    self:_connect(qBtn.MouseButton1Up, function()
        tween(qBtn, 0.14, { Size = UDim2.new(1, -8, 0, 28), Position = UDim2.new(0, 4, 1, yOff) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, self)
    end)
    self:_connect(qBtn.Activated, function()
        self:_playClickSound()
        self:ToggleQuickSettings()
    end)
    self._quickBtn = qBtn
    return qBtn
end

local QUICK_SKIP_TYPES = {
    Label = true,
    Paragraph = true,
    Separator = true,
    Badge = true,
    Stat = true,
    Console = true,
    Button = true,
    HoldButton = true,
    VirtualList = true,
}

local function encodeQuickValue(v)
    local tv = typeof(v)
    if tv == "Instance" or tv == "function" or tv == "RBXScriptConnection" then
        return nil, false
    elseif tv == "Color3" then
        return { __type = "Color3", r = v.R, g = v.G, b = v.B }, true
    elseif tv == "EnumItem" then
        return { __type = "EnumItem", name = v.Name, enumType = tostring(v.EnumType) }, true
    elseif tv == "Vector2" then
        return { __type = "Vector2", x = v.X, y = v.Y }, true
    elseif tv == "table" then
        local out = {}
        for k, sub in pairs(v) do
            local encSub, okSub = encodeQuickValue(sub)
            if okSub then out[k] = encSub end
        end
        return out, true
    elseif tv == "boolean" or tv == "number" or tv == "string" then
        return v, true
    end
    return nil, false
end

function UI:_captureScopeValues(pageTitle, sectionSet, allInTab)
    local values = {}
    local actions = {}
    local count = 0
    local actionCount = 0
    local seen = {}
    local nowClock = os.clock()
    local function tryCapture(key, handle)
        if not handle or handle._destroyed or seen[handle] then return end
        if not key or not handle._section or not handle._section.page then return end
        local p = handle._section.page
        local sec = handle._section
        if tostring(p.title or "") ~= tostring(pageTitle or "") then return end
        local secMatchTitle = tostring(sec._parentSectionTitle or sec.title or "")
        local matchSec = allInTab or (sectionSet and sectionSet[secMatchTitle])
        if not matchSec then return end

        local hType = tostring(handle._type or "")
        if hType == "Button" or hType == "HoldButton" then
            if handle._lastPressedAt and (nowClock - handle._lastPressedAt) <= 10 then
                actions[key] = {
                    type = hType,
                    title = tostring((handle.Options and handle.Options.title) or key),
                    windowSec = 10,
                }
                seen[handle] = true
                actionCount += 1
            end
            return
        end

        if QUICK_SKIP_TYPES[hType] then return end
        if type(handle.Get) ~= "function" then return end
        local okG, v = pcall(handle.Get, handle)
        if not okG or v == nil then return end
        local enc, okEnc = encodeQuickValue(v)
        if okEnc then
            values[key] = enc
            seen[handle] = true
            count += 1
        end
    end

    for key, handle in pairs(self._controls or {}) do
        tryCapture(key, handle)
    end
    for _, p in ipairs(self.pages or {}) do
        if not p._isOverlay and tostring(p.title or "") == tostring(pageTitle or "") then
            for _, sec in ipairs(p.sections or {}) do
                for _, handle in ipairs(sec._handles or {}) do
                    tryCapture(handle.ConfigKey, handle)
                    if handle._gearSection and handle._gearSection._handles then
                        for _, gh in ipairs(handle._gearSection._handles) do
                            tryCapture(gh.ConfigKey, gh)
                        end
                    end
                end
            end
        end
    end
    return values, count, actions, actionCount
end

function UI:_decodeQuickVal(v)
    if type(v) == "table" then
        if v.__type == "Color3" then
            return Color3.new(v.r or 1, v.g or 1, v.b or 1)
        elseif v.__type == "EnumItem" then
            local enumGroup = Enum[v.enumType]
            if enumGroup and enumGroup[v.name] then return enumGroup[v.name] end
        elseif v.__type == "Vector2" then
            return Vector2.new(v.x or 0, v.y or 0)
        else
            local out = {}
            for k, sub in pairs(v) do
                out[k] = self:_decodeQuickVal(sub)
            end
            return out
        end
    end
    return v
end

function UI:_setQuickPresetActive(name, enabled, skipRefresh)
    self:_loadQuickPresets()
    local preset = self._quickPresets[name]
    if not preset then return false end
    local isOn = enabled == true
    if isOn then
        -- Automatically turn off mutually exclusive (conflicting) active presets
        local myConflicts = type(preset.conflicts) == "table" and preset.conflicts or nil
        local turnedOffAny = false
        for otherName, otherOn in pairs(self._quickActiveState or {}) do
            if otherOn and otherName ~= name then
                local otherP = self._quickPresets[otherName]
                local otherConflicts = otherP and type(otherP.conflicts) == "table" and otherP.conflicts or nil
                if (myConflicts and myConflicts[otherName] == true) or (otherConflicts and otherConflicts[name] == true) then
                    self:_setQuickPresetActive(otherName, false, true)
                    turnedOffAny = true
                end
            end
        end
        if turnedOffAny and skipRefresh and self._refreshQuickList then
            task.defer(function() if self._refreshQuickList then self._refreshQuickList() end end)
        end
        local snapshot = {}
        for key, savedVal in pairs(preset.values or {}) do
            local h = self._controls and self._controls[key]
            if h and not h._destroyed and type(h.Get) == "function" and type(h.Set) == "function" then
                local okG, cur = pcall(h.Get, h)
                if okG then
                    local encCur, okCur = encodeQuickValue(cur)
                    snapshot[key] = okCur and encCur or cur
                end
                pcall(h.Set, h, self:_decodeQuickVal(savedVal))
            end
        end
        local replayDelay = math.clamp(tonumber(preset.actionDelay) or 0, 0, 10)
        if preset.isSpecial == true and type(preset.recordedSteps) == "table" and #preset.recordedSteps > 0 then
            local stepsCopy = preset.recordedSteps
            task.spawn(function()
                for i, step in ipairs(stepsCopy) do
                    if self._destroyed or self._quickActiveState[name] ~= true then break end
                    local waitSec = replayDelay > 0 and (i > 1 and replayDelay or 0) or math.clamp(tonumber(step.delay) or 0, 0, 15)
                    if waitSec > 0 then task.wait(waitSec) end
                    if self._destroyed or self._quickActiveState[name] ~= true then break end
                    local h = self._controls and self._controls[step.key]
                    if h and not h._destroyed then
                        local ht = tostring(step.type or h._type or "")
                        if ht == "Button" or ht == "HoldButton" then
                            if type(h._callback) == "function" then
                                safeCall(h._callback)
                            end
                        elseif type(h.Set) == "function" and step.val ~= nil then
                            pcall(h.Set, h, self:_decodeQuickVal(step.val))
                        end
                    end
                end
            end)
        else
            for key, _ in pairs(preset.actions or {}) do
                local h = self._controls and self._controls[key]
                if h and not h._destroyed and type(h._callback) == "function" then
                    if replayDelay > 0 then
                        task.delay(replayDelay, function()
                            if not self._destroyed and not h._destroyed and type(h._callback) == "function" then
                                safeCall(h._callback)
                            end
                        end)
                    else
                        task.spawn(safeCall, h._callback)
                    end
                end
            end
        end
        self._quickActiveSnapshots[name] = snapshot
        self._quickActiveState[name] = true
    else
        local snap = self._quickActiveSnapshots[name]
        for key, _ in pairs(preset.values or {}) do
            local h = self._controls and self._controls[key]
            if h and not h._destroyed and type(h.Set) == "function" then
                if h._type == "Boolean" then
                    pcall(h.Set, h, false)
                elseif snap and snap[key] ~= nil then
                    pcall(h.Set, h, self:_decodeQuickVal(snap[key]))
                end
            end
        end
        self._quickActiveSnapshots[name] = nil
        self._quickActiveState[name] = false
    end
    if not skipRefresh and self._refreshQuickList then self._refreshQuickList() end
    return true
end

function UI:_positionQuickPanel(slideOffsetX)
    local panel = self._quickPanel
    local main = self._main
    local gui = self._gui
    if not panel or not panel.Parent or not main or not main.Parent then return end
    local gPos = (gui and gui.AbsolutePosition) or Vector2.new(0, 0)
    local gSize = (gui and gui.AbsoluteSize) or (Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
    local sc = (self._scale and self._scale.Scale > 0) and self._scale.Scale or 1
    local mPos = main.AbsolutePosition - gPos
    local mSize = main.AbsoluteSize
    local panelW = 316
    local targetW = math.floor(panelW * sc)
    local targetH = math.floor(mSize.Y)
    local targetX = mPos.X + mSize.X + 8
    local flipped = false
    if targetX + targetW > gSize.X - 6 then
        targetX = math.max(6, mPos.X - targetW - 8)
        flipped = true
    end
    local targetY = math.floor(mPos.Y)
    local ox = (slideOffsetX or 0) * (flipped and -1 or 1)
    panel.AnchorPoint = Vector2.new(0, 0)
    panel.Position = UDim2.new(0, targetX + ox, 0, targetY)
    panel.Size = UDim2.new(0, targetW, 0, targetH)
    return targetX, targetY, targetW, targetH, flipped
end

function UI:_buildQuickSettingsPanel()
    if self._quickPanel and self._quickPanel.Parent then return self._quickPanel end
    self:_loadQuickPresets()
    self:_ensureGlobalKeybindDispatcher()
    if not self._gui then return nil end

    local panel = create("Frame", self._gui, {
        Name = "WuanyxQuickSettingsPanel",
        BackgroundColor3 = self.Theme.Background,
        BackgroundTransparency = 0.04,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 284, 0, 428),
        Visible = false,
        ClipsDescendants = true,
        ZIndex = 36,
    })
    create("UICorner", panel, { CornerRadius = UDim.new(0, 4) })
    applyHairlineStroke(panel, 0.86, SEMANTIC.Hairline)
    self:_bindTheme(panel, "BackgroundColor3", "Background")
    self._quickPanel = panel

    -- Header
    local header = create("Frame", panel, {
        Name = "Header",
        BackgroundColor3 = self.Theme.Accent,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 38),
        ZIndex = 37,
    })
    create("UICorner", header, { CornerRadius = UDim.new(0, 4) })
    -- Square off bottom corners of header so it joins cleanly with body
    local headerMask = create("Frame", header, {
        Name = "BottomMask",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 6),
        BackgroundColor3 = self.Theme.Accent,
        BorderSizePixel = 0,
        ZIndex = 37,
    })
    self:_bindTheme(header, "BackgroundColor3", "Accent")
    self:_bindTheme(headerMask, "BackgroundColor3", "Accent")

    local hIconHolder = create("Frame", header, {
        Name = "HeaderIcon",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 10, 0.5, 0),
        Size = UDim2.new(0, 14, 0, 14),
        BackgroundTransparency = 1,
        ZIndex = 38,
    })
    local hIcon, hIconIsImg = createIconVisual(hIconHolder, "zap", "•", 13, self.Theme.TextColor, 0.1, 39, "ZapIcon")
    self:_bindTheme(hIcon, hIconIsImg and "ImageColor3" or "TextColor3", "TextColor")

    local hTitle = makeText(header, "Quick Settings", 12, self.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    hTitle.Position = UDim2.new(0, 28, 0.5, 0)
    hTitle.AnchorPoint = Vector2.new(0, 0.5)
    hTitle.Size = UDim2.new(0, 102, 0, 18)
    hTitle.ZIndex = 38
    self:_bindTheme(hTitle, "TextColor3", "TextColor")

    local tabBadge = create("Frame", header, {
        Name = "ActiveTabBadge",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -56, 0.5, 0),
        Size = UDim2.new(0, 68, 0, 18),
        BackgroundColor3 = self.Theme.LightContrast,
        BorderSizePixel = 0,
        ZIndex = 38,
    })
    create("UICorner", tabBadge, { CornerRadius = UDim.new(0, 4) })
    self:_bindTheme(tabBadge, "BackgroundColor3", "LightContrast")

    local tabBadgeLbl = makeText(tabBadge, "Tab", 10, self.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Center)
    tabBadgeLbl.Position = UDim2.new(0, 6, 0, 0)
    tabBadgeLbl.Size = UDim2.new(1, -12, 1, 0)
    tabBadgeLbl.TextTruncate = Enum.TextTruncate.AtEnd
    tabBadgeLbl.ZIndex = 39
    self:_bindTheme(tabBadgeLbl, "TextColor3", "TextColor")

    local function updateLiveTabBadge(animate)
        local curTab = (self.focusedPage and not self.focusedPage._isOverlay) and tostring(self.focusedPage.title or "Tab") or "Tab"
        local changed = tabBadgeLbl.Text ~= curTab
        tabBadgeLbl.Text = curTab
        local okSz, sz = pcall(function()
            return TextService:GetTextSize(curTab, 9, Enum.Font.GothamSemibold, Vector2.new(140, 18))
        end)
        local w = math.clamp((okSz and math.ceil(sz.X) or 44) + 12, 34, 78)
        if animate and changed then
            tween(tabBadge, 0.18, { Size = UDim2.new(0, w, 0, 18), BackgroundTransparency = 0 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
            tabBadgeLbl.TextTransparency = 0.55
            tween(tabBadgeLbl, 0.2, { TextTransparency = 0 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        else
            tabBadge.Size = UDim2.new(0, w, 0, 18)
        end
    end

    local guideBtn = create("TextButton", header, {
        Name = "GuideQuick",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -30, 0.5, 0),
        Size = UDim2.new(0, 22, 0, 22),
        BackgroundColor3 = self.Theme.LightContrast,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        ZIndex = 38,
    })
    create("UICorner", guideBtn, { CornerRadius = UDim.new(0, 4) })
    local gIc, gIsImg = createIconVisual(guideBtn, "help-circle", "?", 13, self.Theme.TextColor, 0.25, 39, "GuideIcon")
    self:_bindTheme(guideBtn, "BackgroundColor3", "LightContrast")
    self:_connect(guideBtn.MouseEnter, function()
        tween(guideBtn, 0.12, { BackgroundTransparency = 0.25 }, nil, nil, self)
        tween(gIc, 0.12, { [gIsImg and "ImageTransparency" or "TextTransparency"] = 0 }, nil, nil, self)
    end)
    self:_connect(guideBtn.MouseLeave, function()
        tween(guideBtn, 0.14, { BackgroundTransparency = 1 }, nil, nil, self)
        tween(gIc, 0.14, { [gIsImg and "ImageTransparency" or "TextTransparency"] = 0.25 }, nil, nil, self)
    end)
    self:_connect(guideBtn.Activated, function()
        self:Popup({
            title = "Quick Settings • Guide",
            content = "1. Blue (+) creates a new preset and blocks duplicate names so nothing gets overwritten.\n2. Green (Save) updates an existing preset after confirmation.\n3. Tab & Sections dropdowns pick what to snapshot (live header badge tracks your current tab).\n4. Saves all controls (Toggle, Slider, Textbox, Dropdown, Color, Keybind) PLUS any Button or HoldButton pressed within the last 10 seconds.\n5. Green Toggle ON applies saved values & replays saved buttons; OFF turns toggles off and restores previous values.\n6. Stop All turns off every active preset at once.\n7. Keybinds: click [Set Key] on any preset card, or right-click any Toggle/Button/HoldButton to bind a hotkey (Backspace clears).",
            options = {
                { text = "Got it", style = "primary" },
            },
        })
    end)

    local closeBtn = create("TextButton", header, {
        Name = "CloseQuick",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -6, 0.5, 0),
        Size = UDim2.new(0, 22, 0, 22),
        BackgroundColor3 = self.Theme.LightContrast,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamBold,
        Text = "×",
        TextColor3 = self.Theme.TextColor,
        TextTransparency = 0.25,
        TextSize = 15,
        ZIndex = 38,
    })
    create("UICorner", closeBtn, { CornerRadius = UDim.new(0, 4) })
    self:_bindTheme(closeBtn, "TextColor3", "TextColor")
    self:_bindTheme(closeBtn, "BackgroundColor3", "LightContrast")
    self:_connect(closeBtn.MouseEnter, function()
        tween(closeBtn, 0.12, { BackgroundTransparency = 0.25, TextTransparency = 0 }, nil, nil, self)
    end)
    self:_connect(closeBtn.MouseLeave, function()
        tween(closeBtn, 0.14, { BackgroundTransparency = 1, TextTransparency = 0.25 }, nil, nil, self)
    end)
    self:_connect(closeBtn.Activated, function()
        self:SetQuickSettingsOpen(false)
    end)

    -- 3-Tab Segmented Bar: Presets | Special | Combos
    local qTabBar = create("Frame", panel, {
        Name = "QuickTabBar",
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 10, 0, 44),
        Size = UDim2.new(1, -20, 0, 24),
        ZIndex = 38,
    })
    create("UICorner", qTabBar, { CornerRadius = UDim.new(0, 4) })
    create("UIPadding", qTabBar, { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2), PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 2) })
    self:_bindTheme(qTabBar, "BackgroundColor3", "DarkContrast")

    local activeQuickTab = "Presets"
    local qTabButtons = {}

    local function makeQTabBtn(tabId, labelTxt, idx)
        local b = create("TextButton", qTabBar, {
            Name = "QTab_" .. tabId,
            Position = UDim2.new((idx - 1) / 3, 1, 0, 0),
            Size = UDim2.new(1 / 3, -2, 1, 0),
            BackgroundColor3 = (tabId == "Presets") and Color3.fromRGB(255, 255, 255) or self.Theme.DarkContrast,
            BackgroundTransparency = (tabId == "Presets") and 0 or 1,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Font = Enum.Font.GothamBold,
            Text = labelTxt,
            TextColor3 = (tabId == "Presets") and Color3.fromRGB(16, 16, 18) or self.Theme.TextColor,
            TextTransparency = (tabId == "Presets") and 0 or 0.4,
            TextSize = 10,
            ZIndex = 39,
        })
        create("UICorner", b, { CornerRadius = UDim.new(0, 3) })
        qTabButtons[tabId] = b
        return b
    end

    local qBtnPresets = makeQTabBtn("Presets", "Presets", 1)
    local qBtnSpecial = makeQTabBtn("Special", "Special", 2)
    local qBtnCombos  = makeQTabBtn("Combos",  "Combos",  3)

    -- Tab 1 Container: Presets (normal tab/section presets)
    local body = create("Frame", panel, {
        Name = "Body",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 74),
        Size = UDim2.new(1, -20, 1, -116),
        Visible = true,
        ZIndex = 37,
    })

    -- Tab 2 Container: Special Presets (cross-tab individual control picker)
    local specialBody = create("Frame", panel, {
        Name = "SpecialBody",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 74),
        Size = UDim2.new(1, -20, 1, -116),
        Visible = false,
        ZIndex = 37,
    })

    -- Tab 3 Container: Combo Keybinds (Presets + Special + Both)
    local combosBody = create("Frame", panel, {
        Name = "CombosBody",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 74),
        Size = UDim2.new(1, -20, 1, -116),
        Visible = false,
        ZIndex = 37,
    })

    -- Row 1: Preset Name TextBox + Blue (+) + Green (Save)  [Red delete removed per request]
    local row1 = create("Frame", body, {
        Name = "PresetActionRow",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 28),
        ZIndex = 37,
    })
    local nameBoxBg = create("Frame", row1, {
        Name = "NameBoxBg",
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -60, 0, 26),
        Position = UDim2.new(0, 0, 0, 1),
        ZIndex = 37,
    })
    create("UICorner", nameBoxBg, { CornerRadius = UDim.new(0, 4) })
    local nameStroke = applyHairlineStroke(nameBoxBg, 0.9, SEMANTIC.Hairline)
    self:_bindTheme(nameBoxBg, "BackgroundColor3", "DarkContrast")

    local nameBox = create("TextBox", nameBoxBg, {
        Name = "PresetNameInput",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8, 0, 0),
        Size = UDim2.new(1, -16, 1, 0),
        ClearTextOnFocus = false,
        Font = Enum.Font.Gotham,
        PlaceholderText = "Preset name...",
        PlaceholderColor3 = SEMANTIC.Placeholder,
        Text = "",
        TextColor3 = self.Theme.TextColor,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 38,
    })
    self:_bindTheme(nameBox, "TextColor3", "TextColor")
    self:_connect(nameBox.Focused, function()
        tween(nameStroke, 0.14, { Transparency = 0.45 }, nil, nil, self)
    end)
    self:_connect(nameBox.FocusLost, function()
        tween(nameStroke, 0.16, { Transparency = 0.9 }, nil, nil, self)
    end)

    local function makeSquareActionBtn(xOff, bgCol, hoverCol, lucideName, fallbackTxt)
        local b = create("TextButton", row1, {
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, xOff, 0, 1),
            Size = UDim2.new(0, 26, 0, 26),
            BackgroundColor3 = bgCol,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            ZIndex = 38,
        })
        create("UICorner", b, { CornerRadius = UDim.new(0, 4) })
        local ic, _ = createIconVisual(b, lucideName, fallbackTxt, 13, Color3.fromRGB(255, 255, 255), 0, 39, "Icon")
        self:_connect(b.MouseEnter, function()
            tween(b, 0.12, { BackgroundColor3 = hoverCol }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        end)
        self:_connect(b.MouseLeave, function()
            tween(b, 0.14, { BackgroundColor3 = bgCol, Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, xOff, 0, 1) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        end)
        self:_connect(b.MouseButton1Down, function()
            tween(b, 0.08, { Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(1, xOff - 1, 0, 2) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        end)
        self:_connect(b.MouseButton1Up, function()
            tween(b, 0.12, { Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, xOff, 0, 1) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, self)
        end)
        return b, ic
    end

    local addBtn = makeSquareActionBtn(-29, Color3.fromRGB(59, 130, 246), Color3.fromRGB(85, 150, 255), "plus", "+")
    local saveBtn = makeSquareActionBtn(0, Color3.fromRGB(34, 197, 94), Color3.fromRGB(56, 214, 114), "save", "S")

    -- State for 2 separate dropdowns: Tab selector + Section multi-selector
    local selectedTabTitle = (self.focusedPage and not self.focusedPage._isOverlay) and tostring(self.focusedPage.title or "") or ""
    local selectedSections = {}
    local allInTab = true
    local tabDropOpen = false
    local secDropOpen = false

    local function findPageByTitle(title)
        for _, p in ipairs(self.pages or {}) do
            if not p._isOverlay and tostring(p.title or "") == tostring(title or "") then
                return p
            end
        end
        if self.focusedPage and not self.focusedPage._isOverlay then
            return self.focusedPage
        end
        return nil
    end

    -- Helper for clean animated dropdown button
    local function makeDropdownTrigger(yPos, nameStr, iconName, fallbackIcon)
        local btn = create("TextButton", body, {
            Name = nameStr,
            Position = UDim2.new(0, 0, 0, yPos),
            Size = UDim2.new(1, 0, 0, 26),
            BackgroundColor3 = self.Theme.DarkContrast,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            ZIndex = 38,
        })
        create("UICorner", btn, { CornerRadius = UDim.new(0, 4) })
        applyHairlineStroke(btn, 0.9, SEMANTIC.Hairline)
        self:_bindTheme(btn, "BackgroundColor3", "DarkContrast")

        local icHolder = create("Frame", btn, {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 8, 0.5, 0),
            Size = UDim2.new(0, 12, 0, 12),
            BackgroundTransparency = 1,
            ZIndex = 39,
        })
        local leadIc, leadIsImg = createIconVisual(icHolder, iconName, fallbackIcon, 11, self.Theme.TextColor, 0.35, 39, "LeadIcon")
        self:_bindTheme(leadIc, leadIsImg and "ImageColor3" or "TextColor3", "TextColor")

        local lbl = makeText(btn, "", 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
        lbl.Position = UDim2.new(0, 24, 0, 0)
        lbl.Size = UDim2.new(1, -46, 1, 0)
        lbl.TextTruncate = Enum.TextTruncate.AtEnd
        lbl.ZIndex = 39
        self:_bindTheme(lbl, "TextColor3", "TextColor")

        local chev, _ = createIconVisual(btn, "chevron-down", "v", 12, self.Theme.TextColor, 0.25, 39, "Chevron")
        chev.AnchorPoint = Vector2.new(1, 0.5)
        chev.Position = UDim2.new(1, -8, 0.5, 0)

        self:_connect(btn.MouseEnter, function()
            tween(btn, 0.12, { BackgroundColor3 = self.Theme.LightContrast }, nil, nil, self)
        end)
        self:_connect(btn.MouseLeave, function()
            tween(btn, 0.14, { BackgroundColor3 = self.Theme.DarkContrast }, nil, nil, self)
        end)
        return btn, lbl, chev
    end

    local function makeDropdownList(yPos, nameStr, zBase)
        local list = create("ScrollingFrame", body, {
            Name = nameStr,
            Active = true,
            Position = UDim2.new(0, 0, 0, yPos),
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundColor3 = self.Theme.DarkContrast,
            BorderSizePixel = 0,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 2,
            Visible = false,
            ClipsDescendants = true,
            ZIndex = zBase,
        })
        create("UICorner", list, { CornerRadius = UDim.new(0, 4) })
        applyHairlineStroke(list, 0.86, SEMANTIC.Hairline)
        create("UIPadding", list, {
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 4),
            PaddingLeft = UDim.new(0, 4),
            PaddingRight = UDim.new(0, 4),
        })
        create("UIListLayout", list, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) })
        self:_bindTheme(list, "BackgroundColor3", "DarkContrast")
        return list
    end

    -- Dropdown 1: TAB
    local tabDropBtn, tabDropLbl, tabChev = makeDropdownTrigger(35, "TabDropBtn", "folder", "T")
    local tabList = makeDropdownList(64, "TabList", 46)

    -- Dropdown 2: SECTIONS (Multi-Select)
    local secDropBtn, secDropLbl, secChev = makeDropdownTrigger(67, "SectionDropBtn", "layers", "S")
    local secList = makeDropdownList(96, "SectionList", 45)

    local function setTabDropOpen(state)
        tabDropOpen = state == true
        tween(tabChev, 0.18, { Rotation = tabDropOpen and 180 or 0 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        if tabDropOpen then
            tabList.Visible = true
            tween(tabList, 0.2, { Size = UDim2.new(1, 0, 0, 108) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        else
            tween(tabList, 0.16, { Size = UDim2.new(1, 0, 0, 0) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
            task.delay(0.17, function()
                if not tabDropOpen and tabList and tabList.Parent then tabList.Visible = false end
            end)
        end
    end

    local function setSecDropOpen(state)
        secDropOpen = state == true
        tween(secChev, 0.18, { Rotation = secDropOpen and 180 or 0 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        if secDropOpen then
            secList.Visible = true
            tween(secList, 0.2, { Size = UDim2.new(1, 0, 0, 118) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        else
            tween(secList, 0.16, { Size = UDim2.new(1, 0, 0, 0) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
            task.delay(0.17, function()
                if not secDropOpen and secList and secList.Parent then secList.Visible = false end
            end)
        end
    end

    local function updateScopeLabels()
        updateLiveTabBadge(false)
        local p = findPageByTitle(selectedTabTitle)
        if p then
            selectedTabTitle = tostring(p.title or "Tab")
        end
        tabDropLbl.Text = "Tab: " .. (selectedTabTitle ~= "" and selectedTabTitle or "Select...")
        if allInTab then
            secDropLbl.Text = "Sections: All in Tab"
        else
            local cnt = 0
            for _, v in pairs(selectedSections) do if v then cnt += 1 end end
            secDropLbl.Text = string.format("Sections: %d selected", cnt)
        end
    end

    local function rebuildTabList()
        for _, ch in ipairs(tabList:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        local order = 0
        for _, p in ipairs(self.pages or {}) do
            if not p._isOverlay then
                order += 1
                local pTitle = tostring(p.title or ("Tab " .. order))
                local isSel = (pTitle == selectedTabTitle)
                local row = create("TextButton", tabList, {
                    Size = UDim2.new(1, -2, 0, 22),
                    BackgroundColor3 = isSel and self.Theme.LightContrast or self.Theme.Background,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Text = "",
                    LayoutOrder = order,
                    ZIndex = 47,
                })
                create("UICorner", row, { CornerRadius = UDim.new(0, 3) })
                local dot = create("Frame", row, {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 7, 0.5, 0),
                    Size = UDim2.new(0, 5, 0, 5),
                    BackgroundColor3 = isSel and Color3.fromRGB(59, 130, 246) or self.Theme.TextColor,
                    BackgroundTransparency = isSel and 0 or 0.72,
                    BorderSizePixel = 0,
                    ZIndex = 48,
                })
                create("UICorner", dot, { CornerRadius = UDim.new(1, 0) })
                local rLbl = makeText(row, pTitle, 10, self.Theme.TextColor, isSel and Enum.Font.GothamSemibold or Enum.Font.Gotham, Enum.TextXAlignment.Left)
                rLbl.Position = UDim2.new(0, 18, 0, 0)
                rLbl.Size = UDim2.new(1, -24, 1, 0)
                rLbl.TextTruncate = Enum.TextTruncate.AtEnd
                rLbl.ZIndex = 48
                self:_connect(row.MouseEnter, function()
                    if not isSel then tween(row, 0.1, { BackgroundColor3 = self.Theme.LightContrast }, nil, nil, self) end
                end)
                self:_connect(row.MouseLeave, function()
                    if not isSel then tween(row, 0.12, { BackgroundColor3 = self.Theme.Background }, nil, nil, self) end
                end)
                self:_connect(row.Activated, function()
                    selectedTabTitle = pTitle
                    allInTab = true
                    table.clear(selectedSections)
                    updateScopeLabels()
                    rebuildTabList()
                    setTabDropOpen(false)
                end)
            end
        end
    end

    local function rebuildSecList()
        for _, ch in ipairs(secList:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        local curPage = findPageByTitle(selectedTabTitle)
        if not curPage then return end
        local function addSecRow(labelTxt, checked, onClick, order)
            local r = create("TextButton", secList, {
                Size = UDim2.new(1, -2, 0, 22),
                BackgroundColor3 = checked and self.Theme.LightContrast or self.Theme.Background,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "",
                LayoutOrder = order,
                ZIndex = 46,
            })
            create("UICorner", r, { CornerRadius = UDim.new(0, 3) })
            local box = create("Frame", r, {
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 6, 0.5, 0),
                Size = UDim2.new(0, 12, 0, 12),
                BackgroundColor3 = checked and Color3.fromRGB(59, 130, 246) or self.Theme.DarkContrast,
                BorderSizePixel = 0,
                ZIndex = 47,
            })
            create("UICorner", box, { CornerRadius = UDim.new(0, 3) })
            if checked then
                local ck = makeText(box, "✓", 10, Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, Enum.TextXAlignment.Center)
                ck.Size = UDim2.fromScale(1, 1)
                ck.ZIndex = 48
            end
            local rl = makeText(r, tostring(labelTxt), 10, self.Theme.TextColor, checked and Enum.Font.GothamSemibold or Enum.Font.Gotham, Enum.TextXAlignment.Left)
            rl.Position = UDim2.new(0, 24, 0, 0)
            rl.Size = UDim2.new(1, -30, 1, 0)
            rl.TextTruncate = Enum.TextTruncate.AtEnd
            rl.ZIndex = 47
            self:_connect(r.MouseEnter, function()
                if not checked then tween(r, 0.1, { BackgroundColor3 = self.Theme.LightContrast }, nil, nil, self) end
            end)
            self:_connect(r.MouseLeave, function()
                if not checked then tween(r, 0.12, { BackgroundColor3 = self.Theme.Background }, nil, nil, self) end
            end)
            self:_connect(r.Activated, onClick)
        end
        addSecRow("All Sections in " .. tostring(curPage.title or ""), allInTab, function()
            allInTab = not allInTab
            if allInTab then table.clear(selectedSections) end
            updateScopeLabels()
            rebuildSecList()
        end, 1)
        for idx, sec in ipairs(curPage.sections or {}) do
            local st = tostring(sec.title or ("Section " .. idx))
            addSecRow(st, (not allInTab) and selectedSections[st] == true, function()
                allInTab = false
                selectedSections[st] = not selectedSections[st]
                updateScopeLabels()
                rebuildSecList()
            end, idx + 1)
        end
    end

    self:_connect(tabDropBtn.Activated, function()
        if secDropOpen then setSecDropOpen(false) end
        if not tabDropOpen then rebuildTabList() end
        setTabDropOpen(not tabDropOpen)
    end)
    self:_connect(secDropBtn.Activated, function()
        if tabDropOpen then setTabDropOpen(false) end
        if not secDropOpen then rebuildSecList() end
        setSecDropOpen(not secDropOpen)
    end)

    -- Real-time tab change listener (called from UI:SelectPage)
    self._onQuickTabChanged = function()
        updateLiveTabBadge(true)
        if self.focusedPage and not self.focusedPage._isOverlay then
            local liveTitle = tostring(self.focusedPage.title or "")
            if selectedTabTitle ~= liveTitle then
                selectedTabTitle = liveTitle
                allInTab = true
                table.clear(selectedSections)
                updateScopeLabels()
                if tabDropOpen then rebuildTabList() end
                if secDropOpen then rebuildSecList() end
            end
        end
    end

    -- Saved Presets Header + Search Bar + Scrollable List
    local listLbl = makeText(body, "SAVED PRESETS", 10, self.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    listLbl.Position = UDim2.new(0, 2, 0, 101)
    listLbl.Size = UDim2.new(1, -4, 0, 14)
    listLbl.TextTransparency = 0.45
    listLbl.ZIndex = 37
    self:_bindTheme(listLbl, "TextColor3", "TextColor")

    local searchBg = create("Frame", body, {
        Name = "PresetSearchBg",
        Position = UDim2.new(0, 0, 0, 118),
        Size = UDim2.new(1, 0, 0, 22),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        ZIndex = 37,
    })
    create("UICorner", searchBg, { CornerRadius = UDim.new(0, 4) })
    local searchStroke = applyHairlineStroke(searchBg, 0.92, SEMANTIC.Hairline)
    self:_bindTheme(searchBg, "BackgroundColor3", "DarkContrast")
    local sIcH = create("Frame", searchBg, {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 7, 0.5, 0),
        Size = UDim2.new(0, 11, 0, 11),
        BackgroundTransparency = 1,
        ZIndex = 38,
    })
    createIconVisual(sIcH, "search", "Q", 10, self.Theme.TextColor, 0.45, 39, "SearchIcon")
    local searchBox = create("TextBox", searchBg, {
        Name = "PresetSearchInput",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 22, 0, 0),
        Size = UDim2.new(1, -28, 1, 0),
        ClearTextOnFocus = false,
        Font = Enum.Font.Gotham,
        PlaceholderText = "Search presets...",
        PlaceholderColor3 = SEMANTIC.Placeholder,
        Text = "",
        TextColor3 = self.Theme.TextColor,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 38,
    })
    self:_bindTheme(searchBox, "TextColor3", "TextColor")
    self:_connect(searchBox.Focused, function() tween(searchStroke, 0.14, { Transparency = 0.5 }, nil, nil, self) end)
    self:_connect(searchBox.FocusLost, function() tween(searchStroke, 0.16, { Transparency = 0.92 }, nil, nil, self) end)

    local presetScroll = create("ScrollingFrame", body, {
        Name = "PresetScroll",
        Active = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 145),
        Size = UDim2.new(1, 0, 1, -145),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ZIndex = 37,
    })
    create("UIListLayout", presetScroll, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 5) })

    local function saveNamedPreset(isCreateNew)
        local curName = tostring(nameBox.Text or ""):match("^%s*(.-)%s*$") or ""
        local targetPage = findPageByTitle(selectedTabTitle)
        if not targetPage or targetPage._isOverlay then
            self:Toast({ title = "Quick Settings", subtitle = "Open a normal tab first.", duration = 2 })
            return
        end
        local tabTitle = tostring(targetPage.title or "Tab")
        if curName == "" then
            if isCreateNew then
                local idx = 1
                while self._quickPresets[tabTitle .. " #" .. idx] do idx += 1 end
                curName = tabTitle .. " #" .. idx
                nameBox.Text = curName
            else
                self:Toast({ title = "Quick Settings", subtitle = "Enter a preset name first.", duration = 2 })
                return
            end
        end
        local secCopy = {}
        local secCount = 0
        if not allInTab then
            for k, v in pairs(selectedSections) do
                if v then secCopy[k] = true; secCount += 1 end
            end
            if secCount == 0 then
                self:Toast({ title = "Quick Settings", subtitle = "Select at least 1 section or All.", duration = 2.5 })
                return
            end
        end
        local function commitSave()
            local values, valCount, actions, actionCount = self:_captureScopeValues(tabTitle, secCopy, allInTab)
            self._quickPresets[curName] = {
                name = curName,
                tab = tabTitle,
                allInTab = allInTab,
                sections = secCopy,
                sectionCount = secCount,
                values = values,
                actions = actions,
                actionCount = actionCount,
                updatedAt = os.date("%H:%M"),
            }
            self:_saveQuickPresets()
            if self._refreshQuickList then self._refreshQuickList() end
            local detail = actionCount > 0
                and string.format("%s (%d ctrl, %d btn)", curName, valCount, actionCount)
                or string.format("%s (%d controls)", curName, valCount)
            self:Toast({
                title = isCreateNew and "Preset Created" or "Preset Saved",
                subtitle = detail,
                duration = 2.4,
            })
        end

        local existingP = self._quickPresets[curName]
        local alreadyExists = existingP ~= nil
        if alreadyExists and existingP.locked == true then
            self:Toast({
                title = "Preset Locked",
                subtitle = "Unlock '" .. curName .. "' in its ⚙ settings first.",
                duration = 2.4,
            })
            return
        end
        if alreadyExists and isCreateNew then
            self:Toast({
                title = "Name Already Exists",
                subtitle = "Rename '" .. curName .. "' or press green Save to update.",
                duration = 2.6,
            })
            pcall(function() nameBox:CaptureFocus() end)
            return
        elseif alreadyExists and not isCreateNew then
            self:Confirm("Overwrite Preset?", "Preset '" .. curName .. "' already exists. Replace it with current settings?", function(ok)
                if ok then commitSave() end
            end)
            return
        end
        commitSave()
    end

    self:_connect(addBtn.Activated, function() saveNamedPreset(true) end)
    self:_connect(saveBtn.Activated, function() saveNamedPreset(false) end)
    self:_connect(nameBox.FocusLost, function(enterPressed)
        if enterPressed then saveNamedPreset(self._quickPresets[tostring(nameBox.Text or ''):match('^%s*(.-)%s*$') or ''] == nil) end
    end)
    self:_connect(searchBox:GetPropertyChangedSignal('Text'), function()
        if self._refreshQuickList then self._refreshQuickList() end
    end)

    self._refreshQuickList = function()
        updateScopeLabels()
        for _, ch in ipairs(presetScroll:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        local query = tostring(searchBox.Text or ""):lower():match("^%s*(.-)%s*$") or ""
        local names = {}
        local totalCount = 0
        local activeCount = 0
        for k, pVal in pairs(self._quickPresets or {}) do
            totalCount += 1
            if self._quickActiveState[k] == true then activeCount += 1 end
            if pVal.isSpecial ~= true then
                if query == "" or tostring(k):lower():find(query, 1, true) or tostring(pVal.tab or ""):lower():find(query, 1, true) then
                    table.insert(names, k)
                end
            end
        end
        table.sort(names, function(a, b)
            local pa = self._quickPresets[a] and self._quickPresets[a].pinned == true
            local pb = self._quickPresets[b] and self._quickPresets[b].pinned == true
            if pa ~= pb then return pa end
            return tostring(a):lower() < tostring(b):lower()
        end)
        local normalCount = 0; for _, pv in pairs(self._quickPresets or {}) do if pv.isSpecial ~= true then normalCount += 1 end end; listLbl.Text = string.format("SAVED PRESETS (%d)", normalCount)
        if self._updateQuickStopAllLabel then self._updateQuickStopAllLabel(activeCount) end
        if #names == 0 then
            local emptyMsg = query ~= "" and ("No presets matching '" .. query .. "'.") or "No saved presets yet.\nName it and click + to save."
            local empty = makeText(presetScroll, emptyMsg, 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Center)
            empty.Size = UDim2.new(1, 0, 0, 48)
            empty.TextWrapped = true
            empty.TextTransparency = 0.5
            empty.ZIndex = 38
            return
        end
        for idx, pName in ipairs(names) do
            local pData = self._quickPresets[pName]
            local isOn = self._quickActiveState[pName] == true
            local card = create("Frame", presetScroll, {
                Size = UDim2.new(1, -2, 0, 56),
                BackgroundColor3 = self.Theme.DarkContrast,
                BackgroundTransparency = 0.45,
                BorderSizePixel = 0,
                LayoutOrder = idx,
                ZIndex = 38,
            })
            create("UICorner", card, { CornerRadius = UDim.new(0, 4) })
            self:_bindTheme(card, "BackgroundColor3", "DarkContrast")
            task.delay(math.min(idx - 1, 6) * 0.025, function()
                if card and card.Parent then
                    tween(card, 0.2, { BackgroundTransparency = 0 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
                end
            end)
            self:_connect(card.MouseEnter, function()
                tween(card, 0.12, { BackgroundColor3 = self.Theme.LightContrast }, nil, nil, self)
            end)
            self:_connect(card.MouseLeave, function()
                tween(card, 0.14, { BackgroundColor3 = self.Theme.DarkContrast }, nil, nil, self)
            end)

            local isPinned = pData.pinned == true
            local starBtn = create("TextButton", card, {
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 5, 0.5, 0),
                Size = UDim2.new(0, 16, 0, 16),
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 40,
            })
            local starCol = isPinned and Color3.fromRGB(245, 200, 75) or self.Theme.TextColor
            local starIc, starIsImg = createIconVisual(starBtn, "star", "★", 11, starCol, isPinned and 0 or 0.65, 40, "StarIcon")
            self:_connect(starBtn.MouseEnter, function()
                tween(starIc, 0.12, { [starIsImg and "ImageTransparency" or "TextTransparency"] = 0 }, nil, nil, self)
            end)
            self:_connect(starBtn.MouseLeave, function()
                tween(starIc, 0.14, { [starIsImg and "ImageTransparency" or "TextTransparency"] = isPinned and 0 or 0.65 }, nil, nil, self)
            end)
            self:_connect(starBtn.Activated, function()
                local nextPin = not (pData.pinned == true)
                pData.pinned = nextPin
                self._lastPinnedPreset = nextPin and pName or nil
                self:_saveQuickPresets()
                local targetCol = nextPin and Color3.fromRGB(245, 200, 75) or self.Theme.TextColor
                local sizeProp = starIsImg and "Size" or "TextSize"
                tween(starIc, 0.14, starIsImg and {
                    Rotation = nextPin and 360 or -45,
                    ImageColor3 = targetCol,
                    ImageTransparency = nextPin and 0 or 0.65,
                    Size = UDim2.new(0, 16, 0, 16),
                } or {
                    Rotation = nextPin and 360 or -45,
                    TextColor3 = targetCol,
                    TextTransparency = nextPin and 0 or 0.65,
                    TextSize = 15,
                }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, self)
                local flash = applyHairlineStroke(card, 0.25, nextPin and Color3.fromRGB(245, 200, 75) or SEMANTIC.Hairline)
                tween(flash, 0.26, { Transparency = 1 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
                task.delay(0.18, function()
                    if self._refreshQuickList then self._refreshQuickList() end
                end)
            end)
            local pTitle = makeText(card, pName, 11, self.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Left)
            pTitle.Position = UDim2.new(0, 23, 0, 7)
            pTitle.Size = UDim2.new(1, -132, 0, 15)
            pTitle.TextTruncate = Enum.TextTruncate.AtEnd
            pTitle.ZIndex = 39
            self:_bindTheme(pTitle, "TextColor3", "TextColor")

            if self._lastPinnedPreset == pName then
                self._lastPinnedPreset = nil
                local pinFlash = applyHairlineStroke(card, 0.22, Color3.fromRGB(245, 200, 75))
                tween(pinFlash, 0.42, { Transparency = 1 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
                pTitle.Position = UDim2.new(0, 23, 0, 13)
                tween(pTitle, 0.26, { Position = UDim2.new(0, 23, 0, 7) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, self)
            end

            local btnTag = (tonumber(pData.actionCount) or 0) > 0 and (" • " .. tostring(pData.actionCount) .. " btn") or ""
            local scopeTxt = (pData.allInTab and (tostring(pData.tab) .. " • All") or (tostring(pData.tab) .. " • " .. tostring(pData.sectionCount or 0) .. " sec")) .. btnTag
            local pSub = makeText(card, scopeTxt, 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
            pSub.Position = UDim2.new(0, 23, 0, 21)
            pSub.Size = UDim2.new(1, -132, 0, 12)
            pSub.TextTransparency = 0.45
            pSub.TextTruncate = Enum.TextTruncate.AtEnd
            pSub.ZIndex = 39
            self:_bindTheme(pSub, "TextColor3", "TextColor")

            local curBind = type(pData.keybind) == "string" and pData.keybind ~= "" and pData.keybind or nil
            local kbBoundBg = Color3.fromRGB(255, 255, 255)
            local kbBoundFg = Color3.fromRGB(16, 16, 18)
            local kbListenBg = Color3.fromRGB(245, 200, 75)
            local kbPill = create("TextButton", card, {
                Name = "PresetKeybindPill",
                Position = UDim2.new(0, 23, 0, 35),
                Size = UDim2.new(0, curBind and math.clamp(#curBind * 6 + 22, 44, 92) or 46, 0, 15),
                BackgroundColor3 = curBind and kbBoundBg or self.Theme.Background,
                BackgroundTransparency = curBind and 0 or 0.12,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Font = curBind and Enum.Font.GothamBold or Enum.Font.GothamSemibold,
                Text = curBind and ("Key: " .. curBind) or "Set Key",
                TextColor3 = curBind and kbBoundFg or self.Theme.TextColor,
                TextTransparency = curBind and 0 or 0.35,
                TextSize = 10,
                ZIndex = 40,
            })
            create("UICorner", kbPill, { CornerRadius = UDim.new(0, 3) })
            if not curBind then applyHairlineStroke(kbPill, 0.85, SEMANTIC.Hairline) end
            self:_connect(kbPill.MouseEnter, function()
                tween(kbPill, 0.12, { BackgroundTransparency = curBind and 0.14 or 0 }, nil, nil, self)
            end)
            self:_connect(kbPill.MouseLeave, function()
                tween(kbPill, 0.14, { BackgroundTransparency = curBind and 0 or 0.12 }, nil, nil, self)
            end)
            self:_connect(kbPill.Activated, function()
                if self._activeKeyListenConn then pcall(function() self._activeKeyListenConn:Disconnect() end); self._activeKeyListenConn = nil end
                self._listeningKeybind = true
                kbPill.Text = "Press..."
                tween(kbPill, 0.12, { BackgroundColor3 = kbListenBg, BackgroundTransparency = 0, TextColor3 = kbBoundFg, TextTransparency = 0 }, nil, nil, self)
                local conn
                conn = UserInputService.InputBegan:Connect(function(inp)
                    if self._destroyed then if conn then conn:Disconnect() end; return end
                    if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
                    local kc = inp.KeyCode
                    if kc == Enum.KeyCode.Unknown then return end
                    if conn then conn:Disconnect() end
                    self._activeKeyListenConn = nil
                    task.defer(function() self._listeningKeybind = false end)
                    if kc == Enum.KeyCode.Backspace or kc == Enum.KeyCode.Delete or kc == Enum.KeyCode.Escape then
                        pData.keybind = nil
                    else
                        pData.keybind = kc.Name
                    end
                    self:_saveQuickPresets()
                    self:_ensureGlobalKeybindDispatcher()
                    if self._refreshQuickList then self._refreshQuickList() end
                end)
            end)

            -- Exact Native Venyx Toggle Switch (40x16 sliced ImageLabel + squash-and-stretch knob)
            local swHit = create("TextButton", card, {
                Name = "ToggleBtn",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -66, 0.5, 0),
                Size = UDim2.new(0, 40, 0, 18),
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 40,
            })
            local TOGGLE_ON_GREEN = Color3.fromRGB(34, 197, 94)
            local swTrack = create("ImageLabel", swHit, {
                Name = "Button",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0, 40, 0, 16),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 39,
                Image = VENYX_MODULE_IMAGE,
                ImageColor3 = isOn and TOGGLE_ON_GREEN or self.Theme.LightContrast,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = VENYX_MODULE_SLICE,
            })

            local swKnob = create("ImageLabel", swTrack, {
                Name = "Frame",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = isOn and UDim2.new(0, 20, 0.5, -6) or UDim2.new(0, 2, 0.5, -6),
                Size = UDim2.new(1, -22, 1, -4),
                ZIndex = 40,
                Image = VENYX_MODULE_IMAGE,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = VENYX_MODULE_SLICE,
            })

            local swToken = 0
            local function renderNativeSwitch(nextVal)
                swToken += 1
                local thisToken = swToken
                local dest = nextVal and UDim2.new(0, 20, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
                local targetTrackCol = nextVal and TOGGLE_ON_GREEN or self.Theme.LightContrast
                tween(swTrack, 0.18, {
                    ImageColor3 = targetTrackCol,
                }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
                tween(swKnob, 0.2, {
                    Size = UDim2.new(1, -22, 1, -9),
                    Position = dest + UDim2.new(0, 0, 0, 2.5),
                    ImageColor3 = Color3.fromRGB(255, 255, 255),
                }, nil, nil, self)
                task.delay(0.1, function()
                    if thisToken ~= swToken or not swKnob.Parent then return end
                    tween(swKnob, 0.1, {
                        Size = UDim2.new(1, -22, 1, -4),
                        Position = dest,
                        ImageColor3 = Color3.fromRGB(255, 255, 255),
                    }, nil, nil, self)
                end)
            end

            self:_connect(swHit.Activated, function()
                isOn = not isOn
                renderNativeSwitch(isOn)
                self:_setQuickPresetActive(pName, isOn, true)
                if self._updateQuickStopAllLabel then
                    local c = 0
                    for _, v in pairs(self._quickActiveState or {}) do if v then c += 1 end end
                    self._updateQuickStopAllLabel(c)
                end
            end)

            -- Per-preset Gear settings popover button
            local pGearB = create("TextButton", card, {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -43, 0.5, 0),
                Size = UDim2.new(0, 18, 0, 18),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 39,
            })
            local pGearIc, pGearIsImg = createIconVisual(pGearB, "settings", "⚙", 11, self.Theme.TextColor, pData.locked and 0.05 or 0.4, 40, "GearIcon")
            self:_connect(pGearB.MouseEnter, function()
                tween(pGearIc, 0.14, { [pGearIsImg and "ImageTransparency" or "TextTransparency"] = 0, Rotation = 45 }, nil, nil, self)
            end)
            self:_connect(pGearB.MouseLeave, function()
                tween(pGearIc, 0.16, { [pGearIsImg and "ImageTransparency" or "TextTransparency"] = pData.locked and 0.05 or 0.4, Rotation = 0 }, nil, nil, self)
            end)
            self:_connect(pGearB.Activated, function()
                self:_openPresetGearPopover(pName, pData, pGearB)
            end)

            -- Edit / load into editor button
            local editB = create("TextButton", card, {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -24, 0.5, 0),
                Size = UDim2.new(0, 18, 0, 18),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 39,
            })
            local editIc, editIsImg = createIconVisual(editB, "pencil", "E", 11, self.Theme.TextColor, 0.4, 40, "EditIcon")
            self:_connect(editB.MouseEnter, function()
                tween(editIc, 0.12, { [editIsImg and "ImageTransparency" or "TextTransparency"] = 0 }, nil, nil, self)
            end)
            self:_connect(editB.MouseLeave, function()
                tween(editIc, 0.14, { [editIsImg and "ImageTransparency" or "TextTransparency"] = 0.4 }, nil, nil, self)
            end)
            self:_connect(editB.Activated, function()
                nameBox.Text = pName
                selectedTabTitle = tostring(pData.tab or selectedTabTitle)
                allInTab = pData.allInTab == true
                selectedSections = {}
                if type(pData.sections) == "table" then
                    for k, v in pairs(pData.sections) do selectedSections[k] = v end
                end
                updateScopeLabels()
                if tabDropOpen then rebuildTabList() end
                if secDropOpen then rebuildSecList() end
            end)

            -- Subtle delete button on each card
            local xB = create("TextButton", card, {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -5, 0.5, 0),
                Size = UDim2.new(0, 18, 0, 18),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 39,
            })
            local delIc, delIsImg = createIconVisual(xB, "trash-2", "×", 11, Color3.fromRGB(239, 68, 68), 0.35, 40, "DelIcon")
            self:_connect(xB.MouseEnter, function()
                tween(delIc, 0.12, { [delIsImg and "ImageTransparency" or "TextTransparency"] = 0 }, nil, nil, self)
            end)
            self:_connect(xB.MouseLeave, function()
                tween(delIc, 0.14, { [delIsImg and "ImageTransparency" or "TextTransparency"] = 0.35 }, nil, nil, self)
            end)
            self:_connect(xB.Activated, function()
                if pData.locked == true then
                    self:Toast({ title = "Preset Locked", subtitle = "Unlock '" .. pName .. "' in its ⚙ settings first.", duration = 2.2 })
                    return
                end
                self._quickPresets[pName] = nil
                self._quickActiveState[pName] = nil
                self._quickActiveSnapshots[pName] = nil
                self:_saveQuickPresets()
                tween(card, 0.14, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
                task.delay(0.15, function()
                    if self._refreshQuickList then self._refreshQuickList() end
                end)
            end)
        end
    end

    -- Footer: Stop All Active Presets
    -- ============================================================
    -- TAB 2: SPECIAL PRESETS (Pick individual controls across ANY tabs)
    -- ============================================================
    local spRow1 = create("Frame", specialBody, { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 28), ZIndex = 37 })
    local spNameBg = create("Frame", spRow1, {
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -60, 0, 26),
        Position = UDim2.new(0, 0, 0, 1),
        ZIndex = 37,
    })
    create("UICorner", spNameBg, { CornerRadius = UDim.new(0, 4) })
    applyHairlineStroke(spNameBg, 0.9, SEMANTIC.Hairline)
    local spNameBox = create("TextBox", spNameBg, {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8, 0, 0),
        Size = UDim2.new(1, -16, 1, 0),
        ClearTextOnFocus = false,
        Font = Enum.Font.Gotham,
        PlaceholderText = "Special preset name...",
        PlaceholderColor3 = SEMANTIC.Placeholder,
        Text = "",
        TextColor3 = self.Theme.TextColor,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 38,
    })
    local function makeSpSquareBtn(xOff, bgCol, hoverCol, lucideName, fallbackTxt)
        local b = create("TextButton", spRow1, {
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, xOff, 0, 1),
            Size = UDim2.new(0, 26, 0, 26),
            BackgroundColor3 = bgCol,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            ZIndex = 38,
        })
        create("UICorner", b, { CornerRadius = UDim.new(0, 4) })
        createIconVisual(b, lucideName, fallbackTxt, 13, Color3.fromRGB(255, 255, 255), 0, 39, "Icon")
        self:_connect(b.MouseEnter, function() tween(b, 0.12, { BackgroundColor3 = hoverCol }, nil, nil, self) end)
        self:_connect(b.MouseLeave, function() tween(b, 0.14, { BackgroundColor3 = bgCol }, nil, nil, self) end)
        return b
    end
    local spAddBtn  = makeSpSquareBtn(-29, Color3.fromRGB(59, 130, 246), Color3.fromRGB(85, 150, 255), "plus", "+")
    local spSaveBtn = makeSpSquareBtn(0,   Color3.fromRGB(34, 197, 94),  Color3.fromRGB(56, 214, 114), "save", "S")

    local spSelectedKeys = {}
    local spFilterTab = "All Tabs"
    local spRecording = false
    local spRecordedSteps = {}
    local spRecToken = 0

    local spRecRow = create("Frame", specialBody, {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 32),
        Size = UDim2.new(1, 0, 0, 24),
        ZIndex = 37,
    })
    local spRecBtn = create("TextButton", spRecRow, {
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(0, 106, 1, 0),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamSemibold,
        Text = "  Record",
        TextColor3 = self.Theme.TextColor,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 38,
    })
    create("UICorner", spRecBtn, { CornerRadius = UDim.new(0, 4) })
    applyHairlineStroke(spRecBtn, 0.9, SEMANTIC.Hairline)
    local spRecDot = create("Frame", spRecBtn, {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 9, 0.5, 0),
        Size = UDim2.new(0, 7, 0, 7),
        BackgroundColor3 = Color3.fromRGB(239, 68, 68),
        BorderSizePixel = 0,
        ZIndex = 39,
    })
    create("UICorner", spRecDot, { CornerRadius = UDim.new(1, 0) })

    local spRecStatusLbl = makeText(spRecRow, "Ready", 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Center)
    spRecStatusLbl.Position = UDim2.new(0, 100, 0, 0)
    spRecStatusLbl.Size = UDim2.new(1, -150, 1, 0)
    spRecStatusLbl.TextTransparency = 0.45
    spRecStatusLbl.TextTruncate = Enum.TextTruncate.AtEnd
    spRecStatusLbl.ZIndex = 38

    local spClearRecBtn = create("TextButton", spRecRow, {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 52, 1, 0),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamSemibold,
        Text = "Clear",
        TextColor3 = self.Theme.TextColor,
        TextTransparency = 0.35,
        TextSize = 10,
        ZIndex = 38,
    })
    create("UICorner", spClearRecBtn, { CornerRadius = UDim.new(0, 4) })
    applyHairlineStroke(spClearRecBtn, 0.9, SEMANTIC.Hairline)

    local spFilterLbl = makeText(specialBody, "CROSS-TAB CONTROLS (0 selected)", 10, self.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    spFilterLbl.Position = UDim2.new(0, 2, 0, 61)
    spFilterLbl.Size = UDim2.new(1, -78, 0, 15)
    spFilterLbl.TextTransparency = 0.4
    spFilterLbl.ZIndex = 37

    local spTabToggleBtn = create("TextButton", specialBody, {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 60),
        Size = UDim2.new(0, 74, 0, 18),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamSemibold,
        Text = "All Tabs",
        TextColor3 = self.Theme.TextColor,
        TextSize = 10,
        ZIndex = 38,
    })
    create("UICorner", spTabToggleBtn, { CornerRadius = UDim.new(0, 3) })
    applyHairlineStroke(spTabToggleBtn, 0.9, SEMANTIC.Hairline)

    local spPickerScroll = create("ScrollingFrame", specialBody, {
        Active = true,
        Position = UDim2.new(0, 0, 0, 79),
        Size = UDim2.new(1, 0, 0, 114),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ZIndex = 37,
    })
    create("UICorner", spPickerScroll, { CornerRadius = UDim.new(0, 4) })
    applyHairlineStroke(spPickerScroll, 0.9, SEMANTIC.Hairline)
    create("UIPadding", spPickerScroll, { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) })
    create("UIListLayout", spPickerScroll, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) })

    local spListLbl = makeText(specialBody, "SAVED SPECIAL (0)", 10, self.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    spListLbl.Position = UDim2.new(0, 2, 0, 199)
    spListLbl.Size = UDim2.new(1, -4, 0, 14)
    spListLbl.TextTransparency = 0.45
    spListLbl.ZIndex = 37

    local spSavedScroll = create("ScrollingFrame", specialBody, {
        Active = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 215),
        Size = UDim2.new(1, 0, 1, -215),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ZIndex = 37,
    })
    create("UIListLayout", spSavedScroll, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) })

    local function countSpSelected()
        local c = 0
        for _, v in pairs(spSelectedKeys) do if v then c += 1 end end
        return c
    end

    local function rebuildSpPicker()
        for _, ch in ipairs(spPickerScroll:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        spFilterLbl.Text = string.format("CROSS-TAB CONTROLS (%d selected)", countSpSelected())
        spTabToggleBtn.Text = (spFilterTab == "All Tabs") and "All Tabs" or "Cur Tab"
        local curTabTitle = (self.focusedPage and not self.focusedPage._isOverlay) and tostring(self.focusedPage.title or "") or ""
        local order = 0
        for _, p in ipairs(self.pages or {}) do
            if not p._isOverlay then
                local pt = tostring(p.title or "Tab")
                if spFilterTab == "All Tabs" or pt == curTabTitle then
                    for _, sec in ipairs(p.sections or {}) do
                        local st = tostring(sec.title or "Sec")
                        local function addCtrlRow(h, prefix)
                            if not h or h._destroyed then return end
                            local ht = tostring(h._type or "")
                            if QUICK_SKIP_TYPES[ht] and ht ~= "Button" and ht ~= "HoldButton" then return end
                            local ck = h.ConfigKey
                            if not ck then return end
                            order += 1
                            local checked = spSelectedKeys[ck] == true
                            local row = create("TextButton", spPickerScroll, {
                                Size = UDim2.new(1, -2, 0, 20),
                                BackgroundColor3 = checked and self.Theme.LightContrast or self.Theme.Background,
                                BorderSizePixel = 0,
                                AutoButtonColor = false,
                                Text = "",
                                LayoutOrder = order,
                                ZIndex = 38,
                            })
                            create("UICorner", row, { CornerRadius = UDim.new(0, 3) })
                            local bx = create("Frame", row, {
                                AnchorPoint = Vector2.new(0, 0.5),
                                Position = UDim2.new(0, 5, 0.5, 0),
                                Size = UDim2.new(0, 12, 0, 12),
                                BackgroundColor3 = checked and Color3.fromRGB(59, 130, 246) or self.Theme.DarkContrast,
                                BorderSizePixel = 0,
                                ZIndex = 39,
                            })
                            create("UICorner", bx, { CornerRadius = UDim.new(0, 2) })
                            if checked then
                                local cm = makeText(bx, "✓", 10, Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, Enum.TextXAlignment.Center)
                                cm.Size = UDim2.fromScale(1, 1)
                                cm.ZIndex = 40
                            end
                            local titleTxt = tostring((h.Options and h.Options.title) or ck)
                            local rl = makeText(row, prefix .. titleTxt .. "  (" .. pt .. " • " .. st .. ")", 10, self.Theme.TextColor, checked and Enum.Font.GothamSemibold or Enum.Font.Gotham, Enum.TextXAlignment.Left)
                            rl.Position = UDim2.new(0, 19, 0, 0)
                            rl.Size = UDim2.new(1, -23, 1, 0)
                            rl.TextTruncate = Enum.TextTruncate.AtEnd
                            rl.ZIndex = 39
                            self:_connect(row.Activated, function()
                                spSelectedKeys[ck] = not (spSelectedKeys[ck] == true)
                                if not spSelectedKeys[ck] then spSelectedKeys[ck] = nil end
                                rebuildSpPicker()
                            end)
                        end
                        for _, h in ipairs(sec._handles or {}) do
                            addCtrlRow(h, "")
                            if h._gearSection and h._gearSection._handles then
                                for _, gh in ipairs(h._gearSection._handles) do
                                    addCtrlRow(gh, "[G] ")
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    local function rebuildSpSaved()
        for _, ch in ipairs(spSavedScroll:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        local spNames = {}
        for k, pd in pairs(self._quickPresets or {}) do
            if type(pd) == "table" and pd.isSpecial == true then table.insert(spNames, k) end
        end
        table.sort(spNames)
        spListLbl.Text = string.format("SAVED SPECIAL (%d)", #spNames)
        if #spNames == 0 then
            local emp = makeText(spSavedScroll, "No special presets yet.", 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Center)
            emp.Size = UDim2.new(1, 0, 0, 30)
            emp.TextTransparency = 0.5
            emp.ZIndex = 38
            return
        end
        for idx, pName in ipairs(spNames) do
            local pData = self._quickPresets[pName]
            local isOn = self._quickActiveState[pName] == true
            local card = create("Frame", spSavedScroll, {
                Size = UDim2.new(1, -2, 0, 48),
                BackgroundColor3 = self.Theme.DarkContrast,
                BorderSizePixel = 0,
                LayoutOrder = idx,
                ZIndex = 38,
            })
            create("UICorner", card, { CornerRadius = UDim.new(0, 4) })
            local tLbl = makeText(card, pName, 10, self.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Left)
            tLbl.Position = UDim2.new(0, 8, 0, 5)
            tLbl.Size = UDim2.new(1, -110, 0, 14)
            tLbl.TextTruncate = Enum.TextTruncate.AtEnd
            tLbl.ZIndex = 39
            local recLen = (type(pData.recordedSteps) == "table" and #pData.recordedSteps) or 0
            local cntTxt = recLen > 0 and string.format("Special • %d ctrl • %d rec", tonumber(pData.specialCount) or 0, recLen) or string.format("Special • %d ctrl", tonumber(pData.specialCount) or 0)
            local sLbl = makeText(card, cntTxt, 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
            sLbl.Position = UDim2.new(0, 8, 0, 19)
            sLbl.Size = UDim2.new(1, -110, 0, 12)
            sLbl.TextTransparency = 0.45
            sLbl.ZIndex = 39

            local curBind = type(pData.keybind) == "string" and pData.keybind ~= "" and pData.keybind or nil
            local kbPill = create("TextButton", card, {
                Position = UDim2.new(0, 8, 0, 32),
                Size = UDim2.new(0, curBind and math.clamp(#curBind * 6 + 28, 52, 100) or 52, 0, 15),
                BackgroundColor3 = curBind and Color3.fromRGB(255, 255, 255) or self.Theme.Background,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Font = curBind and Enum.Font.GothamBold or Enum.Font.GothamSemibold,
                Text = curBind and ("Key: " .. curBind) or "Set Key",
                TextColor3 = curBind and Color3.fromRGB(16, 16, 18) or self.Theme.TextColor,
                TextTransparency = curBind and 0 or 0.35,
                TextSize = 10,
                ZIndex = 40,
            })
            create("UICorner", kbPill, { CornerRadius = UDim.new(0, 3) })
            self:_connect(kbPill.Activated, function()
                if self._activeKeyListenConn then pcall(function() self._activeKeyListenConn:Disconnect() end); self._activeKeyListenConn = nil end
                self._listeningKeybind = true
                kbPill.Text = "Press..."
                tween(kbPill, 0.12, { BackgroundColor3 = Color3.fromRGB(245, 200, 75), TextColor3 = Color3.fromRGB(16, 16, 18), TextTransparency = 0 }, nil, nil, self)
                local conn
                conn = UserInputService.InputBegan:Connect(function(inp)
                    if self._destroyed then if conn then conn:Disconnect() end; return end
                    if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
                    local kc = inp.KeyCode
                    if kc == Enum.KeyCode.Unknown then return end
                    if conn then conn:Disconnect() end
                    self._activeKeyListenConn = nil
                    task.defer(function() self._listeningKeybind = false end)
                    pData.keybind = (kc == Enum.KeyCode.Backspace or kc == Enum.KeyCode.Delete or kc == Enum.KeyCode.Escape) and nil or kc.Name
                    self:_saveQuickPresets()
                    self:_ensureGlobalKeybindDispatcher()
                    rebuildSpSaved()
                end)
            end)

            local TOGGLE_GREEN = Color3.fromRGB(34, 197, 94)
            local swHit = create("TextButton", card, {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -48, 0.5, 0),
                Size = UDim2.new(0, 40, 0, 18),
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Text = "",
                ZIndex = 40,
            })
            local swTrack = create("ImageLabel", swHit, {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(0, 40, 0, 16),
                BackgroundTransparency = 1,
                Image = VENYX_MODULE_IMAGE,
                ImageColor3 = isOn and TOGGLE_GREEN or self.Theme.LightContrast,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = VENYX_MODULE_SLICE,
                ZIndex = 39,
            })
            local swKnob = create("ImageLabel", swTrack, {
                BackgroundTransparency = 1,
                Position = isOn and UDim2.new(0, 20, 0.5, -6) or UDim2.new(0, 2, 0.5, -6),
                Size = UDim2.new(1, -22, 1, -4),
                Image = VENYX_MODULE_IMAGE,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = VENYX_MODULE_SLICE,
                ZIndex = 40,
            })
            self:_connect(swHit.Activated, function()
                isOn = not isOn
                tween(swTrack, 0.16, { ImageColor3 = isOn and TOGGLE_GREEN or self.Theme.LightContrast }, nil, nil, self)
                tween(swKnob, 0.16, { Position = isOn and UDim2.new(0, 20, 0.5, -6) or UDim2.new(0, 2, 0.5, -6) }, nil, nil, self)
                self:_setQuickPresetActive(pName, isOn, true)
                if self._updateQuickStopAllLabel then
                    local c = 0; for _, v in pairs(self._quickActiveState or {}) do if v then c += 1 end end
                    self._updateQuickStopAllLabel(c)
                end
            end)

            local gB = create("TextButton", card, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -25, 0.5, 0), Size = UDim2.new(0, 18, 0, 18), BackgroundTransparency = 1, Text = "", ZIndex = 39 })
            createIconVisual(gB, "settings", "⚙", 11, self.Theme.TextColor, 0.35, 40, "SpGear")
            self:_connect(gB.Activated, function() self:_openPresetGearPopover(pName, pData, gB) end)

            local dB = create("TextButton", card, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.new(0, 18, 0, 18), BackgroundTransparency = 1, Text = "", ZIndex = 39 })
            createIconVisual(dB, "trash-2", "×", 11, Color3.fromRGB(239, 68, 68), 0.3, 40, "SpDel")
            self:_connect(dB.Activated, function()
                if pData.locked == true then
                    self:Toast({ title = "Preset Locked", subtitle = "Unlock in ⚙ settings first.", duration = 2 })
                    return
                end
                self._quickPresets[pName] = nil
                self._quickActiveState[pName] = nil
                self._quickActiveSnapshots[pName] = nil
                self:_saveQuickPresets()
                rebuildSpSaved()
            end)
        end
    end

    local function saveSpecialPreset(isNew)
        local curName = tostring(spNameBox.Text or ""):match("^%s*(.-)%s*$") or ""
        if curName == "" then
            if isNew then
                local idx = 1
                while self._quickPresets["Special #" .. idx] do idx += 1 end
                curName = "Special #" .. idx
                spNameBox.Text = curName
            else
                self:Toast({ title = "Special Preset", subtitle = "Enter a name first.", duration = 2 })
                return
            end
        end
        if countSpSelected() == 0 then
            self:Toast({ title = "Special Preset", subtitle = "Check at least 1 control.", duration = 2 })
            return
        end
        local existing = self._quickPresets[curName]
        if existing and existing.locked == true then
            self:Toast({ title = "Preset Locked", subtitle = "Unlock '" .. curName .. "' in ⚙ settings first.", duration = 2 })
            return
        end
        if existing and isNew then
            self:Toast({ title = "Name Already Exists", subtitle = "Rename or press green Save to update.", duration = 2.2 })
            return
        end
        local function commit()
            local values, actions, vCnt, aCnt = {}, {}, 0, 0
            local nowC = os.clock()
            local keysCopy = {}
            for ck, on in pairs(spSelectedKeys) do
                if on then
                    keysCopy[ck] = true
                    local h = self._controls and self._controls[ck]
                    if h and not h._destroyed then
                        local ht = tostring(h._type or "")
                        if ht == "Button" or ht == "HoldButton" then
                            if h._lastPressedAt and (nowC - h._lastPressedAt) <= 10 then
                                actions[ck] = { type = ht, title = tostring((h.Options and h.Options.title) or ck), windowSec = 10 }
                                aCnt += 1
                            end
                        elseif type(h.Get) == "function" then
                            local okG, v = pcall(h.Get, h)
                            if okG and v ~= nil then
                                local enc, okEnc = encodeQuickValue(v)
                                if okEnc then values[ck] = enc; vCnt += 1 end
                            end
                        end
                    end
                end
            end
            local recCopy = nil
            if #spRecordedSteps > 0 then
                recCopy = {}
                for _, st in ipairs(spRecordedSteps) do
                    if spSelectedKeys[st.key] then
                        table.insert(recCopy, {
                            key = st.key,
                            type = st.type,
                            val = st.val,
                            delay = st.delay,
                            title = st.title,
                        })
                    end
                end
                if #recCopy == 0 then recCopy = nil end
            end
            self._quickPresets[curName] = {
                name = curName,
                isSpecial = true,
                tab = "Special",
                controlKeys = keysCopy,
                specialCount = vCnt + aCnt,
                values = values,
                actions = actions,
                actionCount = aCnt,
                recordedSteps = recCopy,
                updatedAt = os.date("%H:%M"),
            }
            self:_saveQuickPresets()
            rebuildSpSaved()
            local recTag = recCopy and (" • " .. tostring(#recCopy) .. " rec") or ""
            self:Toast({ title = "Special Preset Saved", subtitle = string.format("%s (%d ctrl, %d btn%s)", curName, vCnt, aCnt, recTag), duration = 2.2 })
        end
        if existing and not isNew then
            self:Confirm("Overwrite Preset?", "Replace '" .. curName .. "' with selected controls?", function(ok) if ok then commit() end end)
            return
        end
        commit()
    end

    local function serializeQuickForCompare(enc)
        if enc == nil then return "nil" end
        local okJ, j = pcall(function() return HttpService:JSONEncode(enc) end)
        return okJ and j or tostring(enc)
    end
    local function updateSpRecUI()
        local n = #spRecordedSteps
        if spRecording then
            spRecBtn.Text = string.format("  Stop (%d)", n)
            tween(spRecBtn, 0.14, { BackgroundColor3 = Color3.fromRGB(239, 68, 68), TextColor3 = Color3.fromRGB(255, 255, 255) }, nil, nil, self)
            spRecDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            spRecStatusLbl.Text = "Recording..."
            spRecStatusLbl.TextColor3 = Color3.fromRGB(239, 68, 68)
            spRecStatusLbl.TextTransparency = 0
        else
            spRecBtn.Text = "  Record"
            tween(spRecBtn, 0.14, { BackgroundColor3 = self.Theme.DarkContrast, TextColor3 = self.Theme.TextColor }, nil, nil, self)
            spRecDot.BackgroundColor3 = Color3.fromRGB(239, 68, 68)
            if n > 0 then
                spRecStatusLbl.Text = string.format("%d step(s) ready", n)
                spRecStatusLbl.TextColor3 = Color3.fromRGB(34, 197, 94)
                spRecStatusLbl.TextTransparency = 0.05
            else
                spRecStatusLbl.Text = "Ready"
                spRecStatusLbl.TextColor3 = self.Theme.TextColor
                spRecStatusLbl.TextTransparency = 0.45
            end
        end
        spClearRecBtn.TextTransparency = (n > 0 or countSpSelected() > 0) and 0.05 or 0.5
    end
    local function stopSpRecording(notify)
        if not spRecording then return end
        spRecording = false
        spRecToken += 1
        updateSpRecUI()
        rebuildSpPicker()
        if notify then
            self:Toast({ title = "Action Recorder", subtitle = string.format("Stopped • %d action(s) captured.", #spRecordedSteps), duration = 2.2 })
        end
    end
    local function startSpRecording()
        spRecording = true
        spRecToken += 1
        local myToken = spRecToken
        local lastValues = {}
        local lastPressed = {}
        local lastStepAt = os.clock()
        for ck, h in pairs(self._controls or {}) do
            if h and not h._destroyed then
                local ht = tostring(h._type or "")
                if ht == "Button" or ht == "HoldButton" then
                    lastPressed[ck] = h._lastPressedAt or 0
                elseif not QUICK_SKIP_TYPES[ht] and type(h.Get) == "function" then
                    local okG, v = pcall(h.Get, h)
                    if okG and v ~= nil then
                        local enc, okEnc = encodeQuickValue(v)
                        if okEnc then lastValues[ck] = serializeQuickForCompare(enc) end
                    end
                end
            end
        end
        updateSpRecUI()
        self:Toast({ title = "Action Recorder", subtitle = "Recording... Change controls or click buttons, then press Stop.", duration = 2.4 })
        task.spawn(function()
            while spRecording and spRecToken == myToken and not self._destroyed do
                task.wait(0.12)
                if not spRecording or spRecToken ~= myToken or self._destroyed then break end
                local nowC = os.clock()
                local changed = false
                for ck, h in pairs(self._controls or {}) do
                    if h and not h._destroyed then
                        local ht = tostring(h._type or "")
                        if ht == "Button" or ht == "HoldButton" then
                            local lp = h._lastPressedAt or 0
                            if lp > (lastPressed[ck] or 0) then
                                lastPressed[ck] = lp
                                local d = math.clamp(math.floor((nowC - lastStepAt) * 100 + 0.5) / 100, 0, 15)
                                lastStepAt = nowC
                                spSelectedKeys[ck] = true
                                table.insert(spRecordedSteps, {
                                    key = ck,
                                    type = ht,
                                    title = tostring((h.Options and h.Options.title) or ck),
                                    delay = (#spRecordedSteps == 0) and 0 or d,
                                })
                                changed = true
                            end
                        elseif not QUICK_SKIP_TYPES[ht] and type(h.Get) == "function" then
                            local okG, v = pcall(h.Get, h)
                            if okG and v ~= nil then
                                local enc, okEnc = encodeQuickValue(v)
                                if okEnc then
                                    local sig = serializeQuickForCompare(enc)
                                    if lastValues[ck] ~= nil and sig ~= lastValues[ck] then
                                        local d = math.clamp(math.floor((nowC - lastStepAt) * 100 + 0.5) / 100, 0, 15)
                                        lastStepAt = nowC
                                        spSelectedKeys[ck] = true
                                        table.insert(spRecordedSteps, {
                                            key = ck,
                                            type = ht,
                                            val = enc,
                                            title = tostring((h.Options and h.Options.title) or ck),
                                            delay = (#spRecordedSteps == 0) and 0 or d,
                                        })
                                        changed = true
                                    end
                                    lastValues[ck] = sig
                                end
                            end
                        end
                    end
                end
                if changed then
                    updateSpRecUI()
                    rebuildSpPicker()
                end
            end
        end)
    end
    self:_connect(spRecBtn.Activated, function()
        if spRecording then stopSpRecording(true) else startSpRecording() end
    end)
    self:_connect(spClearRecBtn.Activated, function()
        if spRecording then stopSpRecording(false) end
        spRecordedSteps = {}
        spSelectedKeys = {}
        updateSpRecUI()
        rebuildSpPicker()
    end)
    self:_connect(spTabToggleBtn.Activated, function()
        spFilterTab = (spFilterTab == "All Tabs") and "Current Tab" or "All Tabs"
        rebuildSpPicker()
    end)
    self:_connect(spAddBtn.Activated, function()
        if spRecording then stopSpRecording(false) end
        saveSpecialPreset(true)
    end)
    self:_connect(spSaveBtn.Activated, function()
        if spRecording then stopSpRecording(false) end
        saveSpecialPreset(false)
    end)
    updateSpRecUI()

    -- ============================================================
    -- TAB 3: COMBOS (Mix Presets from Tab 1, Special from Tab 2, or Both!)
    -- ============================================================
    local cbFilter = "All"
    local cbSelected = {}
    local cbChosenKey = "F1"

    local cbFilterRow = create("Frame", combosBody, { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22), ZIndex = 37 })
    local cbFilterBtns = {}
    for i, fName in ipairs({ "All", "Presets", "Special" }) do
        local fb = create("TextButton", cbFilterRow, {
            Position = UDim2.new((i - 1) / 3, 1, 0, 0),
            Size = UDim2.new(1 / 3, -2, 1, 0),
            BackgroundColor3 = (fName == "All") and self.Theme.LightContrast or self.Theme.DarkContrast,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Font = Enum.Font.GothamSemibold,
            Text = fName,
            TextColor3 = self.Theme.TextColor,
            TextSize = 10,
            ZIndex = 38,
        })
        create("UICorner", fb, { CornerRadius = UDim.new(0, 3) })
        cbFilterBtns[fName] = fb
    end

    local cbListScroll = create("ScrollingFrame", combosBody, {
        Active = true,
        Position = UDim2.new(0, 0, 0, 28),
        Size = UDim2.new(1, 0, 0, 152),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ZIndex = 37,
    })
    create("UICorner", cbListScroll, { CornerRadius = UDim.new(0, 4) })
    applyHairlineStroke(cbListScroll, 0.9, SEMANTIC.Hairline)
    create("UIPadding", cbListScroll, { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) })
    create("UIListLayout", cbListScroll, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) })

    local cbKeyBtn = create("TextButton", combosBody, {
        Position = UDim2.new(0, 0, 0, 186),
        Size = UDim2.new(0.48, -2, 0, 26),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamBold,
        Text = "Key: " .. cbChosenKey,
        TextColor3 = Color3.fromRGB(16, 16, 18),
        TextSize = 10,
        ZIndex = 38,
    })
    create("UICorner", cbKeyBtn, { CornerRadius = UDim.new(0, 4) })

    local cbApplyBtn = create("TextButton", combosBody, {
        Position = UDim2.new(0.5, 2, 0, 186),
        Size = UDim2.new(0.5, -2, 0, 26),
        BackgroundColor3 = Color3.fromRGB(34, 197, 94),
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamBold,
        Text = "Apply Combo",
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 10,
        ZIndex = 38,
    })
    create("UICorner", cbApplyBtn, { CornerRadius = UDim.new(0, 4) })

    local cbActiveScroll = create("ScrollingFrame", combosBody, {
        Active = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 218),
        Size = UDim2.new(1, 0, 1, -218),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        ZIndex = 37,
    })
    create("UIListLayout", cbActiveScroll, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) })

    local function rebuildCombosTab()
        for fN, fb in pairs(cbFilterBtns) do
            fb.BackgroundColor3 = (fN == cbFilter) and self.Theme.LightContrast or self.Theme.DarkContrast
        end
        for _, ch in ipairs(cbListScroll:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        for _, ch in ipairs(cbActiveScroll:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        local allNames = {}
        local byKey = {}
        for k, pd in pairs(self._quickPresets or {}) do
            if type(pd) == "table" then
                local isSp = pd.isSpecial == true
                if cbFilter == "All" or (cbFilter == "Presets" and not isSp) or (cbFilter == "Special" and isSp) then
                    table.insert(allNames, k)
                end
                if pd.keybind then
                    local kn = tostring(pd.keybind)
                    byKey[kn] = byKey[kn] or {}
                    table.insert(byKey[kn], k)
                end
            end
        end
        table.sort(allNames)
        for idx, pName in ipairs(allNames) do
            local pd = self._quickPresets[pName]
            local checked = cbSelected[pName] == true
            local row = create("TextButton", cbListScroll, {
                Size = UDim2.new(1, -2, 0, 22),
                BackgroundColor3 = checked and self.Theme.LightContrast or self.Theme.Background,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "",
                LayoutOrder = idx,
                ZIndex = 38,
            })
            create("UICorner", row, { CornerRadius = UDim.new(0, 3) })
            local bx = create("Frame", row, {
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 5, 0.5, 0),
                Size = UDim2.new(0, 11, 0, 11),
                BackgroundColor3 = checked and Color3.fromRGB(255, 255, 255) or self.Theme.DarkContrast,
                BorderSizePixel = 0,
                ZIndex = 39,
            })
            create("UICorner", bx, { CornerRadius = UDim.new(0, 3) })
            if checked then
                local ck = makeText(bx, "✓", 10, Color3.fromRGB(16, 16, 18), Enum.Font.GothamBold, Enum.TextXAlignment.Center)
                ck.Size = UDim2.fromScale(1, 1)
                ck.ZIndex = 40
            end
            local tag = pd.isSpecial and "[S] " or "[P] "
            local kTag = pd.keybind and ("  •  " .. tostring(pd.keybind)) or ""
            local lbl = makeText(row, tag .. pName .. kTag, 10, self.Theme.TextColor, checked and Enum.Font.GothamSemibold or Enum.Font.Gotham, Enum.TextXAlignment.Left)
            lbl.Position = UDim2.new(0, 21, 0, 0)
            lbl.Size = UDim2.new(1, -25, 1, 0)
            lbl.TextTruncate = Enum.TextTruncate.AtEnd
            lbl.ZIndex = 39
            self:_connect(row.Activated, function()
                cbSelected[pName] = not (cbSelected[pName] == true)
                if not cbSelected[pName] then cbSelected[pName] = nil end
                rebuildCombosTab()
            end)
        end

        local order = 0
        for kn, pList in pairs(byKey) do
            if #pList > 1 then
                order += 1
                table.sort(pList)
                local cRow = create("Frame", cbActiveScroll, {
                    Size = UDim2.new(1, -2, 0, 24),
                    BackgroundColor3 = self.Theme.DarkContrast,
                    BorderSizePixel = 0,
                    LayoutOrder = order,
                    ZIndex = 38,
                })
                create("UICorner", cRow, { CornerRadius = UDim.new(0, 4) })
                local cl = makeText(cRow, "[" .. kn .. "] " .. table.concat(pList, " + "), 9, self.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Left)
                cl.Position = UDim2.new(0, 7, 0, 0)
                cl.Size = UDim2.new(1, -28, 1, 0)
                cl.TextTruncate = Enum.TextTruncate.AtEnd
                cl.ZIndex = 39
                local clr = create("TextButton", cRow, {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -4, 0.5, 0),
                    Size = UDim2.new(0, 18, 0, 18),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.GothamBold,
                    Text = "×",
                    TextColor3 = Color3.fromRGB(239, 68, 68),
                    TextSize = 12,
                    ZIndex = 39,
                })
                self:_connect(clr.Activated, function()
                    for _, pn in ipairs(pList) do
                        if self._quickPresets[pn] then self._quickPresets[pn].keybind = nil end
                    end
                    self:_saveQuickPresets()
                    rebuildCombosTab()
                    if self._refreshQuickList then self._refreshQuickList() end
                end)
            end
        end
    end

    for fN, fb in pairs(cbFilterBtns) do
        self:_connect(fb.Activated, function()
            cbFilter = fN
            rebuildCombosTab()
        end)
    end
    self:_connect(cbKeyBtn.Activated, function()
        if self._listeningKeybind then return end
        self._listeningKeybind = true
        cbKeyBtn.Text = "Press..."
        tween(cbKeyBtn, 0.12, { BackgroundColor3 = Color3.fromRGB(245, 200, 75) }, nil, nil, self)
        local conn
        conn = UserInputService.InputBegan:Connect(function(inp)
            if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
            local kc = inp.KeyCode
            if kc == Enum.KeyCode.Unknown then return end
            if conn then conn:Disconnect() end
            task.defer(function() self._listeningKeybind = false end)
            if kc ~= Enum.KeyCode.Escape then cbChosenKey = kc.Name end
            cbKeyBtn.Text = "Key: " .. cbChosenKey
            tween(cbKeyBtn, 0.12, { BackgroundColor3 = Color3.fromRGB(255, 255, 255) }, nil, nil, self)
        end)
    end)
    self:_connect(cbApplyBtn.Activated, function()
        local cnt = 0
        for pName, on in pairs(cbSelected) do
            if on and self._quickPresets[pName] then
                self._quickPresets[pName].keybind = cbChosenKey
                cnt += 1
            end
        end
        if cnt > 0 then
            self:_saveQuickPresets()
            self:_ensureGlobalKeybindDispatcher()
            rebuildCombosTab()
            if self._refreshQuickList then self._refreshQuickList() end
            self:Toast({ title = "Combo Saved", subtitle = string.format("[%s] → %d preset(s)", cbChosenKey, cnt), duration = 2.2 })
        else
            self:Toast({ title = "Combo", subtitle = "Check at least 1 preset first.", duration = 2 })
        end
    end)

    -- 3-Tab Switcher
    local function switchQuickTab(tabId)
        activeQuickTab = tabId
        body.Visible = (tabId == "Presets")
        specialBody.Visible = (tabId == "Special")
        combosBody.Visible = (tabId == "Combos")
        for id, b in pairs(qTabButtons) do
            local isAct = (id == tabId)
            tween(b, 0.14, {
                BackgroundColor3 = isAct and Color3.fromRGB(255, 255, 255) or self.Theme.DarkContrast,
                BackgroundTransparency = isAct and 0 or 1,
                TextColor3 = isAct and Color3.fromRGB(16, 16, 18) or self.Theme.TextColor,
                TextTransparency = isAct and 0 or 0.4,
            }, nil, nil, self)
        end
        if tabId == "Special" then
            rebuildSpPicker()
            rebuildSpSaved()
        elseif tabId == "Combos" then
            rebuildCombosTab()
        elseif self._refreshQuickList then
            self._refreshQuickList()
        end
    end

    self:_connect(qBtnPresets.Activated, function() switchQuickTab("Presets") end)
    self:_connect(qBtnSpecial.Activated, function() switchQuickTab("Special") end)
    self:_connect(qBtnCombos.Activated,  function() switchQuickTab("Combos") end)

    local stopAllBtn = create("TextButton", panel, {
        Name = "StopAllPresetsBtn",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 10, 1, -10),
        Size = UDim2.new(1, -20, 0, 26),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamSemibold,
        Text = "Stop All Active Presets",
        TextColor3 = self.Theme.TextColor,
        TextSize = 10,
        ZIndex = 38,
    })
    create("UICorner", stopAllBtn, { CornerRadius = UDim.new(0, 4) })
    applyHairlineStroke(stopAllBtn, 0.9, SEMANTIC.Hairline)
    self:_bindTheme(stopAllBtn, "BackgroundColor3", "DarkContrast")
    self:_bindTheme(stopAllBtn, "TextColor3", "TextColor")
    self._updateQuickStopAllLabel = function(activeCnt)
        local n = tonumber(activeCnt) or 0
        stopAllBtn.Text = string.format("Stop All (%d)", n)
        tween(stopAllBtn, 0.14, { TextTransparency = n > 0 and 0 or 0.45 }, nil, nil, self)
    end
    self._updateQuickStopAllLabel(0)
    self:_connect(stopAllBtn.MouseEnter, function()
        tween(stopAllBtn, 0.12, { BackgroundColor3 = self.Theme.LightContrast }, nil, nil, self)
    end)
    self:_connect(stopAllBtn.MouseLeave, function()
        tween(stopAllBtn, 0.14, { BackgroundColor3 = self.Theme.DarkContrast }, nil, nil, self)
    end)
    self:_connect(stopAllBtn.Activated, function()
        local stopped = 0
        for name, on in pairs(self._quickActiveState or {}) do
            if on then
                self:_setQuickPresetActive(name, false, true)
                stopped += 1
            end
        end
        if self._refreshQuickList then self._refreshQuickList() end
        self:Toast({ title = "Quick Settings", subtitle = "Stopped " .. tostring(stopped) .. " active preset(s).", duration = 2 })
    end)

    -- Keep panel glued beside main window when dragged/resized/hidden
    if self._main then
        self:_connect(self._main:GetPropertyChangedSignal("Position"), function()
            if self._quickOpen then self:_positionQuickPanel(0) end
        end)
        self:_connect(self._main:GetPropertyChangedSignal("Size"), function()
            if self._quickOpen then self:_positionQuickPanel(0) end
        end)
        self:_connect(self._main:GetPropertyChangedSignal("Visible"), function()
            if not self._main.Visible and self._quickOpen then
                self:SetQuickSettingsOpen(false)
            end
        end)
    end

    updateScopeLabels()
    return panel
end

function UI:SetQuickSettingsOpen(open)
    local nextOpen = open == true
    self._quickOpen = nextOpen
    local panel = nextOpen and self:_buildQuickSettingsPanel() or self._quickPanel
    if self._quickBtn and self._quickBtn.Parent then
        tween(self._quickBtn, 0.14, { BackgroundColor3 = nextOpen and Color3.fromRGB(212, 218, 228) or Color3.fromRGB(255, 255, 255) }, nil, nil, self)
    end
    if not panel or not panel.Parent then return self._quickOpen end
    if nextOpen then
        if self._onQuickTabChanged then pcall(self._onQuickTabChanged) end
        if self._refreshQuickList then self._refreshQuickList() end
        local tx, ty = self:_positionQuickPanel(-12)
        panel.Visible = true
        panel.BackgroundTransparency = 0.65
        tween(panel, 0.22, {
            Position = UDim2.new(0, tx, 0, ty),
            BackgroundTransparency = 0.04,
        }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
    else
        if self._closePresetGearPopover then self:_closePresetGearPopover() end
        local tx, ty = self:_positionQuickPanel(0)
        tween(panel, 0.16, {
            Position = UDim2.new(0, tx - 10, 0, ty),
            BackgroundTransparency = 1,
        }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        task.delay(0.17, function()
            if not self._quickOpen and panel and panel.Parent then
                panel.Visible = false
            end
        end)
    end
    return self._quickOpen
end

function UI:ToggleQuickSettings()
    if self._keyLocked == true then return end
    return self:SetQuickSettingsOpen(not self._quickOpen)
end

function UI:_getWindowStatePath()
    local folder = tostring(self._configFolder or "WuanyxUI")
    return folder, folder .. "/window_state.json"
end

function UI:_saveWindowState()
    if not self._rememberWinPos or not self._main or not self._main.Parent then return false end
    if type(writefile) ~= "function" then return false end
    local folder, p = self:_getWindowStatePath()
    if type(isfolder) == "function" and type(makefolder) == "function" then
        pcall(function() if not isfolder(folder) then makefolder(folder) end end)
    end
    local pos = self._main.Position
    local data = { xs = pos.X.Scale, xo = pos.X.Offset, ys = pos.Y.Scale, yo = pos.Y.Offset }
    local okE, enc = pcall(function() return HttpService:JSONEncode(data) end)
    if not okE then return false end
    return pcall(writefile, p, enc)
end

function UI:_loadWindowState()
    if not self._main or not self._main.Parent then return false end
    if type(readfile) ~= "function" then return false end
    local _, p = self:_getWindowStatePath()
    local okR, raw = pcall(readfile, p)
    if okR and type(raw) == "string" and #raw > 0 then
        local okD, dec = pcall(function() return HttpService:JSONDecode(raw) end)
        if okD and type(dec) == "table" and tonumber(dec.xo) and tonumber(dec.yo) then
            self._main.Position = UDim2.new(tonumber(dec.xs) or 0, tonumber(dec.xo), tonumber(dec.ys) or 0, tonumber(dec.yo))
            return true
        end
    end
    return false
end

function UI:_playClickSound()
    if not self._uiSoundEnabled then return end
    pcall(function()
        local ss = game:GetService("SoundService")
        local s = self._clickSoundObj
        if not s or not s.Parent then
            s = Instance.new("Sound")
            s.Name = "WuanyxUIClick"
            s.SoundId = "rbxassetid://6895079853"
            s.Parent = ss
            self._clickSoundObj = s
        end
        s.Volume = math.clamp(tonumber(self._uiSoundVolume) or 0.35, 0, 1)
        s:Play()
    end)
end

function UI:ExportQuickPresetsJson()
    self:_loadQuickPresets()
    local okE, enc = pcall(function() return HttpService:JSONEncode(self._quickPresets or {}) end)
    if okE then return true, enc end
    return false, tostring(enc)
end

function UI:ImportQuickPresetsFromJsonOrUrl(input)
    local raw = tostring(input or ""):match("^%s*(.-)%s*$") or ""
    if raw == "" then return false, "Empty JSON / URL" end
    if raw:match("^https?://") then
        local okH, body = pcall(function() return game:HttpGet(raw) end)
        if not okH or type(body) ~= "string" or body == "" then
            return false, "Failed to download URL"
        end
        raw = body
    end
    local okD, dec = pcall(function() return HttpService:JSONDecode(raw) end)
    if not okD or type(dec) ~= "table" then
        return false, "Invalid JSON format"
    end
    self:_loadQuickPresets()
    local count = 0
    for name, pData in pairs(dec) do
        if type(name) == "string" and type(pData) == "table" then
            self._quickPresets[name] = pData
            count += 1
        end
    end
    self:_saveQuickPresets()
    if self._refreshQuickList then self._refreshQuickList() end
    return true, count
end

function UI:SetWindowOpacity(percent)
    local pct = math.clamp(tonumber(percent) or 100, 50, 100)
    self._windowOpacityPct = pct
    local tr = math.clamp(1 - (pct / 100), 0, 0.5)
    if self._main and self._main.Parent then
        tween(self._main, 0.14, { ImageTransparency = tr }, nil, nil, self)
    end
    if self._quickPanel and self._quickPanel.Parent and self._quickOpen then
        tween(self._quickPanel, 0.14, { BackgroundTransparency = math.clamp(tr + 0.04, 0.04, 0.54) }, nil, nil, self)
    end
end

function UI:_getControlKeybindsPath()
    local folder = tostring(self._configFolder or "WuanyxUI")
    return folder, folder .. "/control_keybinds.json"
end

function UI:_loadControlKeybinds()
    if self._controlKeybindsLoaded then return end
    self._controlKeybindsLoaded = true
    self._controlKeybinds = self._controlKeybinds or {}
    if type(readfile) ~= "function" then return end
    local _, p = self:_getControlKeybindsPath()
    local okR, raw = pcall(readfile, p)
    if okR and type(raw) == "string" and #raw > 0 then
        local okD, dec = pcall(function() return HttpService:JSONDecode(raw) end)
        if okD and type(dec) == "table" then
            self._controlKeybinds = dec
        end
    end
end

function UI:_saveControlKeybinds()
    if type(writefile) ~= "function" then return false end
    local folder, p = self:_getControlKeybindsPath()
    if type(isfolder) == "function" and type(makefolder) == "function" then
        pcall(function() if not isfolder(folder) then makefolder(folder) end end)
    end
    local okE, enc = pcall(function() return HttpService:JSONEncode(self._controlKeybinds or {}) end)
    if not okE then return false end
    return pcall(writefile, p, enc)
end

function UI:_ensureGlobalKeybindDispatcher()
    if self._globalKbConn then return end
    self:_loadControlKeybinds()
    self:_loadQuickPresets()
    if not self._quickAutoEnabledOnce then
        self._quickAutoEnabledOnce = true
        task.defer(function()
            for pName, pData in pairs(self._quickPresets or {}) do
                if type(pData) == "table" and pData.autoEnable == true then
                    self:_setQuickPresetActive(pName, true, true)
                end
            end
            if self._refreshQuickList then self._refreshQuickList() end
        end)
    end
    self._globalKbConn = self:_connect(UserInputService.InputBegan, function(inp, gpe)
        if gpe or self._destroyed or self._listeningKeybind then return end
        if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if UserInputService:GetFocusedTextBox() then return end
        local keyName = inp.KeyCode.Name
        if not keyName or keyName == "Unknown" then return end

        for pName, pData in pairs(self._quickPresets or {}) do
            if type(pData) == "table" and pData.keybind == keyName then
                local nextOn = not (self._quickActiveState and self._quickActiveState[pName] == true)
                self:_setQuickPresetActive(pName, nextOn)
                if pData.notify ~= false then
                    self:Toast({
                        title = "Preset " .. (nextOn and "ON" or "OFF"),
                        subtitle = pName .. "  [" .. keyName .. "]",
                        duration = 1.6,
                    })
                end
            end
        end

        for ctrlKey, boundName in pairs(self._controlKeybinds or {}) do
            if boundName == keyName then
                local h = self._controls and self._controls[ctrlKey]
                if h and not h._destroyed then
                    local t = tostring(h._type or "")
                    if t == "Boolean" and type(h.Get) == "function" and type(h.Set) == "function" then
                        local okG, cur = pcall(h.Get, h)
                        if okG then pcall(h.Set, h, not (cur == true)) end
                    elseif (t == "Button" or t == "HoldButton") and type(h._callback) == "function" then
                        h._lastPressedAt = os.clock()
                        task.spawn(safeCall, h._callback)
                    end
                end
            end
        end
    end)
end

function UI:OpenControlKeybindPicker(handle)
    if not handle or handle._destroyed or not self._gui then return end
    self:_loadControlKeybinds()
    self:_ensureGlobalKeybindDispatcher()
    if self._ctrlKbListener then
        pcall(function() self._ctrlKbListener:Disconnect() end)
        self._ctrlKbListener = nil
    end
    self._listeningKeybind = true
    local title = tostring((handle.Options and handle.Options.title) or handle.ConfigKey or "Control")
    local curKey = self._controlKeybinds[handle.ConfigKey] or "None"

    self:Toast({
        title = "Bind Key: " .. title,
        subtitle = "Press any key... (Current: " .. tostring(curKey) .. " | Backspace clears)",
        duration = 4,
    })

    self._ctrlKbListener = UserInputService.InputBegan:Connect(function(inp)
        if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
        local kc = inp.KeyCode
        if kc == Enum.KeyCode.Unknown then return end
        if self._ctrlKbListener then
            pcall(function() self._ctrlKbListener:Disconnect() end)
            self._ctrlKbListener = nil
        end
        task.defer(function() self._listeningKeybind = false end)

        if kc == Enum.KeyCode.Backspace or kc == Enum.KeyCode.Delete or kc == Enum.KeyCode.Escape then
            handle:SetKeybind(nil)
            self:Toast({ title = "Keybind Cleared", subtitle = title, duration = 1.8 })
        else
            handle:SetKeybind(kc)
            self:Toast({ title = "Keybind Set", subtitle = title .. " → [" .. kc.Name .. "]", duration = 2 })
        end
    end)
end

function UI:FormatBoundKeysSummary()
    self:_loadQuickPresets()
    self:_loadControlKeybinds()
    local lines = {}
    local byKey = {}
    for pName, pData in pairs(self._quickPresets or {}) do
        if type(pData) == "table" and pData.keybind then
            local kn = tostring(pData.keybind)
            byKey[kn] = byKey[kn] or {}
            table.insert(byKey[kn], tostring(pName))
        end
    end
    for kn, pList in pairs(byKey) do
        table.sort(pList)
        if #pList > 1 then
            table.insert(lines, "[Combo " .. kn .. "] " .. table.concat(pList, " + "))
        else
            table.insert(lines, "[Preset] " .. pList[1] .. " → " .. kn)
        end
    end
    for ctrlKey, kn in pairs(self._controlKeybinds or {}) do
        local h = self._controls and self._controls[ctrlKey]
        local label = (h and h.Options and h.Options.title) or ctrlKey
        table.insert(lines, "[Control] " .. tostring(label) .. " → " .. tostring(kn))
    end
    table.sort(lines)
    if #lines == 0 then
        return "No custom keybinds set.\n• Presets: click the key pill on a card in Quick Settings.\n• Controls: right-click any Toggle, Button, or HoldButton."
    end
    return table.concat(lines, "\n")
end

function UI:_closePresetGearPopover()
    if self._presetGearOutside then
        pcall(function() self._presetGearOutside:Disconnect() end)
        self._presetGearOutside = nil
    end
    if self._presetGearPopover and self._presetGearPopover.Parent then
        local pop = self._presetGearPopover
        self._presetGearPopover = nil
        tween(pop, 0.14, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        task.delay(0.15, function()
            if pop and pop.Parent then pop:Destroy() end
        end)
    else
        self._presetGearPopover = nil
    end
    self._presetGearTarget = nil
end

function UI:_openPresetGearPopover(pName, pData, anchorBtn)
    if not self._gui or not pData or not anchorBtn then return end
    if self._presetGearTarget == pName and self._presetGearPopover and self._presetGearPopover.Parent then
        self:_closePresetGearPopover()
        return
    end
    self:_closePresetGearPopover()
    self._presetGearTarget = pName

    local popW = 216
    local pop = create("Frame", self._gui, {
        Name = "WuanyxPresetGearPopover",
        BackgroundColor3 = self.Theme.Background,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        Size = UDim2.new(0, popW, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ZIndex = 58,
    })
    create("UICorner", pop, { CornerRadius = UDim.new(0, 4) })
    applyHairlineStroke(pop, 0.84, SEMANTIC.Hairline)
    create("UIPadding", pop, {
        PaddingTop = UDim.new(0, 8),
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
    })
    create("UIListLayout", pop, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) })
    self:_bindTheme(pop, "BackgroundColor3", "Background")
    self._presetGearPopover = pop

    local gPos = self._gui.AbsolutePosition
    local gSize = self._gui.AbsoluteSize
    local aPos = anchorBtn.AbsolutePosition - gPos
    local aSize = anchorBtn.AbsoluteSize
    local tx = aPos.X + aSize.X + 8
    if tx + popW > gSize.X - 8 then
        tx = math.max(8, aPos.X - popW - 8)
    end
    local ty = math.clamp(aPos.Y - 12, 8, math.max(8, gSize.Y - 250))
    pop.Position = UDim2.new(0, tx, 0, ty)

    -- Header
    local hdr = makeText(pop, "Settings • " .. tostring(pName), 11, self.Theme.TextColor, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    hdr.Size = UDim2.new(1, 0, 0, 16)
    hdr.TextTruncate = Enum.TextTruncate.AtEnd
    hdr.LayoutOrder = 1
    hdr.ZIndex = 59
    self:_bindTheme(hdr, "TextColor3", "TextColor")

    local function makePopToggle(labelTxt, initial, order, onChange)
        local row = create("Frame", pop, {
            Size = UDim2.new(1, 0, 0, 22),
            BackgroundColor3 = self.Theme.DarkContrast,
            BorderSizePixel = 0,
            LayoutOrder = order,
            ZIndex = 59,
        })
        create("UICorner", row, { CornerRadius = UDim.new(0, 4) })
        local l = makeText(row, labelTxt, 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
        l.Position = UDim2.new(0, 7, 0, 0)
        l.Size = UDim2.new(1, -46, 1, 0)
        l.ZIndex = 60
        local val = initial == true
        local sw = create("TextButton", row, {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -6, 0.5, 0),
            Size = UDim2.new(0, 32, 0, 14),
            BackgroundColor3 = val and Color3.fromRGB(34, 197, 94) or self.Theme.LightContrast,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            ZIndex = 60,
        })
        create("UICorner", sw, { CornerRadius = UDim.new(1, 0) })
        local knob = create("Frame", sw, {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = val and UDim2.new(1, -12, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
            Size = UDim2.new(0, 12, 0, 12),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BorderSizePixel = 0,
            ZIndex = 61,
        })
        create("UICorner", knob, { CornerRadius = UDim.new(1, 0) })
        self:_connect(sw.Activated, function()
            val = not val
            tween(sw, 0.14, { BackgroundColor3 = val and Color3.fromRGB(34, 197, 94) or self.Theme.LightContrast }, nil, nil, self)
            tween(knob, 0.14, { Position = val and UDim2.new(1, -12, 0.5, 0) or UDim2.new(0, 2, 0.5, 0) }, nil, nil, self)
            onChange(val)
        end)
    end

    makePopToggle("Auto-enable on Load", pData.autoEnable == true, 2, function(v)
        pData.autoEnable = v
        self:_saveQuickPresets()
    end)
    makePopToggle("Notify on Toggle", pData.notify ~= false, 3, function(v)
        pData.notify = v
        self:_saveQuickPresets()
    end)
    makePopToggle("Lock Preset", pData.locked == true, 4, function(v)
        pData.locked = v
        self:_saveQuickPresets()
        if self._refreshQuickList then self._refreshQuickList() end
    end)

    -- Replay Delay input
    local delayRow = create("Frame", pop, {
        Size = UDim2.new(1, 0, 0, 24),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        LayoutOrder = 5,
        ZIndex = 59,
    })
    create("UICorner", delayRow, { CornerRadius = UDim.new(0, 4) })
    local dLbl = makeText(delayRow, "Btn Delay (s)", 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    dLbl.Position = UDim2.new(0, 7, 0, 0)
    dLbl.Size = UDim2.new(1, -56, 1, 0)
    dLbl.ZIndex = 60
    local dBox = create("TextBox", delayRow, {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -5, 0.5, 0),
        Size = UDim2.new(0, 42, 0, 16),
        BackgroundColor3 = self.Theme.Background,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamSemibold,
        Text = tostring(tonumber(pData.actionDelay) or 0),
        TextColor3 = self.Theme.TextColor,
        TextSize = 10,
        ClearTextOnFocus = false,
        ZIndex = 60,
    })
    create("UICorner", dBox, { CornerRadius = UDim.new(0, 3) })
    self:_connect(dBox.FocusLost, function()
        local num = math.clamp(tonumber(dBox.Text) or 0, 0, 10)
        dBox.Text = tostring(num)
        pData.actionDelay = num
        self:_saveQuickPresets()
    end)

    -- Note input
    local noteBg = create("Frame", pop, {
        Size = UDim2.new(1, 0, 0, 24),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        LayoutOrder = 6,
        ZIndex = 59,
    })
    create("UICorner", noteBg, { CornerRadius = UDim.new(0, 4) })
    local nBox = create("TextBox", noteBg, {
        Position = UDim2.new(0, 7, 0, 0),
        Size = UDim2.new(1, -14, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        PlaceholderText = "Add a note...",
        PlaceholderColor3 = SEMANTIC.Placeholder,
        Text = tostring(pData.note or ""),
        TextColor3 = self.Theme.TextColor,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        ZIndex = 60,
    })
    self:_connect(nBox.FocusLost, function()
        pData.note = tostring(nBox.Text or "")
        self:_saveQuickPresets()
    end)

    -- Mutual Exclusion Dropdown: Presets that CANNOT run together with this preset
    pData.conflicts = type(pData.conflicts) == "table" and pData.conflicts or {}
    local cOpen = false
    local function countConflicts()
        local cnt = 0
        for k, v in pairs(pData.conflicts) do
            if v == true and k ~= pName and self._quickPresets[k] then cnt += 1 end
        end
        return cnt
    end

    local cBtn = create("TextButton", pop, {
        Size = UDim2.new(1, 0, 0, 24),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        LayoutOrder = 7,
        ZIndex = 59,
    })
    create("UICorner", cBtn, { CornerRadius = UDim.new(0, 4) })
    local cLbl = makeText(cBtn, "Conflicts: None", 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    cLbl.Position = UDim2.new(0, 7, 0, 0)
    cLbl.Size = UDim2.new(1, -24, 1, 0)
    cLbl.TextTruncate = Enum.TextTruncate.AtEnd
    cLbl.ZIndex = 60
    local cChev, _ = createIconVisual(cBtn, "chevron-down", "v", 11, self.Theme.TextColor, 0.3, 60, "ConflictChev")
    cChev.AnchorPoint = Vector2.new(1, 0.5)
    cChev.Position = UDim2.new(1, -6, 0.5, 0)

    local function updateConflictLabel()
        local cnt = countConflicts()
        cLbl.Text = cnt > 0 and ("Cannot run with: " .. tostring(cnt)) or "Cannot run with: None"
    end
    updateConflictLabel()

    local cList = create("ScrollingFrame", pop, {
        Active = true,
        Size = UDim2.new(1, 0, 0, 0),
        BackgroundColor3 = self.Theme.DarkContrast,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2,
        Visible = false,
        ClipsDescendants = true,
        LayoutOrder = 8,
        ZIndex = 60,
    })
    create("UICorner", cList, { CornerRadius = UDim.new(0, 4) })
    create("UIPadding", cList, { PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3), PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 3) })
    create("UIListLayout", cList, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) })

    local function rebuildConflictList()
        for _, ch in ipairs(cList:GetChildren()) do
            if ch:IsA("GuiObject") then ch:Destroy() end
        end
        local others = {}
        for k, _ in pairs(self._quickPresets or {}) do
            if k ~= pName then table.insert(others, k) end
        end
        table.sort(others)
        if #others == 0 then
            local emp = makeText(cList, "No other presets.", 10, self.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Center)
            emp.Size = UDim2.new(1, 0, 0, 20)
            emp.TextTransparency = 0.5
            emp.ZIndex = 61
            return
        end
        for idx, oName in ipairs(others) do
            local checked = pData.conflicts[oName] == true
            local r = create("TextButton", cList, {
                Size = UDim2.new(1, -2, 0, 20),
                BackgroundColor3 = checked and self.Theme.LightContrast or self.Theme.Background,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "",
                LayoutOrder = idx,
                ZIndex = 61,
            })
            create("UICorner", r, { CornerRadius = UDim.new(0, 3) })
            local bx = create("Frame", r, {
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 5, 0.5, 0),
                Size = UDim2.new(0, 12, 0, 12),
                BackgroundColor3 = checked and Color3.fromRGB(239, 68, 68) or self.Theme.DarkContrast,
                BorderSizePixel = 0,
                ZIndex = 62,
            })
            create("UICorner", bx, { CornerRadius = UDim.new(0, 2) })
            if checked then
                local xm = makeText(bx, "×", 10, Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, Enum.TextXAlignment.Center)
                xm.Size = UDim2.fromScale(1, 1)
                xm.ZIndex = 63
            end
            local ol = makeText(r, oName, 10, self.Theme.TextColor, checked and Enum.Font.GothamSemibold or Enum.Font.Gotham, Enum.TextXAlignment.Left)
            ol.Position = UDim2.new(0, 20, 0, 0)
            ol.Size = UDim2.new(1, -24, 1, 0)
            ol.TextTruncate = Enum.TextTruncate.AtEnd
            ol.ZIndex = 62
            self:_connect(r.Activated, function()
                pData.conflicts[oName] = not (pData.conflicts[oName] == true)
                if not pData.conflicts[oName] then pData.conflicts[oName] = nil end
                self:_saveQuickPresets()
                updateConflictLabel()
                rebuildConflictList()
            end)
        end
    end

    self:_connect(cBtn.Activated, function()
        cOpen = not cOpen
        tween(cChev, 0.16, { Rotation = cOpen and 180 or 0 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        if cOpen then
            rebuildConflictList()
            cList.Visible = true
            tween(cList, 0.18, { Size = UDim2.new(1, 0, 0, 82) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
        else
            tween(cList, 0.15, { Size = UDim2.new(1, 0, 0, 0) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)
            task.delay(0.16, function()
                if not cOpen and cList and cList.Parent then cList.Visible = false end
            end)
        end
    end)

    -- Duplicate Preset button
    local dupBtn = create("TextButton", pop, {
        Size = UDim2.new(1, 0, 0, 24),
        BackgroundColor3 = self.Theme.LightContrast,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamSemibold,
        Text = "Duplicate Preset",
        TextColor3 = self.Theme.TextColor,
        TextSize = 10,
        LayoutOrder = 9,
        ZIndex = 59,
    })
    create("UICorner", dupBtn, { CornerRadius = UDim.new(0, 4) })
    self:_connect(dupBtn.Activated, function()
        local baseName = tostring(pName) .. " (Copy)"
        local newName = baseName
        local idx = 2
        while self._quickPresets[newName] do
            newName = tostring(pName) .. " (Copy " .. tostring(idx) .. ")"
            idx += 1
        end
        local okE, enc = pcall(function() return HttpService:JSONEncode(pData) end)
        local okD, cloned = okE and pcall(function() return HttpService:JSONDecode(enc) end) or false, nil
        if okD and type(cloned) == "table" then
            cloned.name = newName
            cloned.locked = false
            cloned.keybind = nil
            cloned.updatedAt = os.date("%H:%M")
            self._quickPresets[newName] = cloned
            self:_saveQuickPresets()
            if self._refreshQuickList then self._refreshQuickList() end
            self:Toast({ title = "Preset Duplicated", subtitle = newName, duration = 2 })
        end
        self:_closePresetGearPopover()
    end)

    tween(pop, 0.16, { BackgroundTransparency = 0.04 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, self)

    self._presetGearOutside = UserInputService.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            if not pop.Parent then self:_closePresetGearPopover(); return end
            local mp = inp.Position
            local pp, ps = pop.AbsolutePosition, pop.AbsoluteSize
            local ap, as = anchorBtn.AbsolutePosition, anchorBtn.AbsoluteSize
            local inPop = mp.X >= pp.X and mp.X <= pp.X + ps.X and mp.Y >= pp.Y and mp.Y <= pp.Y + ps.Y
            local inAnc = mp.X >= ap.X and mp.X <= ap.X + as.X and mp.Y >= ap.Y and mp.Y <= ap.Y + as.Y
            if not inPop and not inAnc then
                self:_closePresetGearPopover()
            end
        end
    end)
end

function UI:Destroy()
    if self._antiStuckSaved then pcall(function() self:RestoreAntiStuck() end) end
    if self._ctrlKbListener then pcall(function() self._ctrlKbListener:Disconnect() end); self._ctrlKbListener = nil end
    if self._presetGearOutside then pcall(function() self._presetGearOutside:Disconnect() end); self._presetGearOutside = nil end
    if self._activeKeyListenConn then pcall(function() self._activeKeyListenConn:Disconnect() end); self._activeKeyListenConn = nil end
    if self._quickPanel and self._quickPanel.Parent then pcall(function() self._quickPanel:Destroy() end) end
    self._quickPanel = nil
    if self._eyeOverlayGui and self._eyeOverlayGui.Parent then pcall(function() self._eyeOverlayGui:Destroy() end) end
    self._eyeOverlayGui = nil
    if self._destroyed then return end
    self._destroyed = true
    if self._controls then
        local snapshot = {}
        for _, handle in pairs(self._controls) do
            snapshot[#snapshot + 1] = handle
        end
        for i = 1, #snapshot do
            local h = snapshot[i]
            if h and not h._destroyed and type(h.Destroy) == "function" then
                pcall(h.Destroy, h)
            end
        end
    end
    if self._activeNotification then
        pcall(self._activeNotification)
        self._activeNotification = nil
    end
    self._prewarmRunning = false
    self._prewarmScheduled = false
    self._prewarmHandle = nil
    if self._chunkTasks then
        for taskHandle in pairs(self._chunkTasks) do
            pcall(function() taskHandle:Cancel() end)
        end
        table.clear(self._chunkTasks)
    end
    if self._overlays then
        for ov in pairs(self._overlays) do
            pcall(function() if ov and ov.Parent then ov:Destroy() end end)
        end
        table.clear(self._overlays)
    end
    -- [OPT:MEMORY] Disconnect every tracked connection in hash set and release all registries.
    for connection in pairs(self._connections) do
        pcall(function() connection:Disconnect() end)
    end
    table.clear(self._connections)
    for animation in pairs(self._tweens) do
        pcall(function() animation:Cancel() end)
    end
    table.clear(self._tweens)
    self._saveDebounceToken = (self._saveDebounceToken or 0) + 1
    for index = #self._notifications, 1, -1 do
        local entry = self._notifications[index]
        if entry and entry.close then pcall(entry.close, false, false) end
    end
    table.clear(self._notifications)
    table.clear(self._keybinds)
    table.clear(self._keybindMap)
    table.clear(self._themeObjects)
    table.clear(self._themeBuckets)
    table.clear(self._dirtyThemeKeys)
    table.clear(self._state)
    table.clear(self._stateListeners)
    table.clear(self._pendingConfig)
    if self._errors then table.clear(self._errors) end
    if self._statusBarConn then
        pcall(function() self._statusBarConn:Disconnect() end)
        self._statusBarConn = nil
    end
    if self._viewportConnection then
        pcall(function() self._viewportConnection:Disconnect() end)
        self._viewportConnection = nil
    end
    if self._cameraConnection then
        pcall(function() self._cameraConnection:Disconnect() end)
        self._cameraConnection = nil
    end
    self._activeGearClose = nil
    if self._closeActiveOverlay then self:_closeActiveOverlay() end
    if self._teardownEnv and self._instanceId then
        if self._teardownEnv._venyxActiveInstances then
            self._teardownEnv._venyxActiveInstances[self._instanceId] = nil
        end
        if self._teardownEnv._wuanyxRegistry then
            self._teardownEnv._wuanyxRegistry[self._instanceId] = nil
            for _, item in pairs(self._teardownEnv._wuanyxRegistry) do
                if item and item.ui and item.ui._syncReopenStack then
                    pcall(item.ui._syncReopenStack, self._teardownEnv)
                    break
                end
            end
            local remaining = 0
            for _, item in pairs(self._teardownEnv._wuanyxRegistry) do
                if item and item.ui and not item.ui._destroyed then remaining += 1 end
            end
            if remaining == 0 and self._teardownEnv._wuanyxSwitcherGui and self._teardownEnv._wuanyxSwitcherGui.Parent then
                pcall(function() self._teardownEnv._wuanyxSwitcherGui:Destroy() end)
                self._teardownEnv._wuanyxSwitcherGui = nil
                self._teardownEnv._wuanyxSwitcherOpen = false
            elseif type(self._teardownEnv._wuanyxRefreshSwitcher) == "function" then
                pcall(self._teardownEnv._wuanyxRefreshSwitcher)
            end
        end
        if self._teardownEnv._venyxTeardownEvents and self._teardownEnv._venyxTeardownEvents[self._instanceId] == self._teardownEvent then
            self._teardownEnv._venyxTeardownEvents[self._instanceId] = nil
        end
    end
    self._teardownEvent = nil
    if self._teardownConn then
        pcall(function() self._teardownConn:Disconnect() end)
        self._teardownConn = nil
    end
    if self._gui and self._gui.Parent then self._gui:Destroy() end
    self._controls = {}
    self.pages = {}
end

-- [OPT:GPU] Runtime Low GPU toggle (hides Glow ImageSlice layers for weaker devices).
function UI:SetLowGpu(enabled)
    self._lowGpu = enabled == true
    if self._mainGlow and self._mainGlow.Parent then self._mainGlow.Visible = not self._lowGpu end
    return self._lowGpu
end

-- [OPT:FASTBOOT][OPT:GPU] Per-UI Reduced Motion toggle (does NOT leak to other UI instances).
function UI:SetReducedMotion(enabled)
    self._reducedMotion = enabled == true
    return self._reducedMotion
end

function UI:SetReduceTransparency(enabled)
    self._reduceTransparency = enabled == true
    return self._reduceTransparency
end

function UI:SetSuppressNotifications(enabled)
    self._suppressNotifications = enabled == true
    return self._suppressNotifications
end

function UI:TrimInstancePool()
    local cleared = 0
    if type(self._instancePool) == "table" then
        for _, bucket in pairs(self._instancePool) do
            if type(bucket) == "table" then
                for i = #bucket, 1, -1 do
                    local inst = bucket[i]
                    bucket[i] = nil
                    if inst and typeof(inst) == "Instance" and inst.Parent then
                        pcall(function() inst:Destroy() end)
                    end
                    cleared = cleared + 1
                end
            end
        end
    end
    return cleared
end

-- [OPT:FASTBOOT] Optimize / Anti-Lag Display Mode: "Normal" | "Balanced" | "Ultra" (accepts "Performance" alias)
function UI:SetPerformanceMode(mode)
    local m = tostring(mode or "Normal")
    local lower = m:lower()
    if lower == "ultra" then
        self._performanceMode = "Ultra"
        self:SetLowGpu(true)
        self:SetReducedMotion(true)
        self:SetReduceTransparency(true)
        self:SetAutoSleep(true)
        self._frameBudgetMs = 8
        self._virtualOverscan = 1
    elseif lower == "balanced" or lower == "performance" or lower == "perf" then
        self._performanceMode = "Balanced"
        self:SetLowGpu(true)
        self:SetReducedMotion(false)
        self:SetReduceTransparency(false)
        self:SetAutoSleep(true)
        self._frameBudgetMs = 6
        self._virtualOverscan = 2
    else
        self._performanceMode = "Normal"
        self:SetLowGpu(false)
        self:SetReducedMotion(false)
        self:SetReduceTransparency(false)
        self._frameBudgetMs = 4
        self._virtualOverscan = 4
    end
    return self._performanceMode
end

-- [OPT:FASTBOOT] Smart Adaptive Mode: samples live FPS & auto-switches Optimize tier with hysteresis to prevent flickering
function UI:SetAdaptiveOptimize(enabled, onChange)
    self._adaptiveOptimize = enabled == true
    if self._adaptiveConn then
        self:_disconnectTracked(self._adaptiveConn)
        self._adaptiveConn = nil
    end
    if not self._adaptiveOptimize then
        return false
    end
    local frames = 0
    local sampleStart = os.clock()
    local lastSwitch = 0
    self._lastAdaptiveFps = self._lastAdaptiveFps or 60
    self._adaptiveConn = self:_connect(RunService.RenderStepped, function()
        if self._destroyed or not self._adaptiveOptimize then
            if self._adaptiveConn then
                self:_disconnectTracked(self._adaptiveConn)
                self._adaptiveConn = nil
            end
            return
        end
        frames = frames + 1
        local now = os.clock()
        local elapsed = now - sampleStart
        if elapsed >= 1.5 then
            local fps = math.floor(frames / elapsed + 0.5)
            self._lastAdaptiveFps = fps
            frames = 0
            sampleStart = now
            if now - lastSwitch >= 3.0 then
                local current = self:GetPerformanceMode()
                local nextMode = current
                if fps < 35 then
                    nextMode = "Ultra"
                elseif fps >= 35 and fps <= 52 then
                    nextMode = "Balanced"
                elseif fps > 55 then
                    nextMode = "Normal"
                end
                if nextMode ~= current then
                    lastSwitch = now
                    self:SetPerformanceMode(nextMode)
                    if type(onChange) == "function" then
                        safeCall(onChange, nextMode, fps)
                    end
                end
            end
        end
    end)
    return true
end

function UI:GetPerformanceMode()
    return self._performanceMode or "Normal"
end

function UI:IsControlTripped(sourceLabel)
    return (self._crashTripped and self._crashTripped[tostring(sourceLabel or "UI")] == true) or false
end

function UI:ResetCrashGuard(sourceLabel)
    if sourceLabel ~= nil then
        local key = tostring(sourceLabel)
        if self._crashCounts then self._crashCounts[key] = nil end
        if self._crashTripped then self._crashTripped[key] = nil end
    else
        if self._crashCounts then table.clear(self._crashCounts) end
        if self._crashTripped then table.clear(self._crashTripped) end
    end
    return self
end

function UI:GetLastCrash()
    return self._lastCrash
end

function UI:ShowCrashRecovery(entry)
    entry = entry or self._lastCrash
    if not entry or self._destroyed or self._crashModalOpen then return false end
    self._crashModalOpen = true
    local logText = string.format(
        "Source: %s\nTime (UTC): %s\nError: %s\nTraceback:\n%s",
        tostring(entry.source or "UI"),
        tostring(entry.timestampUtc or os.date("!%Y-%m-%dT%H:%M:%SZ")),
        tostring(entry.message or "Unknown"),
        tostring(entry.traceback or "N/A")
    )
    local shortMsg = tostring(entry.message or "Unknown error")
    if #shortMsg > 200 then shortMsg = shortMsg:sub(1, 200) .. "..." end

    self:Popup({
        title = "UI Crash Handler",
        content = "Error in [" .. tostring(entry.source or "UI") .. "]:\n" .. shortMsg,
        options = {
            {
                text = "Copy Log",
                style = "neutral",
                callback = function()
                    self._crashModalOpen = false
                    if type(setclipboard) == "function" then
                        setclipboard(logText)
                        self:Toast({ title = "Copied", subtitle = "Crash log copied to clipboard.", duration = 2.5 })
                    else
                        self:Toast({ title = "Unavailable", subtitle = "Clipboard API not available.", duration = 2.5 })
                    end
                end,
            },
            {
                text = "Send Report",
                style = "primary",
                callback = function()
                    self._crashModalOpen = false
                    task.spawn(function()
                        local ok, msg = self:SendBugReport({
                            category = "Crash / Script Error",
                            severity = "Critical",
                            summary = "Crash in " .. tostring(entry.source or "UI"),
                            description = logText:sub(1, 1800),
                            includeDebug = true,
                        })
                        self:Toast({ title = ok and "Crash Reported" or "Report Failed", subtitle = tostring(msg), duration = 3 })
                    end)
                end,
            },
            {
                text = "Destroy UI",
                style = "danger",
                callback = function()
                    self._crashModalOpen = false
                    self:Destroy()
                end,
            },
            {
                text = "Continue",
                style = "neutral",
                callback = function()
                    self._crashModalOpen = false
                end,
            },
        },
    })
    return true
end

function UI:_autoReportCrash(entry)
    if not self._autoReportCrashes or self._destroyed then return false end
    local cfg = type(self._bugReportConfig) == "table" and self._bugReportConfig or {}
    local url = tostring(cfg.webhookUrl or "")
    if url == "" or url:find("YOUR_APPS_SCRIPT", 1, true) then return false end

    local cap = self._crashSessionCap or 5
    if (self._crashAutoSentCount or 0) >= cap then return false end

    local sig = tostring(entry.source or "UI") .. "|" .. tostring(entry.message or ""):sub(1, 120)
    if not self._crashSentSignatures then self._crashSentSignatures = {} end
    if self._crashSentSignatures[sig] then return false end

    local cd = self._crashCooldown or 30
    local now = os.clock()
    if self._lastCrashAutoSentAt and (now - self._lastCrashAutoSentAt) < cd then
        return false
    end

    self._crashSentSignatures[sig] = true
    self._lastCrashAutoSentAt = now
    self._crashAutoSentCount = (self._crashAutoSentCount or 0) + 1

    local desc = string.format(
        "[AUTO CRASH REPORT]\nSource: %s\nCount: %s\nError: %s\nTraceback:\n%s",
        tostring(entry.source or "UI"),
        tostring(entry.count or 1),
        tostring(entry.message or "Unknown"),
        tostring(entry.traceback or "N/A")
    ):sub(1, 1800)

    task.spawn(function()
        pcall(function()
            self:SendBugReport({
                category = "Crash / Script Error",
                severity = (entry.tripped and "Critical") or "High",
                summary = "[AUTO] " .. tostring(entry.source or "UI") .. ": " .. tostring(entry.message or "Error"):sub(1, 100),
                description = desc,
                includeDebug = true,
                includePlayerInfo = false,
                _isAutoCrash = true,
            })
        end)
    end)
    return true
end

function UI:_recordError(sourceLabel, err, tracebackStr, showModal)
    if not self._errors then self._errors = {} end
    local key = tostring(sourceLabel or "UI")
    local msg = tostring(err or "Unknown error")
    local tb = tracebackStr
    if not tb then
        local okTb, resTb = pcall(function() return debug.traceback(nil, 2) end)
        tb = okTb and tostring(resTb or "") or ""
    end

    if not self._crashCounts then self._crashCounts = {} end
    if not self._crashTripped then self._crashTripped = {} end
    local count = (self._crashCounts[key] or 0) + 1
    self._crashCounts[key] = count
    local tripped = count >= 5
    if tripped then
        self._crashTripped[key] = true
    end

    local entry = {
        time = os.clock(),
        timestampUtc = os.date("!%Y-%m-%dT%H:%M:%SZ"),
        source = key,
        message = msg,
        traceback = tb,
        count = count,
        tripped = tripped,
    }
    self._lastCrash = entry
    self._errors[#self._errors + 1] = entry
    if #self._errors > 50 then
        table.remove(self._errors, 1)
    end

    -- Save last crash log to disk inside script's isolated folder when supported
    if type(writefile) == "function" then
        pcall(function()
            local folder = tostring(self._configFolder or "WuanyxUI")
            if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder(folder) then
                makefolder(folder)
            end
            local body = string.format("[%s] %s (x%d)\n%s\n%s\n", entry.timestampUtc, key, count, msg, tb)
            writefile(folder .. "/last_crash.log", body)
        end)
    end

    -- Background auto-report to configured webhookUrl when enabled (deduped & rate-limited)
    if self._autoReportCrashes then
        self:_autoReportCrash(entry)
    end

    -- Notify user concisely (escalate to Recovery Modal on circuit-break or explicit fatal flag)
    if showModal or (tripped and count == 5) then
        pcall(function() self:ShowCrashRecovery(entry) end)
    elseif count == 1 then
        pcall(function()
            self:Toast({
                title = "Error in " .. key,
                subtitle = msg:sub(1, 100),
                duration = 2.5,
            })
        end)
    end
    return entry
end

function UI:GetErrors()
    return self._errors and table.clone(self._errors) or {}
end

function UI:ClearErrors()
    if self._errors then table.clear(self._errors) end
    return self
end

-- [OPT:SCALE] Batch control creation for massive hubs (100-1000+ controls).
-- Wrap heavy setup in UI:BeginBatch() ... UI:EndBatch() to do ONE Resize pass at the end.
function UI:BeginBatch()
    self._batchDepth = (self._batchDepth or 0) + 1
    return self
end

function UI:EndBatch()
    self._batchDepth = math.max(0, (self._batchDepth or 1) - 1)
    if self._batchDepth == 0 and not (self._collapsed and self._autoSleep) and self.focusedPage then
        for _, sec in ipairs(self.focusedPage.sections) do
            if sec._vRefreshPending and sec._queueVirtualRefresh then sec:_queueVirtualRefresh() end
            if sec._dirtyResize then sec:_flushResize() end
        end
        if self.focusedPage._dirtyResize then self.focusedPage:_flushResize() end
    end
    return self
end

-- [OPT:SCALE] AutoSleep skips Resize & theme repaints while UI is collapsed (flushes on reopen).
function UI:SetAutoSleep(enabled)
    self._autoSleep = enabled == true
    return self._autoSleep
end

-- [OPT:FASTBOOT] Genuine Frame-Budgeted Async Builder with per-frame ms budget & cancel handle.
function UI:BuildChunked(tasks, budgetMs, onDone)
    if type(tasks) ~= "table" then return nil end
    local budgetSec = (tonumber(budgetMs) or self._frameBudgetMs or 4) / 1000
    local cancelled = false
    local done = false
    local handle = {
        Cancel = function() cancelled = true end,
        cancel = function() cancelled = true end,
        IsCancelled = function() return cancelled end,
        IsDone = function() return done end,
    }
    self._chunkTasks = self._chunkTasks or {}
    self._chunkTasks[handle] = true

    local total = #tasks
    local startedAt = os.clock()
    task.spawn(function()
        local frameStart = os.clock()
        self:BeginBatch()
        for i = 1, total do
            if self._destroyed or cancelled then break end
            if type(tasks[i]) == "function" then safeCall(tasks[i], i) end
            if i < total and (os.clock() - frameStart) >= budgetSec then
                self:EndBatch()
                RunService.Heartbeat:Wait()
                if self._destroyed or cancelled then
                    self._chunkTasks[handle] = nil
                    done = true
                    return
                end
                self:BeginBatch()
                frameStart = os.clock()
            end
        end
        self:EndBatch()
        self._chunkTasks[handle] = nil
        done = true
        self._fullBuildTime = os.clock() - startedAt
        if not self._destroyed and not cancelled and type(onDone) == "function" then
            safeCall(onDone, self._fullBuildTime)
        end
    end)
    return handle
end

-- [OPT:FASTBOOT] Prewarm unbuilt lazy pages in the background right after startup finishes,
-- using BuildChunked (frame-budgeted yielding) so every tab opens instantly when clicked later.
function UI:PrewarmLazyPages(budgetMs, onDone)
    if self._destroyed then return nil end
    if self._prewarmRunning and self._prewarmHandle and self._prewarmHandle.Cancel then
        self._prewarmHandle:Cancel()
    end
    local tasks = {}
    for _, page in ipairs(self.pages) do
        if page and not page._destroyed and not page._built and page._ensureBuilt then
            tasks[#tasks + 1] = function()
                if not self._destroyed and not page._destroyed and not page._built then
                    page:_ensureBuilt()
                end
            end
        end
    end
    if #tasks == 0 then
        self._prewarmRunning = false
        if type(onDone) == "function" then safeCall(onDone, 0) end
        return nil
    end
    self._prewarmRunning = true
    local handle
    handle = self:BuildChunked(tasks, budgetMs or self._frameBudgetMs or 4, function(elapsed)
        self._prewarmRunning = false
        if self._prewarmHandle == handle then self._prewarmHandle = nil end
        -- Check if more lazy pages were added while prewarming
        local hasMore = false
        for _, p in ipairs(self.pages) do
            if p and not p._destroyed and not p._built then
                hasMore = true
                break
            end
        end
        if hasMore and self._autoPrewarm and not self._destroyed then
            self:_schedulePrewarm()
        elseif type(onDone) == "function" then
            safeCall(onDone, elapsed)
        end
    end)
    self._prewarmHandle = handle
    return handle
end

function UI:_schedulePrewarm()
    if self._destroyed or self._prewarmScheduled or not self._autoPrewarm then return end
    self._prewarmScheduled = true
    -- Yield one frame so synchronous addPage() calls finish first (instant First Paint!),
    -- then gradually build remaining lazy pages in the background without blocking input.
    task.defer(function()
        if self._destroyed then return end
        RunService.Heartbeat:Wait()
        self._prewarmScheduled = false
        if self._destroyed or not self._autoPrewarm then return end
        self:PrewarmLazyPages(self._frameBudgetMs or 4)
    end)
end

-- [OPT:FASTBOOT][OPT:IO] Cache-first async asset preloader that waits for ALL downloads (or timeout).
function UI:PreloadAssetsAsync(assetMap, onDone, timeoutSeconds)
    if type(assetMap) ~= "table" then return false end
    local entries = {}
    for key, url in pairs(assetMap) do
        entries[#entries + 1] = { key = tostring(key), url = url }
    end
    local total = #entries
    if total == 0 then
        if not self._destroyed and type(onDone) == "function" then
            safeCall(onDone, { total = 0, loaded = 0, failed = 0, timedOut = false })
        end
        return true
    end
    local timeout = tonumber(timeoutSeconds) or 8
    local remaining = total
    local loaded = 0
    local failed = 0
    local finished = false

    local function finalize(timedOut)
        if finished then return end
        finished = true
        if type(getgenv) == "function" then
            pcall(function() getgenv()._venyxAssetCached = true end)
        end
        if not self._destroyed and type(onDone) == "function" then
            safeCall(onDone, {
                total = total,
                loaded = loaded,
                failed = failed,
                timedOut = timedOut == true,
            })
        end
    end

    task.spawn(function()
        local deadline = os.clock() + timeout
        for i = 1, total do
            if self._destroyed then break end
            local entry = entries[i]
            resolveAssetAsync(entry.key, entry.url, nil, nil, function(uri)
                if uri then loaded += 1 else failed += 1 end
                remaining -= 1
                if remaining <= 0 then finalize(false) end
            end)
        end
        while not finished and remaining > 0 and not self._destroyed do
            if os.clock() >= deadline then
                finalize(true)
                break
            end
            task.wait(0.05)
        end
        if remaining <= 0 and not finished then finalize(false) end
    end)
    return true
end

function UI:MeasureText(text, fontSize, fontEnum, maxWidth)
    return measureTextBounds(text, fontSize, fontEnum, maxWidth)
end

-- [OPT:PERF] Read-only live diagnostic helper to verify zero leaks and count active resources.

-- [OPT:UX] Apply a built-in theme preset name or custom table via O(K) _themeBuckets.
function UI:ChangeTheme(nameOrTable)
    local target = nameOrTable
    if type(nameOrTable) == "string" then target = THEME_PRESETS[nameOrTable:lower()] end
    if type(target) ~= "table" then return false, "Unknown theme" end
    for k, color in pairs(target) do
        if VALID_THEME_KEYS[k] and typeof(color) == "Color3" then self:setTheme(k, color) end
    end
    return true
end

-- [OPT:UX] Lightweight runtime Localization / i18n (zero overhead when unused).
function UI:RegisterTranslations(tables)
    if type(tables) ~= "table" then return self end
    self._translations = self._translations or {}
    for localeId, dict in pairs(tables) do
        if type(dict) == "table" then self._translations[localeId] = dict end
    end
    return self
end

function UI:SetTranslator(fn)
    if type(fn) == "function" or fn == nil then self._translator = fn end
    return self
end

function UI:SetLocale(localeId)
    self._locale = tostring(localeId or "en")
    return self
end

function UI:Translate(key, fallback)
    local k = tostring(key or "")
    if type(self._translator) == "function" then
        local ok, res = pcall(self._translator, k, self._locale)
        if ok and res ~= nil then return tostring(res) end
    end
    local dict = self._translations and self._translations[self._locale]
    if dict and dict[k] ~= nil then return tostring(dict[k]) end
    return fallback ~= nil and tostring(fallback) or k
end

-- [OPT:UX] ToggleMinimise: collapses the window to just the 38px TopBar (keeps drag working).
function UI:ToggleMinimise()
    if self._destroyed or not self._main then return false end
    self._minimised = not self._minimised
    if self._minimised then
        self._maximised = false
        if self._maxBtn then self._maxBtn.Text = "" end
        self._preMinSize = self._main.Size
        self._preMinPos = self._main.Position
        self._main.ClipsDescendants = true
        if self._navRoot then self._navRoot.Visible = false end
        if self._settingsOverlayContainer then self._settingsOverlayContainer.Visible = false end
        if self.focusedPage and self.focusedPage.container then self.focusedPage.container.Visible = false end
        tween(self._main, 0.18, { Size = UDim2.new(0, self._main.Size.X.Offset, 0, 48) })
    else
        if self._navRoot then self._navRoot.Visible = true end
        if self._settingsOverlayOpen and self._settingsOverlayContainer then
            self._settingsOverlayContainer.Visible = true
        elseif self.focusedPage and self.focusedPage.container then
            self.focusedPage.container.Visible = true
        end
        tween(self._main, 0.18, { Size = self._preMinSize or UDim2.new(0, 511, 0, 428) })
        task.delay(0.19, function()
            if not self._minimised and self._main then self._main.ClipsDescendants = false end
        end)
    end
    return self._minimised
end

-- [OPT:UX] ToggleMaximise: expands window to fit viewport (or restores 511x428 Classic size).
function UI:ToggleMaximise()
    if self._destroyed or not self._main then return false end
    local wasMinimised = self._minimised == true
    self._maximised = not self._maximised
    if wasMinimised then
        self._minimised = false
        self._main.ClipsDescendants = false
    end
    if self._maximised then
        if wasMinimised then
            self._restoreSize = self._preMinSize or UDim2.new(0, 511, 0, 428)
            self._restorePos = self._preMinPos or self._expandedPosition
        else
            self._restoreSize = self._main.Size
            self._restorePos = self._main.Position
        end
        local cam = Workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        local targetW = math.clamp(math.floor(vp.X * 0.9), math.min(511, math.floor(vp.X - 16)), math.max(180, math.floor(vp.X - 8)))
        local targetH = math.clamp(math.floor(vp.Y * 0.84), math.min(428, math.floor(vp.Y - 16)), math.floor(vp.Y - 8))
        local targetX = math.max(0, math.floor((vp.X - targetW) * 0.5))
        local targetY = math.max(0, math.floor((vp.Y - targetH) * 0.5))
        if self._maxBtn then self._maxBtn.Text = "" end
        tween(self._main, 0.2, {
            Size = UDim2.new(0, targetW, 0, targetH),
            Position = UDim2.new(0, targetX, 0, targetY),
        })
    else
        if self._maxBtn then self._maxBtn.Text = "" end
        tween(self._main, 0.2, {
            Size = self._restoreSize or UDim2.new(0, 511, 0, 428),
            Position = self._restorePos or self._expandedPosition,
        })
    end
    return self._maximised
end

-- [OPT:UX][OPT:SCALE] Client Settings overlay: overrides current tab area WITHOUT creating a new sidebar tab!
function UI:CloseSettings()
    if not self._settingsOverlayOpen then return false end
    self._settingsOverlayOpen = false
    self._settingsAnimToken = (self._settingsAnimToken or 0) + 1
    local tok = self._settingsAnimToken
    if self._settingsIcon then
        tween(self._settingsIcon, 0.22, { Rotation = 0 })
    end
    if self._settingsOverlayContainer then
        self._settingsOverlayContainer.Visible = false
        self._settingsOverlayContainer.Position = UDim2.new(0, 134, 0, 56)
    end
    if self._settingsOverlayPage then
        for _, sec in ipairs(self._settingsOverlayPage.sections) do
            if sec.outer then sec.outer.ImageTransparency = 0 end
            if sec.titleLabel then sec.titleLabel.TextTransparency = 0 end
        end
    end
    if not self._minimised and self.focusedPage and self.focusedPage.container then
        self.focusedPage.container.Visible = true
    end
    return true
end

-- =========================================================================
-- Bug Report (Google Sheets via Apps Script Web App) + Script Debug Snapshot
-- =========================================================================
-- =========================================================================
-- Auto Load (Auto Exec on Teleport) & Server Hop
-- =========================================================================
function UI:SetAutoExec(enabled, urlOrCode)
    self._autoExecEnabled = enabled == true
    if urlOrCode ~= nil then
        self._autoExecCode = tostring(urlOrCode)
    end
    return self
end

function UI:_resolveAutoExecSnippet()
    local raw = tostring(self._autoExecCode or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if raw == "" then return "" end
    if raw:match("^https?://") then
        return 'loadstring(game:HttpGet("' .. raw:gsub('"', '\"') .. '"))()'
    end
    return raw
end

function UI:QueueAutoExec()
    local qFn = (type(queue_on_teleport) == "function" and queue_on_teleport)
        or (type(queueonteleport) == "function" and queueonteleport)
        or (type(syn) == "table" and type(syn.queue_on_teleport) == "function" and syn.queue_on_teleport)
        or (type(fluxus) == "table" and type(fluxus.queue_on_teleport) == "function" and fluxus.queue_on_teleport)
        or nil
    if not qFn then
        return false, "queue_on_teleport is not supported in this executor/Studio."
    end
    local snippet = self:_resolveAutoExecSnippet()
    if snippet == "" then
        return false, "Enter a script URL or loader code first."
    end
    local ok, err = pcall(qFn, snippet)
    if not ok then
        return false, "Queue failed: " .. tostring(err)
    end
    return true, "Queued Auto Exec for next teleport."
end

function UI:IsAntiAfkEnabled()
    return self._antiAfkEnabled == true
end

function UI:IsScrolling()
    local window = self._scrollGuardWindow or 0.14
    return (os.clock() - (self._lastScrollAt or 0)) < window
end

function UI:_bindScrollGuard(scrollFrame)
    if not scrollFrame or not scrollFrame:IsA("ScrollingFrame") then return end
    self:_connect(scrollFrame:GetPropertyChangedSignal("CanvasPosition"), function()
        self._lastScrollAt = os.clock()
    end)
end

function UI:SetAntiAfk(enabled)
    enabled = enabled == true
    self._antiAfkEnabled = enabled
    if self._antiAfkConn then
        pcall(function() self._antiAfkConn:Disconnect() end)
        self._antiAfkConn = nil
    end
    if not enabled or self._destroyed then
        return self
    end
    local lp = Players.LocalPlayer
    if not lp then return self end
    local okVu, vu = pcall(function() return game:GetService("VirtualUser") end)
    self._antiAfkConn = lp.Idled:Connect(function()
        if not self._antiAfkEnabled or self._destroyed then return end
        self._antiAfkCount = (self._antiAfkCount or 0) + 1
        if okVu and vu then
            pcall(function()
                vu:CaptureController()
                vu:ClickButton2(Vector2.new())
            end)
        end
    end)
    if self._connections then
        self._connections[self._antiAfkConn] = true
    end
    return self
end

function UI:FetchServers(sortOrder, maxPages)
    sortOrder = (sortOrder == "Desc") and "Desc" or "Asc"
    maxPages = math.clamp(tonumber(maxPages) or 3, 1, 5)
    local placeId = tostring(game.PlaceId)
    local currentJob = tostring(game.JobId)
    local results = {}
    local cursor = ""

    for _ = 1, maxPages do
        local url = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=" .. sortOrder .. "&limit=100"
        if cursor ~= "" then
            url = url .. "&cursor=" .. HttpService:UrlEncode(cursor)
        end
        local okGet, body = pcall(function()
            return game:HttpGet(url)
        end)
        if not okGet or type(body) ~= "string" or body == "" then
            return results, "Failed to fetch Roblox server list."
        end
        local okDec, decoded = pcall(function()
            return HttpService:JSONDecode(body)
        end)
        if not okDec or type(decoded) ~= "table" or type(decoded.data) ~= "table" then
            return results, "Invalid server list response."
        end
        for _, srv in ipairs(decoded.data) do
            local playing = tonumber(srv.playing) or 0
            local maxP = tonumber(srv.maxPlayers) or 0
            local id = tostring(srv.id or "")
            if id ~= "" and id ~= currentJob and playing > 0 and playing < maxP then
                table.insert(results, {
                    id = id,
                    playing = playing,
                    maxPlayers = maxP,
                    ping = tonumber(srv.ping) or 9999,
                    fps = tonumber(srv.fps) or 0,
                })
            end
        end
        cursor = tostring(decoded.nextPageCursor or "")
        if cursor == "" or cursor == "nil" then break end
    end
    return results, nil
end

function UI:PickServer(mode, servers, pingFilter)
    if type(servers) ~= "table" or #servers == 0 then return nil end
    local pool = {}
    for _, srv in ipairs(servers) do
        local p = srv.ping or 9999
        local keep = true
        if pingFilter == "< 80 ms" then
            keep = p < 80
        elseif pingFilter == "80 - 150 ms" then
            keep = (p >= 80 and p <= 150)
        elseif pingFilter == "> 150 ms" then
            keep = p > 150
        end
        if keep then table.insert(pool, srv) end
    end
    if #pool == 0 then pool = servers end

    mode = tostring(mode or "Lowest Players")
    if mode == "Random Server" then
        return pool[math.random(1, #pool)]
    end
    table.sort(pool, function(a, b)
        if mode == "Highest Players" then
            if a.playing ~= b.playing then return a.playing > b.playing end
            return a.ping < b.ping
        elseif mode == "Lowest Ping" then
            if a.ping ~= b.ping then return a.ping < b.ping end
            return a.playing < b.playing
        elseif mode == "Best FPS" then
            if a.fps ~= b.fps then return a.fps > b.fps end
            return a.ping < b.ping
        else -- Lowest Players
            if a.playing ~= b.playing then return a.playing < b.playing end
            return a.ping < b.ping
        end
    end)
    return pool[1]
end

function UI:ServerHop(mode, pingFilter)
    local sortOrder = (tostring(mode) == "Highest Players") and "Desc" or "Asc"
    local servers, fetchErr = self:FetchServers(sortOrder, 3)
    if #servers == 0 then
        return false, fetchErr or "No open servers found."
    end
    local target = self:PickServer(mode, servers, pingFilter)
    if not target then
        return false, "No matching server found."
    end
    if self._autoExecEnabled then
        pcall(function() self:QueueAutoExec() end)
    end
    local ts = game:GetService("TeleportService")
    local lp = Players.LocalPlayer
    local okTp, tpErr = pcall(function()
        ts:TeleportToPlaceInstance(game.PlaceId, target.id, lp)
    end)
    if not okTp then
        return false, "Teleport failed: " .. tostring(tpErr)
    end
    return true, string.format("Hopping: %d/%d | %dms | %.0f FPS (%s)", target.playing, target.maxPlayers, target.ping, target.fps, target.id:sub(1, 8))
end

function UI:SetBugReportConfig(cfg)
    self._bugReportConfig = type(cfg) == "table" and cfg or {}
    return self
end

function UI:SetBugReportDebugProvider(fn)
    if type(self._bugReportConfig) ~= "table" then self._bugReportConfig = {} end
    self._bugReportConfig.getDebugInfo = fn
    return self
end

function UI:GetScriptDebugInfo(includePlayerInfo)
    local cfg = type(self._bugReportConfig) == "table" and self._bugReportConfig or {}
    local lp = Players.LocalPlayer
    local fps = nil
    local pingMs = nil
    pcall(function()
        if self.GetPerfStats then
            local stats = self:GetPerfStats()
            if type(stats) == "table" then
                fps = stats.fps or stats.FPS
                pingMs = stats.ping or stats.Ping
            end
        end
    end)
    if pingMs == nil then
        pcall(function()
            local statsSvc = game:GetService("Stats")
            local net = statsSvc and statsSvc:FindFirstChild("Network")
            local item = net and net:FindFirstChild("ServerStatsItem")
            local dataPing = item and item:FindFirstChild("Data Ping")
            if dataPing then
                pingMs = math.floor(tonumber(dataPing:GetValue()) or 0)
            end
        end)
    end
    local execName = "Roblox Studio"
    pcall(function()
        local idFn = (type(identifyexecutor) == "function" and identifyexecutor)
            or (type(getexecutorname) == "function" and getexecutorname)
        if idFn then
            local n, v = idFn()
            execName = tostring(n or "Unknown") .. (v and (" " .. tostring(v)) or "")
        end
    end)
    local scriptErrors = {}
    pcall(function()
        if self.GetErrors then
            local errs = self:GetErrors()
            if type(errs) == "table" then
                local startIdx = math.max(1, #errs - 4)
                for i = startIdx, #errs do
                    table.insert(scriptErrors, tostring(errs[i]))
                end
            end
        end
    end)
    local custom = nil
    if type(cfg.getDebugInfo) == "function" then
        local ok, res = pcall(cfg.getDebugInfo)
        if ok and res ~= nil then
            custom = res
        else
            custom = { providerError = tostring(res) }
        end
    end
    return {
        scriptName = tostring(cfg.scriptName or self.title or "Unnamed Script"),
        scriptVersion = tostring(cfg.scriptVersion or "1.0.0"),
        timestampUtc = os.date("!%Y-%m-%dT%H:%M:%SZ"),
        placeId = tostring(game.PlaceId),
        jobId = tostring(game.JobId),
        players = tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers),
        user = (includePlayerInfo == true) and (lp and (lp.Name .. " (" .. tostring(lp.UserId) .. ")") or "Unknown") or "Anonymous (omitted)",
        fps = fps ~= nil and math.floor(tonumber(fps) or 0) or nil,
        pingMs = pingMs,
        executor = execName,
        recentErrors = scriptErrors,
        custom = custom,
    }
end

function UI:SendBugReport(report)
    report = type(report) == "table" and report or {}
    local cfg = type(self._bugReportConfig) == "table" and self._bugReportConfig or {}
    local url = tostring(report.webhookUrl or cfg.webhookUrl or "")
    local cooldown = math.max(5, tonumber(cfg.cooldown) or 20)
    local now = os.clock()
    if not report._isAutoCrash and self._lastBugReportAt and (now - self._lastBugReportAt) < cooldown then
        local waitSec = math.ceil(cooldown - (now - self._lastBugReportAt))
        return false, "Please wait " .. tostring(waitSec) .. "s before sending another report.", nil
    end

    local summary = tostring(report.summary or ""):gsub("^%s+", ""):gsub("%s+$", "")
    local description = tostring(report.description or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if summary == "" and description == "" then
        return false, "Please enter a short summary or bug description.", nil
    end

    local includeDebug = report.includeDebug ~= false
    local includePlayerInfo = (report.includePlayerInfo == true) or (report.includePlayerInfo == nil and cfg.includePlayerInfo == true)
    local debugInfo = includeDebug and self:GetScriptDebugInfo(includePlayerInfo) or nil
    local payload = {
        category = tostring(report.category or "Feature / Logic"),
        severity = tostring(report.severity or "Medium"),
        summary = summary ~= "" and summary or "No summary",
        description = description,
        includeDebug = includeDebug,
        debug = debugInfo,
    }

    if url == "" or url:find("YOUR_APPS_SCRIPT", 1, true) then
        return false, "Bug Report webhookUrl is not configured yet. Use Copy Report JSON or set options.bugReport.webhookUrl.", payload
    end

    local jsonBody = HttpService:JSONEncode(payload)
    local httpReq = (type(request) == "function" and request)
        or (type(http_request) == "function" and http_request)
        or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
        or nil

    local function buildGetUrl()
        local sep = url:find("?", 1, true) and "&" or "?"
        return url .. sep .. "payload=" .. HttpService:UrlEncode(jsonBody)
    end

    local function isServerConfirmed(bodyStr)
        if type(bodyStr) ~= "string" or bodyStr == "" then return false end
        local okJ, decoded = pcall(function() return HttpService:JSONDecode(bodyStr) end)
        if okJ and type(decoded) == "table" and (decoded.ok == true or decoded.success == true) then
            return true
        end
        return false
    end

    local function tryGetFallback()
        local gUrl = buildGetUrl()
        if httpReq then
            local okG, resG = pcall(function()
                return httpReq({
                    Url = gUrl,
                    Method = "GET",
                })
            end)
            if okG and type(resG) == "table" then
                local gCode = tonumber(resG.StatusCode or resG.status or 0) or 0
                local gBody = resG.Body or resG.body
                if gCode >= 200 and gCode < 400 and isServerConfirmed(gBody) then
                    return true, "Report confirmed by server (GET HTTP " .. tostring(gCode) .. ")."
                end
                if gCode >= 200 and gCode < 400 then
                    return false, "Unconfirmed: server returned HTTP " .. tostring(gCode) .. " without JSON {\"ok\":true}."
                end
                return false, "GET fallback returned HTTP " .. tostring(gCode) .. "."
            elseif okG then
                return false, "Unconfirmed: GET response did not include JSON {\"ok\":true}."
            end
        end
        local okH, bodyH = pcall(function()
            return game:HttpGet(gUrl)
        end)
        if okH then
            if isServerConfirmed(bodyH) then
                return true, "Report confirmed by server (HttpGet)."
            end
            return false, "Unconfirmed: HttpGet response did not contain JSON {\"ok\":true}."
        end
        return false, nil
    end

    local ok, errOrRes
    local preferGet = (tostring(cfg.method or ""):upper() == "GET")
    if preferGet then
        local gOk, gMsg = tryGetFallback()
        if gOk then
            self._lastBugReportAt = now
            if type(cfg.onSubmitted) == "function" then pcall(cfg.onSubmitted, true, gMsg, payload) end
            return true, gMsg, payload
        end
        if gMsg then
            if type(cfg.onSubmitted) == "function" then pcall(cfg.onSubmitted, false, gMsg, payload) end
            return false, gMsg, payload
        end
    end

    if httpReq then
        ok, errOrRes = pcall(function()
            return httpReq({
                Url = url,
                Method = "POST",
                Headers = { ["Content-Type"] = "application/json" },
                Body = jsonBody,
            })
        end)
        if ok and type(errOrRes) == "table" then
            local code = tonumber(errOrRes.StatusCode or errOrRes.status or 200) or 200
            if code >= 200 and code < 400 then
                if not report._isAutoCrash then self._lastBugReportAt = now end
                if type(cfg.onSubmitted) == "function" then pcall(cfg.onSubmitted, true, "Report sent!", payload) end
                return true, "Report sent to Google Sheets (HTTP " .. tostring(code) .. ").", payload
            elseif code == 405 then
                -- Google Apps Script 302 redirect often keeps POST on some executors -> retry via GET
                local gOk, gMsg = tryGetFallback()
                if gOk then
                    if not report._isAutoCrash then self._lastBugReportAt = now end
                    if type(cfg.onSubmitted) == "function" then pcall(cfg.onSubmitted, true, gMsg, payload) end
                    return true, gMsg, payload
                end
                local msg405 = gMsg or "Server returned HTTP 405. Add doGet(e) to Apps Script and deploy a New version."
                if type(cfg.onSubmitted) == "function" then pcall(cfg.onSubmitted, false, msg405, payload) end
                return false, msg405, payload
            else
                if type(cfg.onSubmitted) == "function" then pcall(cfg.onSubmitted, false, "HTTP " .. tostring(code), payload) end
                return false, "Server returned HTTP " .. tostring(code) .. ".", payload
            end
        elseif ok then
            self._lastBugReportAt = now
            if type(cfg.onSubmitted) == "function" then pcall(cfg.onSubmitted, true, "Report sent!", payload) end
            return true, "Report sent to Google Sheets.", payload
        end
    else
        ok, errOrRes = pcall(function()
            return HttpService:PostAsync(url, jsonBody, Enum.HttpContentType.ApplicationJson)
        end)
        if ok then
            self._lastBugReportAt = now
            if type(cfg.onSubmitted) == "function" then pcall(cfg.onSubmitted, true, "Report sent!", payload) end
            return true, "Report sent to Google Sheets.", payload
        end
    end

    local errMsg = tostring(errOrRes or "Request failed")
    if type(cfg.onSubmitted) == "function" then pcall(cfg.onSubmitted, false, errMsg, payload) end
    return false, "Failed to send: " .. errMsg, payload
end

function UI:OpenSettings()
    if self._destroyed or not self._main then return nil end
    -- Toggle off if already open
    if self._settingsOverlayOpen then
        self:CloseSettings()
        return self._settingsOverlayPage
    end

    if not self._settingsOverlayContainer then
        local content = create("ScrollingFrame", self._main, {
            Name = "ClientSettingsOverlay",
            Active = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 134, 0, 56),
            Size = UDim2.new(1, -142, 1, -66),
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingEnabled = true,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = self.Theme.DarkContrast,
            Visible = false,
            ZIndex = 6,
        })
        self:_bindTheme(content, "ScrollBarImageColor3", "DarkContrast")
        local list = create("UIListLayout", content, {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10),
        })
        local overlayPage = setmetatable({
            library = self,
            title = "Client Settings",
            sections = {},
            container = content,
            layout = list,
            _destroyed = false,
            _built = true,
            _isOverlay = true,
        }, Page)
        self:_connect(list:GetPropertyChangedSignal("AbsoluteContentSize"), function()
            content.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 12)
        end)

        self._settingsOverlayContainer = content
        self:_bindScrollGuard(content)
        self._settingsOverlayPage = overlayPage

        self:BeginBatch()
        local headerSec = overlayPage:addSection({ title = "Client Settings", collapsible = false, virtualized = false })
        headerSec:addButton("< Back to Current Tab", function() self:CloseSettings() end)
        if type(self.OpenInstanceSwitcher) == "function" then
            headerSec:addButton("Open Instance Switcher", function()
                self:OpenInstanceSwitcher()
            end)
        end

        local lp = Players.LocalPlayer
        local playerSec = overlayPage:addSection({ title = "Player Info", icon = "lucide:user", collapsible = true, collapsed = true, virtualized = false })
        playerSec:addStat({ title = "Display Name", value = lp and self:GetSocialDisplayName(lp) or "-" })
        playerSec:addStat({ title = "Username", value = lp and ("@" .. tostring(lp.Name)) or "-" })
        playerSec:addStat({ title = "User ID", value = lp and tostring(lp.UserId) or "-" })
        playerSec:addStat({ title = "Account Age", value = lp and (tostring(lp.AccountAge) .. " days") or "-" })
        local memStr = "-"
        if lp then
            local okM, m = pcall(function() return lp.MembershipType.Name end)
            if okM and m then memStr = tostring(m) end
        end
        playerSec:addStat({ title = "Membership", value = memStr })
        playerSec:addStat({ title = "Place ID", value = tostring(game.PlaceId or 0) })
        playerSec:addButton("Copy User ID", function()
            if lp and type(setclipboard) == "function" then
                pcall(setclipboard, tostring(lp.UserId))
                self:Toast({ title = "Copied", subtitle = "User ID: " .. tostring(lp.UserId), duration = 2 })
            else
                self:Toast({ title = "User ID", subtitle = lp and tostring(lp.UserId) or "-", duration = 2 })
            end
        end)

        local srvSec = overlayPage:addSection({ title = "Server Info", icon = "lucide:server", collapsible = true, collapsed = true, virtualized = false })
        local function playerCountStr()
            return tostring(#Players:GetPlayers()) .. " / " .. tostring(Players.MaxPlayers or 0)
        end
        local function readPingMs()
            local okP, val = pcall(function()
                return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            return okP and val or nil
        end
        local function formatUptime()
            local s = math.floor(workspace.DistributedGameTime or 0)
            local h = math.floor(s / 3600)
            local m = math.floor((s % 3600) / 60)
            local sec = s % 60
            return string.format("%dh %dm %ds", h, m, sec)
        end
        local function regionHint(pingVal)
            if not pingVal then return "Unknown" end
            if pingVal < 80 then return "Near (<80ms)" end
            if pingVal <= 150 then return "Mid (80-150ms)" end
            return "Far (>150ms)"
        end
        local gameName = self._cachedGameName or "Loading..."
        if not self._cachedGameName then
            task.spawn(function()
                local okInfo, info = pcall(function()
                    return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
                end)
                if okInfo and info and info.Name then
                    self._cachedGameName = tostring(info.Name)
                end
            end)
        end
        local gameStat = srvSec:addStat({ title = "Game", value = gameName })
        srvSec:addStat({ title = "Place ID", value = tostring(game.PlaceId or 0) })
        local jobStr = tostring(game.JobId or "")
        srvSec:addStat({ title = "Job ID", value = (#jobStr > 14 and (jobStr:sub(1, 14) .. "...") or (jobStr ~= "" and jobStr or "Studio")) })
        local playersStat = srvSec:addStat({ title = "Players", value = playerCountStr() })
        local initPing = readPingMs()
        local pingStatSrv = srvSec:addStat({ title = "Ping", value = initPing and (tostring(initPing) .. " ms") or "N/A" })
        local regionStatSrv = srvSec:addStat({ title = "Region Hint", value = regionHint(initPing) })
        local uptimeStatSrv = srvSec:addStat({ title = "Server Uptime", value = formatUptime() })
        srvSec:addButton("Refresh Server Info", function()
            if self._cachedGameName then gameStat:Set(self._cachedGameName) end
            playersStat:Set(playerCountStr())
            local pVal = readPingMs()
            pingStatSrv:Set(pVal and (tostring(pVal) .. " ms") or "N/A")
            regionStatSrv:Set(regionHint(pVal))
            uptimeStatSrv:Set(formatUptime())
            self:Toast({ title = "Server Refreshed", subtitle = "Players: " .. playerCountStr(), duration = 2 })
        end)
        srvSec:addButton("Copy Job ID", function()
            if type(setclipboard) == "function" then
                pcall(setclipboard, jobStr ~= "" and jobStr or "Studio")
                self:Toast({ title = "Copied", subtitle = "Job ID copied to clipboard.", duration = 2 })
            end
        end)
        srvSec:addButton("Rejoin Server", function()
            pcall(function()
                game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, Players.LocalPlayer)
            end)
        end)

        local perfSec = overlayPage:addSection({ title = "Display & Utility", icon = "lucide:sliders", collapsible = true, collapsed = true, virtualized = false })
        perfSec:addToggle("Status Bar (FPS / Ping / Time)", self._statusBarEnabled == true, function(s)
            self:SetStatusBar(s)
        end)
        perfSec:addToggle("Low GPU Mode (Hide Glow)", self._lowGpu == true, function(s) self:SetLowGpu(s) end)
        perfSec:addToggle("Auto Sleep When Hidden", self._autoSleep == true, function(s) self:SetAutoSleep(s) end)
        perfSec:addToggle("Mobile Support", self._mobileEnabled == true, function(s) self:EnableMobileSupport(s) end)
        perfSec:addToggle("Anti-Stuck (First-Person)", self._antiStuck ~= false, function(s)
            self:SetAntiStuck(s == true)
            self:Toast({
                title = "Anti-Stuck",
                subtitle = (s == true) and "Auto-unlocks first-person camera while UI is open." or "Disabled.",
                duration = 2.5,
            })
        end)
        perfSec:addButton("Unlock Camera Now", function()
            self:UnlockCameraNow()
            self:Toast({ title = "Camera Unlocked", subtitle = "Switched to Classic third-person view.", duration = 2 })
        end)
        perfSec:addToggle("Anti-Offscreen (Keep In View)", self._antiOffscreen ~= false, function(s)
            self:SetAntiOffscreen(s == true)
        end)
        perfSec:addToggle("Anti-Overflow (Auto DPI Fit)", self._antiOverflow ~= false, function(s)
            self:SetAntiOverflow(s == true)
        end)
        perfSec:addToggle("Anti-Spam Notify", self._antiSpamNotify ~= false, function(s)
            self:SetAntiSpamNotify(s == true)
        end)
        perfSec:addToggle("Ping Spike Alert (>250ms)", self._pingAlertEnabled == true, function(s)
            self:SetPingSpikeAlert(s == true, self._pingThresholdMs or 250)
        end)
        perfSec:addKeybind("Toggle UI Keybind", self._toggleKey or Enum.KeyCode.Unknown, nil, function(newKey)
            local updated = self:SetToggleKey(newKey)
            self:Toast({
                title = "Toggle Keybind",
                subtitle = updated and ("Bound to " .. updated.Name) or "Cleared toggle keybind.",
                duration = 2,
            })
        end)
        perfSec:addToggle("Edit Toggle Position", self._editTogglePosMode == true, function(s)
            self:SetEditTogglePositionMode(s)
            self:Toast({
                title = "Edit Toggle Position",
                subtitle = s and "Drag the floating toggle pill anywhere on screen." or "Position saved & locked.",
                duration = 2.5,
            })
        end)
        perfSec:addButton("Reset Toggle Position", function()
            self:ResetTogglePosition()
            self:Toast({ title = "Toggle Position Reset", subtitle = "Restored to bottom-right corner.", duration = 2 })
        end)
        local suppressHideConfirm = false
        local hideToggleHandle
        hideToggleHandle = perfSec:addToggle("Hide Toggle UI", self._hideToggleButton == true, function(val)
            if suppressHideConfirm then return end
            if val == true then
                local keyName = (self._toggleKey and self._toggleKey.Name) or "None"
                self:Confirm(
                    "Hide Toggle UI?",
                    "The floating toggle button will become invisible. To reopen the UI, tap the exact spot where the toggle was before hiding"
                        .. (keyName ~= "None" and (" (or press " .. keyName .. ").") or "."),
                    function(accepted)
                        if accepted then
                            self:SetHideToggleButton(true)
                            self:Toast({
                                title = "Toggle UI Hidden",
                                subtitle = "Tap its last position to reopen the UI.",
                                duration = 3,
                            })
                        else
                            suppressHideConfirm = true
                            if hideToggleHandle and hideToggleHandle.Set then
                                hideToggleHandle:Set(false, true)
                            end
                            suppressHideConfirm = false
                        end
                    end
                )
            else
                self:SetHideToggleButton(false)
                self:Toast({
                    title = "Toggle UI Visible",
                    subtitle = "Floating toggle button restored.",
                    duration = 2,
                })
            end
        end)
        local discordBtnHandle = perfSec:addButton("Copy Discord Link", function()
            local link = self:GetDiscordLink()
            if link == "" then
                self:Toast({ title = "Discord", subtitle = "No Discord link set (pass discordUrl in Venyx.new or call UI:SetDiscordLink).", duration = 3 })
                return
            end
            if type(setclipboard) == "function" then
                pcall(setclipboard, link)
                self:Toast({ title = "Discord Copied", subtitle = link, duration = 2.5 })
            else
                self:Toast({ title = "Discord Link", subtitle = link, duration = 3.5 })
            end
        end)
        if discordBtnHandle then
            local inst = discordBtnHandle.Instance
            if type(inst) == "function" then
                local okI, resI = pcall(inst, discordBtnHandle)
                inst = okI and resI or nil
            end
            if typeof(inst) == "Instance" then
                local discordBg = Color3.fromRGB(88, 101, 242)
                local discordHover = Color3.fromRGB(108, 120, 250)
                local discordText = Color3.fromRGB(255, 255, 255)
                discordBtnHandle._customBgColor = discordBg
                discordBtnHandle._customHoverColor = discordHover
                local function applyDiscordStyle()
                    if not inst or typeof(inst) ~= "Instance" or not inst.Parent then return end
                    if inst:IsA("ImageButton") or inst:IsA("ImageLabel") then
                        inst.ImageColor3 = discordBg
                    elseif inst:IsA("GuiObject") then
                        inst.BackgroundColor3 = discordBg
                    end
                    for _, ch in ipairs(inst:GetDescendants()) do
                        if ch:IsA("TextLabel") or ch:IsA("TextButton") then
                            ch.TextColor3 = discordText
                        end
                    end
                    if inst:IsA("TextButton") then
                        inst.TextColor3 = discordText
                    end
                end
                applyDiscordStyle()
                task.defer(applyDiscordStyle)
                -- Remove theme bindings on this button so theme switches keep blue background & white text
                if type(self._themeBuckets) == "table" then
                    for _, bName in ipairs({ "TextColor", "DarkContrast", "LightContrast" }) do
                        local bucket = self._themeBuckets[bName]
                        if type(bucket) == "table" then
                            for i = #bucket, 1, -1 do
                                local entry = bucket[i]
                                if entry and typeof(entry.object) == "Instance" and (entry.object == inst or entry.object:IsDescendantOf(inst)) then
                                    table.remove(bucket, i)
                                end
                            end
                        end
                    end
                end
            end
        end
        perfSec:addToggle("Auto Save Config", self._autoSave == true, function(s) self._autoSave = s == true end)
        perfSec:addDropdown("Theme Preset", { "default", "classic", "cobalt", "ember", "amethyst", "frost", "rose" }, "default", function(name)
            self:ChangeTheme(name)
        end)
        perfSec:addButton("Reset Theme", function()
            self:resetTheme()
            self:Toast({ title = "Theme Reset", subtitle = "Restored default theme.", duration = 2 })
        end)
        perfSec:addButton("Minimise / Restore TopBar", function() self:ToggleMinimise() end)
        perfSec:addButton("Maximise / Restore Window", function() self:ToggleMaximise() end)
        perfSec:addToggle("Resize Window Mode", self._resizeMode == true, function(val)
            self:SetResizeMode(val == true)
            self:Toast({
                title = "Resize Window",
                subtitle = val and "Drag right, bottom, or bottom-right corner." or "Resize handles hidden.",
                duration = 2.5,
            })
        end)
        perfSec:addButton("Reset Window Size", function()
            self:ResetWindowSize()
            self:Toast({ title = "Window Size", subtitle = "Restored default 511x428.", duration = 2 })
        end)
        perfSec:addButton("Show Perf Stats", function()
            local st = self:GetPerfStats()
            self:Notify({
                title = "Perf Stats",
                text = string.format("Inst:%d | Pool:%d | Virt:%d | Conn:%d",
                    st.InstanceCount, st.RecycledInstanceCount, st.VirtualizedControls, st.ActiveConnections),
                duration = 3.5,
            })
        end)

        local optSec = overlayPage:addSection({ title = "Optimize", icon = "lucide:zap", collapsible = true, collapsed = true, virtualized = false })
        local function formatOptStatus()
            local st = self:GetPerfStats()
            local fpsStr = self._lastAdaptiveFps and (tostring(self._lastAdaptiveFps) .. " FPS") or "idle"
            return string.format(
                "Mode: %s | Adaptive: %s (%s) | Instances: %d | Overscan: %d",
                self:GetPerformanceMode(),
                self._adaptiveOptimize and "ON" or "OFF",
                fpsStr,
                st.InstanceCount or 0,
                tonumber(self._virtualOverscan) or 4
            )
        end
        local optStatusPara = optSec:addParagraph({
            title = "Status",
            description = formatOptStatus(),
            collapsible = false,
        })
        optSec:addDropdown("Display Mode", { "Normal", "Balanced", "Ultra" }, self:GetPerformanceMode(), function(choice)
            if self._adaptiveOptimize then
                self:SetAdaptiveOptimize(false)
            end
            self:SetPerformanceMode(choice)
            if optStatusPara and optStatusPara.Set then optStatusPara:Set(formatOptStatus(), false) end
            self:Toast({ title = "Optimize Mode", subtitle = "Switched to " .. tostring(self:GetPerformanceMode()), duration = 2 })
        end)
        optSec:addToggle("Adaptive Mode (Smart FPS)", self._adaptiveOptimize == true, function(val)
            self:SetAdaptiveOptimize(val == true, function(newMode, fps)
                if optStatusPara and optStatusPara.Set then optStatusPara:Set(formatOptStatus(), false) end
                self:Toast({ title = "Adaptive Optimize", subtitle = string.format("%d FPS -> %s mode", fps, newMode), duration = 2 })
            end)
            if optStatusPara and optStatusPara.Set then optStatusPara:Set(formatOptStatus(), false) end
        end)
        optSec:addToggle("Disable Animations", self._reducedMotion == true, function(val)
            self:SetReducedMotion(val == true)
            if optStatusPara and optStatusPara.Set then optStatusPara:Set(formatOptStatus(), false) end
        end)
        optSec:addToggle("Disable Glow & Shadows", self._lowGpu == true, function(val)
            self:SetLowGpu(val == true)
            if optStatusPara and optStatusPara.Set then optStatusPara:Set(formatOptStatus(), false) end
        end)
        optSec:addToggle("Reduce Blur & Transparency", self._reduceTransparency == true, function(val)
            self:SetReduceTransparency(val == true)
            if optStatusPara and optStatusPara.Set then optStatusPara:Set(formatOptStatus(), false) end
        end)
        optSec:addToggle("Auto Sleep When Hidden", self._autoSleep == true, function(val)
            self:SetAutoSleep(val == true)
            if optStatusPara and optStatusPara.Set then optStatusPara:Set(formatOptStatus(), false) end
        end)
        optSec:addToggle("Suppress Toast & Notify", self._suppressNotifications == true, function(val)
            self:SetSuppressNotifications(val == true)
        end)
        optSec:addToggle("Disable Status Bar Polling", self._statusBarEnabled ~= true, function(val)
            self:SetStatusBar(not (val == true))
        end)
        optSec:addToggle("Low Virtual Buffer", (tonumber(self._virtualOverscan) or 4) <= 2, function(val)
            self._virtualOverscan = (val == true) and 1 or 4
            if optStatusPara and optStatusPara.Set then optStatusPara:Set(formatOptStatus(), false) end
        end)
        optSec:addButton("Refresh Optimize Status", function()
            if optStatusPara and optStatusPara.Set then optStatusPara:Set(formatOptStatus(), false) end
        end)
        optSec:addButton("Trim Unused Pool", function()
            local freed = self:TrimInstancePool()
            if optStatusPara and optStatusPara.Set then optStatusPara:Set(formatOptStatus(), false) end
            self:Toast({ title = "Pool Trimmed", subtitle = "Cleared " .. tostring(freed) .. " unused instance(s).", duration = 2 })
        end)

        local cfgSec = overlayPage:addSection({ title = "Config Profiles", icon = "lucide:save", collapsible = true, collapsed = true, virtualized = false })
        local function formatSaveStatus()
            return string.format("Last saved: %s  |  Backup (.bak): %s", tostring(self._lastSavedTime or "--"), tostring(self._lastBackupTime or "--"))
        end
        local saveStatusPara = cfgSec:addParagraph({
            title = "Auto-Backup Status",
            description = formatSaveStatus(),
            collapsible = false,
        })
        local activeCfg = self._configFileName or "VenyxConfig"
        cfgSec:addTextbox("Profile Name", activeCfg, function(txt)
            if txt ~= "" then activeCfg = txt end
        end)
        local savedNames = self:ListConfigs()
        if #savedNames == 0 then savedNames = { "(none)" } end
        local cfgDropdown = cfgSec:addDropdown("Saved Configs", savedNames, savedNames[1], function(choice)
            if choice and choice ~= "(none)" then
                activeCfg = choice
            end
        end)
        cfgSec:addButton("Refresh Config List", function()
            local nextNames = self:ListConfigs()
            if #nextNames == 0 then nextNames = { "(none)" } end
            if cfgDropdown and cfgDropdown.Update then
                cfgDropdown:Update({ list = nextNames, default = nextNames[1] })
            end
            self:Toast({ title = "Configs", subtitle = tostring(#self:ListConfigs()) .. " saved file(s).", duration = 2 })
        end)
        cfgSec:addButton("Save Config", function()
            local _, p = self:GetConfigPath(activeCfg)
            local ok, res = self:SaveConfig(p, true)
            if ok then
                local nextNames = self:ListConfigs()
                if #nextNames == 0 then nextNames = { "(none)" } end
                if cfgDropdown and cfgDropdown.Update then cfgDropdown:Update({ list = nextNames }) end
                if saveStatusPara and saveStatusPara.Set then saveStatusPara:Set(formatSaveStatus(), false) end
                self:Toast({ title = (res == "unchanged") and "Config Unchanged" or "Config Saved", subtitle = p, duration = 2.5 })
            else
                self:Toast({ title = "Save Failed", subtitle = tostring(res), duration = 3 })
            end
        end)
        cfgSec:addButton("Load Config", function()
            local _, p = self:GetConfigPath(activeCfg)
            local ok, res = self:LoadConfig(p)
            self:Toast({ title = "Load Config", subtitle = ok and ("Loaded " .. tostring(res)) or tostring(res), duration = 2.5 })
        end)
        cfgSec:addButton("Delete Selected Profile", function()
            local ok, err = self:DeleteConfig(activeCfg)
            local nextNames = self:ListConfigs()
            if #nextNames == 0 then nextNames = { "(none)" } end
            if cfgDropdown and cfgDropdown.Update then cfgDropdown:Update({ list = nextNames, default = nextNames[1] }) end
            self:Toast({ title = "Delete Config", subtitle = ok and ("Deleted " .. activeCfg) or tostring(err), duration = 2.5 })
        end)
        local jsonInput = ""
        cfgSec:addTextbox("Config JSON / URL", "", function(txt)
            jsonInput = tostring(txt or "")
        end)
        cfgSec:addButton("Load Config (JSON / URL)", function()
            local ok, res = self:LoadConfigFromJsonOrUrl(jsonInput)
            self:Toast({
                title = ok and "JSON Config Loaded" or "JSON Load Failed",
                subtitle = ok and ("Applied: " .. tostring(res)) or tostring(res),
                duration = 3,
            })
        end)
        cfgSec:addButton("Copy Config JSON", function()
            local okE, dataOrErr = pcall(function() return self:ExportConfig() end)
            if not okE then
                self:Toast({ title = "Export Failed", subtitle = tostring(dataOrErr), duration = 2.5 })
                return
            end
            local okJ, jsonStr = pcall(function() return HttpService:JSONEncode(dataOrErr) end)
            if not okJ then
                self:Toast({ title = "Export Failed", subtitle = tostring(jsonStr), duration = 2.5 })
                return
            end
            if type(setclipboard) == "function" then
                pcall(setclipboard, jsonStr)
                self:Toast({ title = "Config Copied", subtitle = string.format("Copied %d bytes JSON to clipboard.", #jsonStr), duration = 2.4 })
            else
                self:Toast({ title = "Clipboard Unavailable", subtitle = "Executor does not support setclipboard.", duration = 2.5 })
            end
        end)
        cfgSec:addButton("Copy Quick Presets JSON", function()
            local okP, jsonStr = self:ExportQuickPresetsJson()
            if okP and type(setclipboard) == "function" then
                pcall(setclipboard, jsonStr)
                self:Toast({ title = "Presets Copied", subtitle = string.format("Copied %d bytes JSON to clipboard.", #jsonStr), duration = 2.4 })
            else
                self:Toast({ title = "Presets Export", subtitle = okP and "setclipboard unavailable." or tostring(jsonStr), duration = 2.5 })
            end
        end)
        local qpInput = ""
        cfgSec:addTextbox("Quick Presets JSON / URL", "", function(txt)
            qpInput = tostring(txt or "")
        end)
        cfgSec:addButton("Import Quick Presets", function()
            local okI, res = self:ImportQuickPresetsFromJsonOrUrl(qpInput)
            self:Toast({
                title = okI and "Presets Imported" or "Import Failed",
                subtitle = okI and ("Imported " .. tostring(res) .. " preset(s).") or tostring(res),
                duration = 2.6,
            })
        end)
        cfgSec:addButton("Reset All Settings", function()
            self:Confirm("Reset All Settings?", "Restore all UI controls to default values and expand sections?", function(ok)
                if ok then
                    self:ResetDefaults()
                    self:Toast({ title = "Reset Complete", subtitle = "Restored defaults & expanded sections.", duration = 2.5 })
                end
            end)
        end)


        local appearSec = overlayPage:addSection({ title = "Appearance & Window", icon = "lucide:palette", collapsible = true, collapsed = true, virtualized = false })
        appearSec:addSlider({
            title = "Window Opacity %",
            default = tonumber(self._windowOpacityPct) or 100,
            min = 50,
            max = 100,
            step = 1,
            callback = function(val)
                self:SetWindowOpacity(val)
            end,
        })
        appearSec:addToggle("Reduce Motion", self._reducedMotion == true, function(val)
            self._reducedMotion = val == true
            self:Toast({ title = "Reduce Motion", subtitle = self._reducedMotion and "Animations minimized." or "Full animations enabled.", duration = 2 })
        end)
        appearSec:addToggle("Remember Window Position", self._rememberWinPos == true, function(val)
            self._rememberWinPos = val == true
            if self._rememberWinPos then
                self:_saveWindowState()
                if not self._winPosSaveConn and self._main then
                    self._winPosSaveConn = self:_connect(self._main:GetPropertyChangedSignal("Position"), function()
                        if self._rememberWinPos then
                            local tok = (self._winSaveTok or 0) + 1
                            self._winSaveTok = tok
                            task.delay(0.45, function()
                                if self._winSaveTok == tok and self._rememberWinPos then
                                    self:_saveWindowState()
                                end
                            end)
                        end
                    end)
                end
                self:Toast({ title = "Window Position", subtitle = "Saving window position automatically.", duration = 2 })
            else
                self:Toast({ title = "Window Position", subtitle = "Auto-save disabled.", duration = 2 })
            end
        end)

        local kbSec = overlayPage:addSection({ title = "Keybind Manager", icon = "lucide:keyboard", collapsible = true, collapsed = true, virtualized = false })
        kbSec:addKeybind("Quick Settings Key", Enum.KeyCode.RightAlt, function()
            self:ToggleQuickSettings()
        end)
        kbSec:addKeybind("Panic Hide Key", Enum.KeyCode.End, function()
            if self._keyLocked == true then return end
            if self._main then
                local nextVis = not self._main.Visible
                if not nextVis and self._quickOpen then
                    self:SetQuickSettingsOpen(false)
                end
                self._main.Visible = nextVis
            end
        end)
        local kbSummaryPara = kbSec:addParagraph({
            title = "Bound Presets & Controls",
            description = self:FormatBoundKeysSummary(),
            collapsible = true,
            collapsedHeight = 52,
        })
        local comboKey = Enum.KeyCode.F1
        local comboSelected = {}
        local comboDrop = kbSec:addMultiDropdown("Combo Presets", (function()
            self:_loadQuickPresets()
            local arr = {}
            for k, _ in pairs(self._quickPresets or {}) do table.insert(arr, k) end
            table.sort(arr)
            if #arr == 0 then arr = { "(no presets)" } end
            return arr
        end)(), {}, function(selected)
            comboSelected = type(selected) == "table" and selected or {}
        end)
        local comboKeyHandle = kbSec:addKeybind("Combo Key", comboKey, function() end)
        kbSec:addButton("Apply Combo Key to Selected Presets", function()
            self:_loadQuickPresets()
            local count = 0
            local liveK = (comboKeyHandle and comboKeyHandle.Get and comboKeyHandle:Get()) or comboKey
            local kn = (typeof(liveK) == "EnumItem" and liveK.Name) or tostring(liveK or "F1")
            for _, pName in ipairs(comboSelected or {}) do
                if self._quickPresets[pName] then
                    self._quickPresets[pName].keybind = kn
                    count += 1
                end
            end
            if count > 0 then
                self:_saveQuickPresets()
                self:_ensureGlobalKeybindDispatcher()
                if self._refreshQuickList then self._refreshQuickList() end
                if kbSummaryPara and kbSummaryPara.Set then kbSummaryPara:Set(self:FormatBoundKeysSummary(), false) end
                self:Toast({ title = "Combo Keybind Saved", subtitle = string.format("[%s] → %d preset(s)", kn, count), duration = 2.4 })
            else
                self:Toast({ title = "Combo Keybind", subtitle = "Select at least 1 preset first.", duration = 2.2 })
            end
        end)
        kbSec:addButton("Refresh Bound Keys", function()
            if kbSummaryPara and kbSummaryPara.Set then
                kbSummaryPara:Set(self:FormatBoundKeysSummary(), false)
            end
        end)
        kbSec:addButton("Clear All Custom Binds", function()
            self:Confirm("Clear All Keybinds?", "Remove keybinds from all presets and UI controls?", function(ok)
                if ok then
                    self._controlKeybinds = {}
                    self:_saveControlKeybinds()
                    for _, pd in pairs(self._quickPresets or {}) do
                        if type(pd) == "table" then pd.keybind = nil end
                    end
                    self:_saveQuickPresets()
                    if self._refreshQuickList then self._refreshQuickList() end
                    if kbSummaryPara and kbSummaryPara.Set then
                        kbSummaryPara:Set(self:FormatBoundKeysSummary(), false)
                    end
                    self:Toast({ title = "Keybinds Cleared", subtitle = "Removed all custom preset & control binds.", duration = 2.2 })
                end
            end)
        end)

        local soundSec = overlayPage:addSection({ title = "Sound & Feedback", icon = "lucide:volume-2", collapsible = true, collapsed = true, virtualized = false })
        soundSec:addToggle("UI Click Sound", self._uiSoundEnabled == true, function(val)
            self._uiSoundEnabled = val == true
            if self._uiSoundEnabled then self:_playClickSound() end
        end)
        soundSec:addSlider({
            title = "Click Volume %",
            default = math.floor((tonumber(self._uiSoundVolume) or 0.35) * 100 + 0.5),
            min = 0,
            max = 100,
            step = 5,
            callback = function(val)
                self._uiSoundVolume = math.clamp((tonumber(val) or 35) / 100, 0, 1)
            end,
        })
        soundSec:addDropdown("Toast Position", { "Top-Center", "Top-Right", "Bottom-Right" }, self._toastPosition or "Top-Center", function(posChoice)
            self._toastPosition = tostring(posChoice or "Top-Center")
            self:Toast({ title = "Toast Position", subtitle = "Updated to " .. self._toastPosition, duration = 2 })
        end)

        local autoSec = overlayPage:addSection({ title = "Auto Exec & Anti-AFK", icon = "lucide:repeat", collapsible = true, collapsed = true, virtualized = false })
        autoSec:addToggle("Auto Exec (Self)", self._autoExecEnabled == true, function(val)
            self._autoExecEnabled = val == true
            if self._autoExecEnabled then
                local okQ, msgQ = self:QueueAutoExec()
                self:Toast({ title = okQ and "Auto Exec ON" or "Auto Exec", subtitle = tostring(msgQ), duration = 2.5 })
            else
                self:Toast({ title = "Auto Exec OFF", subtitle = "Disabled auto-queue on teleport.", duration = 2 })
            end
        end)
        autoSec:addToggle("Anti-AFK (Prevent Idle Kick)", self._antiAfkEnabled == true, function(val)
            self:SetAntiAfk(val == true)
            self:Toast({
                title = "Anti-AFK",
                subtitle = (val == true) and "Enabled (prevents 20m idle kick)." or "Disabled.",
                duration = 2,
            })
        end)

        local hopSec = overlayPage:addSection({ title = "Server Hop", icon = "lucide:globe", collapsible = true, collapsed = true, virtualized = false })
        local hopState = { mode = "Lowest Players", pingFilter = "Any" }
        hopSec:addParagraph({
            title = "Hop Options",
            description = "Choose a mode to hop across open public servers (excluding current server). Note: Roblox's public servers API does not expose exact country/region codes, so use the Ping Filter below as a closest-region proxy.",
            collapsedHeight = 44,
        })
        hopSec:addDropdown("Hop Mode", {
            "Lowest Players",
            "Highest Players",
            "Lowest Ping",
            "Best FPS",
            "Random Server",
        }, hopState.mode, function(val)
            hopState.mode = tostring(val)
        end)
        hopSec:addDropdown("Ping Filter (Region Proxy)", {
            "Any",
            "< 80 ms",
            "80 - 150 ms",
            "> 150 ms",
        }, hopState.pingFilter, function(val)
            hopState.pingFilter = tostring(val)
        end)
        local hopStatus = hopSec:addParagraph({
            title = "Scan Result",
            description = "Click Scan Servers to preview or Find & Hop Server to teleport.",
            collapsible = false,
        })
        hopSec:addButton("Scan Servers (Preview)", function()
            if hopStatus and hopStatus.Set then hopStatus:Set("Scanning public servers...", false) end
            task.spawn(function()
                local sortOrder = (hopState.mode == "Highest Players") and "Desc" or "Asc"
                local servers, err = self:FetchServers(sortOrder, 3)
                if #servers == 0 then
                    if hopStatus and hopStatus.Set then hopStatus:Set(tostring(err or "No servers found."), false) end
                    return
                end
                local pick = self:PickServer(hopState.mode, servers, hopState.pingFilter)
                if pick then
                    local msg = string.format("Found %d open servers. Best: %d/%d players | %dms ping | %.0f FPS (%s)", #servers, pick.playing, pick.maxPlayers, pick.ping, pick.fps, pick.id:sub(1, 8))
                    if hopStatus and hopStatus.Set then hopStatus:Set(msg, false) end
                end
            end)
        end)
        hopSec:addButton("Find & Hop Server", function()
            if hopStatus and hopStatus.Set then hopStatus:Set("Searching best server...", false) end
            task.spawn(function()
                local okH, msgH = self:ServerHop(hopState.mode, hopState.pingFilter)
                if hopStatus and hopStatus.Set then hopStatus:Set(tostring(msgH), false) end
                self:Toast({ title = okH and "Server Hop" or "Hop Failed", subtitle = tostring(msgH), duration = 3 })
            end)
        end)

        local eyeSec = overlayPage:addSection({ title = "Eye Care", icon = "lucide:moon", collapsible = true, collapsed = true, virtualized = false })
        eyeSec:addParagraph({
            title = "Night & Comfort",
            description = "Adds a lightweight, click-through blue light filter and screen dimmer to reduce eye strain at night.",
            collapsedHeight = 42,
        })
        eyeSec:addToggle("Eye Care Mode", self._eyeCareEnabled == true, function(val)
            self:SetEyeCare(val == true)
        end)
        eyeSec:addSlider("Blue Light Warmth %", tonumber(self._eyeWarmthPct) or 35, 0, 100, function(val)
            self:SetEyeCareWarmth(val)
        end)
        eyeSec:addSlider("Screen Dimmer %", tonumber(self._eyeDimPct) or 20, 0, 60, function(val)
            self:SetEyeCareDim(val)
        end)
        eyeSec:addToggle("Soft Warm UI Text", self._eyeSoftText == true, function(val)
            self:SetEyeCareSoftText(val == true)
        end)
        eyeSec:addToggle("Auto Night (21:00 - 06:00)", self._eyeAutoNight == true, function(val)
            self:SetEyeCareAutoNight(val == true)
        end)
        eyeSec:addToggle("Break Reminder (20 min)", self._eyeBreakReminder == true, function(val)
            self:SetEyeCareBreakReminder(val == true)
        end)
        eyeSec:addButton("Reset Eye Care", function()
            self:ResetEyeCare()
            self:Toast({ title = "Eye Care Reset", subtitle = "Removed screen filters and restored text color.", duration = 2 })
        end)

        local socialSec = overlayPage:addSection({ title = "Social Mode", icon = "lucide:shield", collapsible = true, collapsed = true, virtualized = false })
        socialSec:addParagraph({
            title = "Privacy (Client-Side)",
            description = "Masks your display name, avatar on the sidebar, and optionally hides other players' names on your screen only.",
            collapsedHeight = 42,
        })
        socialSec:addToggle("Enable Social Mode", self._socialMode == true, function(val)
            self:SetSocialMode(val == true)
        end)
        socialSec:addTextbox("Custom Alias", self._socialAlias or "Player", function(txt)
            if txt ~= "" then self:SetSocialProfile({ name = txt }) end
        end)
        socialSec:addTextbox("Custom Avatar ID", self._socialAvatar or "", function(txt)
            self:SetSocialProfile({ avatar = txt })
        end)
        socialSec:addToggle("Hide Other Players' Names", self._socialHideOthers == true, function(val)
            self:SetSocialHideOthers(val == true)
        end)
        socialSec:addButton("Restore Original Profile", function()
            self._socialMode = false
            self._socialHideOthers = false
            self._socialAvatar = ""
            pcall(function() self:_applySocialToProfileCard() end)
            pcall(function() self:_applySocialToPlayers() end)
            self:Toast({ title = "Social Mode OFF", subtitle = "Restored original names and avatar.", duration = 2 })
        end)

        local sysSec = overlayPage:addSection({ title = "System", icon = "lucide:settings", collapsible = true, collapsed = true, virtualized = false })
        sysSec:addButton("Show First-Time Guide", function()
            self:ShowFirstTimeGuide(true)
        end)
        sysSec:addButton("Show Changelog", function()
            self:ShowChangelog()
        end)
        sysSec:addButton("Load Defaults (Safe Mode)", function()
            self:ResetDefaults()
            self:Toast({ title = "Safe Mode Reset", subtitle = "Reset to defaults without overwriting saved config.", duration = 2.5 })
        end)
        sysSec:addButton("Show Error Log", function()
            local errs = self:GetErrors()
            self:Toast({ title = "Errors (" .. tostring(#errs) .. ")", subtitle = #errs > 0 and tostring(errs[#errs]) or "No errors recorded.", duration = 3 })
        end)
        sysSec:addButton("Clear Error Log", function()
            self:ClearErrors()
            self:Toast({ title = "Cleared", subtitle = "Error log cleared.", duration = 2 })
        end)
        sysSec:addButton("Destroy UI Cleanly", function()
            self:Popup({
                title = "Destroy Venyx UI?",
                content = "This will close the window and disconnect all active listeners.",
                options = {
                    { text = "Cancel", style = "neutral" },
                    { text = "Destroy", style = "danger", callback = function() self:Destroy() end },
                },
            })
        end)

        local brCfg = type(self._bugReportConfig) == "table" and self._bugReportConfig or {}
        local brCategories = (type(brCfg.categories) == "table" and #brCfg.categories > 0) and brCfg.categories or {
            "Feature / Logic",
            "Crash / Script Error",
            "Performance / Lag",
            "Config / Data",
            "Other",
        }
        local brSeverities = { "Low", "Medium", "High", "Critical" }
        local brState = {
            category = brCategories[1],
            severity = "Medium",
            summary = "",
            description = "",
            includeDebug = true,
        }

        local bugSec = overlayPage:addSection({ title = "Bug Report", icon = "lucide:bug", collapsible = true, collapsed = true, virtualized = false })
        bugSec:addParagraph({
            title = "Send Report to Google Sheets",
            description = "Describe what went wrong and choose the issue type. When enabled, a snapshot of your script's runtime debug info (PlaceId, JobId, server players, FPS/ping, executor, recent errors, and custom script debug fields — not UI widget internals) will be attached to help diagnose the problem quickly.",
            collapsedHeight = 44,
        })
        bugSec:addDropdown("Error Type", brCategories, brState.category, function(val)
            brState.category = tostring(val)
        end)
        bugSec:addDropdown("Severity", brSeverities, brState.severity, function(val)
            brState.severity = tostring(val)
        end)
        bugSec:addTextbox("Short Summary", "e.g. Task stopped after teleport", function(val)
            brState.summary = tostring(val or "")
        end)
        bugSec:addParagraphTextbox({
            title = "Description / Steps",
            placeholder = "Describe what happened & steps to reproduce...",
            default = brState.description,
            height = 84,
            onChange = function(val)
                brState.description = tostring(val or "")
            end,
            callback = function(val)
                brState.description = tostring(val or "")
            end,
        })
        bugSec:addToggle("Include Script Debug Info", true, function(val)
            brState.includeDebug = val == true
        end)
        bugSec:addToggle("Auto-Report Crashes (Background)", self._autoReportCrashes == true, function(val)
            self._autoReportCrashes = val == true
            self:Toast({
                title = "Crash Auto-Report",
                subtitle = self._autoReportCrashes and "Enabled (deduped, 30s cooldown)." or "Disabled.",
                duration = 2.5,
            })
        end)
        bugSec:addButton("Show Last Crash", function()
            if self._lastCrash then
                self:ShowCrashRecovery(self._lastCrash)
            else
                self:Toast({ title = "Crash Handler", subtitle = "No crashes recorded in this session.", duration = 2 })
            end
        end)
        bugSec:addButton("Reset Crash Guard", function()
            self:ResetCrashGuard()
            self:Toast({ title = "Crash Guard", subtitle = "Circuit breaker counters reset.", duration = 2 })
        end)
        bugSec:addButton("Test Crash Handler (Safe)", function()
            self:_recordError("TestControl", "Simulated crash test from Settings", debug.traceback(), true)
        end)

        local function formatDebugPreview()
            local ok, encoded = pcall(function()
                return HttpService:JSONEncode(self:GetScriptDebugInfo())
            end)
            return ok and encoded or "{}"
        end

        local debugPreview = bugSec:addParagraph({
            title = "Script Debug Snapshot",
            description = formatDebugPreview(),
            collapsedHeight = 44,
        })
        bugSec:addButton("Refresh Debug Info", function()
            if debugPreview and debugPreview.Set then
                debugPreview:Set(formatDebugPreview(), true)
            end
            self:Toast({ title = "Debug Snapshot", subtitle = "Updated script debug info.", duration = 2 })
        end)

        local statusPara = bugSec:addParagraph({
            title = "Status",
            description = (brCfg.webhookUrl and brCfg.webhookUrl ~= "" and not tostring(brCfg.webhookUrl):find("YOUR_APPS_SCRIPT", 1, true))
                and "Ready to submit to Google Sheets."
                or "Set options.bugReport.webhookUrl to enable direct Google Sheets submission (or use Copy Report JSON).",
            collapsible = false,
        })

        bugSec:addButton("Submit Bug Report", function()
            if statusPara and statusPara.Set then statusPara:Set("Sending report...", false) end
            task.spawn(function()
                local ok, msg = self:SendBugReport(brState)
                if statusPara and statusPara.Set then statusPara:Set(tostring(msg), false) end
                self:Toast({
                    title = ok and "Bug Report Sent" or "Bug Report",
                    subtitle = tostring(msg),
                    duration = 3.5,
                })
            end)
        end)

        bugSec:addButton("Copy Report JSON", function()
            local payload = {
                category = brState.category,
                severity = brState.severity,
                summary = brState.summary,
                description = brState.description,
                includeDebug = brState.includeDebug,
                debug = brState.includeDebug and self:GetScriptDebugInfo() or nil,
            }
            local okEnc, json = pcall(function() return HttpService:JSONEncode(payload) end)
            if okEnc and type(setclipboard) == "function" then
                setclipboard(json)
                self:Toast({ title = "Copied", subtitle = "Report JSON copied to clipboard.", duration = 2.5 })
            else
                self:Toast({ title = "Copy Failed", subtitle = "Clipboard API unavailable in this environment.", duration = 2.5 })
            end
        end)

        self:EndBatch()
        for _, sec in ipairs(overlayPage.sections) do
            if sec.outer then sec.outer.ImageTransparency = 0 end
            if sec.titleLabel then sec.titleLabel.TextTransparency = 0 end
            sec:Resize(true)
        end
        content.CanvasSize = UDim2.new(0, 0, 0, list.AbsoluteContentSize.Y + 12)
    end

    if self.focusedPage and self.focusedPage.container then self.focusedPage.container.Visible = false end
    if self._settingsOverlayPage then
        for _, sec in ipairs(self._settingsOverlayPage.sections) do
            if sec.outer then
                sec.outer.ImageTransparency = 0.65
                tween(sec.outer, 0.22, { ImageTransparency = 0 })
            end
            if sec.titleLabel then
                sec.titleLabel.TextTransparency = 0.65
                tween(sec.titleLabel, 0.22, { TextTransparency = 0 })
            end
            sec:Resize(true)
        end
        if self._settingsOverlayContainer and self._settingsOverlayPage.layout then
            self._settingsOverlayContainer.CanvasSize = UDim2.new(0, 0, 0, self._settingsOverlayPage.layout.AbsoluteContentSize.Y + 12)
        end
    end
    self._settingsOverlayOpen = true
    self._settingsAnimToken = (self._settingsAnimToken or 0) + 1
    if self._settingsIcon then
        tween(self._settingsIcon, 0.26, { Rotation = 90 })
    end
    self._settingsOverlayContainer.Position = UDim2.new(0, 134, 0, 76)
    self._settingsOverlayContainer.Visible = true
    tween(self._settingsOverlayContainer, 0.24, {
        Position = UDim2.new(0, 134, 0, 56),
    })
    return self._settingsOverlayPage
end

-- [OPT:GC][OPT:UX] Smart multi-word search across ALL pages, sections, controls, and sidebar tabs.
-- Auto-switches to the first matching page if the current page has 0 hits.
function UI:FilterCurrentPage(query)
    local raw = tostring(query or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    local tokens = {}
    if raw ~= "" then
        for tok in raw:gmatch("%S+") do
            tokens[#tokens + 1] = tok
        end
    end
    local function matchesAll(haystack)
        if #tokens == 0 then return true end
        for i = 1, #tokens do
            if not haystack:find(tokens[i], 1, true) then return false end
        end
        return true
    end

    local activePage = self._settingsOverlayOpen and self._settingsOverlayPage or self.focusedPage
    local activeHits = 0
    local firstMatchingPage = nil

    -- Search across all built pages + filter sidebar visibility
    local candidates = self._settingsOverlayOpen and { self._settingsOverlayPage } or self.pages
    for _, page in ipairs(candidates) do
        local rawPageTitle = page.title or ""
        if page._searchRawTitle ~= rawPageTitle then
            page._searchRawTitle = rawPageTitle
            page._searchLower = tostring(rawPageTitle):lower()
        end
        local pageTitle = page._searchLower
        local pageHit = matchesAll(pageTitle)
        local controlHits = 0
        for _, sec in ipairs(page.sections or {}) do
            if not sec._destroyed and sec.outer then
                local rawSecTitle = sec.title or ""
                if sec._searchRawTitle ~= rawSecTitle then
                    sec._searchRawTitle = rawSecTitle
                    sec._searchLower = tostring(rawSecTitle):lower()
                end
                local secTitle = sec._searchLower
                local secMatch = (#tokens == 0) or matchesAll(pageTitle .. " " .. secTitle)
                local anyVisible = false
                for _, h in ipairs(sec._handles or {}) do
                    if h and h.Instance then
                        local rawHTitle = (h.Options and h.Options.title) or h.Instance.Name or ""
                        if h._searchRawTitle ~= rawHTitle then
                            h._searchRawTitle = rawHTitle
                            h._searchLower = tostring(rawHTitle):lower()
                        end
                        local match = (#tokens == 0) or secMatch or matchesAll(h._searchLower)
                        h._searchHidden = (#tokens > 0) and not match
                        local nextVis = match and not sec._collapsed
                        if h.Instance.Visible ~= nextVis then h.Instance.Visible = nextVis end
                        if match then
                            anyVisible = true
                            controlHits += 1
                        end
                    end
                end
                sec.outer.Visible = (#tokens == 0) or secMatch or anyVisible
                sec:Resize(true)
            end
        end
        if page == activePage then activeHits = controlHits + (pageHit and 1 or 0) end
        local totalPageMatch = (#tokens == 0) or pageHit or (controlHits > 0)
        if totalPageMatch and not firstMatchingPage then firstMatchingPage = page end
        if page.button and not self._settingsOverlayOpen then
            if #tokens == 0 then
                page.button.Visible = not page._parentPage or (page._parentPage._subExpanded ~= false)
            else
                page.button.Visible = totalPageMatch
                if totalPageMatch and page._parentPage and page._parentPage.button then
                    page._parentPage.button.Visible = true
                end
            end
        end
    end

    -- Auto-jump to first matching page when current tab has 0 hits
    if not self._settingsOverlayOpen and #tokens > 0 and activeHits == 0 and firstMatchingPage and firstMatchingPage ~= activePage then
        self:SelectPage(firstMatchingPage)
    end
end

-- [OPT:UX] Add a compact Classic Venyx status pill/tag to the TopBar ("left" or "right").
function UI:CreateTag(options)
    if self._destroyed or not self._topbar then return nil end
    options = type(options) == "string" and { text = options } or (options or {})
    local text = tostring(options.text or "Tag")
    local align = tostring(options.alignment or "right"):lower()
    if not self._tagContainer then
        self._tagContainer = create("Frame", self._topbar, {
            Name = "TopTags",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 12, 0, 0),
            Size = UDim2.new(1, -118, 1, 0),
            ZIndex = 7,
        })
        create("UIListLayout", self._tagContainer, {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = align == "left" and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        })
    end
    local tag = create("TextLabel", self._tagContainer, {
        Name = "Tag_" .. text,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 0, 18),
        BackgroundColor3 = options.color or self.Theme.LightContrast,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamSemibold,
        Text = "  " .. text .. "  ",
        TextColor3 = self.Theme.TextColor,
        TextSize = 10,
        ZIndex = 8,
    })
    create("UICorner", tag, { CornerRadius = UDim.new(0, 4) })
    self:_bindTheme(tag, "TextColor3", "TextColor")
    if not options.color then self:_bindTheme(tag, "BackgroundColor3", "LightContrast") end
    local handle = { Instance = tag }
    function handle:SetText(nextText) tag.Text = "  " .. tostring(nextText or "") .. "  "; return self end
    function handle:SetColor(nextColor) tag.BackgroundColor3 = nextColor; return self end
    function handle:Destroy() if tag and tag.Parent then tag:Destroy() end end
    return handle
end

-- [OPT:UX] Optional player profile footer inside the Venyx sidebar (disabled by default to keep classic look).
function UI:SetProfile(subtitle)
    if self._destroyed or not self._navRoot then return nil end
    local player = Players.LocalPlayer
    if subtitle == false then
        if self._profileCard and self._profileCard.Parent then self._profileCard:Destroy() end
        self._profileCard = nil
        if self._nav then self._nav.Size = UDim2.new(1, 0, 1, -72) end
        if self._quickBtn and self._quickBtn.Parent then
            self._quickBtn.Position = UDim2.new(0, 4, 1, -4)
        end
        return nil
    end
    if not self._profileCard then
        if self._nav then self._nav.Size = UDim2.new(1, 0, 1, -134) end
        local card = create("Frame", self._navRoot, {
            Name = "ProfileFooter",
            BackgroundColor3 = self.Theme.DarkContrast,
            BackgroundTransparency = 0.06,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 4, 1, -4),
            Size = UDim2.new(1, -8, 0, 54),
            ZIndex = 4,
        })
        create("UICorner", card, { CornerRadius = UDim.new(0, 4) })
        applyHairlineStroke(card, 0.86, SEMANTIC.Hairline)
        self:_bindTheme(card, "BackgroundColor3", "DarkContrast")

        local avatarRing = create("Frame", card, {
            Name = "AvatarRing",
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 7, 0.5, 0),
            Size = UDim2.new(0, 32, 0, 32),
            BackgroundColor3 = self.Theme.LightContrast,
            BorderSizePixel = 0,
            ZIndex = 5,
        })
        create("UICorner", avatarRing, { CornerRadius = UDim.new(1, 0) })
        self:_bindTheme(avatarRing, "BackgroundColor3", "LightContrast")

        local avatar = create("ImageLabel", avatarRing, {
            Name = "Avatar",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, -2, 1, -2),
            BackgroundTransparency = 1,
            Image = player and ("rbxthumb://type=AvatarHeadShot&id=" .. tostring(player.UserId) .. "&w=100&h=100") or "",
            ZIndex = 6,
        })
        create("UICorner", avatar, { CornerRadius = UDim.new(1, 0) })

        local statusDot = create("Frame", avatarRing, {
            Name = "OnlineDot",
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, 1, 1, 1),
            Size = UDim2.new(0, 8, 0, 8),
            BackgroundColor3 = Color3.fromRGB(34, 197, 94),
            BorderSizePixel = 0,
            ZIndex = 7,
        })
        create("UICorner", statusDot, { CornerRadius = UDim.new(1, 0) })
        applyHairlineStroke(statusDot, 0.1, self.Theme.DarkContrast)

        local nameLbl = makeText(card, player and player.DisplayName or "Player", 11, self.Theme.TextColor, Enum.Font.GothamBold)
        nameLbl.Position = UDim2.new(0, 44, 0, 6)
        nameLbl.Size = UDim2.new(1, -62, 0, 14)
        nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        nameLbl.TextTransparency = 0
        nameLbl.ZIndex = 5
        self:_bindTheme(nameLbl, "TextColor3", "TextColor")

        local subLbl = makeText(card, "", 9, self.Theme.TextColor, Enum.Font.Gotham)
        subLbl.Position = UDim2.new(0, 44, 0, 21)
        subLbl.Size = UDim2.new(1, -62, 0, 12)
        subLbl.TextTransparency = 0.28
        subLbl.TextTruncate = Enum.TextTruncate.AtEnd
        subLbl.ZIndex = 5
        self:_bindTheme(subLbl, "TextColor3", "TextColor")

        -- [OPT:UX] Player UserId line in profile footer.
        local idLbl = makeText(card, player and ("ID: " .. tostring(player.UserId)) or "ID: -", 9, self.Theme.TextColor, Enum.Font.Gotham)
        idLbl.TextTransparency = 0.45
        idLbl.Position = UDim2.new(0, 44, 0, 34)
        idLbl.Size = UDim2.new(1, -62, 0, 12)
        idLbl.TextTruncate = Enum.TextTruncate.AtEnd
        idLbl.ZIndex = 5
        self:_bindTheme(idLbl, "TextColor3", "TextColor")

        local gearHintHolder = create("Frame", card, {
            Name = "SettingsHint",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -7, 0.5, 0),
            Size = UDim2.new(0, 13, 0, 13),
            BackgroundTransparency = 1,
            ZIndex = 5,
        })
        local gearHint, gearHintIsImg = createIconVisual(gearHintHolder, "settings", "⚙", 12, self.Theme.TextColor, 0.55, 6, "GearHintIcon")
        self:_bindTheme(gearHint, gearHintIsImg and "ImageColor3" or "TextColor3", "TextColor")

        local hitBtn = create("TextButton", card, {
            Name = "ProfileHitBtn",
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            AutoButtonColor = false,
            ZIndex = 8,
        })
        self:_connect(hitBtn.MouseEnter, function()
            tween(card, 0.14, { BackgroundColor3 = self.Theme.LightContrast, BackgroundTransparency = 0 }, nil, nil, self)
            tween(gearHint, 0.14, { [gearHintIsImg and "ImageTransparency" or "TextTransparency"] = 0.05 }, nil, nil, self)
        end)
        self:_connect(hitBtn.MouseLeave, function()
            tween(card, 0.16, { BackgroundColor3 = self.Theme.DarkContrast, BackgroundTransparency = 0.06 }, nil, nil, self)
            tween(gearHint, 0.16, { [gearHintIsImg and "ImageTransparency" or "TextTransparency"] = 0.55 }, nil, nil, self)
        end)
        self:_connect(hitBtn.Activated, function()
            self:OpenSettings()
        end)
        self._profileCard = card
        self._profileSub = subLbl
        self._profileId = idLbl
        if not self._quickBtn then
            self:_buildQuickSettingsButton()
        elseif self._quickBtn.Parent then
            self._quickBtn.Position = UDim2.new(0, 4, 1, -64)
        end
    end
    self._profileSub.Text = subtitle and tostring(subtitle) or (player and ("@" .. player.Name) or "")
    return self._profileCard
end

-- [OPT:UX][OPT:GPU] Sleek Top/Bottom Toast banner (auto-dismiss, self-cleaning).
function UI:Toast(options)
    if self._destroyed or not self._gui or self._suppressNotifications then return nil end
    options = type(options) == "string" and { title = options } or (options or {})
    local title = tostring(options.title or "Notice")
    if self._antiSpamNotify ~= false then
        self._recentNotifyKeys = self._recentNotifyKeys or {}
        local cooldown = tonumber(self._notifyCooldown) or 2.0
        local key = "T|" .. title .. "|" .. tostring(options.subtitle or options.text or "")
        local now = os.clock()
        local prev = self._recentNotifyKeys[key]
        if prev and (now - prev) < cooldown then return nil end
        self._recentNotifyKeys[key] = now
    end
    local subtitle = options.subtitle and tostring(options.subtitle) or nil
    local duration = tonumber(options.duration) or math.clamp(#title * 0.08 + 2.5, 3, 9)
    local posMode = tostring(options.position or self._toastPosition or "Top-Center"):lower()
    local isBottom = posMode:find("bottom", 1, true) ~= nil
    local isRight = posMode:find("right", 1, true) ~= nil
    local anchorX = isRight and 1 or 0.5
    local xScale = isRight and 1 or 0.5
    local xOffset = isRight and -14 or 0
    local height = subtitle and 46 or 34
    local toast = create("ImageLabel", self._gui, {
        Name = "VenyxToast",
        AnchorPoint = Vector2.new(anchorX, isBottom and 1 or 0),
        Position = UDim2.new(xScale, xOffset, isBottom and 1 or 0, isBottom and (height + 16) or -(height + 16)),
        Size = UDim2.new(0, 290, 0, height),
        BackgroundTransparency = 1,
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = self.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        ZIndex = 120,
    })
    self:_bindTheme(toast, "ImageColor3", "DarkContrast")
    local accentBar = create("Frame", toast, {
        BackgroundColor3 = self.Theme.ModernAccent,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 3, 1, -8),
        Position = UDim2.new(0, 4, 0, 4),
        ZIndex = 121,
    })
    self:_bindTheme(accentBar, "BackgroundColor3", "ModernAccent")
    local tLbl = makeText(toast, title, 12, self.Theme.TextColor, Enum.Font.GothamSemibold)
    tLbl.Position = UDim2.new(0, 14, 0, subtitle and 6 or 0)
    tLbl.Size = UDim2.new(1, -24, 0, subtitle and 16 or height)
    tLbl.ZIndex = 121
    self:_bindTheme(tLbl, "TextColor3", "TextColor")
    if subtitle then
        local sLbl = makeText(toast, subtitle, 10, self.Theme.TextColor, Enum.Font.Gotham)
        sLbl.TextTransparency = 0.25
        sLbl.Position = UDim2.new(0, 14, 0, 23)
        sLbl.Size = UDim2.new(1, -24, 0, 16)
        sLbl.ZIndex = 121
        self:_bindTheme(sLbl, "TextColor3", "TextColor")
    end
    local targetY = isBottom and -18 or 18
    tween(toast, 0.22, { Position = UDim2.new(0.5, 0, isBottom and 1 or 0, targetY) })
    local closed = false
    local function dismiss()
        if closed then return end
        closed = true
        if toast and toast.Parent then
            tween(toast, 0.18, { Position = UDim2.new(0.5, 0, isBottom and 1 or 0, isBottom and (height + 16) or -(height + 16)) })
            task.delay(0.2, function()
                if toast and toast.Parent then toast:Destroy() end
            end)
        end
    end
    task.delay(duration, dismiss)
    return { Close = dismiss, Instance = toast }
end

-- [OPT:UX] Modal Popup dialog with dimmed backdrop, optional boxes list, styled buttons & Escape dismiss.
function UI:Popup(options)
    if self._destroyed or not self._gui then return nil end
    options = options or {}
    self._modalQueue = self._modalQueue or {}
    self._modalSeq = (self._modalSeq or 0) + 1
    local id = self._modalSeq
    table.insert(self._modalQueue, {
        id = id,
        kind = "Popup",
        title = tostring(options.title or "Notice"),
        content = options.content and tostring(options.content) or nil,
        boxes = type(options.boxes) == "table" and options.boxes or nil,
        buttons = type(options.options) == "table" and options.options or { { text = "Close", style = "primary" } },
        dismissable = options.dismissable ~= false,
    })
    if not self._activeModalId then
        self._activeModalId = id
    end
    self:_renderActiveModal()
    return {
        Close = function()
            for i = #self._modalQueue, 1, -1 do
                if self._modalQueue[i].id == id then table.remove(self._modalQueue, i) break end
            end
            if self._activeModalId == id then self._activeModalId = self._modalQueue[1] and self._modalQueue[1].id or nil end
            self:_renderActiveModal()
        end,
        Instance = self._modalBackdrop,
    }
end

-- [OPT:UX][OPT:IO] Multi-profile Config helpers (ListConfigs, DeleteConfig, GetConfigPath, ResetDefaults).
function UI:GetConfigPath(name, folder)
    local dir = tostring(folder or self._configFolder or "VenyxConfigs")
    local file = tostring(name or self._configFileName or "VenyxConfig")
    if not file:match("%.json$") then file = file .. ".json" end
    return dir, dir .. "/" .. file
end

function UI:ListConfigs(folder)
    local dir = tostring(folder or self._configFolder or "VenyxConfigs")
    if type(listfiles) ~= "function" then return {} end
    if type(isfolder) == "function" then
        local ok, exists = pcall(isfolder, dir)
        if not ok or not exists then return {} end
    end
    local ok, files = pcall(listfiles, dir)
    if not ok or type(files) ~= "table" then return {} end
    local names = {}
    for _, p in ipairs(files) do
        local base = tostring(p):match("([^/\\]+)%.json$")
        if base then names[#names + 1] = base end
    end
    return names
end

function UI:DeleteConfig(name, folder)
    if type(delfile) ~= "function" then return false, "delfile is not available" end
    local _, fullPath = self:GetConfigPath(name, folder)
    local ok, err = pcall(delfile, fullPath)
    return ok, err
end

function UI:ResetDefaults()
    local count = 0
    for _, handle in pairs(self._controls) do
        if handle and not handle._destroyed and handle._defaultValue ~= nil and type(handle.Set) == "function" then
            if pcall(function() handle:Set(handle._defaultValue, false) end) then count += 1 end
        end
    end
    for _, page in ipairs(self.pages) do
        for _, sec in ipairs(page.sections) do
            if sec._collapsible and sec._collapsed then sec:SetCollapsed(false) end
        end
    end
    return true, count
end

-- [OPT:UX][OPT:CPU] Compact draggable FPS / Ping / Time floating status pill.
-- Updates text only once per 0.5s; disconnects Heartbeat immediately when hidden or destroyed.
function UI:SetStatusBar(enabled)
    if self._destroyed or not self._gui then return false end
    self._statusBarEnabled = enabled == true
    if not self._statusBarEnabled then
        if self._statusBarConn then
            pcall(function() self._statusBarConn:Disconnect() end)
            self._statusBarConn = nil
        end
        if self._statusBar and self._statusBar.Parent then
            self._statusBar.Visible = false
        end
        return false
    end
    if not self._statusBar or not self._statusBar.Parent then
        local bar = create("Frame", self._gui, {
            Name = "WuanyxStatusBar",
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 12),
            Size = UDim2.new(0, 232, 0, 26),
            BackgroundColor3 = self.Theme.Background,
            BorderSizePixel = 0,
            Active = true,
            ZIndex = 40,
        })
        create("UICorner", bar, { CornerRadius = UDim.new(0, 4) })
        self:_bindTheme(bar, "BackgroundColor3", "Background")
        create("ImageLabel", bar, {
            Name = "Glow",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, -14, 0, -14),
            Size = UDim2.new(1, 28, 1, 28),
            Image = CLASSIC_ASSETS.Glow,
            ImageColor3 = self.Theme.Glow,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(24, 24, 276, 276),
            ZIndex = 39,
        })
        local lbl = makeText(bar, "FPS --  |  Ping --  |  --:--", 11, self.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Center)
        lbl.Size = UDim2.fromScale(1, 1)
        lbl.TextYAlignment = Enum.TextYAlignment.Center
        lbl.ZIndex = 41
        self:_bindTheme(lbl, "TextColor3", "TextColor")
        -- Draggable status bar
        local dStart, sPos, dragging
        self:_connect(bar.InputBegan, function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                dragging = true; dStart = inp.Position; sPos = bar.Position
                local ec
                ec = self:_connect(UserInputService.InputEnded, function(e)
                    if e.UserInputType == inp.UserInputType then
                        dragging = false
                        if ec then self:_disconnectTracked(ec); ec = nil end
                    end
                end)
            end
        end)
        self:_connect(UserInputService.InputChanged, function(inp)
            if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                local d = inp.Position - dStart
                bar.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + d.X, sPos.Y.Scale, sPos.Y.Offset + d.Y)
            end
        end)
        self._statusBar = bar
        self._statusBarLabel = lbl
    end
    self._statusBar.Visible = true
    if self._statusBarConn then pcall(function() self._statusBarConn:Disconnect() end) end
    local frames, lastTick = 0, os.clock()
    self._statusBarConn = RunService.Heartbeat:Connect(function()
        if self._destroyed or not self._statusBarEnabled or not self._statusBarLabel then
            if self._statusBarConn then self._statusBarConn:Disconnect(); self._statusBarConn = nil end
            return
        end
        frames += 1
        local now = os.clock()
        if now - lastTick >= 0.5 then
            local fps = math.floor(frames / (now - lastTick) + 0.5)
            frames = 0; lastTick = now
            local okP, ping = pcall(function()
                return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
            end)
            local pingStr = okP and (tostring(ping) .. "ms") or "N/A"
            self._statusBarLabel.Text = string.format("FPS %d  |  %s  |  %s", fps, pingStr, os.date("%H:%M"))
        end
    end)
    return true
end

function UI:GetPerfStats()
    local connCount, themeCount, controlCount, keyMapKeys, tweenCount, dirtySections = 0, 0, 0, 0, 0, 0
    local activeVirtualRows, pooledVirtualRows, virtualRegistered = 0, 0, 0
    for _ in pairs(self._connections) do connCount += 1 end
    for _ in pairs(self._themeObjects) do themeCount += 1 end
    for _ in pairs(self._controls) do controlCount += 1 end
    for _ in pairs(self._keybindMap) do keyMapKeys += 1 end
    for _ in pairs(self._tweens) do tweenCount += 1 end
    for _, page in ipairs(self.pages) do
        for _, sec in ipairs(page.sections) do
            if sec._dirtyResize then dirtySections += 1 end
            if sec._isVirtualized then
                virtualRegistered += #(sec._vItems or {})
                activeVirtualRows += (sec._vActiveCount or 0)
                pooledVirtualRows += #(sec._vPool or {})
            end
        end
    end
    local lazyPending, pendingCfg = 0, 0
    for _, page in ipairs(self.pages) do
        if not page._built then lazyPending += 1 end
    end
    for _ in pairs(self._pendingConfig) do pendingCfg += 1 end
    local instanceCount = 0
    if self._gui and self._gui.Parent then
        local ok, desc = pcall(function() return #self._gui:GetDescendants() end)
        if ok and type(desc) == "number" then instanceCount = desc end
    end
    return {
        -- FastBoot 3.1.0 benchmark fields
        SourceBytes = self._sourceBytes or Venyx.SourceBytes or 0,
        InitTime = self._initTime or 0,
        FirstPaintTime = self._firstPaintTime or 0,
        FirstPageTime = self._firstPageTime or 0,
        FullBuildTime = self._fullBuildTime or 0,
        InstanceCount = instanceCount,
        ActiveVirtualRows = activeVirtualRows,
        RecycledInstanceCount = pooledVirtualRows,
        RegisteredControls = controlCount,
        VirtualizedControls = virtualRegistered,
        ActiveConnections = connCount,
        AssetCacheHits = ASSET_CACHE_HITS,
        AssetCacheMisses = ASSET_CACHE_MISSES,
        PerformanceMode = self._performanceMode or "Normal",
        AutoPrewarm = self._autoPrewarm == true,
        PrewarmRunning = self._prewarmRunning == true,
        -- Legacy fields preserved
        activeConnections = connCount,
        activeKeybinds = #self._keybinds,
        keybindMapKeys = keyMapKeys,
        activeNotifications = #self._notifications,
        activeTweens = tweenCount,
        themeObjects = themeCount,
        controls = controlCount,
        pages = #self.pages,
        lazyPagesPending = lazyPending,
        pendingConfigKeys = pendingCfg,
        textCacheEntries = #TEXT_METRICS_ORDER - TEXT_METRICS_HEAD + 1,
        assetCacheEntries = #ASSET_LRU_ORDER,
        pendingResizes = dirtySections,
        isHidden = self._collapsed == true,
        isSleeping = (self._collapsed == true) and (self._autoSleep == true),
        mobileEnabled = self._mobileEnabled == true,
        lowGpu = self._lowGpu == true,
        reducedMotion = self._reducedMotion == true,
    }
end


function UI:ShowLoadingScreen(options)
    if self._destroyed or not self._gui then return nil end
    options = type(options) == "table" and options or {}
    local titleText = tostring(options.title or self._title or "Venyx Hub")
    local subtitleText = tostring(options.subtitle or ("FastBoot " .. tostring(Venyx.Version)))
    local duration = tonumber(options.duration) or 1.4
    local steps = type(options.steps) == "table" and options.steps or {
        "Initializing UI engine...",
        "Loading themes & icons...",
        "Preparing components...",
        "Ready!",
    }

    local backdrop = create("Frame", self._gui, {
        Name = "VenyxLoadingScreen",
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 90,
    })

    local card = create("Frame", backdrop, {
        Name = "LoadingCard",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, 290, 0, 118),
        BackgroundColor3 = self.Theme.DarkContrast,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 91,
    })
    create("UICorner", card, { CornerRadius = UDim.new(0, 10) })
    local cardStroke = applyHairlineStroke(card, 1, SEMANTIC.Hairline)
    local cardScale = create("UIScale", card, { Scale = 0.94 })

    local titleLbl = makeText(card, titleText, 18, Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    titleLbl.Position = UDim2.new(0, 22, 0, 20)
    titleLbl.Size = UDim2.new(1, -78, 0, 22)
    titleLbl.TextTransparency = 1
    titleLbl.ZIndex = 92

    local pctLbl = makeText(card, "0%", 12, Color3.fromRGB(255, 255, 255), Enum.Font.GothamSemibold, Enum.TextXAlignment.Right)
    pctLbl.Position = UDim2.new(1, -64, 0, 22)
    pctLbl.Size = UDim2.new(0, 42, 0, 18)
    pctLbl.TextTransparency = 1
    pctLbl.ZIndex = 92

    local subLbl = makeText(card, subtitleText, 11, Color3.fromRGB(175, 175, 182), Enum.Font.Gotham, Enum.TextXAlignment.Left)
    subLbl.Position = UDim2.new(0, 22, 0, 42)
    subLbl.Size = UDim2.new(1, -44, 0, 16)
    subLbl.TextTransparency = 1
    subLbl.ZIndex = 92

    local barBg = create("Frame", card, {
        Name = "BarBg",
        Position = UDim2.new(0, 22, 0, 72),
        Size = UDim2.new(1, -44, 0, 4),
        BackgroundColor3 = Color3.fromRGB(48, 48, 54),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 92,
    })
    create("UICorner", barBg, { CornerRadius = UDim.new(1, 0) })

    local barFill = create("Frame", barBg, {
        Name = "BarFill",
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        ZIndex = 93,
    })
    create("UICorner", barFill, { CornerRadius = UDim.new(1, 0) })

    local statusLbl = makeText(card, steps[1] or "Loading...", 10, Color3.fromRGB(155, 155, 162), Enum.Font.Gotham, Enum.TextXAlignment.Left)
    statusLbl.Position = UDim2.new(0, 22, 0, 84)
    statusLbl.Size = UDim2.new(1, -44, 0, 14)
    statusLbl.TextTransparency = 1
    statusLbl.ZIndex = 92

    -- Smooth fade & scale in
    tween(backdrop, 0.25, { BackgroundTransparency = 0.5 }, nil, nil, self)
    tween(card, 0.28, { BackgroundTransparency = 0.04 }, nil, nil, self)
    tween(cardStroke, 0.28, { Transparency = 0.9 }, nil, nil, self)
    tween(cardScale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, self)
    local uiSelf = self
    tween(titleLbl, 0.28, { TextTransparency = 0 }, nil, nil, uiSelf)
    tween(subLbl, 0.28, { TextTransparency = 0.3 }, nil, nil, uiSelf)
    tween(barBg, 0.28, { BackgroundTransparency = 0 }, nil, nil, uiSelf)
    tween(statusLbl, 0.28, { TextTransparency = 0.2 }, nil, nil, uiSelf)
    tween(pctLbl, 0.28, { TextTransparency = 0.2 }, nil, nil, uiSelf)
    local closed = false
    local loaderHandle = {}

    function loaderHandle:Update(percent, text)
        if closed or not backdrop.Parent then return end
        local p = math.clamp(tonumber(percent) or 0, 0, 1)
        tween(barFill, 0.22, { Size = UDim2.new(p, 0, 1, 0) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, uiSelf)
        pctLbl.Text = tostring(math.floor(p * 100 + 0.5)) .. "%"
        if text ~= nil then statusLbl.Text = tostring(text) end
    end

    function loaderHandle:Close()
        if closed then return end
        closed = true
        tween(cardScale, 0.24, { Scale = 0.94 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, uiSelf)
        tween(card, 0.22, { BackgroundTransparency = 1 }, nil, nil, uiSelf)
        tween(cardStroke, 0.22, { Transparency = 1 }, nil, nil, uiSelf)
        tween(titleLbl, 0.2, { TextTransparency = 1 }, nil, nil, uiSelf)
        tween(subLbl, 0.2, { TextTransparency = 1 }, nil, nil, uiSelf)
        tween(barBg, 0.2, { BackgroundTransparency = 1 }, nil, nil, uiSelf)
        tween(barFill, 0.2, { BackgroundTransparency = 1 }, nil, nil, uiSelf)
        tween(statusLbl, 0.2, { TextTransparency = 1 }, nil, nil, uiSelf)
        tween(pctLbl, 0.2, { TextTransparency = 1 }, nil, nil, uiSelf)
        tween(backdrop, 0.28, { BackgroundTransparency = 1 }, nil, nil, uiSelf)
        if uiSelf._main and not uiSelf._destroyed and not uiSelf._collapsed then
            uiSelf._main.Visible = true
        end
        task.delay(0.3, function()
            if backdrop and backdrop.Parent then backdrop:Destroy() end
        end)
        if type(options.onComplete) == "function" then safeCall(options.onComplete) end
    end

    if options.autoClose ~= false then
        task.spawn(function()
            local count = math.max(1, #steps)
            local stepWait = math.max(0.12, duration / count)
            for i, msg in ipairs(steps) do
                if closed or self._destroyed then return end
                loaderHandle:Update(i / count, msg)
                task.wait(stepWait)
            end
            task.wait(0.15)
            loaderHandle:Close()
        end)
    end

    return loaderHandle
end

-- Backwards-friendly aliases and public API metadata.
UI.AddPage = UI.addPage

UI.SetAssets = UI.setAssets
Page.AddSection = Page.addSection
Section.AddLabel = Section.addLabel
Section.AddParagraph = Section.addParagraph
Section.AddSeparator = Section.addSeparator
Section.AddButton = Section.addButton
Section.AddToggle = Section.addToggle
Section.AddMobileSupportToggle = Section.addMobileSupportToggle
Section.AddTextbox = Section.addTextbox
Section.AddKeybind = Section.addKeybind
Section.AddSlider = Section.addSlider
Section.AddAnimatedSlider = Section.addAnimatedSlider
Section.AddDropdown = Section.addDropdown
Section.AddSearchDropdown = Section.addSearchDropdown
Section.AddMultiDropdown = Section.addMultiDropdown
Section.AddRadioGroup = Section.addRadioGroup
Section.AddNumberInput = Section.addNumberInput
Section.AddStat = Section.addStat
Section.AddBadge = Section.addBadge
Section.AddPlayerPicker = Section.addPlayerPicker
Section.AddHoldButton = Section.addHoldButton
Section.UpdateButton = Section.updateButton
Section.UpdateToggle = Section.updateToggle
Section.UpdateTextbox = Section.updateTextbox
Section.UpdateKeybind = Section.updateKeybind
Section.UpdateColorPicker = Section.updateColorPicker
Section.UpdateSlider = Section.updateSlider
Section.UpdateDropdown = Section.updateDropdown

Venyx.API = {
    "new",
    "addPage", "SelectPage", "addSection", "addLabel", "addParagraph", "addSeparator",
    "addButton", "addToggle", "addMobileSupportToggle", "addTextbox",
    "addKeybind", "addColorPicker", "addSlider", "addAnimatedSlider",
    "addDropdown", "addSearchDropdown", "addMultiDropdown", "addProgressBar",
    "setTheme", "resetTheme", "setAssets", "EnableMobileSupport", "toggle", "Notify",
    "Confirm", "ExportConfig", "ImportConfig", "SaveConfig", "LoadConfig", "Destroy",
    "reorderPageButtons", "setOrderPos", "getModule", "updateButton", "updateToggle",
    "updateTextbox", "updateKeybind", "updateColorPicker", "updateSlider", "updateDropdown",
}

UI.addPageClassic = UI.addPage
Page.addSectionClassic = Page.addSection
end
    end)()
    if type(_installService) == 'function' then _installService(Venyx, Venyx._ctx) end
end

-- [MERGED MODULE] virtual.lua
do
    local _installVirtual = (function()
-- Venyx Modded (Modular) — virtual.lua
-- Virtualized VRow pooling engine, VIRTUAL_SPECS, batch-aware refresh, ClearVirtual.
return function(Venyx, ctx)
    ctx = ctx or Venyx._ctx
    local Players = ctx.Players
    local UserInputService = ctx.UserInputService
    local SEMANTIC = ctx.SEMANTIC
    local applyHairlineStroke = ctx.applyHairlineStroke
    local tween = ctx.tween
    local safeCall = ctx.safeCall
    local create = ctx.create
    local VENYX_MODULE_IMAGE = ctx.VENYX_MODULE_IMAGE
    local VENYX_MODULE_SLICE = ctx.VENYX_MODULE_SLICE
    local normalizeTitle = ctx.normalizeTitle
    local makeText = ctx.makeText

    Venyx._installVirtual = function(section, ui, content, outer, title, options)
        if section._isVirtualized then return end
        options = options or {}
        section._isVirtualized = true
        section._vItems = {}
        section._vTotalHeight = 0
        section._vGap = tonumber(options.padding) or 4
        local explicitVpH = tonumber(options.viewportHeight or options.height)
        section._vExplicitHeight = explicitVpH ~= nil
        section._vMaxViewportHeight = math.max(120, explicitVpH or 280)
        section._vViewportHeight = explicitVpH and math.max(120, explicitVpH) or 32
        section._vActive = {} -- [idx] = { wrapper, handle, item, sizeConn, dragConn, endConn }
        section._vParked = {} -- Bounded LRU of recently scrolled-off real control slots (instant re-show!)
        section._vParkedOrder = {}
        section._vParkedMax = 40
        section._vActiveCount = 0
        section._vUpdateQueued = false
        section._vCanvasDirty = false
        section._vExpandedIdx = nil

        local vpFrame = create("ScrollingFrame", content, {
            Name = "VirtualViewport",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, section._vViewportHeight),
            CanvasSize = UDim2.new(0, 0, 0, 0),
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = ui.Theme.LightContrast,
            ClipsDescendants = true,
            LayoutOrder = 1,
            ZIndex = 2,
        })
        ui:_bindScrollGuard(vpFrame)
        ui:_bindTheme(vpFrame, "ScrollBarImageColor3", "LightContrast")
        section._vViewport = vpFrame
        ui._virtualSections[section] = true

        local function defaultHeightForKind(kind)
            local k = tostring(kind or ""):lower()
            if k == "separator" then return 10
            elseif k == "label" then return 20
            elseif k == "slider" or k == "animatedslider" or k == "rangeslider" then return 50
            elseif k == "paragraph" then return 52
            elseif k == "progressbar" then return 42
            elseif k == "console" then return 120
            elseif k == "virtuallist" then return 140
            elseif k == "radiogroup" then return 96
            elseif k == "playerpicker" then return 64
            elseif k == "colorpicker" then return 30
            end
            return 30
        end

        local function findFirstVisible(items, targetY)
            local lo, hi, ans = 1, #items, #items + 1
            while lo <= hi do
                local mid = math.floor((lo + hi) * 0.5)
                local it = items[mid]
                if (it.yOffset + it.height) >= targetY then
                    ans = mid
                    hi = mid - 1
                else
                    lo = mid + 1
                end
            end
            return ans
        end

        local function destroySlotHard(slot)
            if not slot then return end
            if slot.sizeConn then pcall(function() slot.sizeConn:Disconnect() end); slot.sizeConn = nil end
            if slot.dragConn then pcall(function() slot.dragConn:Disconnect() end); slot.dragConn = nil end
            if slot.endConn then pcall(function() slot.endConn:Disconnect() end); slot.endConn = nil end
            local h = slot.handle
            if h and not h._destroyed and type(h.Destroy) == "function" then
                pcall(h.Destroy, h)
            end
            if slot.wrapper and slot.wrapper.Parent then
                slot.wrapper:Destroy()
            end
        end

        local function parkSlot(idx)
            local slot = section._vActive[idx]
            if not slot then return end
            section._vActive[idx] = nil
            section._vActiveCount = math.max(0, section._vActiveCount - 1)
            if section._vExpandedIdx == idx then section._vExpandedIdx = nil end
            local h = slot.handle
            local it = slot.item
            if h and not h._destroyed and type(h.Get) == "function" then
                local ok, liveVal = pcall(h.Get, h)
                if ok and liveVal ~= nil then
                    it.value = liveVal
                    if it.flag then ui._state[it.flag] = liveVal end
                end
            end
            if slot.wrapper and slot.wrapper.Parent then
                slot.wrapper.Visible = false
            end
            section._vParked[idx] = slot
            section._vParkedOrder[#section._vParkedOrder + 1] = idx
            -- Evict oldest parked real slots beyond cap to keep memory strictly bounded
            while #section._vParkedOrder > section._vParkedMax do
                local oldIdx = table.remove(section._vParkedOrder, 1)
                local oldSlot = section._vParked[oldIdx]
                if oldSlot then
                    section._vParked[oldIdx] = nil
                    destroySlotHard(oldSlot)
                end
            end
        end

        local function unmountSlot(idx)
            local slot = section._vActive[idx]
            if slot then
                section._vActive[idx] = nil
                section._vActiveCount = math.max(0, section._vActiveCount - 1)
                if section._vExpandedIdx == idx then section._vExpandedIdx = nil end
                destroySlotHard(slot)
            end
            local pSlot = section._vParked[idx]
            if pSlot then
                section._vParked[idx] = nil
                destroySlotHard(pSlot)
            end
        end

        local function mountSlot(idx, it)
            -- Fast path: re-show parked real slot in O(1) with ZERO Instance allocation!
            local parked = section._vParked[idx]
            if parked and parked.wrapper and parked.wrapper.Parent and parked.handle and not parked.handle._destroyed then
                section._vParked[idx] = nil
                parked.wrapper.Position = UDim2.new(0, 0, 0, it.yOffset)
                parked.wrapper.Visible = true
                if it.value ~= nil and type(parked.handle.Set) == "function" then
                    pcall(parked.handle.Set, parked.handle, it.value, true)
                end
                section._vActive[idx] = parked
                section._vActiveCount += 1
                return parked
            end
            local SectionTbl = ctx and ctx.Section
            local realFn = SectionTbl and SectionTbl[it.methodName]
            if type(realFn) ~= "function" then return nil end

            local wrapper = create("Frame", vpFrame, {
                Name = "VReal_" .. tostring(idx),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.new(0, 0, 0, it.yOffset),
                Size = UDim2.new(1, -6, 0, it.height),
                ClipsDescendants = false,
                ZIndex = 3,
            })

            -- Proxy section targeting `wrapper` so the 100% REAL Venyx control renders inside!
            local proxy = setmetatable({
                container = wrapper,
                _handles = {},
                modules = {},
                page = section.page,
                title = section.title,
                _isVirtualized = false,
                _autoVirtualAllowed = false,
            }, { __index = SectionTbl })

            local callArgs = {}
            for a = 1, it.argCount do callArgs[a] = it.args[a] end
            if type(callArgs[1]) == "table" then
                local cloned = table.clone(callArgs[1])
                if it.value ~= nil then
                    local lk = tostring(it.kind):lower()
                    if lk == "toggle" then
                        cloned.default = it.value == true
                        cloned.toggled = it.value == true
                    elseif lk == "slider" or lk == "animatedslider" or lk == "numberinput" or lk == "stepper" or lk == "progressbar" then
                        cloned.default = it.value
                        cloned.value = it.value
                    elseif lk == "keybind" then
                        cloned.key = it.value
                        cloned.default = it.value
                    else
                        cloned.default = it.value
                    end
                end
                local origCb = cloned.callback
                cloned.callback = function(...)
                    local v1 = ...
                    if v1 ~= nil then
                        it.value = v1
                        if it.flag and ui._onControlUserChanged then
                            ui:_onControlUserChanged(it.flag, v1)
                        end
                    end
                    if type(origCb) == "function" then
                        return origCb(...)
                    end
                end
                callArgs[1] = cloned
            end

            local ok, realHandle = pcall(realFn, proxy, table.unpack(callArgs, 1, it.argCount))
            if not ok or not realHandle then
                wrapper:Destroy()
                if not ok then warn("[Venyx Virtual] Failed to mount " .. tostring(it.methodName) .. ": " .. tostring(realHandle)) end
                return nil
            end

            -- Lift wrapper ZIndex when real Dropdown / ColorPicker / SearchDropdown expands
            local sizeConn
            local rootInst = realHandle.Instance
            if rootInst and rootInst:IsA("GuiObject") then
                if type(callArgs[1]) ~= "table" and type(realHandle._callback) == "function" then
                    local origCb = realHandle._callback
                    realHandle._callback = function(...)
                        local v1 = ...
                        if v1 ~= nil then
                            it.value = v1
                            if it.flag and ui._onControlUserChanged then
                                ui:_onControlUserChanged(it.flag, v1)
                            end
                        end
                        return origCb(...)
                    end
                end
                sizeConn = rootInst:GetPropertyChangedSignal("Size"):Connect(function()
                    local hNow = rootInst.Size.Y.Offset
                    local isExpanded = hNow > (it.height + 6)
                    wrapper.ZIndex = isExpanded and 30 or 3
                    if isExpanded then
                        section._vExpandedIdx = idx
                    elseif section._vExpandedIdx == idx then
                        section._vExpandedIdx = nil
                    end
                end)
            end

            if it.flag and it._handle then
                ui._controls[it.flag] = it._handle
            end

            local dragConn, endConn
            local lkSlot = tostring(it.kind or ""):lower()
            if rootInst and rootInst:IsA("GuiObject") and (lkSlot == "slider" or lkSlot == "animatedslider" or lkSlot == "rangeslider") then
                dragConn = rootInst.InputBegan:Connect(function(inp)
                    if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
                        vpFrame.ScrollingEnabled = false
                    end
                end)
                endConn = UserInputService.InputEnded:Connect(function(inp)
                    if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
                        vpFrame.ScrollingEnabled = true
                    end
                end)
            end
            local slot = {
                wrapper = wrapper,
                handle = realHandle,
                item = it,
                sizeConn = sizeConn,
                dragConn = dragConn,
                endConn = endConn,
            }
            section._vActive[idx] = slot
            section._vActiveCount += 1
            return slot
        end

        function section:_refreshVirtual()
            self._vUpdateQueued = false
            if self._destroyed or ui._destroyed then return end
            if self._vCanvasDirty then
                self._vCanvasDirty = false
                vpFrame.CanvasSize = UDim2.new(0, 0, 0, math.max(0, self._vTotalHeight))
                if not self._vExplicitHeight then
                    local nextH = math.clamp(self._vTotalHeight, 32, self._vMaxViewportHeight)
                    if nextH ~= self._vViewportHeight then
                        self._vViewportHeight = nextH
                        vpFrame.Size = UDim2.new(1, 0, 0, nextH)
                    end
                end
            end
            local items = self._vItems
            local count = #items
            if count == 0 then return end
            local vpH = self._vViewportHeight
            local scrollY = vpFrame.CanvasPosition.Y
            local overscan = (ui._virtualOverscan or 3) * 34
            local minY = math.max(0, scrollY - overscan)
            local maxY = scrollY + vpH + overscan

            local first = findFirstVisible(items, minY)
            local needed = {}
            for i = first, count do
                local it = items[i]
                if it.yOffset > maxY then break end
                needed[i] = true
            end
            if self._vExpandedIdx and self._vActive[self._vExpandedIdx] then
                needed[self._vExpandedIdx] = true
            end

            for idx in pairs(self._vActive) do
                if not needed[idx] then
                    parkSlot(idx)
                end
            end

            for idx in pairs(needed) do
                if not self._vActive[idx] then
                    mountSlot(idx, items[idx])
                end
            end
        end

        function section:_queueVirtualRefresh()
            if ui._batchDepth and ui._batchDepth > 0 then
                self._vRefreshPending = true
                return
            end
            if self._vUpdateQueued then return end
            self._vRefreshPending = false
            self._vUpdateQueued = true
            task.defer(function()
                if not self._destroyed then self:_refreshVirtual() end
            end)
        end

        function section:_addVirtualItem(methodName, kind, ...)
            local argCount = select("#", ...)
            local args = { ... }
            local first = args[1]
            local opts = type(first) == "table" and first or {}
            local titleStr = type(first) == "table" and tostring(first.title or first.name or first.text or kind) or tostring(first or kind)
            local h = tonumber(opts.height) or defaultHeightForKind(kind)
            local y = self._vTotalHeight
            self._vTotalHeight = y + h + self._vGap

            local val = opts.default
            if val == nil then val = opts.toggled end
            if val == nil then val = opts.value end
            local lk = tostring(kind):lower()
            if lk == "toggle" then
                val = (type(first) == "table" and (opts.default == true or opts.toggled == true)) or (type(first) ~= "table" and args[2] == true)
            elseif lk == "slider" or lk == "animatedslider" then
                val = (type(first) == "table" and (tonumber(opts.default or opts.value) or tonumber(opts.min) or 0))
                    or (tonumber(args[2]) or tonumber(args[3]) or 0)
            elseif lk == "dropdown" or lk == "searchdropdown" then
                local lst = (type(first) == "table" and (opts.list or opts.items or opts.options)) or args[2] or {}
                val = val ~= nil and val or (type(first) ~= "table" and args[3]) or (type(lst) == "table" and lst[1]) or nil
            elseif lk == "keybind" then
                val = opts.key or (type(first) ~= "table" and args[2]) or Enum.KeyCode.Unknown
            end

            local flag = opts.flag or opts.Flag
            if flag and ui._pendingConfig and ui._pendingConfig[flag] ~= nil then
                val = ui._pendingConfig[flag]
                ui._pendingConfig[flag] = nil
            end

            local idx = #self._vItems + 1
            local item = {
                id = idx,
                methodName = methodName,
                kind = kind,
                title = titleStr,
                args = args,
                argCount = argCount,
                value = val,
                flag = flag,
                callback = opts.callback or opts.Callback,
                height = h,
                yOffset = y,
            }
            self._vItems[idx] = item
            self._vCanvasDirty = true

            local handle = {
                Section = self,
                Options = opts,
                Kind = kind,
                ConfigKey = flag,
                _defaultValue = val,
                Get = function() return item.value end,
                Set = function(_, newVal, silent)
                    item.value = newVal
                    if flag then ui._state[flag] = newVal end
                    local slot = self._vActive[item.id]
                    if slot and slot.handle and not slot.handle._destroyed and type(slot.handle.Set) == "function" then
                        pcall(slot.handle.Set, slot.handle, newVal, silent)
                    elseif not silent and type(item.callback) == "function" then
                        safeCall(item.callback, newVal)
                    end
                    if not silent and ui._scheduleAutoSave then ui:_scheduleAutoSave() end
                end,
                Destroy = function(selfH)
                    selfH._destroyed = true
                    unmountSlot(item.id)
                    if flag and ui._controls[flag] == selfH then ui._controls[flag] = nil end
                end,
            }
            item._handle = handle
            if flag then
                ui._controls[flag] = handle
                ui._state[flag] = val
            else
                ui._controlIndex += 1
            end
            self._handles[#self._handles + 1] = handle
            self:_queueVirtualRefresh()
            return handle
        end

        local VIRTUAL_METHODS = {
            "Label", "Paragraph", "Separator", "Button", "Toggle", "MobileSupportToggle",
            "Textbox", "Keybind", "ColorPicker", "Slider", "AnimatedSlider",
            "Dropdown", "SearchDropdown", "MultiDropdown", "ProgressBar",
            "Console", "VirtualList", "RangeSlider", "SegmentedControl",
            "Stepper", "RadioGroup", "NumberInput", "Stat", "Badge",
            "PlayerPicker", "HoldButton",
        }
        for _, suffix in ipairs(VIRTUAL_METHODS) do
            local mName = "add" .. suffix
            local fn = function(selfRef, ...)
                return selfRef:_addVirtualItem(mName, suffix, ...)
            end
            section["add" .. suffix] = fn
            section["Add" .. suffix] = fn
        end

        function section:ClearVirtual()
            for idx in pairs(self._vActive) do
                unmountSlot(idx)
            end
            for idx, pSlot in pairs(self._vParked) do
                self._vParked[idx] = nil
                destroySlotHard(pSlot)
            end
            table.clear(self._vParkedOrder)
            self._vActiveCount = 0
            self._vExpandedIdx = nil
            if self._handles then
                for i = #self._handles, 1, -1 do
                    local h = self._handles[i]
                    if h and h.ConfigKey and ui._controls[h.ConfigKey] == h then
                        ui._controls[h.ConfigKey] = nil
                    end
                    if h then h._destroyed = true end
                    self._handles[i] = nil
                end
            end
            table.clear(self._vItems)
            self._vTotalHeight = 0
            vpFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
            vpFrame.CanvasPosition = Vector2.new(0, 0)
            if not self._vExplicitHeight then
                self._vViewportHeight = 32
                vpFrame.Size = UDim2.new(1, 0, 0, 32)
            end
        end

        ui:_connect(vpFrame:GetPropertyChangedSignal("CanvasPosition"), function()
            if not section._destroyed then section:_queueVirtualRefresh() end
        end)
    end
end
    end)()
    if type(_installVirtual) == 'function' then _installVirtual(Venyx, Venyx._ctx) end
end

-- [MERGED MODULE] extra.lua
do
    local _installExtra = (function()
-- Venyx Modded (Modular) — extra.lua
-- Extended controls: ColorPicker, Console, VirtualList, ProgressBar, RangeSlider,
-- SegmentedControl, Stepper, RadioGroup, NumberInput, Stat, Badge, PlayerPicker, HoldButton.
return function(Venyx, ctx)
    ctx = ctx or Venyx._ctx
    local UI = ctx.UI
    local Page = ctx.Page
    local Section = ctx.Section
    local Players = ctx.Players
    local UserInputService = ctx.UserInputService
    local Workspace = ctx.Workspace
    local SEMANTIC = ctx.SEMANTIC
    local applyHairlineStroke = ctx.applyHairlineStroke
    local tween = ctx.tween
    local bindSubtleHover = ctx.bindSubtleHover
    local CLASSIC_ASSETS = ctx.CLASSIC_ASSETS
    local CLASSIC_SLICE = ctx.CLASSIC_SLICE
    local safeFire = ctx.safeFire
    local measureTextBounds = ctx.measureTextBounds
    local safeCall = ctx.safeCall
    local create = ctx.create
    local VENYX_MODULE_IMAGE = ctx.VENYX_MODULE_IMAGE
    local VENYX_MODULE_SLICE = ctx.VENYX_MODULE_SLICE
    local createVenyxModule = ctx.createVenyxModule
    local normalizeTitle = ctx.normalizeTitle
    local makeText = ctx.makeText

function Section:addColorPicker(titleOrOptions, defaultColor, callback)
    local title, options = normalizeTitle(titleOrOptions, "Color Picker")
    if type(titleOrOptions) == "table" then
        defaultColor = options.default or Color3.fromRGB(255, 150, 150)
        callback = options.callback
    end

    local ui = self.page.library
    local value = typeof(defaultColor) == "Color3" and defaultColor or Color3.fromRGB(255, 150, 150)
    local hue, saturation, brightness = Color3.toHSV(value)
    local rgb = {
        r = math.floor(value.R * 255 + 0.5),
        g = math.floor(value.G * 255 + 0.5),
        b = math.floor(value.B * 255 + 0.5),
    }

    -- Original 30px ImageButton module and 40x14 color swatch.
    local row = createVenyxModule(self.container, "ColorPicker", 30, ui.Theme.DarkContrast)
    ui:_bindTheme(row, "ImageColor3", "DarkContrast")
    local label = makeText(row, title, 12, ui.Theme.TextColor, Enum.Font.Gotham)
    label.Name = "Title"
    label.AnchorPoint = Vector2.new(0, 0.5)
    label.Position = UDim2.new(0, 10, 0.5, 1)
    label.Size = UDim2.new(0.5, 0, 1, 0)
    label.TextTransparency = 0.1
    label.ZIndex = 3
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local swatch = create("ImageButton", row, {
        Name = "Button",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -50, 0.5, -7),
        Size = UDim2.new(0, 40, 0, 14),
        ZIndex = 3,
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = value,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        AutoButtonColor = false,
    })

    local handle = self:_makeHandle(title, row, "Color3", options)
    handle._callback = callback
    handle._defaultValue = value
    handle.Popup = nil
    local popup, popupTitle, canvas, canvasCursor, hueBar, hueSelect, rgbBoxes
    local popupOpen = false
    local draggingMode = nil
    local activeTouch = nil
    local popupTween = nil
    local dragChangedConn, dragEndedConn

    local function stopDrag()
        draggingMode, activeTouch = nil, nil
        if dragChangedConn then dragChangedConn:Disconnect(); dragChangedConn = nil end
        if dragEndedConn then dragEndedConn:Disconnect(); dragEndedConn = nil end
    end

    local function renderColor()
        swatch.ImageColor3 = value
        if not popup then return end
        canvas.ImageColor3 = Color3.fromHSV(hue, 1, 1)
        canvasCursor.Position = UDim2.new(saturation, 0, 1 - brightness, 0)
        hueSelect.Position = UDim2.new(hue, 0, 0, 0)
        for channel, box in pairs(rgbBoxes) do
            if UserInputService:GetFocusedTextBox() ~= box then box.Text = tostring(rgb[channel]) end
        end
    end

    local function setColor(nextColor, silent)
        if typeof(nextColor) ~= "Color3" then return false end
        value = nextColor
        hue, saturation, brightness = Color3.toHSV(value)
        rgb.r = math.floor(value.R * 255 + 0.5)
        rgb.g = math.floor(value.G * 255 + 0.5)
        rgb.b = math.floor(value.B * 255 + 0.5)
        renderColor()
        if not silent then safeFire(handle._callback, value) end
        return true
    end

    local function closePicker()
        if not popupOpen then return end
        popupOpen = false
        stopDrag()
        if ui._activePicker == handle then ui._activePicker = nil end
        if popupTween then pcall(function() popupTween:Cancel() end) end
        if popup and popup.Parent then
            popupTween = tween(popup, 0.2, { Size = UDim2.new(0, 0, 0, 0) })
            task.delay(0.22, function()
                if not popupOpen and popup and popup.Parent then popup.Visible = false end
            end)
        end
    end

    local function setCanvasFromInput(position)
        if not canvas or canvas.AbsoluteSize.X <= 0 or canvas.AbsoluteSize.Y <= 0 then return end
        saturation = math.clamp((position.X - canvas.AbsolutePosition.X) / canvas.AbsoluteSize.X, 0, 1)
        brightness = 1 - math.clamp((position.Y - canvas.AbsolutePosition.Y) / canvas.AbsoluteSize.Y, 0, 1)
        value = Color3.fromHSV(hue, saturation, brightness)
        rgb.r = math.floor(value.R * 255 + 0.5)
        rgb.g = math.floor(value.G * 255 + 0.5)
        rgb.b = math.floor(value.B * 255 + 0.5)
        renderColor()
        safeFire(handle._callback, value)
    end

    local function setHueFromInput(position)
        if not hueBar or hueBar.AbsoluteSize.X <= 0 then return end
        hue = math.clamp((position.X - hueBar.AbsolutePosition.X) / hueBar.AbsoluteSize.X, 0, 1)
        value = Color3.fromHSV(hue, saturation, brightness)
        rgb.r = math.floor(value.R * 255 + 0.5)
        rgb.g = math.floor(value.G * 255 + 0.5)
        rgb.b = math.floor(value.B * 255 + 0.5)
        renderColor()
        safeFire(handle._callback, value)
    end

    -- [OPT:INPUT] Lazy drag listeners: InputChanged/InputEnded connected ONLY while dragging.
    local function beginDrag(mode, inputObject)
        stopDrag()
        draggingMode = mode
        if inputObject.UserInputType == Enum.UserInputType.Touch then activeTouch = inputObject end
        if mode == "Canvas" then
            setCanvasFromInput(inputObject.Position)
        else
            setHueFromInput(inputObject.Position)
        end
        dragChangedConn = UserInputService.InputChanged:Connect(function(changed)
            if not draggingMode then return end
            if changed.UserInputType == Enum.UserInputType.MouseMovement
                or (changed.UserInputType == Enum.UserInputType.Touch and changed == activeTouch) then
                if draggingMode == "Canvas" then setCanvasFromInput(changed.Position) else setHueFromInput(changed.Position) end
            end
        end)
        dragEndedConn = UserInputService.InputEnded:Connect(function(ended)
            if ended.UserInputType == Enum.UserInputType.MouseButton1
                or (ended.UserInputType == Enum.UserInputType.Touch and ended == activeTouch) then
                stopDrag()
            end
        end)
    end

    -- [OPT:MEMORY][OPT:GPU] Lazy-create ColorPicker popup on first open.
    -- Saves ~15 Instances + Glow + UIGradient per unused ColorPicker at startup.
    local function ensurePopup()
        if popup and popup.Parent then return end
        popup = create("ImageLabel", ui._gui, {
            Name = "ColorPicker",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.75, 0, 0.4, 0),
            Size = UDim2.new(0, 162, 0, 169),
            BackgroundTransparency = 1,
            Image = CLASSIC_ASSETS.Module,
            ImageColor3 = ui.Theme.Background,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = CLASSIC_SLICE,
            Visible = false,
            ZIndex = 40,
            ClipsDescendants = true,
        })
        ui:_bindTheme(popup, "ImageColor3", "Background")
        local glow = create("ImageLabel", popup, {
            Name = "Glow",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, -15, 0, -15),
            Size = UDim2.new(1, 30, 1, 30),
            ZIndex = 0,
            Image = CLASSIC_ASSETS.Glow,
            ImageColor3 = ui.Theme.Glow,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(22, 22, 278, 278),
            Visible = not ui._lowGpu,
        })
        ui:_bindTheme(glow, "ImageColor3", "Glow")

        popupTitle = makeText(popup, handle.Options.title, 14, ui.Theme.TextColor, Enum.Font.GothamSemibold)
        popupTitle.Position = UDim2.new(0, 10, 0, 8)
        popupTitle.Size = UDim2.new(1, -40, 0, 16)
        popupTitle.ZIndex = 42
        ui:_bindTheme(popupTitle, "TextColor3", "TextColor")

        local close = create("ImageButton", popup, {
            Name = "Close",
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -26, 0, 8),
            Size = UDim2.new(0, 16, 0, 16),
            Image = "rbxassetid://5012538583",
            ImageColor3 = ui.Theme.TextColor,
            ZIndex = 42,
        })
        ui:_bindTheme(close, "ImageColor3", "TextColor")

        local content = create("Frame", popup, {
            Name = "Container",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 8, 0, 32),
            Size = UDim2.new(1, -18, 1, -40),
            ZIndex = 41,
        })
        create("UIListLayout", content, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6) })

        canvas = create("ImageButton", content, {
            Name = "Canvas",
            BackgroundTransparency = 1,
            BorderColor3 = ui.Theme.LightContrast,
            Size = UDim2.new(1, 0, 0, 60),
            AutoButtonColor = false,
            Image = "rbxassetid://5108535320",
            ImageColor3 = Color3.fromHSV(hue, 1, 1),
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = CLASSIC_SLICE,
            ZIndex = 42,
        })
        create("ImageLabel", canvas, {
            Name = "White_Overlay",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 60),
            Image = "rbxassetid://5107152351",
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = CLASSIC_SLICE,
            ZIndex = 43,
        })
        create("ImageLabel", canvas, {
            Name = "Black_Overlay",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 60),
            Image = "rbxassetid://5107152095",
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = CLASSIC_SLICE,
            ZIndex = 44,
        })
        canvasCursor = create("ImageLabel", canvas, {
            Name = "Cursor",
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 10, 0, 10),
            Image = "rbxassetid://5100115962",
            Position = UDim2.new(saturation, 0, 1 - brightness, 0),
            ZIndex = 45,
        })

        hueBar = create("ImageButton", content, {
            Name = "Color",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 0, 0, 4),
            Size = UDim2.new(1, 0, 0, 16),
            ZIndex = 42,
            AutoButtonColor = false,
            Image = CLASSIC_ASSETS.Module,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = CLASSIC_SLICE,
        })
        hueSelect = create("Frame", hueBar, {
            Name = "Select",
            BackgroundColor3 = ui.Theme.TextColor,
            BorderSizePixel = 1,
            Position = UDim2.new(hue, 0, 0, 0),
            Size = UDim2.new(0, 2, 1, 0),
            ZIndex = 43,
        })
        ui:_bindTheme(hueSelect, "BackgroundColor3", "TextColor")
        create("UIGradient", hueBar, {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
                ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
                ColorSequenceKeypoint.new(0.66, Color3.fromRGB(0, 0, 255)),
                ColorSequenceKeypoint.new(0.82, Color3.fromRGB(255, 0, 255)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
            }),
        })

        local inputs = create("Frame", content, {
            Name = "Inputs",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 10, 0, 158),
            Size = UDim2.new(1, 0, 0, 16),
            ZIndex = 42,
        })
        create("UIListLayout", inputs, {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6),
        })

        rgbBoxes = {}
        for _, channel in ipairs({ "R", "G", "B" }) do
            local surface = create("ImageLabel", inputs, {
                Name = channel,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(0.305, 0, 1, 0),
                Image = CLASSIC_ASSETS.Module,
                ImageColor3 = ui.Theme.DarkContrast,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = CLASSIC_SLICE,
                ZIndex = 42,
            })
            ui:_bindTheme(surface, "ImageColor3", "DarkContrast")
            local channelLabel = makeText(surface, channel .. ":", 10, ui.Theme.TextColor)
            channelLabel.Size = UDim2.new(0.4, 0, 1, 0)
            channelLabel.ZIndex = 43
            local inputBox = create("TextBox", surface, {
                Name = "Textbox",
                BackgroundTransparency = 1,
                Position = UDim2.new(0.3, 0, 0, 0),
                Size = UDim2.new(0.6, 0, 1, 0),
                Font = Enum.Font.Gotham,
                Text = tostring(rgb[channel:lower()]),
                TextColor3 = ui.Theme.TextColor,
                TextSize = 10,
                ClearTextOnFocus = false,
                ZIndex = 43,
            })
            ui:_bindTheme(inputBox, "TextColor3", "TextColor")
            rgbBoxes[channel:lower()] = inputBox
        end

        local submit = createVenyxModule(content, "Submit", 20, ui.Theme.DarkContrast)
        submit.LayoutOrder = 5
        submit.ZIndex = 42
        local submitText = makeText(submit, "Submit", 11, ui.Theme.TextColor, Enum.Font.Gotham)
        submitText.Size = UDim2.fromScale(1, 1)
        submitText.ZIndex = 43
        ui:_bindTheme(submit, "ImageColor3", "DarkContrast")
        ui:_bindTheme(submitText, "TextColor3", "TextColor")

        handle.Popup = popup
        handle:_track(canvas.InputBegan:Connect(function(inputObject)
            if inputObject.UserInputType == Enum.UserInputType.MouseButton1 or inputObject.UserInputType == Enum.UserInputType.Touch then
                beginDrag("Canvas", inputObject)
            end
        end))
        handle:_track(hueBar.InputBegan:Connect(function(inputObject)
            if inputObject.UserInputType == Enum.UserInputType.MouseButton1 or inputObject.UserInputType == Enum.UserInputType.Touch then
                beginDrag("Hue", inputObject)
            end
        end))
        for channel, box in pairs(rgbBoxes) do
            handle:_track(box.FocusLost:Connect(function()
                local parsed = tonumber(box.Text)
                if parsed == nil then
                    renderColor()
                    return
                end
                rgb[channel] = math.clamp(math.floor(parsed + 0.5), 0, 255)
                value = Color3.fromRGB(rgb.r, rgb.g, rgb.b)
                hue, saturation, brightness = Color3.toHSV(value)
                renderColor()
                safeFire(handle._callback, value)
            end))
        end
        handle:_track(close.Activated:Connect(closePicker))
        handle:_track(submit.Activated:Connect(function()
            safeFire(handle._callback, value)
            closePicker()
        end))
        renderColor()
    end

    local function openPicker()
        if popupOpen then return end
        ensurePopup()
        if ui._activePicker and ui._activePicker ~= handle then ui._activePicker:Close() end
        if ui._registerOverlay then ui:_registerOverlay(closePicker) end
        popupOpen = true
        ui._activePicker = handle
        if popupTween then pcall(function() popupTween:Cancel() end) end
        local swatchPosition = swatch.AbsolutePosition
        local camera = Workspace.CurrentCamera
        local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
        local targetX = math.clamp(swatchPosition.X + 90, 90, viewport.X - 90)
        local targetY = math.clamp(swatchPosition.Y + 90, 90, viewport.Y - 90)
        popup.Position = UDim2.fromOffset(targetX, targetY)
        popup.Size = UDim2.new(0, 0, 0, 0)
        popup.Visible = true
        popupTween = tween(popup, 0.2, { Size = UDim2.new(0, 162, 0, 169) })
    end

    handle.Get = function() return value end
    handle.Set = function(_, nextColor, silent) return setColor(nextColor, silent) end
    function handle:Update(nextOptions)
        nextOptions = nextOptions or {}
        if nextOptions.title ~= nil then
            label.Text = tostring(nextOptions.title)
            if popupTitle then popupTitle.Text = tostring(nextOptions.title) end
            self.Options.title = tostring(nextOptions.title)
        end
        if nextOptions.callback ~= nil then self._callback = nextOptions.callback end
        if nextOptions.default ~= nil then setColor(nextOptions.default, true) end
        return self
    end
    function handle:Open() openPicker() return self end
    function handle:Close() closePicker() return self end
    function handle:Toggle() if popupOpen then closePicker() else openPicker() end return self end

    local originalDestroy = handle.Destroy
    function handle:Destroy()
        stopDrag()
        closePicker()
        if popup and popup.Parent then popup:Destroy() end
        popup = nil
        handle.Popup = nil
        originalDestroy(self)
    end

    handle:_track(swatch.Activated:Connect(function()
        handle:Toggle()
    end))

    renderColor()
    return handle
end


Section.AddColorPicker = Section.addColorPicker

function Section:addConsole(titleOrOptions)
    local title, options = normalizeTitle(titleOrOptions, "Console")
    local maxLines = math.max(10, math.floor(tonumber(options.maxLines) or 200))
    local height = math.max(80, math.floor(tonumber(options.height) or 140))
    local ui = self.page.library

    local row = createVenyxModule(self.container, "Console", height, ui.Theme.DarkContrast)
    ui:_bindTheme(row, "ImageColor3", "DarkContrast")

    local header = makeText(row, title, 12, ui.Theme.TextColor, Enum.Font.GothamSemibold)
    header.Position = UDim2.new(0, 10, 0, 4)
    header.Size = UDim2.new(1, -20, 0, 18)
    header.ZIndex = 3
    ui:_bindTheme(header, "TextColor3", "TextColor")

    local scroller = create("ScrollingFrame", row, {
        Name = "Lines",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 8, 0, 24),
        Size = UDim2.new(1, -16, 1, -30),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = ui.Theme.LightContrast,
        ZIndex = 3,
    })
    ui:_bindTheme(scroller, "ScrollBarImageColor3", "LightContrast")
    create("UIListLayout", scroller, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) })

    local labels = {}
    local lineHistory = {}
    local head = 0
    local totalWrites = 0
    local handle = self:_makeHandle(title, row, "Console")

    function handle:Log(message, color)
        local text = tostring(message or "")
        totalWrites += 1
        head = (head % maxLines) + 1
        lineHistory[head] = text
        local lbl = labels[head]
        if not lbl then
            lbl = makeText(scroller, text, 11, color or ui.Theme.TextColor, Enum.Font.Code)
            lbl.Size = UDim2.new(1, -4, 0, 14)
            lbl.TextWrapped = false
            lbl.TextTruncate = Enum.TextTruncate.AtEnd
            lbl.ZIndex = 4
            labels[head] = lbl
        else
            lbl.Text = text
            lbl.TextColor3 = color or ui.Theme.TextColor
        end
        lbl.LayoutOrder = totalWrites
        local count = math.min(totalWrites, maxLines)
        scroller.CanvasSize = UDim2.new(0, 0, 0, count * 16)
        scroller.CanvasPosition = Vector2.new(0, math.max(0, count * 16 - scroller.AbsoluteSize.Y))
        return self
    end

    function handle:Clear()
        head = 0
        totalWrites = 0
        table.clear(lineHistory)
        for i = 1, #labels do
            labels[i].Text = ""
            labels[i].LayoutOrder = 0
        end
        scroller.CanvasSize = UDim2.new(0, 0, 0, 0)
        return self
    end

    function handle:GetLines()
        local out = {}
        local count = math.min(totalWrites, maxLines)
        for i = 1, count do
            local idx = ((head - count + i - 1) % maxLines) + 1
            if lineHistory[idx] ~= nil then out[#out + 1] = lineHistory[idx] end
        end
        return out
    end

    return handle
end
Section.AddConsole = Section.addConsole

-- [OPT:SCALE][OPT:MEMORY] Virtual Scrolling List: renders ONLY visible rows (+2 buffer) for 500-10,000+ items.
function Section:addVirtualList(titleOrOptions, items, rowHeight, renderRow)
    local title, options = normalizeTitle(titleOrOptions, "List")
    local data = type(items) == "table" and items or (type(options.items) == "table" and options.items or {})
    local rHeight = math.max(18, math.floor(tonumber(rowHeight or options.rowHeight) or 24))
    local viewHeight = math.max(60, math.floor(tonumber(options.height) or 140))
    local renderer = type(renderRow) == "function" and renderRow or options.renderRow
    local ui = self.page.library

    local row = createVenyxModule(self.container, "VirtualList", viewHeight + 28, ui.Theme.DarkContrast)
    ui:_bindTheme(row, "ImageColor3", "DarkContrast")

    local header = makeText(row, title, 12, ui.Theme.TextColor, Enum.Font.GothamSemibold)
    header.Position = UDim2.new(0, 10, 0, 4)
    header.Size = UDim2.new(1, -20, 0, 18)
    header.ZIndex = 3
    ui:_bindTheme(header, "TextColor3", "TextColor")

    local scroller = create("ScrollingFrame", row, {
        Name = "Viewport",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 8, 0, 24),
        Size = UDim2.new(1, -16, 0, viewHeight),
        CanvasSize = UDim2.new(0, 0, 0, #data * rHeight),
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = ui.Theme.LightContrast,
        ZIndex = 3,
    })
    ui:_bindTheme(scroller, "ScrollBarImageColor3", "LightContrast")

    local poolSize = math.ceil(viewHeight / rHeight) + 2
    local rowPool = {}
    for i = 1, poolSize do
        local slot = makeText(scroller, "", 11, ui.Theme.TextColor)
        slot.Size = UDim2.new(1, -6, 0, rHeight - 2)
        slot.Position = UDim2.new(0, 2, 0, 0)
        slot.Visible = false
        slot.ZIndex = 4
        ui:_bindTheme(slot, "TextColor3", "TextColor")
        rowPool[i] = slot
    end

    local function updateWindow()
        local topY = scroller.CanvasPosition.Y
        local firstIdx = math.max(1, math.floor(topY / rHeight) + 1)
        for i = 1, poolSize do
            local dataIdx = firstIdx + i - 1
            local slot = rowPool[i]
            local item = data[dataIdx]
            if item ~= nil then
                slot.Visible = true
                slot.Position = UDim2.new(0, 2, 0, (dataIdx - 1) * rHeight)
                if renderer then
                    safeCall(renderer, slot, item, dataIdx)
                else
                    slot.Text = tostring(item)
                end
            else
                slot.Visible = false
            end
        end
    end

    local handle = self:_makeHandle(title, row, "VirtualList")
    ui:_bindScrollGuard(scroller)
    handle:_track(scroller:GetPropertyChangedSignal("CanvasPosition"):Connect(updateWindow))

    function handle:SetItems(nextItems)
        data = type(nextItems) == "table" and nextItems or {}
        scroller.CanvasSize = UDim2.new(0, 0, 0, #data * rHeight)
        updateWindow()
        return self
    end

    function handle:GetItems()
        return data
    end

    updateWindow()
    return handle
end
Section.AddVirtualList = Section.addVirtualList

function Section:addProgressBar(titleOrOptions, initialValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Progress")
    if type(titleOrOptions) == "table" then
        initialValue = options.value or options.default or 0
        callback = options.callback
    end
    local ui = self.page.library
    local value = math.clamp(tonumber(initialValue) or 0, 0, 100)
    local row = ui:_makePanel(self.container, "ProgressBar", 43)
    local label = makeText(row, title, 11, ui.Theme.TextColor)
    label.Name = "Title"
    label.Position = UDim2.new(0, 10, 0, 4)
    label.Size = UDim2.new(1, -65, 0, 15)
    local valueLabel = makeText(row, tostring(math.floor(value + 0.5)) .. "%", 11, ui.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Right)
    valueLabel.Position = UDim2.new(1, -52, 0, 4)
    valueLabel.Size = UDim2.new(0, 42, 0, 15)
    local track = create("ImageLabel", row, {
        Name = "Track", BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 25), Size = UDim2.new(1, -20, 0, 6),
        Image = CLASSIC_ASSETS.Module, ImageColor3 = ui.Theme.LightContrast,
        ScaleType = Enum.ScaleType.Slice, SliceCenter = CLASSIC_SLICE,
        ZIndex = 3,
    })
    local fill = create("ImageLabel", track, {
        Name = "Fill", BackgroundTransparency = 1,
        Size = UDim2.new(value / 100, 0, 1, 0),
        Image = CLASSIC_ASSETS.Module, ImageColor3 = ui.Theme.TextColor,
        ScaleType = Enum.ScaleType.Slice, SliceCenter = CLASSIC_SLICE,
        ZIndex = 4,
    })
    ui:_bindTheme(label, "TextColor3", "TextColor")
    ui:_bindTheme(valueLabel, "TextColor3", "TextColor")
    ui:_bindTheme(track, "ImageColor3", "LightContrast")
    ui:_bindTheme(fill, "ImageColor3", "TextColor")
    local handle = self:_makeHandle(title, row, "Number", options)
    handle._callback = callback
    handle._defaultValue = value
    function handle:Set(nextValue, silent)
        value = math.clamp(tonumber(nextValue) or 0, 0, 100)
        tween(fill, 0.2, { Size = UDim2.new(value / 100, 0, 1, 0) })
        valueLabel.Text = tostring(math.floor(value + 0.5)) .. "%"
        if not silent then safeCall(self._callback, value) end
        return value
    end
    function handle:Get() return value end
    function handle:Update(nextOptions)
        nextOptions = nextOptions or {}
        if nextOptions.title then label.Text = tostring(nextOptions.title) end
        if nextOptions.callback ~= nil then self._callback = nextOptions.callback end
        if nextOptions.value ~= nil then self:Set(nextOptions.value) end
        return self
    end
    return handle
end

-- [OPT:UX] Dual-Thumb Range Slider (Classic Venyx track + active span highlight)
Section.AddProgressBar = Section.addProgressBar

function Section:addRangeSlider(titleOrOptions, defaultMin, defaultMax, minValue, maxValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Range")
    if type(titleOrOptions) ~= "table" then
        options.defaultMin = defaultMin
        options.defaultMax = defaultMax
        options.min = minValue
        options.max = maxValue
        options.callback = callback
    end
    local ui = self.page.library
    local minV = tonumber(options.min) or 0
    local maxV = tonumber(options.max) or 100
    if maxV <= minV then maxV = minV + 100 end
    local step = tonumber(options.step) or 1
    local curMin = math.clamp(tonumber(options.defaultMin) or minV, minV, maxV)
    local curMax = math.clamp(tonumber(options.defaultMax) or maxV, curMin, maxV)

    local root = create("ImageLabel", self.container, {
        Name = "RangeSlider_" .. title,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 48),
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
        ZIndex = 2,
    })
    ui:_bindTheme(root, "ImageColor3", "DarkContrast")
    local label = makeText(root, title, 12, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    label.Position = UDim2.new(0, 10, 0, 6)
    label.Size = UDim2.new(1, -120, 0, 18)
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.ZIndex = 3
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local valLabel = makeText(root, tostring(curMin) .. " – " .. tostring(curMax), 11, ui.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Right)
    valLabel.AnchorPoint = Vector2.new(1, 0)
    valLabel.Position = UDim2.new(1, -10, 0, 6)
    valLabel.Size = UDim2.new(0, 100, 0, 18)
    valLabel.ZIndex = 3
    ui:_bindTheme(valLabel, "TextColor3", "TextColor")

    local track = create("ImageLabel", root, {
        Name = "Track",
        Position = UDim2.new(0, 12, 1, -16),
        Size = UDim2.new(1, -24, 0, 6),
        BackgroundTransparency = 1,
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.LightContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
        ZIndex = 3,
    })
    ui:_bindTheme(track, "ImageColor3", "LightContrast")

    local fill = create("ImageLabel", track, {
        Name = "ActiveRange",
        BackgroundTransparency = 1,
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.ModernAccent,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
        ZIndex = 4,
    })
    ui:_bindTheme(fill, "ImageColor3", "ModernAccent")

    local function makeThumb(name)
        local th = create("ImageButton", track, {
            Name = name,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(0, 12, 0, 12),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Image = "",
            ZIndex = 5,
        })
        create("UICorner", th, { CornerRadius = UDim.new(1, 0) })
        return th
    end
    local minThumb = makeThumb("MinThumb")
    local maxThumb = makeThumb("MaxThumb")

    local handle = self:_makeHandle(title, root, "Range", options)
    handle._callback = options.callback
    handle._defaultValue = { min = curMin, max = curMax }
    handle._titleLabel = label

    local function refresh()
        local span = maxV - minV
        local a0 = math.clamp((curMin - minV) / span, 0, 1)
        local a1 = math.clamp((curMax - minV) / span, 0, 1)
        minThumb.Position = UDim2.new(a0, 0, 0.5, 0)
        maxThumb.Position = UDim2.new(a1, 0, 0.5, 0)
        fill.Position = UDim2.new(a0, 0, 0, 0)
        fill.Size = UDim2.new(math.max(0.01, a1 - a0), 0, 1, 0)
        valLabel.Text = tostring(curMin) .. " – " .. tostring(curMax)
    end
    refresh()

    function handle:Set(newMin, newMax, silent)
        if type(newMin) == "table" then
            silent = newMax
            newMax = newMin.max or newMin[2]
            newMin = newMin.min or newMin[1]
        end
        curMin = math.clamp(tonumber(newMin) or curMin, minV, maxV)
        curMax = math.clamp(tonumber(newMax) or curMax, curMin, maxV)
        refresh()
        if not silent then safeCall(self._callback, curMin, curMax) end
        return curMin, curMax
    end
    function handle:Get() return { min = curMin, max = curMax } end

    local function bindThumbDrag(thumb, isMax)
        handle:_track(thumb.InputBegan:Connect(function(inp)
            if inp.UserInputType ~= Enum.UserInputType.MouseButton1 and inp.UserInputType ~= Enum.UserInputType.Touch then return end
            local moveConn, endConn
            local function updateX(px)
                local w = math.max(1, track.AbsoluteSize.X)
                local alpha = math.clamp((px - track.AbsolutePosition.X) / w, 0, 1)
                local raw = minV + (maxV - minV) * alpha
                local snapped = math.clamp(math.floor(raw / step + 0.5) * step, minV, maxV)
                if isMax then
                    curMax = math.max(curMin, snapped)
                else
                    curMin = math.min(curMax, snapped)
                end
                refresh()
                safeCall(handle._callback, curMin, curMax)
            end
            updateX(inp.Position.X)
            moveConn = ui:_connect(UserInputService.InputChanged, function(mInp)
                if mInp.UserInputType == Enum.UserInputType.MouseMovement or mInp.UserInputType == Enum.UserInputType.Touch then
                    updateX(mInp.Position.X)
                end
            end)
            endConn = ui:_connect(UserInputService.InputEnded, function(eInp)
                if eInp.UserInputType == Enum.UserInputType.MouseButton1 or eInp.UserInputType == Enum.UserInputType.Touch then
                    if moveConn then ui:_disconnectTracked(moveConn); moveConn = nil end
                    if endConn then ui:_disconnectTracked(endConn); endConn = nil end
                end
            end)
        end))
    end
    bindThumbDrag(minThumb, false)
    bindThumbDrag(maxThumb, true)
    if options.flag then ui._controls[options.flag] = handle end
    if options.info then handle:AddInfo(options.info) end
    return handle
end
Section.AddRangeSlider = Section.addRangeSlider

-- [OPT:UX] Segmented Pill Control (instant single-row mode switcher with animated accent pill)
function Section:addSegmentedControl(titleOrOptions, items, defaultValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Mode")
    if type(titleOrOptions) ~= "table" then
        options.items = items
        options.default = defaultValue
        options.callback = callback
    end
    local ui = self.page.library
    local list = options.items or options.list or { "Low", "Mid", "High" }
    local count = math.max(1, #list)
    local selected = options.default ~= nil and options.default or list[1]

    local root = create("ImageLabel", self.container, {
        Name = "Segmented_" .. title,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 50),
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
        ZIndex = 2,
    })
    ui:_bindTheme(root, "ImageColor3", "DarkContrast")
    local label = makeText(root, title, 12, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    label.Position = UDim2.new(0, 10, 0, 5)
    label.Size = UDim2.new(1, -20, 0, 16)
    label.ZIndex = 3
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local bar = create("Frame", root, {
        Name = "SegmentBar",
        Position = UDim2.new(0, 8, 0, 24),
        Size = UDim2.new(1, -16, 0, 20),
        BackgroundColor3 = ui.Theme.LightContrast,
        BorderSizePixel = 0,
        ZIndex = 3,
    })
    create("UICorner", bar, { CornerRadius = UDim.new(0, 4) })
    ui:_bindTheme(bar, "BackgroundColor3", "LightContrast")

    local indicator = create("Frame", bar, {
        Name = "ActivePill",
        Size = UDim2.new(1 / count, -2, 1, -2),
        Position = UDim2.new(0, 1, 0, 1),
        BackgroundColor3 = Color3.fromRGB(58, 62, 72),
        BorderSizePixel = 0,
        ZIndex = 4,
    })
    create("UICorner", indicator, { CornerRadius = UDim.new(0, 3) })
    applyHairlineStroke(indicator, 0.82, SEMANTIC.Hairline)

    local handle = self:_makeHandle(title, root, "Segmented", options)
    handle._callback = options.callback
    handle._defaultValue = selected
    handle._titleLabel = label

    local buttons = {}
    local function setSelected(val, silent)
        local idx = 1
        for i = 1, #list do
            if list[i] == val then idx = i; break end
        end
        selected = list[idx]
        tween(indicator, 0.18, { Position = UDim2.new((idx - 1) / count, 1, 0, 1) }, nil, nil, ui)
        for i, btn in ipairs(buttons) do
            btn.TextColor3 = (i == idx) and Color3.fromRGB(255, 255, 255) or ui.Theme.TextColor
            btn.TextTransparency = (i == idx) and 0 or 0.35
        end
        if not silent then safeCall(handle._callback, selected) end
    end

    for i, opt in ipairs(list) do
        local b = create("TextButton", bar, {
            Name = "Opt_" .. tostring(opt),
            Position = UDim2.new((i - 1) / count, 0, 0, 0),
            Size = UDim2.new(1 / count, 0, 1, 0),
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            Font = Enum.Font.GothamSemibold,
            Text = tostring(opt),
            TextSize = 10,
            TextColor3 = ui.Theme.TextColor,
            ZIndex = 5,
        })
        buttons[i] = b
        handle:_track(b.Activated:Connect(function()
            setSelected(opt, false)
        end))
    end
    setSelected(selected, true)

    function handle:Set(v, silent) setSelected(v, silent); return selected end
    function handle:Get() return selected end
    if options.flag then ui._controls[options.flag] = handle end
    if options.info then handle:AddInfo(options.info) end
    return handle
end
Section.AddSegmentedControl = Section.addSegmentedControl

-- [OPT:UX] Precision Numeric Stepper (– [value] +)
function Section:addStepper(titleOrOptions, defaultValue, minValue, maxValue, stepValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Stepper")
    if type(titleOrOptions) ~= "table" then
        options.default = defaultValue
        options.min = minValue
        options.max = maxValue
        options.step = stepValue
        options.callback = callback
    end
    local ui = self.page.library
    local minV = tonumber(options.min) or 0
    local maxV = tonumber(options.max) or 100
    local step = tonumber(options.step) or 1
    local val = math.clamp(tonumber(options.default) or minV, minV, maxV)

    local root = create("ImageLabel", self.container, {
        Name = "Stepper_" .. title,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 30),
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
        ZIndex = 2,
    })
    ui:_bindTheme(root, "ImageColor3", "DarkContrast")
    local label = makeText(root, title, 12, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.Size = UDim2.new(1, -120, 1, 0)
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.ZIndex = 3
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local box = create("Frame", root, {
        Name = "StepperBox",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 92, 0, 20),
        BackgroundColor3 = ui.Theme.LightContrast,
        BorderSizePixel = 0,
        ZIndex = 3,
    })
    create("UICorner", box, { CornerRadius = UDim.new(0, 4) })
    ui:_bindTheme(box, "BackgroundColor3", "LightContrast")

    local minusBtn = create("TextButton", box, {
        Size = UDim2.new(0, 22, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = "–",
        TextColor3 = ui.Theme.TextColor,
        TextSize = 13,
        ZIndex = 4,
    })
    local plusBtn = create("TextButton", box, {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 22, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = "+",
        TextColor3 = ui.Theme.TextColor,
        TextSize = 13,
        ZIndex = 4,
    })
    local valLbl = makeText(box, tostring(val), 11, ui.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Center)
    valLbl.Position = UDim2.new(0, 22, 0, 0)
    valLbl.Size = UDim2.new(1, -44, 1, 0)
    valLbl.ZIndex = 4
    ui:_bindTheme(minusBtn, "TextColor3", "TextColor")
    ui:_bindTheme(plusBtn, "TextColor3", "TextColor")
    ui:_bindTheme(valLbl, "TextColor3", "TextColor")

    local handle = self:_makeHandle(title, root, "Stepper", options)
    handle._callback = options.callback
    handle._defaultValue = val
    handle._titleLabel = label

    local function setVal(nextV, silent)
        val = math.clamp(math.floor((tonumber(nextV) or val) / step + 0.5) * step, minV, maxV)
        valLbl.Text = tostring(val)
        if not silent then safeCall(handle._callback, val) end
        return val
    end
    handle:_track(minusBtn.Activated:Connect(function() setVal(val - step, false) end))
    handle:_track(plusBtn.Activated:Connect(function() setVal(val + step, false) end))

    function handle:Set(v, silent) return setVal(v, silent) end
    function handle:Get() return val end
    if options.flag then ui._controls[options.flag] = handle end
    if options.info then handle:AddInfo(options.info) end
    return handle
end
Section.AddStepper = Section.addStepper

-- =========================================================================
-- [OPT:UX] Extended Venyx Components (RadioGroup, NumberInput, Stat, Badge,
--          PlayerPicker, HoldButton) — Classic Venyx dark style
-- =========================================================================

-- 1) Radio Group: single choice with circular indicator dot + optional description.
function Section:addRadioGroup(titleOrOptions, items, defaultValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Radio Group")
    if type(titleOrOptions) ~= "table" then
        options.items = items
        options.default = defaultValue
        options.callback = callback
    end
    local ui = self.page.library
    local rawItems = options.items or options.options or {}
    local normalized = {}
    for i, entry in ipairs(rawItems) do
        if type(entry) == "table" then
            normalized[i] = {
                title = tostring(entry.title or entry.name or entry.value or ("Option " .. i)),
                desc = entry.desc or entry.description,
                value = entry.value ~= nil and entry.value or tostring(entry.title or entry.name or ("Option " .. i)),
            }
        else
            normalized[i] = { title = tostring(entry), desc = nil, value = entry }
        end
    end
    local selected = options.default
    if selected == nil and #normalized > 0 then selected = normalized[1].value end

    local root = create("ImageLabel", self.container, {
        Name = "RadioGroup_" .. title,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 26),
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
        ZIndex = 2,
    })
    ui:_bindTheme(root, "ImageColor3", "DarkContrast")

    local header = makeText(root, title, 12, ui.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Left)
    header.Name = "Title"
    header.Position = UDim2.new(0, 10, 0, 4)
    header.Size = UDim2.new(1, -20, 0, 18)
    header.ZIndex = 3
    ui:_bindTheme(header, "TextColor3", "TextColor")

    local listFrame = create("Frame", root, {
        Name = "Options",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8, 0, 24),
        Size = UDim2.new(1, -16, 0, 0),
        ZIndex = 3,
    })
    local listLayout = create("UIListLayout", listFrame, {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 3),
    })

    local handle = self:_makeHandle(title, root, "String", options)
    handle._callback = options.callback
    handle._titleLabel = header
    handle._defaultValue = selected

    local rows = {}
    local function paintSelection()
        for _, r in ipairs(rows) do
            local active = (r.value == selected)
            tween(r.dot, 0.16, {
                Size = active and UDim2.new(0, 8, 0, 8) or UDim2.new(0, 0, 0, 0),
                BackgroundTransparency = active and 0 or 1,
            }, nil, nil, ui)
            tween(r.ringStroke, 0.16, {
                Color = active and ui.Theme.ModernAccent or SEMANTIC.RingIdle,
            }, nil, nil, ui)
            r.label.TextTransparency = active and 0 or 0.25
        end
    end

    local rowConns = {}
    local function clearRowConns()
        for i = #rowConns, 1, -1 do
            local conn = rowConns[i]
            rowConns[i] = nil
            if conn then
                handle._connections[conn] = nil
                ui._connections[conn] = nil
                pcall(function() conn:Disconnect() end)
            end
        end
    end

    local function rebuild(nextList)
        clearRowConns()
        for _, r in ipairs(rows) do
            if r.btn then r.btn:Destroy() end
        end
        table.clear(rows)
        local totalH = 0
        for i, item in ipairs(nextList) do
            local rowH = item.desc and 36 or 24
            local btn = create("TextButton", listFrame, {
                Name = "Opt_" .. i,
                BackgroundColor3 = ui.Theme.LightContrast,
                BackgroundTransparency = 0.65,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                LayoutOrder = i,
                Size = UDim2.new(1, 0, 0, rowH),
                Text = "",
                ZIndex = 3,
            })
            create("UICorner", btn, { CornerRadius = UDim.new(0, 4) })
            ui:_bindTheme(btn, "BackgroundColor3", "LightContrast")

            local ring = create("Frame", btn, {
                Name = "Ring",
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 8, 0.5, 0),
                Size = UDim2.new(0, 14, 0, 14),
                BackgroundTransparency = 1,
                ZIndex = 4,
            })
            create("UICorner", ring, { CornerRadius = UDim.new(1, 0) })
            local ringStroke = create("UIStroke", ring, { Color = SEMANTIC.RingIdle, Thickness = 1.4 })
            local dot = create("Frame", ring, {
                Name = "Dot",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0, 0, 0, 0),
                BackgroundColor3 = ui.Theme.ModernAccent,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 5,
            })
            create("UICorner", dot, { CornerRadius = UDim.new(1, 0) })
            ui:_bindTheme(dot, "BackgroundColor3", "ModernAccent")

            local lbl = makeText(btn, item.title, 11, ui.Theme.TextColor, Enum.Font.GothamMedium, Enum.TextXAlignment.Left)
            lbl.Position = UDim2.new(0, 28, 0, item.desc and 3 or 0)
            lbl.Size = UDim2.new(1, -34, 0, item.desc and 15 or rowH)
            lbl.ZIndex = 4
            ui:_bindTheme(lbl, "TextColor3", "TextColor")

            if item.desc then
                local descLbl = makeText(btn, tostring(item.desc), 10, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
                descLbl.TextTransparency = 0.4
                descLbl.Position = UDim2.new(0, 28, 0, 18)
                descLbl.Size = UDim2.new(1, -34, 0, 14)
                descLbl.ZIndex = 4
                ui:_bindTheme(descLbl, "TextColor3", "TextColor")
            end

            rows[#rows + 1] = { btn = btn, dot = dot, ringStroke = ringStroke, label = lbl, value = item.value }
            local rowConn = btn.MouseButton1Click:Connect(function()
                handle:Set(item.value, false)
            end)
            rowConns[#rowConns + 1] = rowConn
            handle:_track(rowConn)
            totalH += rowH + (i > 1 and 3 or 0)
        end
        listFrame.Size = UDim2.new(1, -16, 0, totalH)
        root.Size = UDim2.new(1, 0, 0, totalH + 32)
        paintSelection()
        if self.Resize then self:Resize() end
    end

    function handle:Get() return selected end
    function handle:Set(val, silent)
        selected = val
        paintSelection()
        if not silent then
            safeCall(self._callback, selected)
            if ui._scheduleAutoSave then ui:_scheduleAutoSave() end
        end
        return selected
    end
    function handle:Refresh(newItems)
        local nextNorm = {}
        for i, entry in ipairs(newItems or {}) do
            if type(entry) == "table" then
                nextNorm[i] = {
                    title = tostring(entry.title or entry.name or entry.value or ("Option " .. i)),
                    desc = entry.desc or entry.description,
                    value = entry.value ~= nil and entry.value or tostring(entry.title or entry.name or ("Option " .. i)),
                }
            else
                nextNorm[i] = { title = tostring(entry), desc = nil, value = entry }
            end
        end
        normalized = nextNorm
        rebuild(normalized)
        return self
    end

    rebuild(normalized)
    if options.info then handle:AddInfo(options.info) end
    return handle
end
Section.AddRadioGroup = Section.addRadioGroup

-- 2) Number Input: numeric-only textbox clamped to [min, max] with optional clickable unit switcher.
function Section:addNumberInput(titleOrOptions, defaultValue, minValue, maxValue, callback)
    local title, options = normalizeTitle(titleOrOptions, "Number Input")
    if type(titleOrOptions) ~= "table" then
        options.default = defaultValue
        options.min = minValue
        options.max = maxValue
        options.callback = callback
    end
    local ui = self.page.library
    local minV = tonumber(options.min) or 0
    local maxV = tonumber(options.max) or 100
    if maxV < minV then minV, maxV = maxV, minV end
    local step = tonumber(options.step)
    local precision = tonumber(options.precision)
    local units = type(options.units) == "table" and options.units or (options.unit and { tostring(options.unit) } or nil)
    local unitIdx = 1
    local function clampVal(v)
        local n = tonumber(v)
        if not n then return nil end
        n = math.clamp(n, minV, maxV)
        if step and step > 0 then
            n = minV + math.floor(((n - minV) / step) + 0.5) * step
            n = math.clamp(n, minV, maxV)
        end
        if precision ~= nil then
            local mult = 10 ^ math.max(0, precision)
            n = math.floor(n * mult + 0.5) / mult
        end
        return n
    end
    local value = clampVal(options.default) or minV

    local row = ui:_makePanel(self.container, "NumberInput", 30)
    local label = makeText(row, title, 12, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    label.Name = "Title"
    label.Position = UDim2.new(0, 10, 0, 0)
    label.Size = UDim2.new(0.5, -10, 1, 0)
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.ZIndex = 3
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local hasUnits = units and #units > 0
    local unitW = hasUnits and 34 or 0
    local unitBtn
    if hasUnits then
        unitBtn = create("TextButton", row, {
            Name = "UnitBtn",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -10, 0.5, 0),
            Size = UDim2.new(0, unitW, 0, 18),
            BackgroundColor3 = ui.Theme.LightContrast,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Font = Enum.Font.GothamSemibold,
            Text = tostring(units[unitIdx]),
            TextSize = 10,
            TextColor3 = ui.Theme.ModernAccent,
            ZIndex = 5,
        })
        create("UICorner", unitBtn, { CornerRadius = UDim.new(0, 4) })
        ui:_bindTheme(unitBtn, "BackgroundColor3", "LightContrast")
        ui:_bindTheme(unitBtn, "TextColor3", "ModernAccent")
    end

    local boxRightOffset = hasUnits and (-14 - unitW) or -10
    local surface = create("ImageLabel", row, {
        Name = "InputSurface",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, boxRightOffset, 0.5, 0),
        Size = UDim2.new(0, 74, 0, 18),
        BackgroundTransparency = 1,
        Image = CLASSIC_ASSETS.Module,
        ImageColor3 = ui.Theme.LightContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = CLASSIC_SLICE,
        ZIndex = 3,
    })
    ui:_bindTheme(surface, "ImageColor3", "LightContrast")

    local box = create("TextBox", surface, {
        Name = "Box",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 4, 0, 0),
        Size = UDim2.new(1, -8, 1, 0),
        ClearTextOnFocus = false,
        Font = Enum.Font.GothamSemibold,
        Text = tostring(value),
        PlaceholderText = tostring(minV) .. "–" .. tostring(maxV),
        PlaceholderColor3 = SEMANTIC.Placeholder,
        TextColor3 = ui.Theme.TextColor,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Center,
        ZIndex = 4,
    })
    ui:_bindTheme(box, "TextColor3", "TextColor")

    local handle = self:_makeHandle(title, row, "Number", options)
    handle._callback = options.callback
    handle._titleLabel = label
    handle._defaultValue = value

    function handle:Get() return value end
    function handle:GetUnit() return hasUnits and tostring(units[unitIdx]) or nil end
    function handle:SetUnit(u)
        if not hasUnits then return self end
        for i, name in ipairs(units) do
            if tostring(name) == tostring(u) then
                unitIdx = i
                if unitBtn then unitBtn.Text = tostring(units[unitIdx]) end
                break
            end
        end
        return self
    end
    function handle:Set(nextVal, silent)
        local c = clampVal(nextVal)
        if c == nil then
            box.Text = tostring(value)
            return value
        end
        value = c
        box.Text = tostring(value)
        if not silent then
            safeCall(self._callback, value, self:GetUnit())
            if ui._scheduleAutoSave then ui:_scheduleAutoSave() end
        end
        return value
    end

    handle:_track(box.FocusLost:Connect(function()
        handle:Set(box.Text, false)
    end))
    if unitBtn and #units > 1 then
        handle:_track(unitBtn.MouseButton1Click:Connect(function()
            unitIdx = (unitIdx % #units) + 1
            unitBtn.Text = tostring(units[unitIdx])
            safeCall(handle._callback, value, handle:GetUnit())
        end))
    end
    if options.info then handle:AddInfo(options.info) end
    return handle
end
Section.AddNumberInput = Section.addNumberInput

-- 3) Stat Row: lightweight Label-like row with title on left and bold value on right.
function Section:addStat(titleOrOptions, initialValue, valueColor)
    local title, options = normalizeTitle(titleOrOptions, "Stat")
    if type(titleOrOptions) ~= "table" then
        options.value = initialValue
        options.color = valueColor
    end
    local ui = self.page.library
    local curVal = tostring(options.value ~= nil and options.value or "0")

    local row = ui:_makePanel(self.container, "Stat", 26)
    local label = makeText(row, title, 12, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    label.Name = "Title"
    label.TextTransparency = 0.2
    label.Position = UDim2.new(0, 10, 0, 0)
    label.Size = UDim2.new(0.55, -10, 1, 0)
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.ZIndex = 3
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local valLabel = makeText(row, curVal, 12, options.color or ui.Theme.TextColor, Enum.Font.GothamSemibold, Enum.TextXAlignment.Right)
    valLabel.Name = "StatValue"
    valLabel.AnchorPoint = Vector2.new(1, 0.5)
    valLabel.Position = UDim2.new(1, -10, 0.5, 0)
    valLabel.Size = UDim2.new(0.45, -10, 1, 0)
    valLabel.TextTruncate = Enum.TextTruncate.AtEnd
    valLabel.ZIndex = 3
    if not options.color then ui:_bindTheme(valLabel, "TextColor3", "TextColor") end

    local handle = self:_makeHandle(title, row, "Stat", options)
    handle._titleLabel = label
    function handle:Get() return curVal end
    function handle:Set(nextVal, nextColor)
        curVal = tostring(nextVal ~= nil and nextVal or "")
        valLabel.Text = curVal
        if typeof(nextColor) == "Color3" then valLabel.TextColor3 = nextColor end
        return self
    end
    if options.info then handle:AddInfo(options.info) end
    return handle
end
Section.AddStat = Section.addStat

-- 4) Badge / Status Indicator: title + colored status dot & pill badge (optional click action).
local BADGE_PRESETS = {
    ok = SEMANTIC.Success,
    online = SEMANTIC.Success,
    running = SEMANTIC.Success,
    warn = SEMANTIC.Warn,
    paused = SEMANTIC.Warn,
    error = SEMANTIC.Danger,
    offline = SEMANTIC.Danger,
    idle = SEMANTIC.Idle,
    info = SEMANTIC.Info,
}

function Section:addBadge(titleOrOptions, badgeText, statusOrColor, actionCallback)
    local title, options = normalizeTitle(titleOrOptions, "Status")
    if type(titleOrOptions) ~= "table" then
        options.text = badgeText
        options.status = statusOrColor
        options.callback = actionCallback
    end
    local ui = self.page.library
    local curText = tostring(options.text or "Idle")
    local function resolveColor(c)
        if typeof(c) == "Color3" then return c end
        if type(c) == "string" then return BADGE_PRESETS[c:lower()] or ui.Theme.ModernAccent end
        return BADGE_PRESETS.idle
    end
    local curColor = resolveColor(options.status or options.color)

    local row = ui:_makePanel(self.container, "Badge", 28)
    local label = makeText(row, title, 12, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    label.Name = "Title"
    label.Position = UDim2.new(0, 10, 0, 0)
    label.Size = UDim2.new(0.58, -10, 1, 0)
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.ZIndex = 3
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local pill = create("TextButton", row, {
        Name = "BadgePill",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -10, 0.5, 0),
        Size = UDim2.new(0, 82, 0, 18),
        BackgroundColor3 = curColor,
        BackgroundTransparency = 0.82,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        ZIndex = 4,
    })
    create("UICorner", pill, { CornerRadius = UDim.new(1, 0) })
    local pillStroke = create("UIStroke", pill, { Color = curColor, Thickness = 1, Transparency = 0.45 })
    local dot = create("Frame", pill, {
        Name = "Dot",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 7, 0.5, 0),
        Size = UDim2.new(0, 6, 0, 6),
        BackgroundColor3 = curColor,
        BorderSizePixel = 0,
        ZIndex = 5,
    })
    create("UICorner", dot, { CornerRadius = UDim.new(1, 0) })
    local pillLbl = makeText(pill, curText, 10, Color3.fromRGB(255, 255, 255), Enum.Font.GothamSemibold, Enum.TextXAlignment.Center)
    pillLbl.Position = UDim2.new(0, 14, 0, 0)
    pillLbl.Size = UDim2.new(1, -18, 1, 0)
    pillLbl.TextTruncate = Enum.TextTruncate.AtEnd
    pillLbl.ZIndex = 5

    local function fitPill()
        local w = math.clamp(measureTextBounds(curText, 10, Enum.Font.GothamSemibold).X + 28, 54, 140)
        pill.Size = UDim2.new(0, w, 0, 18)
    end
    fitPill()

    local handle = self:_makeHandle(title, row, "Badge", options)
    handle._callback = options.callback
    handle._titleLabel = label

    function handle:Get() return curText end
    function handle:Set(nextText, nextStatusOrColor)
        if nextText ~= nil then
            curText = tostring(nextText)
            pillLbl.Text = curText
            fitPill()
        end
        if nextStatusOrColor ~= nil then
            curColor = resolveColor(nextStatusOrColor)
            tween(pill, 0.16, { BackgroundColor3 = curColor }, nil, nil, ui)
            tween(pillStroke, 0.16, { Color = curColor }, nil, nil, ui)
            tween(dot, 0.16, { BackgroundColor3 = curColor }, nil, nil, ui)
        end
        return self
    end

    handle:_track(pill.MouseButton1Click:Connect(function()
        if type(handle._callback) == "function" then safeCall(handle._callback, curText) end
    end))
    if options.info then handle:AddInfo(options.info) end
    return handle
end
Section.AddBadge = Section.addBadge

-- 5) Player Picker: live Players selector with circular avatar headshot + DisplayName/Username + search.
function Section:addPlayerPicker(titleOrOptions, defaultPlayer, callback)
    local title, options = normalizeTitle(titleOrOptions, "Player Picker")
    if type(titleOrOptions) ~= "table" then
        options.default = defaultPlayer
        options.callback = callback
    end
    local ui = self.page.library
    local excludeLocal = options.excludeLocal == true
    local localPlayer = Players.LocalPlayer
    local selectedName = type(options.default) == "string" and options.default
        or (typeof(options.default) == "Instance" and options.default:IsA("Player") and options.default.Name or nil)
    local opened = false

    local root = create("Frame", self.container, {
        Name = "PlayerPicker_" .. title,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.new(1, 0, 0, 32),
        ZIndex = 2,
    })
    local topBtn = create("ImageButton", root, {
        Name = "Header",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 32),
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
        ZIndex = 3,
    })
    ui:_bindTheme(topBtn, "ImageColor3", "DarkContrast")

    local selAvatar = create("ImageLabel", topBtn, {
        Name = "SelectedAvatar",
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 8, 0.5, 0),
        Size = UDim2.new(0, 20, 0, 20),
        BackgroundColor3 = ui.Theme.LightContrast,
        BorderSizePixel = 0,
        Image = "",
        ZIndex = 4,
    })
    create("UICorner", selAvatar, { CornerRadius = UDim.new(1, 0) })
    ui:_bindTheme(selAvatar, "BackgroundColor3", "LightContrast")

    local titleLbl = makeText(topBtn, title, 12, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    titleLbl.Name = "Title"
    titleLbl.Position = UDim2.new(0, 34, 0, 0)
    titleLbl.Size = UDim2.new(0.45, -34, 1, 0)
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.ZIndex = 4
    ui:_bindTheme(titleLbl, "TextColor3", "TextColor")

    local selLbl = makeText(topBtn, selectedName or "Select player...", 11, ui.Theme.TextColor, Enum.Font.GothamMedium, Enum.TextXAlignment.Right)
    selLbl.TextTransparency = 0.25
    selLbl.AnchorPoint = Vector2.new(1, 0.5)
    selLbl.Position = UDim2.new(1, -24, 0.5, 0)
    selLbl.Size = UDim2.new(0.48, 0, 1, 0)
    selLbl.TextTruncate = Enum.TextTruncate.AtEnd
    selLbl.ZIndex = 4
    ui:_bindTheme(selLbl, "TextColor3", "TextColor")

    local arrow = create("ImageLabel", topBtn, {
        Name = "Arrow",
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.new(0, 10, 0, 10),
        BackgroundTransparency = 1,
        Image = "rbxassetid://5012539403",
        ImageColor3 = ui.Theme.TextColor,
        ZIndex = 4,
    })
    ui:_bindTheme(arrow, "ImageColor3", "TextColor")

    local drawer = create("ImageLabel", root, {
        Name = "Drawer",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 35),
        Size = UDim2.new(1, 0, 0, 148),
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
        ZIndex = 3,
    })
    ui:_bindTheme(drawer, "ImageColor3", "DarkContrast")

    local searchBox = create("TextBox", drawer, {
        Name = "Search",
        Position = UDim2.new(0, 8, 0, 6),
        Size = UDim2.new(1, -16, 0, 22),
        BackgroundColor3 = ui.Theme.LightContrast,
        BorderSizePixel = 0,
        ClearTextOnFocus = false,
        Font = Enum.Font.Gotham,
        PlaceholderText = "Search player...",
        PlaceholderColor3 = SEMANTIC.Placeholder,
        Text = "",
        TextColor3 = ui.Theme.TextColor,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4,
    })
    create("UICorner", searchBox, { CornerRadius = UDim.new(0, 4) })
    create("UIPadding", searchBox, { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) })
    ui:_bindTheme(searchBox, "BackgroundColor3", "LightContrast")
    ui:_bindTheme(searchBox, "TextColor3", "TextColor")

    local scroll = create("ScrollingFrame", drawer, {
        Name = "PlayerList",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 6, 0, 32),
        Size = UDim2.new(1, -12, 1, -38),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = ui.Theme.LightContrast,
        ZIndex = 4,
    })
    local scrollLayout = create("UIListLayout", scroll, {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 3),
    })

    local handle = self:_makeHandle(title, root, "String", options)
    handle._callback = options.callback
    handle._titleLabel = titleLbl
    handle._defaultValue = selectedName or ""

    local function syncHeader()
        local plr = selectedName and Players:FindFirstChild(selectedName) or nil
        if plr then
            selLbl.Text = plr.DisplayName ~= plr.Name and (plr.DisplayName .. " (@" .. plr.Name .. ")") or plr.Name
            selAvatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(plr.UserId) .. "&w=48&h=48"
        elseif selectedName and selectedName ~= "" then
            selLbl.Text = selectedName
            selAvatar.Image = ""
        else
            selLbl.Text = "Select player..."
            selAvatar.Image = ""
        end
    end

    local rowCache = {}
    local function removePlayerRow(userId)
        local entry = rowCache[userId]
        if not entry then return end
        rowCache[userId] = nil
        if entry.conn then
            handle._connections[entry.conn] = nil
            ui._connections[entry.conn] = nil
            pcall(function() entry.conn:Disconnect() end)
        end
        if entry.btn and entry.btn.Parent then entry.btn:Destroy() end
    end

    local function refreshList()
        local q = searchBox.Text:lower()
        local present = {}
        local yCount = 0
        for _, plr in ipairs(Players:GetPlayers()) do
            if excludeLocal and plr == localPlayer then continue end
            local uid = plr.UserId
            present[uid] = true
            local entry = rowCache[uid]
            if not entry then
                local itemBtn = create("TextButton", scroll, {
                    Name = "Plr_" .. plr.Name,
                    LayoutOrder = 0,
                    Size = UDim2.new(1, -4, 0, 30),
                    BackgroundColor3 = ui.Theme.LightContrast,
                    BackgroundTransparency = 0.72,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Text = "",
                    ZIndex = 4,
                })
                create("UICorner", itemBtn, { CornerRadius = UDim.new(0, 4) })
                ui:_bindTheme(itemBtn, "BackgroundColor3", "LightContrast")

                local av = create("ImageLabel", itemBtn, {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 6, 0.5, 0),
                    Size = UDim2.new(0, 20, 0, 20),
                    BackgroundColor3 = ui.Theme.DarkContrast,
                    BorderSizePixel = 0,
                    Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(uid) .. "&w=48&h=48",
                    ZIndex = 5,
                })
                create("UICorner", av, { CornerRadius = UDim.new(1, 0) })

                local nameLbl = makeText(itemBtn, plr.DisplayName, 11, ui.Theme.TextColor, Enum.Font.GothamMedium, Enum.TextXAlignment.Left)
                nameLbl.Position = UDim2.new(0, 32, 0, 2)
                nameLbl.Size = UDim2.new(1, -38, 0, 13)
                nameLbl.ZIndex = 5
                ui:_bindTheme(nameLbl, "TextColor3", "TextColor")

                local subLbl = makeText(itemBtn, "@" .. plr.Name .. " • " .. tostring(uid), 9, ui.Theme.TextColor, Enum.Font.Gotham, Enum.TextXAlignment.Left)
                subLbl.TextTransparency = 0.45
                subLbl.Position = UDim2.new(0, 32, 0, 15)
                subLbl.Size = UDim2.new(1, -38, 0, 12)
                subLbl.ZIndex = 5
                ui:_bindTheme(subLbl, "TextColor3", "TextColor")

                local rowConn = itemBtn.MouseButton1Click:Connect(function()
                    handle:Set(plr.Name, false)
                    opened = false
                    tween(root, 0.18, { Size = UDim2.new(1, 0, 0, 32) }, nil, nil, ui)
                    tween(arrow, 0.16, { Rotation = 0 }, nil, nil, ui)
                    task.delay(0.19, function() if self.Resize then self:Resize() end end)
                end)
                handle:_track(rowConn)

                entry = {
                    btn = itemBtn,
                    conn = rowConn,
                    nameLower = plr.Name:lower(),
                    displayLower = plr.DisplayName:lower(),
                    name = plr.Name,
                }
                rowCache[uid] = entry
            end
            local match = (q == "") or (entry.nameLower:find(q, 1, true) ~= nil) or (entry.displayLower:find(q, 1, true) ~= nil)
            if entry.btn.Visible ~= match then entry.btn.Visible = match end
            if match then
                yCount += 1
                entry.btn.LayoutOrder = yCount
                local targetTrans = (selectedName == entry.name) and 0.25 or 0.72
                if entry.btn.BackgroundTransparency ~= targetTrans then
                    entry.btn.BackgroundTransparency = targetTrans
                end
            end
        end
        for uid in pairs(rowCache) do
            if not present[uid] then removePlayerRow(uid) end
        end
        scroll.CanvasSize = UDim2.new(0, 0, 0, yCount * 33)
    end

    function handle:Get() return selectedName end
    function handle:GetPlayer() return selectedName and Players:FindFirstChild(selectedName) or nil end
    function handle:Set(val, silent)
        if typeof(val) == "Instance" and val:IsA("Player") then
            selectedName = val.Name
        else
            selectedName = tostring(val or "")
        end
        syncHeader()
        refreshList()
        if not silent then
            safeCall(self._callback, self:GetPlayer() or selectedName, selectedName)
            if ui._scheduleAutoSave then ui:_scheduleAutoSave() end
        end
        return selectedName
    end
    function handle:Refresh()
        syncHeader()
        refreshList()
        return self
    end

    handle:_track(topBtn.MouseButton1Click:Connect(function()
        opened = not opened
        if opened then
            if not ui._ppCloseMap then ui._ppCloseMap = setmetatable({}, { __mode = "k" }) end
            if not ui._ppCloseMap[root] then
                ui._ppCloseMap[root] = function()
                    if opened then
                        opened = false
                        tween(root, 0.2, { Size = UDim2.new(1, 0, 0, 32) }, nil, nil, ui)
                        tween(arrow, 0.18, { Rotation = 0 }, nil, nil, ui)
                    end
                end
            end
            if ui._registerOverlay then ui:_registerOverlay(ui._ppCloseMap[root]) end
            refreshList()
        end
        tween(root, 0.2, { Size = UDim2.new(1, 0, 0, opened and 184 or 32) }, nil, nil, ui)
        tween(arrow, 0.18, { Rotation = opened and 180 or 0 }, nil, nil, ui)
        task.delay(0.21, function() if self.Resize then self:Resize() end end)
    end))
    local pickerSearchToken = 0
    handle:_track(searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        if not opened then return end
        pickerSearchToken += 1
        local tok = pickerSearchToken
        task.delay(0.08, function()
            if tok == pickerSearchToken and opened and not handle._destroyed then
                refreshList()
            end
        end)
    end))
    handle:_track(Players.PlayerAdded:Connect(function() if opened then refreshList() end end))
    handle:_track(Players.PlayerRemoving:Connect(function(plr)
        if selectedName == plr.Name then syncHeader() end
        if opened then refreshList() end
    end))

    syncHeader()
    if options.info then handle:AddInfo(options.info) end
    return handle
end
Section.AddPlayerPicker = Section.addPlayerPicker

-- 6) Hold-to-Confirm Button: hold mouse/touch for duration seconds to fill progress bar & fire callback.
function Section:addHoldButton(titleOrOptions, durationOrCallback, callback)
    local title, options = normalizeTitle(titleOrOptions, "Hold to Confirm")
    if type(titleOrOptions) ~= "table" then
        if type(durationOrCallback) == "function" then
            options.duration = 0.8
            options.callback = durationOrCallback
        else
            options.duration = tonumber(durationOrCallback) or 0.8
            options.callback = callback
        end
    end
    local ui = self.page.library
    local duration = math.max(0.2, tonumber(options.duration) or 0.8)
    local confirmText = tostring(options.confirmText or ("Hold " .. string.format("%.1fs", duration) .. "..."))
    local accentColor = options.color or SEMANTIC.Danger

    local btn = create("ImageButton", self.container, {
        Name = "HoldButton_" .. title,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        ClipsDescendants = true,
        Size = UDim2.new(1, 0, 0, 30),
        Image = VENYX_MODULE_IMAGE,
        ImageColor3 = ui.Theme.DarkContrast,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = VENYX_MODULE_SLICE,
        ZIndex = 2,
    })
    ui:_bindTheme(btn, "ImageColor3", "DarkContrast")

    local fill = create("Frame", btn, {
        Name = "HoldFill",
        BackgroundColor3 = accentColor,
        BackgroundTransparency = 0.72,
        BorderSizePixel = 0,
        Size = UDim2.new(0, 0, 1, 0),
        ZIndex = 3,
    })
    create("UICorner", fill, { CornerRadius = UDim.new(0, 4) })

    local label = makeText(btn, title, 12, ui.Theme.TextColor, Enum.Font.GothamMedium, Enum.TextXAlignment.Center)
    label.Name = "Title"
    label.Size = UDim2.new(1, -16, 1, 0)
    label.Position = UDim2.new(0, 8, 0, 0)
    label.ZIndex = 4
    ui:_bindTheme(label, "TextColor3", "TextColor")

    local handle = self:_makeHandle(title, btn, "HoldButton", options)
    handle._callback = options.callback
    handle._titleLabel = label

    local holding = false
    local holdToken = 0
    local activeTouch = nil
    local endConn = nil

    local function cancelHold()
        if not holding then return end
        holding = false
        holdToken += 1
        activeTouch = nil
        if endConn then endConn:Disconnect(); endConn = nil end
        tween(fill, 0.18, { Size = UDim2.new(0, 0, 1, 0) }, nil, nil, ui)
        label.Text = handle.Options.title or title
    end

    local function beginHold(inputObject)
        if holding or handle._destroyed then return end
        holding = true
        holdToken += 1
        local tok = holdToken
        if inputObject.UserInputType == Enum.UserInputType.Touch then activeTouch = inputObject end
        label.Text = confirmText
        fill.BackgroundColor3 = accentColor
        fill.Size = UDim2.new(0, 0, 1, 0)
        tween(fill, duration, { Size = UDim2.new(1, 0, 1, 0) }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, ui)

        endConn = UserInputService.InputEnded:Connect(function(ended)
            local isEnd = (ended.UserInputType == Enum.UserInputType.MouseButton1)
                or (ended.UserInputType == Enum.UserInputType.Touch and ended == activeTouch)
            if isEnd then cancelHold() end
        end)

        task.delay(duration, function()
            if tok ~= holdToken or not holding or handle._destroyed then return end
            holding = false
            activeTouch = nil
            if endConn then endConn:Disconnect(); endConn = nil end
            fill.BackgroundColor3 = SEMANTIC.Success
            label.Text = tostring(options.doneText or "Confirmed!")
            handle._lastPressedAt = os.clock()
            if type(handle._callback) == "function" then safeCall(handle._callback) end
            task.delay(0.45, function()
                if btn.Parent and not holding then
                    tween(fill, 0.25, { Size = UDim2.new(0, 0, 1, 0) }, nil, nil, ui)
                    label.Text = handle.Options.title or title
                end
            end)
        end)
    end

    bindSubtleHover(ui, btn, handle)
    handle:_track(btn.InputBegan:Connect(function(inputObject)
        if inputObject.UserInputType == Enum.UserInputType.MouseButton1 or inputObject.UserInputType == Enum.UserInputType.Touch then
            beginHold(inputObject)
        end
    end))
    local origDestroy = handle.Destroy
    function handle:Destroy()
        cancelHold()
        origDestroy(self)
    end
    if options.info then handle:AddInfo(options.info) end
    return handle
end
Section.AddHoldButton = Section.addHoldButton

-- [OPT:SCALE][OPT:CPU] Coalesced & Sleep-Aware Resize.
-- Adding 500 controls in a loop triggers ONE layout pass per frame instead of 500.
-- Hidden pages & collapsed UI defer their Resize until opened.
end
    end)()
    if type(_installExtra) == 'function' then _installExtra(Venyx, Venyx._ctx) end
end

if type(Venyx._applyGuards) == 'function' then Venyx._applyGuards() end

-- =====================================================================
-- [FEATURE] Modern Venyx Key System Popup (Obsidian Black + Modern Blue)
-- Supports: static `keys`, remote `keyUrl` (HttpGet), custom `validator`,
-- `getKeyUrl` clipboard copy, remember/auto-verify via writefile/readfile,
-- smooth UIScale pop-in, invalid-key shake, and clean reveal of main UI.
-- =====================================================================
function UI:ShowKeySystem(options)
    if self._destroyed or not self._gui then return nil end
    options = type(options) == "table" and options or {}
    self._keyLocked = true
    self._collapsed = true
    self._wantReopenVisible = false
    if self._main then self._main.Visible = false end
    if self._reopenButton then self._reopenButton.Visible = false end
    if self._quickOpen and self.SetQuickSettingsOpen then pcall(function() self:SetQuickSettingsOpen(false) end) end
    if self._syncReopenStack then pcall(self._syncReopenStack, self._teardownEnv) end

    local title = tostring(options.title or (self._title or "Venyx") .. " • Key System")
    local subtitle = tostring(options.subtitle or "Get a key from the link below and confirm to unlock.")
    local getKeyUrl = options.getKeyUrl or options.link or ""
    local keyUrl = options.keyUrl or options.verifyUrl
    local fixedKey = type(options.key) == "string" and options.key or nil
    local staticKeys = type(options.keys) == "table" and options.keys or nil
    local validator = type(options.validator) == "function" and options.validator or nil
    local remember = options.remember ~= false
    local saveFolder = tostring(options.folder or self._configFolder or "VenyxFastBootLab")
    local saveFile = saveFolder .. "/" .. tostring(options.fileName or "saved_key.txt")
    local revealMain = options.revealMain ~= false
    local toggleKey = options.toggleKey or Enum.KeyCode.RightShift
    local showTogglePill = options.showToggleButton ~= false
    local onSuccess = type(options.onSuccess) == "function" and options.onSuccess or nil
    local onFail = type(options.onFail) == "function" and options.onFail or nil

    -- Pure Black & White Monochrome Palette (no outlines, no icons)
    local MONO_BG = Color3.fromRGB(16, 16, 16)
    local MONO_SURFACE = Color3.fromRGB(28, 28, 28)
    local MONO_SURFACE_HOVER = Color3.fromRGB(40, 40, 40)
    local MONO_WHITE = Color3.fromRGB(255, 255, 255)
    local MONO_TEXT_MUTED = Color3.fromRGB(165, 165, 165)
    local MONO_BLACK = Color3.fromRGB(14, 14, 14)

    local function trim(str)
        return (tostring(str or ""):gsub("^%s+", ""):gsub("%s+$", ""))
    end

    local function checkKey(rawKey)
        local k = trim(rawKey)
        if k == "" then return false, "Please enter a key first." end
        if validator then
            local ok, res, msg = pcall(validator, k)
            if ok and res == true then return true, msg or "Key verified!" end
            return false, msg or "Invalid key."
        end
        if fixedKey and trim(fixedKey) ~= "" and trim(fixedKey) == k then
            return true, "Key verified!"
        end
        if staticKeys then
            for _, item in ipairs(staticKeys) do
                if trim(item) == k then return true, "Key verified!" end
            end
        end
        if type(keyUrl) == "string" and keyUrl ~= "" then
            local sep = keyUrl:find("?", 1, true) and "&" or "?"
            local okHttp, body = pcall(function()
                return game:HttpGet(keyUrl .. sep .. "t=" .. tostring(os.time()))
            end)
            if not okHttp or type(body) ~= "string" then
                return false, "Could not reach key server."
            end
            if trim(body) == k then return true, "Key verified!" end
            for line in body:gmatch("[^\r\n]+") do
                if trim(line) == k then return true, "Key verified!" end
            end
            return false, "Key not found on server."
        end
        if (not fixedKey or trim(fixedKey) == "") and not staticKeys and (not keyUrl or keyUrl == "") and not validator then
            return false, "No key validator configured."
        end
        return false, "Invalid key. Please check and try again."
    end

    local function saveKeyToDisk(k)
        if not remember or type(writefile) ~= "function" then return end
        pcall(function()
            if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder(saveFolder) then
                makefolder(saveFolder)
            end
            writefile(saveFile, k)
        end)
    end

    local function readKeyFromDisk()
        if not remember or type(readfile) ~= "function" or type(isfile) ~= "function" then return nil end
        if not isfile(saveFile) then return nil end
        local ok, data = pcall(readfile, saveFile)
        if ok and type(data) == "string" and trim(data) ~= "" then
            return trim(data)
        end
        return nil
    end

    local function unlock(verifiedKey)
        self._keyLocked = false
        if revealMain and self._main then
            self._main.Visible = true
            self._collapsed = false
            self._wantReopenVisible = false
            if self._reopenButton then self._reopenButton.Visible = (self._editTogglePosMode == true) end
        elseif self._reopenButton then
            self._wantReopenVisible = true
            self._reopenButton.Visible = true
        end
        if self._syncReopenStack then pcall(self._syncReopenStack, self._teardownEnv) end
        if onSuccess then safeCall(onSuccess, verifiedKey) end
    end

    -- Auto-verify remembered key
    local saved = readKeyFromDisk()
    if saved and checkKey(saved) then
        unlock(saved)
        return { Verified = true, Key = saved, Auto = true }
    end

    -- Root container (transparent so user can still interact with game when minimized/dragged)
    self._overlays = self._overlays or {}
    local backdrop = create("Frame", self._gui, {
        Name = "VenyxKeySystemBackdrop",
        Active = false,
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 90,
    })
    self._overlays[backdrop] = true

    -- Compact Toggle Pill (shown when popup is hidden)
    local reopenPill
    if showTogglePill then
        reopenPill = create("TextButton", self._gui, {
            Name = "VenyxKeyTogglePill",
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 16, 1, -16),
            Size = UDim2.new(0, 74, 0, 30),
            BackgroundColor3 = MONO_BG,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Font = Enum.Font.GothamBold,
            Text = "KEY",
            TextColor3 = MONO_WHITE,
            TextSize = 11,
            Visible = false,
            ZIndex = 95,
        })
        create("UICorner", reopenPill, { CornerRadius = UDim.new(0, 4) })
        self._overlays[reopenPill] = true
    end

    -- Main Monochrome Card (borderless, icon-free, draggable)
    local card = create("Frame", backdrop, {
        Name = "KeyCard",
        Active = true,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, 368, 0, 204),
        BackgroundColor3 = MONO_BG,
        BorderSizePixel = 0,
        ZIndex = 91,
    })
    create("UICorner", card, { CornerRadius = UDim.new(0, 10) })
    local cardScale = create("UIScale", card, { Scale = 0.9 })

    -- Clean drag header (no icon, no outline)
    local dragBar = create("Frame", card, {
        Name = "DragHeader",
        Active = true,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 0, 62),
        ZIndex = 92,
    })

    local titleLbl = makeText(dragBar, title, 15, MONO_WHITE, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
    titleLbl.Position = UDim2.new(0, 20, 0, 18)
    titleLbl.Size = UDim2.new(1, -66, 0, 20)
    titleLbl.ZIndex = 93

    local subLbl = makeText(dragBar, subtitle, 11, MONO_TEXT_MUTED, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    subLbl.Position = UDim2.new(0, 20, 0, 39)
    subLbl.Size = UDim2.new(1, -40, 0, 16)
    subLbl.TextTruncate = Enum.TextTruncate.AtEnd
    subLbl.ZIndex = 93

    -- Toggle (hide) button top-right
    local hideBtn = create("TextButton", card, {
        Name = "HideKeyPopup",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -14, 0, 14),
        Size = UDim2.new(0, 26, 0, 26),
        BackgroundColor3 = MONO_SURFACE,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamBold,
        Text = "-",
        TextColor3 = MONO_WHITE,
        TextSize = 14,
        ZIndex = 94,
    })
    create("UICorner", hideBtn, { CornerRadius = UDim.new(0, 4) })

    -- Key Input Pill (borderless)
    local inputWrap = create("Frame", card, {
        BackgroundColor3 = MONO_SURFACE,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 20, 0, 72),
        Size = UDim2.new(1, -40, 0, 38),
        ZIndex = 92,
    })
    create("UICorner", inputWrap, { CornerRadius = UDim.new(0, 4) })

    local keyBox = create("TextBox", inputWrap, {
        Name = "KeyInput",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 0),
        Size = UDim2.new(1, -24, 1, 0),
        ClearTextOnFocus = false,
        Font = Enum.Font.Gotham,
        PlaceholderText = "Paste your key here...",
        PlaceholderColor3 = Color3.fromRGB(115, 115, 115),
        Text = "",
        TextColor3 = MONO_WHITE,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 93,
    })

    -- Inline Status Text
    local statusLbl = makeText(card, "Waiting for key...", 11, MONO_TEXT_MUTED, Enum.Font.Gotham, Enum.TextXAlignment.Left)
    statusLbl.Position = UDim2.new(0, 22, 0, 117)
    statusLbl.Size = UDim2.new(1, -44, 0, 16)
    statusLbl.ZIndex = 92

    local function setStatus(msg, color)
        statusLbl.Text = tostring(msg or "")
        if color then tween(statusLbl, 0.14, { TextColor3 = color }, nil, nil, self) end
    end

    -- Buttons Row: Get Key (Dark Grey) | Confirm (Pure White / Black Text)
    local btnRow = create("Frame", card, {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 20, 1, -54),
        Size = UDim2.new(1, -40, 0, 36),
        ZIndex = 92,
    })

    local getKeyBtn = create("TextButton", btnRow, {
        Name = "GetKeyButton",
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(0.47, 0, 1, 0),
        BackgroundColor3 = MONO_SURFACE,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamSemibold,
        Text = "Get Key",
        TextColor3 = MONO_WHITE,
        TextSize = 12,
        ZIndex = 93,
    })
    create("UICorner", getKeyBtn, { CornerRadius = UDim.new(0, 4) })

    local confirmBtn = create("TextButton", btnRow, {
        Name = "ConfirmButton",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0.5, 0, 1, 0),
        BackgroundColor3 = MONO_WHITE,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Font = Enum.Font.GothamBold,
        Text = "Confirm",
        TextColor3 = MONO_BLACK,
        TextSize = 12,
        ZIndex = 93,
    })
    create("UICorner", confirmBtn, { CornerRadius = UDim.new(0, 4) })

    local closed = false
    local visibleState = true
    local checking = false

    local function setPopupVisible(nextVis)
        if closed then return end
        visibleState = nextVis == true
        if visibleState then
            backdrop.Visible = true
            card.Visible = true
            if reopenPill then reopenPill.Visible = false end
            tween(backdrop, 0.2, { BackgroundTransparency = 0.45 }, nil, nil, self)
            tween(cardScale, 0.2, { Scale = 1 }, nil, nil, self)
        else
            tween(cardScale, 0.14, { Scale = 0.92 }, nil, nil, self)
            tween(backdrop, 0.16, { BackgroundTransparency = 1 }, nil, nil, self)
            task.delay(0.17, function()
                if not closed and not visibleState then
                    backdrop.Visible = false
                    card.Visible = false
                    if reopenPill then reopenPill.Visible = true end
                end
            end)
        end
    end

    local function destroyPopup(verifiedKey)
        if closed then return end
        closed = true
        self._overlays[backdrop] = nil
        if reopenPill then
            self._overlays[reopenPill] = nil
            if reopenPill.Parent then reopenPill:Destroy() end
        end
        tween(cardScale, 0.15, { Scale = 0.9 }, nil, nil, self)
        tween(backdrop, 0.18, { BackgroundTransparency = 1 }, nil, nil, self)
        task.delay(0.19, function()
            if backdrop and backdrop.Parent then backdrop:Destroy() end
            if verifiedKey then unlock(verifiedKey) end
        end)
    end

    local function shakeCard()
        local basePos = card.Position
        for _, ox in ipairs({ -8, 8, -5, 5, 0 }) do
            if closed or not card.Parent then break end
            tween(card, 0.04, { Position = UDim2.new(basePos.X.Scale, basePos.X.Offset + ox, basePos.Y.Scale, basePos.Y.Offset) }, nil, nil, self)
            task.wait(0.045)
        end
        if not closed and card.Parent then card.Position = basePos end
    end

    -- Smooth Dragging (Mouse + Touch)
    local dragging = false
    local dragStart, startPos
    self:_connect(dragBar.InputBegan, function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = inp.Position
            startPos = card.Position
        end
    end)
    self:_connect(UserInputService.InputChanged, function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            local delta = inp.Position - dragStart
            card.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    self:_connect(UserInputService.InputEnded, function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    -- Toggle button / pill / keybind
    self:_connect(hideBtn.Activated, function() setPopupVisible(false) end)
    self:_connect(hideBtn.MouseEnter, function() tween(hideBtn, 0.12, { BackgroundColor3 = MONO_SURFACE_HOVER }, nil, nil, self) end)
    self:_connect(hideBtn.MouseLeave, function() tween(hideBtn, 0.12, { BackgroundColor3 = MONO_SURFACE }, nil, nil, self) end)
    if reopenPill then
        self:_connect(reopenPill.Activated, function() setPopupVisible(true) end)
    end
    if typeof(toggleKey) == "EnumItem" then
        self:_connect(UserInputService.InputBegan, function(inp, gp)
            if gp or closed then return end
            if inp.UserInputType == Enum.UserInputType.Keyboard and inp.KeyCode == toggleKey then
                setPopupVisible(not visibleState)
            end
        end)
    end

    -- Input focus surface feedback (no outline)
    self:_connect(keyBox.Focused, function()
        tween(inputWrap, 0.14, { BackgroundColor3 = MONO_SURFACE_HOVER }, nil, nil, self)
    end)
    self:_connect(keyBox.FocusLost, function()
        tween(inputWrap, 0.14, { BackgroundColor3 = MONO_SURFACE }, nil, nil, self)
    end)

    -- Button hover animations
    self:_connect(getKeyBtn.MouseEnter, function()
        tween(getKeyBtn, 0.12, { BackgroundColor3 = MONO_SURFACE_HOVER }, nil, nil, self)
    end)
    self:_connect(getKeyBtn.MouseLeave, function()
        tween(getKeyBtn, 0.12, { BackgroundColor3 = MONO_SURFACE }, nil, nil, self)
    end)
    self:_connect(confirmBtn.MouseEnter, function()
        tween(confirmBtn, 0.12, { BackgroundTransparency = 0.15 }, nil, nil, self)
    end)
    self:_connect(confirmBtn.MouseLeave, function()
        tween(confirmBtn, 0.12, { BackgroundTransparency = 0 }, nil, nil, self)
    end)

    -- Get Key handler
    self:_connect(getKeyBtn.Activated, function()
        getKeyBtn.TextSize = 13
        tween(getKeyBtn, 0.14, { TextSize = 12 }, nil, nil, self)
        if type(getKeyUrl) ~= "string" or getKeyUrl == "" then
            setStatus("No Get Key link configured.", MONO_TEXT_MUTED)
            return
        end
        local clipFn = (type(setclipboard) == "function" and setclipboard)
            or (type(toclipboard) == "function" and toclipboard)
        if clipFn then
            pcall(clipFn, getKeyUrl)
            setStatus("Link copied! Open it in your browser.", MONO_WHITE)
        else
            keyBox.Text = getKeyUrl
            setStatus("Copy link above to open in browser.", MONO_WHITE)
        end
    end)

    -- Confirm handler
    local function submitKey()
        if checking or closed then return end
        checking = true
        confirmBtn.Text = "Checking..."
        setStatus("Verifying key...", MONO_TEXT_MUTED)
        task.spawn(function()
            local ok, msg = checkKey(keyBox.Text)
            if closed then return end
            if ok then
                local verified = trim(keyBox.Text)
                saveKeyToDisk(verified)
                confirmBtn.Text = "Verified"
                tween(confirmBtn, 0.16, { BackgroundColor3 = Color3.fromRGB(68, 214, 118), TextColor3 = Color3.fromRGB(12, 12, 12) }, nil, nil, self)
                setStatus(msg or "Key verified! Opening UI...", Color3.fromRGB(68, 214, 118))
                task.wait(0.38)
                destroyPopup(verified)
            else
                checking = false
                confirmBtn.Text = "Confirm"
                setStatus(msg or "Invalid key.", Color3.fromRGB(235, 87, 87))
                if onFail then safeCall(onFail, msg) end
                shakeCard()
            end
        end)
    end
    self:_connect(confirmBtn.Activated, submitKey)
    self:_connect(keyBox.FocusLost, function(enterPressed)
        if enterPressed then submitKey() end
    end)

    -- Opening animation
    tween(backdrop, 0.2, { BackgroundTransparency = 0.45 }, nil, nil, self)
    tween(cardScale, 0.22, { Scale = 1 }, nil, nil, self)

    return {
        Instance = backdrop,
        Toggle = function() setPopupVisible(not visibleState) end,
        SetVisible = setPopupVisible,
        Close = function() destroyPopup(nil) end,
        SetStatus = setStatus,
    }
end

-- [OPT:UX] Shared Wuanyx-Matched Instance Switcher (synced theme, crisp 4px radius, inline keybind rebind)
function UI:ToggleInstanceSwitcher(forceState)
    local env = self._teardownEnv or (type(getgenv) == "function" and getgenv() or _G)
    if not env then return end
    if type(env._wuanyxRegistry) ~= "table" then env._wuanyxRegistry = {} end

    local currentlyOpen = (env._wuanyxSwitcherOpen == true) and (env._wuanyxSwitcherGui ~= nil and env._wuanyxSwitcherGui.Parent ~= nil and env._wuanyxSwitcherGui.Enabled == true)
    local wantOpen = (forceState == nil) and (not currentlyOpen) or (forceState == true)

    -- Sync palette directly from active Wuanyx theme
    local T = self.Theme or {}
    local C_BG = T.Background or Color3.fromRGB(12, 14, 18)
    local C_HEADER = T.Accent or Color3.fromRGB(7, 8, 11)
    local C_ROW = T.DarkContrast or Color3.fromRGB(9, 11, 15)
    local C_ROW_HOVER = T.LightContrast or Color3.fromRGB(19, 23, 30)
    local C_TEXT = T.TextColor or Color3.fromRGB(238, 243, 252)
    local C_SUBTEXT = Color3.fromRGB(148, 156, 170)
    local C_LINE = Color3.fromRGB(30, 35, 44)
    local C_RED = Color3.fromRGB(220, 68, 68)
    local C_RED_HOVER = Color3.fromRGB(245, 92, 92)
    local C_WHITE = Color3.fromRGB(255, 255, 255)
    local R = UDim.new(0, 4) -- Crisp Wuanyx corner radius

    local function disconnectList(listTbl)
        if type(listTbl) ~= "table" then return end
        for i = #listTbl, 1, -1 do
            local c = listTbl[i]
            if c then pcall(function() c:Disconnect() end) end
            listTbl[i] = nil
        end
    end

    local function trackConn(bucketName, conn)
        if type(env[bucketName]) ~= "table" then env[bucketName] = {} end
        table.insert(env[bucketName], conn)
        return conn
    end

    local function cancelRebind()
        if env._wuanyxRebindConn then
            pcall(function() env._wuanyxRebindConn:Disconnect() end)
            env._wuanyxRebindConn = nil
        end
        env._wuanyxRebindBtn = nil
    end

    local function getAliveEntries()
        local list = {}
        for id, entry in pairs(env._wuanyxRegistry) do
            if entry and entry.ui and not entry.ui._destroyed and entry.ui._gui and entry.ui._gui.Parent then
                table.insert(list, entry)
            else
                env._wuanyxRegistry[id] = nil
            end
        end
        table.sort(list, function(a, b)
            return (a.createdAt or 0) < (b.createdAt or 0)
        end)
        return list
    end

    local function bringToFront(targetUI)
        if not targetUI or targetUI._destroyed then return end
        local maxOrder = 50
        for _, entry in pairs(env._wuanyxRegistry) do
            if entry and entry.ui and entry.ui._gui and not entry.ui._destroyed then
                local d = entry.ui._gui.DisplayOrder or 50
                if d > maxOrder then maxOrder = d end
            end
        end
        if targetUI._gui then
            targetUI._gui.DisplayOrder = math.min(maxOrder + 5, 900)
        end
        if targetUI._keyLocked == true then return end
        targetUI:toggle(true)
    end

    -- Close existing switcher smoothly
    if not wantOpen then
        cancelRebind()
        env._wuanyxSwitcherOpen = false
        local oldCard = env._wuanyxSwitcherCard
        local oldShell = env._wuanyxSwitcherShell or oldCard
        local oldGui = env._wuanyxSwitcherGui
        if oldShell and oldShell.Parent then
            tween(oldShell, 0.16, { Size = UDim2.new(0, 344, 0, 0) }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            if oldCard and oldCard.Parent then
                tween(oldCard, 0.16, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
            end
            task.delay(0.18, function()
                if not env._wuanyxSwitcherOpen and oldGui and oldGui.Parent then
                    oldGui.Enabled = false
                end
            end)
        elseif oldGui and oldGui.Parent then
            oldGui.Enabled = false
        end
        return
    end

    -- Build shared switcher GUI once (rebuild if stale)
    local gui = env._wuanyxSwitcherGui
    local card = env._wuanyxSwitcherCard
    local listFrame = env._wuanyxSwitcherList
    local countBadge = env._wuanyxSwitcherCount

    if not gui or not gui.Parent then
        disconnectList(env._wuanyxSwitcherConns)
        disconnectList(env._wuanyxRowConns)
        gui = createScreenGui(nil, {
            Name = "WuanyxInstanceSwitcher",
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 950,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        })
        env._wuanyxSwitcherGui = gui

        local shell = create("Frame", gui, {
            Name = "SwitcherShell",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 344, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 9,
        })
        create("ImageLabel", shell, {
            Name = "Glow",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, -15, 0, -15),
            Size = UDim2.new(1, 30, 1, 30),
            Image = CLASSIC_ASSETS.Glow,
            ImageColor3 = Color3.fromRGB(0, 0, 0),
            ImageTransparency = 0.15,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(24, 24, 276, 276),
            ZIndex = 9,
        })
        card = create("Frame", shell, {
            Name = "SwitcherCard",
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = C_BG,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Active = true,
            ZIndex = 10,
        })
        create("UICorner", card, { CornerRadius = R })
        env._wuanyxSwitcherShell = shell
        env._wuanyxSwitcherCard = card

        -- Header (synced with Wuanyx TopBar Accent, draggable)
        local header = create("Frame", card, {
            Name = "Header",
            Size = UDim2.new(1, 0, 0, 38),
            BackgroundColor3 = C_HEADER,
            BorderSizePixel = 0,
            Active = true,
            ZIndex = 11,
        })
        create("UICorner", header, { CornerRadius = R })
        create("Frame", header, {
            Size = UDim2.new(1, 0, 0, 4),
            Position = UDim2.new(0, 0, 1, -4),
            BackgroundColor3 = C_HEADER,
            BorderSizePixel = 0,
            ZIndex = 11,
        })
        create("Frame", header, {
            Size = UDim2.new(1, 0, 0, 1),
            Position = UDim2.new(0, 0, 1, -1),
            BackgroundColor3 = C_LINE,
            BorderSizePixel = 0,
            ZIndex = 12,
        })

        local hTitle = makeText(header, "Instances", 12, C_TEXT, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
        hTitle.Position = UDim2.new(0, 12, 0, 0)
        hTitle.Size = UDim2.new(1, -90, 1, 0)
        hTitle.ZIndex = 12

        -- Crisp rounded square count badge (not overly round)
        local badgeFrame = create("Frame", header, {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -38, 0.5, 0),
            Size = UDim2.new(0, 22, 0, 18),
            BackgroundColor3 = C_ROW_HOVER,
            BorderSizePixel = 0,
            ZIndex = 12,
        })
        create("UICorner", badgeFrame, { CornerRadius = R })
        countBadge = makeText(badgeFrame, "0", 10, C_TEXT, Enum.Font.GothamBold, Enum.TextXAlignment.Center)
        countBadge.Size = UDim2.fromScale(1, 1)
        countBadge.TextYAlignment = Enum.TextYAlignment.Center
        countBadge.ZIndex = 13
        env._wuanyxSwitcherCount = countBadge

        local closeBtn = create("TextButton", header, {
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -10, 0.5, 0),
            Size = UDim2.new(0, 22, 0, 22),
            BackgroundColor3 = C_ROW_HOVER,
            BorderSizePixel = 0,
            Text = "×",
            TextSize = 14,
            Font = Enum.Font.GothamBold,
            TextColor3 = C_TEXT,
            AutoButtonColor = false,
            ZIndex = 12,
        })
        create("UICorner", closeBtn, { CornerRadius = R })
        trackConn("_wuanyxSwitcherConns", closeBtn.MouseEnter:Connect(function()
            tween(closeBtn, 0.12, { BackgroundColor3 = Color3.fromRGB(34, 40, 52) })
        end))
        trackConn("_wuanyxSwitcherConns", closeBtn.MouseLeave:Connect(function()
            tween(closeBtn, 0.12, { BackgroundColor3 = C_ROW_HOVER })
        end))
        trackConn("_wuanyxSwitcherConns", closeBtn.Activated:Connect(function()
            self:ToggleInstanceSwitcher(false)
        end))

        -- Draggable header (Mouse + Touch)
        local dragging, dragStart, startPos
        trackConn("_wuanyxSwitcherConns", header.InputBegan:Connect(function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                local dragTarget = env._wuanyxSwitcherShell or card
                dragging = true
                dragStart = inp.Position
                startPos = dragTarget.Position
                local endedConn
                endedConn = UserInputService.InputEnded:Connect(function(e)
                    if e.UserInputType == inp.UserInputType then
                        dragging = false
                        if endedConn then endedConn:Disconnect(); endedConn = nil end
                    end
                end)
            end
        end))
        trackConn("_wuanyxSwitcherConns", UserInputService.InputChanged:Connect(function(inp)
            if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                local dragTarget = env._wuanyxSwitcherShell or card
                local delta = inp.Position - dragStart
                dragTarget.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end))

        -- Scrollable list
        listFrame = create("ScrollingFrame", card, {
            Name = "InstanceList",
            Position = UDim2.new(0, 8, 0, 44),
            Size = UDim2.new(1, -16, 1, -52),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 2,
            ScrollBarImageColor3 = C_ROW_HOVER,
            ScrollBarImageTransparency = 0.2,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ZIndex = 11,
        })
        create("UIListLayout", listFrame, {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6),
        })
        create("UIPadding", listFrame, {
            PaddingTop = UDim.new(0, 2),
            PaddingBottom = UDim.new(0, 4),
            PaddingRight = UDim.new(0, 4),
        })
        env._wuanyxSwitcherList = listFrame
    end

    local function rebuildRows()
        cancelRebind()
        disconnectList(env._wuanyxRowConns)
        if not listFrame or not listFrame.Parent then return 0 end
        for _, child in ipairs(listFrame:GetChildren()) do
            if child:IsA("Frame") then child:Destroy() end
        end
        local entries = getAliveEntries()
        if countBadge then countBadge.Text = tostring(#entries) end

        for idx, entry in ipairs(entries) do
            local row = create("Frame", listFrame, {
                Name = "Row_" .. tostring(idx),
                LayoutOrder = idx,
                Size = UDim2.new(1, 0, 0, 46),
                BackgroundColor3 = C_ROW,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                ZIndex = 12,
            })
            create("UICorner", row, { CornerRadius = R })
            local stroke = create("UIStroke", row, {
                Color = C_LINE,
                Thickness = 1,
                Transparency = 0.35,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            })

            -- Clickable row area to reveal/focus script
            local hit = create("TextButton", row, {
                Size = UDim2.new(1, -128, 1, 0),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 13,
            })

            local titleLbl = makeText(row, tostring(entry.title or "Wuanyx"), 12, C_TEXT, Enum.Font.GothamBold, Enum.TextXAlignment.Left)
            titleLbl.Position = UDim2.new(0, 10, 0, 7)
            titleLbl.Size = UDim2.new(1, -138, 0, 15)
            titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
            titleLbl.ZIndex = 13

            local subLbl = makeText(row, tostring(entry.subtitle or ""), 10, C_SUBTEXT, Enum.Font.Gotham, Enum.TextXAlignment.Left)
            subLbl.Position = UDim2.new(0, 10, 0, 24)
            subLbl.Size = UDim2.new(1, -138, 0, 13)
            subLbl.TextTruncate = Enum.TextTruncate.AtEnd
            subLbl.ZIndex = 13

            -- Interactive Keybind button (click directly in menu to rebind!)
            local kbText = (entry.ui and entry.ui._toggleKey and entry.ui._toggleKey.Name) or tostring(entry.keybind or "None")
            entry.keybind = kbText
            local kbWidth = math.clamp(#kbText * 6.5 + 16, 48, 86)
            local kbBtn = create("TextButton", row, {
                Name = "KeybindBtn",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -36, 0.5, 0),
                Size = UDim2.new(0, kbWidth, 0, 22),
                BackgroundColor3 = C_ROW_HOVER,
                BorderSizePixel = 0,
                Text = kbText,
                TextSize = 10,
                Font = Enum.Font.GothamSemibold,
                TextColor3 = C_TEXT,
                AutoButtonColor = false,
                ZIndex = 14,
            })
            create("UICorner", kbBtn, { CornerRadius = R })

            trackConn("_wuanyxRowConns", kbBtn.MouseEnter:Connect(function()
                if env._wuanyxRebindBtn ~= kbBtn then
                    tween(kbBtn, 0.12, { BackgroundColor3 = Color3.fromRGB(30, 36, 46) })
                end
            end))
            trackConn("_wuanyxRowConns", kbBtn.MouseLeave:Connect(function()
                if env._wuanyxRebindBtn ~= kbBtn then
                    tween(kbBtn, 0.12, { BackgroundColor3 = C_ROW_HOVER })
                end
            end))
            trackConn("_wuanyxRowConns", kbBtn.Activated:Connect(function()
                if env._wuanyxRebindBtn == kbBtn then
                    cancelRebind()
                    kbBtn.Text = entry.keybind or "None"
                    kbBtn.BackgroundColor3 = C_ROW_HOVER
                    return
                end
                cancelRebind()
                env._wuanyxRebindBtn = kbBtn
                kbBtn.Text = "..."
                kbBtn.BackgroundColor3 = Color3.fromRGB(38, 46, 58)
                env._wuanyxRebindConn = UserInputService.InputBegan:Connect(function(inp, processed)
                    if processed then return end
                    if inp.UserInputType == Enum.UserInputType.Keyboard then
                        if inp.KeyCode == Enum.KeyCode.Escape then
                            cancelRebind()
                            kbBtn.Text = entry.keybind or "None"
                            kbBtn.BackgroundColor3 = C_ROW_HOVER
                            return
                        end
                        local newKey = inp.KeyCode
                        local newName = newKey.Name
                        entry.keybind = newName
                        if entry.ui and not entry.ui._destroyed then
                            entry.ui._toggleKey = newKey
                        end
                        kbBtn.Text = newName
                        kbBtn.Size = UDim2.new(0, math.clamp(#newName * 6.5 + 16, 48, 86), 0, 22)
                        kbBtn.BackgroundColor3 = C_ROW_HOVER
                        cancelRebind()
                    end
                end)
            end))

            -- Crisp red rounded-square delete button (NO text, matches Wuanyx radius)
            local delBtn = create("TextButton", row, {
                Name = "DeleteBtn",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -9, 0.5, 0),
                Size = UDim2.new(0, 20, 0, 20),
                BackgroundColor3 = C_RED,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 14,
            })
            create("UICorner", delBtn, { CornerRadius = R })

            trackConn("_wuanyxRowConns", hit.MouseEnter:Connect(function()
                tween(row, 0.12, { BackgroundColor3 = C_ROW_HOVER })
                tween(stroke, 0.12, { Transparency = 0.62 })
            end))
            trackConn("_wuanyxRowConns", hit.MouseLeave:Connect(function()
                tween(row, 0.12, { BackgroundColor3 = C_ROW })
                tween(stroke, 0.12, { Transparency = 0.90 })
            end))
            trackConn("_wuanyxRowConns", hit.Activated:Connect(function()
                bringToFront(entry.ui)
                self:ToggleInstanceSwitcher(false)
            end))

            trackConn("_wuanyxRowConns", delBtn.MouseEnter:Connect(function()
                tween(delBtn, 0.12, { BackgroundColor3 = C_RED_HOVER })
            end))
            trackConn("_wuanyxRowConns", delBtn.MouseLeave:Connect(function()
                tween(delBtn, 0.12, { BackgroundColor3 = C_RED })
            end))
            trackConn("_wuanyxRowConns", delBtn.Activated:Connect(function()
                cancelRebind()
                tween(row, 0.15, { Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1 })
                task.delay(0.16, function()
                    if entry.ui and not entry.ui._destroyed then
                        pcall(function() entry.ui:Destroy() end)
                    end
                    env._wuanyxRegistry[entry.id] = nil
                    local left = rebuildRows()
                    if left == 0 then
                        self:ToggleInstanceSwitcher(false)
                    end
                end)
            end))
        end

        return #entries
    end

    env._wuanyxRefreshSwitcher = rebuildRows
    local total = rebuildRows()
    local targetHeight = math.clamp(50 + total * 52, 108, 300)

    local shellRef = env._wuanyxSwitcherShell or card
    env._wuanyxSwitcherOpen = true
    gui.DisplayOrder = 950
    gui.Enabled = true
    shellRef.Visible = true
    card.Visible = true
    shellRef.Size = UDim2.new(0, 344, 0, 0)
    card.BackgroundTransparency = 0.25
    tween(shellRef, 0.22, { Size = UDim2.new(0, 344, 0, targetHeight) }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    tween(card, 0.18, { BackgroundTransparency = 0 }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    task.delay(0.24, function()
        if env._wuanyxSwitcherOpen and shellRef and shellRef.Parent then
            shellRef.Size = UDim2.new(0, 344, 0, targetHeight)
            card.BackgroundTransparency = 0
        end
    end)
end

function UI:OpenInstanceSwitcher()
    return self:ToggleInstanceSwitcher(true)
end

return Venyx
