local Airflow = (function()
local repo = "https://raw.githubusercontent.com/Alwaystappingwit/ElisuimGui/refs/heads/main/"

local Library      = loadstring(game:HttpGet(repo .. "Source.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "ThemeManager.lua"))()
local SaveManager  = loadstring(game:HttpGet(repo .. "SaveManager.lua"))()

local Options, Toggles = Library.Options, Library.Toggles
local TweenService = game:GetService("TweenService")
local RunService   = game:GetService("RunService")
local UIS          = game:GetService("UserInputService")
local CoreGui      = game:GetService("CoreGui")

getgenv().silent_load = getgenv().silent_load or false
getgenv().auto_load_enable = getgenv().auto_load_enable or false

local Window = Library:CreateWindow({
    Title = 'Aurexa Hub',
    AccentPart = '@cuodna',
    AutoShow = true,
    Center = true,
    Size = (UIS.TouchEnabled and not UIS.MouseEnabled) and UDim2.fromOffset(520, 350) or UDim2.fromOffset(740, 660),
})

-- ============================================================
-- TABS (Shortened names to fit screen, NO groupboxes inside)
-- ============================================================
local Tabs = {
    Legit       = Window:AddTab('Legit'),
    Rage        = Window:AddTab('Rage'),
    Semi        = Window:AddTab('Semi'),
    Weapons     = Window:AddTab('Weapons'),
    Guns        = Window:AddTab('Guns'),
    Visual      = Window:AddTab('Visual'),
    Skin        = Window:AddTab('Skin'),
    Cosmetic    = Window:AddTab('Cosmetic'),
    Char        = Window:AddTab('Char'),
    Farm        = Window:AddTab('Farm'),
    Account     = Window:AddTab('Account'),
    World       = Window:AddTab('World'),
    Perf        = Window:AddTab('Perf'),
    Server      = Window:AddTab('Server'),
    ['UI Settings'] = Window:AddTab('settings'),
}

-- ============================================================
-- UI SETTINGS
-- ============================================================
local Settings = Tabs['UI Settings']

local menu = Settings:AddLeftGroupbox('menu')
menu:AddLabel('menu bind'):AddKeyPicker('MenuKeybind', { Default = 'RightShift', NoUI = true, Text = 'menu keybind' })
Library.ToggleKeybind = Options.MenuKeybind
Library.MenuBindPickers = Library.MenuBindPickers or {}
table.insert(Library.MenuBindPickers, Options.MenuKeybind)

menu:AddToggle('menu_blur', {
    Text = 'blur effect', Default = true,
    Callback = function(v)
        Toggles.MenuBlurToggle = Toggles.MenuBlurToggle or { Value = v }
        Toggles.MenuBlurToggle.Value = v
        pcall(function() Library:UpdateMenuBlur() end)
    end,
})
menu:AddToggle('show_keybind_menu', {
    Text = 'show keybind menu', Default = true,
    Callback = function(v)
        if Library.KeybindOverlay and Library.KeybindOverlay.SetVisible then
            Library.KeybindOverlay:SetVisible(v)
        end
    end,
})
menu:AddButton('unload', function() Library:Unload() end)

local MobileBtn = {
    enabled = false,
    text = 'AurexaHub',
    width = 92,
    height = 24,
    transparency = 0,
    textsize = 14,
    use_custom_color = false,
    color = Color3.fromRGB(166, 93, 103),
}

local toggleGui = Instance.new('ScreenGui')
toggleGui.Name = 'aurexa_toggle'
toggleGui.ResetOnSpawn = false
toggleGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
toggleGui.DisplayOrder = 100000
pcall(function() if syn and syn.protect_gui then syn.protect_gui(toggleGui) end end)
if not pcall(function() toggleGui.Parent = (gethui and gethui()) or CoreGui end) then
    pcall(function() toggleGui.Parent = CoreGui end)
end
getgenv().aurexa_toggle_gui = toggleGui

local toggleBtn = Library:Create('TextButton', {
    Name = 'AurexaMobileToggle',
    Size = UDim2.fromOffset(MobileBtn.width, MobileBtn.height),
    Position = UDim2.fromOffset(12, 12),
    BackgroundColor3 = Library.MainColor,
    BorderColor3 = Library.OutlineColor,
    BorderSizePixel = 1,
    AutoButtonColor = false,
    Text = MobileBtn.text,
    TextColor3 = Library.FontColor,
    TextSize = MobileBtn.textsize,
    ZIndex = 5000,
    Parent = toggleGui,
})
Library:AddToRegistry(toggleBtn, { BackgroundColor3 = 'MainColor', BorderColor3 = 'OutlineColor', TextColor3 = 'FontColor' })

local toggleBar = Library:Create('Frame', {
    BackgroundColor3 = Library.AccentColor, BorderSizePixel = 0,
    Size = UDim2.new(1, 0, 0, 2), ZIndex = 5001, Parent = toggleBtn,
})
Library:AddToRegistry(toggleBar, { BackgroundColor3 = 'AccentColor' })

toggleBtn.MouseButton1Click:Connect(function() pcall(function() Library:Toggle() end) end)
pcall(function() Library:MakeDraggable(toggleBtn) end)

local function ApplyMobileBtn()
    toggleGui.Enabled = MobileBtn.enabled
    toggleBtn.Text = MobileBtn.text
    toggleBtn.TextSize = MobileBtn.textsize
    toggleBtn.Size = UDim2.fromOffset(MobileBtn.width, MobileBtn.height)
    toggleBtn.BackgroundTransparency = MobileBtn.transparency
    toggleBar.BackgroundTransparency = MobileBtn.transparency
    toggleBtn.TextTransparency = math.clamp(MobileBtn.transparency, 0, 0.9)

    if MobileBtn.use_custom_color then
        Library:RemoveFromRegistry(toggleBar)
        toggleBar.BackgroundColor3 = MobileBtn.color
        toggleBtn.BorderColor3 = MobileBtn.color
    else
        if not Library.RegistryMap[toggleBar] then
            Library:AddToRegistry(toggleBar, { BackgroundColor3 = 'AccentColor' })
        end
        toggleBar.BackgroundColor3 = Library.AccentColor
        toggleBtn.BorderColor3 = Library.OutlineColor
    end
end

local mobile = Settings:AddLeftGroupbox('mobile button')
mobile:AddToggle('mb_enabled', {
    Text = 'show button', Default = false,
    Callback = function(v) MobileBtn.enabled = v; ApplyMobileBtn() end,
})
mobile:AddInput('mb_text', {
    Text = 'button text', Default = MobileBtn.text, Placeholder = 'text...',
    Callback = function(v) MobileBtn.text = (v ~= '' and v) or 'AurexaHub'; ApplyMobileBtn() end,
})
mobile:AddSlider('mb_width', {
    Text = 'width', Default = MobileBtn.width, Min = 40, Max = 220, Rounding = 0, Suffix = 'px',
    Callback = function(v) MobileBtn.width = v; ApplyMobileBtn() end,
})
mobile:AddSlider('mb_height', {
    Text = 'height', Default = MobileBtn.height, Min = 16, Max = 80, Rounding = 0, Suffix = 'px',
    Callback = function(v) MobileBtn.height = v; ApplyMobileBtn() end,
})
mobile:AddSlider('mb_textsize', {
    Text = 'text size', Default = MobileBtn.textsize, Min = 8, Max = 32, Rounding = 0,
    Callback = function(v) MobileBtn.textsize = v; ApplyMobileBtn() end,
})
mobile:AddSlider('mb_transparency', {
    Text = 'transparency', Default = 0, Min = 0, Max = 1, Rounding = 2,
    Callback = function(v) MobileBtn.transparency = v; ApplyMobileBtn() end,
})
mobile:AddToggle('mb_custom_color', {
    Text = 'custom color', Default = false,
    Callback = function(v) MobileBtn.use_custom_color = v; ApplyMobileBtn() end,
}):AddColorPicker('mb_color', {
    Default = MobileBtn.color, Title = 'button color',
    Callback = function(c) MobileBtn.color = c; ApplyMobileBtn() end,
})
mobile:AddButton('reset position', function()
    toggleBtn.Position = UDim2.fromOffset(12, 12)
end)

local function clearQueue()
    if clearteleportqueue then clearteleportqueue()
    elseif clear_teleport_queue then clear_teleport_queue() end
end

local function queueLoader()
    if not queueonteleport then return end
    clearQueue()
    queueonteleport(string.format([[
        repeat task.wait() until game:IsLoaded()
        getgenv().silent_load = %s
        getgenv().auto_load_enable = true
        loadstring(game:HttpGet("%s", true))()
    ]], tostring(getgenv().silent_load), LOADER_URL))
end

local autoload = Settings:AddLeftGroupbox('auto load')
autoload:AddToggle('auto_load_enable', {
    Text = 'enable', Default = false,
    Callback = function(v)
        getgenv().auto_load_enable = v
        if v then
            queueLoader()
        else
            getgenv().silent_load = false
            if Toggles.silent_load_enable then Toggles.silent_load_enable:SetValue(false) end
            clearQueue()
        end
    end,
})
autoload:AddToggle('silent_load_enable', {
    Text = 'silent load', Default = false,
    Callback = function(v)
        if not getgenv().auto_load_enable then
            getgenv().silent_load = false
            return
        end
        getgenv().silent_load = v
        queueLoader()
    end,
})

Library.WatermarkAccentPart = 'Arsenal'
local WM_NAME = 'Aurexa Hub'
getgenv().aurexa_wm = getgenv().aurexa_wm or { ping = true, executor = false, fps = true, time = true }

task.spawn(function()
    local fps, execName = 60, nil
    local function getPing()
        local ok, v = pcall(function() return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue() end)
        return (ok and v) and math.floor(v + 0.5) or 0
    end
    local function getExecutor()
        if execName ~= nil then return execName end
        local fn = identifyexecutor or getexecutorname
        execName = ""
        if fn then
            local ok, name, ver = pcall(fn)
            if ok and name then execName = tostring(name) .. ((ver and tostring(ver) ~= "") and (" " .. tostring(ver)) or "") end
        end
        return execName
    end
    Library:GiveSignal(RunService.RenderStepped:Connect(function(dt)
        if dt and dt > 0 then fps = fps + ((1 / dt) - fps) * 0.1 end
    end))
    while task.wait(0.5) do
        if Library.Unloaded then break end
        if Library.Watermark and Library.Watermark.Visible then
            local wm, parts = getgenv().aurexa_wm, { WM_NAME }
            if wm.fps ~= false then parts[#parts + 1] = string.format("%d fps", math.floor(fps + 0.5)) end
            if wm.ping ~= false then parts[#parts + 1] = string.format("%d ms", getPing()) end
            if wm.executor then local ex = getExecutor(); if ex ~= "" then parts[#parts + 1] = ex end end
            if wm.time ~= false then parts[#parts + 1] = os.date("%X") end
            Library:SetWatermark(table.concat(parts, " | "))
        end
    end
end)

local wmbox = Settings:AddRightGroupbox('watermark')
for _, o in ipairs({
    { 'WatermarkFps',      'show fps',      'fps',      true  },
    { 'WatermarkPing',     'show ping',     'ping',     true  },
    { 'WatermarkTime',     'show time',     'time',     true  },
    { 'WatermarkExecutor', 'show executor', 'executor', false },
}) do
    wmbox:AddToggle(o[1], {
        Text = o[2], Default = o[4],
        Callback = function(v) getgenv().aurexa_wm[o[3]] = v end,
    })
end

local NConfig = { force_color = false, color = Color3.fromRGB(96, 132, 220), side = 'Bottom', alignment = 'Center', transparency = 0, x = 50, y = 90 }

local function ApplyNotifySettings()
    local Area = Library.NotificationArea
    if not Area then return end
    local AlignMap = { Left = Enum.HorizontalAlignment.Left, Center = Enum.HorizontalAlignment.Center, Right = Enum.HorizontalAlignment.Right }
    if NConfig.side == 'Top' then Area.AnchorPoint = Vector2.new(0.5, 0)
    elseif NConfig.side == 'Left' then Area.AnchorPoint = Vector2.new(0, 0.5)
    elseif NConfig.side == 'Right' then Area.AnchorPoint = Vector2.new(1, 0.5)
    else Area.AnchorPoint = Vector2.new(0.5, 1) end
    Area.Position = UDim2.fromScale(math.clamp(NConfig.x / 100, 0, 1), math.clamp(NConfig.y / 100, 0, 1))
    local Layout = Library.NotificationListLayout
    if Layout then
        Layout.HorizontalAlignment = AlignMap[NConfig.alignment] or Enum.HorizontalAlignment.Center
        Layout.VerticalAlignment = (NConfig.side == 'Top') and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom
    end
end

local function StyleNotification()
    local Area = Library.NotificationArea
    if not Area then return end
    for _, Outer in ipairs(Area:GetChildren()) do
        if Outer:IsA('GuiObject') and not Outer:GetAttribute('ElisiumStyled') then
            Outer:SetAttribute('ElisiumStyled', true)
            if NConfig.force_color then
                for _, Child in ipairs(Outer:GetDescendants()) do
                    if Child:IsA('Frame') then
                        local Reg = Library.RegistryMap[Child]
                        if Reg and Reg.Properties and Reg.Properties.BackgroundColor3 == 'AccentColor' then
                            Library:RemoveFromRegistry(Child)
                            Child.BackgroundColor3 = NConfig.color
                        end
                    end
                end
            end
            local Visible = 1 - math.clamp(NConfig.transparency / 100, 0, 1)
            if Visible < 1 then
                local function Fade(o)
                    if o:IsA('GuiObject') and o.BackgroundTransparency < 1 then
                        o.BackgroundTransparency = 1 - (1 - o.BackgroundTransparency) * Visible
                    end
                end
                Fade(Outer)
                for _, o in ipairs(Outer:GetDescendants()) do Fade(o) end
            end
        end
    end
end

local oldNotify = Library.Notify
function Library:Notify(...)
    if getgenv().silent_load then return end
    ApplyNotifySettings()
    oldNotify(self, ...)
    task.defer(StyleNotification)
end

local notifications = Settings:AddRightGroupbox('notifications')
notifications:AddToggle('notify_force_color', {
    Text = 'force color', Default = false,
    Callback = function(v) NConfig.force_color = v end,
}):AddColorPicker('notify_color', {
    Default = NConfig.color, Title = 'notification color',
    Callback = function(c) NConfig.color = c end,
})
notifications:AddSlider('notify_x', {
    Text = 'position x', Default = NConfig.x, Min = 0, Max = 100, Rounding = 0, Suffix = '%',
    Callback = function(v) NConfig.x = v; ApplyNotifySettings() end,
})
notifications:AddSlider('notify_y', {
    Text = 'position y', Default = NConfig.y, Min = 0, Max = 100, Rounding = 0, Suffix = '%',
    Callback = function(v) NConfig.y = v; ApplyNotifySettings() end,
})
notifications:AddSlider('notify_transparency', {
    Text = 'transparency', Default = 0, Min = 0, Max = 100, Rounding = 0, Suffix = '%',
    Callback = function(v) NConfig.transparency = v end,
})
notifications:AddDropdown('notify_alignment', {
    Text = 'alignment', Values = { 'Left', 'Center', 'Right' }, Default = NConfig.alignment,
    Callback = function(v) NConfig.alignment = v; ApplyNotifySettings() end,
})
notifications:AddDropdown('notify_side', {
    Text = 'position', Values = { 'Top', 'Bottom', 'Left', 'Right' }, Default = NConfig.side,
    Callback = function(v) NConfig.side = v; ApplyNotifySettings() end,
})
notifications:AddButton('send notification', function()
    Library:Notify('This is a test notification.', 5)
end)
ApplyNotifySettings()

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ 'MenuKeybind' })
ThemeManager:SetFolder('aurexa')
SaveManager:SetFolder('aurexa/configs')
SaveManager:BuildConfigSection(Settings)

local function detach(overlay)
    if not overlay or not Library.Overlays then return end
    for i = #Library.Overlays, 1, -1 do
        if Library.Overlays[i] == overlay then table.remove(Library.Overlays, i) end
    end
end
local function makeWidget(factory, cfg)
    local ok, overlay = pcall(factory, Library, cfg or { Visible = false })
    if not ok or type(overlay) ~= 'table' then return nil end
    detach(overlay)
    return overlay
end
local function setWidgetVisible(overlay, v)
    if not overlay then return end
    if overlay.SetVisible then pcall(function() overlay:SetVisible(v) end)
    elseif overlay.Outer then overlay.Outer.Visible = v; overlay.Visible = v end
    pcall(function() Library:UpdateOverlayGlow(overlay) end)
end

local RadarWidget    = makeWidget(Library.CreateRadarOverlay,         { Visible = false })
local PlayerWidget   = makeWidget(Library.CreatePlayerListOverlay,    { Visible = false, Position = UDim2.fromOffset(230, 40) })
local VelocityWidget = makeWidget(Library.CreateVelocityGraphOverlay, { Visible = false })
local KeybindWidget  = makeWidget(Library.CreateKeybindsOverlay,      { Visible = false })
local TargetWidget   = makeWidget(Library.CreateClosestPlayerOverlay, { Visible = false })
local AppearanceWidget
pcall(function()
    AppearanceWidget = ThemeManager:BuildAppearanceOverlay({ Visible = false })
    detach(AppearanceWidget)
end)

getgenv().aurexa_widgets = {
    Radar = RadarWidget, PlayerList = PlayerWidget, Velocity = VelocityWidget,
    Keybind = KeybindWidget, ClosestPlayer = TargetWidget, Appearance = AppearanceWidget,
    Watermark = Library.Watermark and { Outer = Library.Watermark } or nil,
}

local widgets = Settings:AddLeftGroupbox('widgets')
widgets:AddToggle('WidgetWatermark',     { Text = 'watermark',      Default = true,  Callback = function(v) pcall(function() Library:SetWatermarkVisibility(v) end) end })
widgets:AddToggle('WidgetAppearance',    { Text = 'appearance',     Default = true,  Callback = function(v) setWidgetVisible(AppearanceWidget, v) end })
widgets:AddToggle('WidgetRadar',         { Text = 'radar',          Default = false, Callback = function(v) setWidgetVisible(RadarWidget, v) end })
widgets:AddToggle('WidgetPlayerList',    { Text = 'player list',    Default = false, Callback = function(v) setWidgetVisible(PlayerWidget, v) end })
widgets:AddToggle('WidgetVelocity',      { Text = 'velocity',       Default = false, Callback = function(v) setWidgetVisible(VelocityWidget, v) end })
widgets:AddToggle('WidgetClosestPlayer', { Text = 'closest player', Default = false, Callback = function(v) setWidgetVisible(TargetWidget, v) end })

pcall(function() ThemeManager:LoadDefault() end)
pcall(function() Library:SetOverlayGlowColor(Library.AccentColor) end)
pcall(function() Library:SetWatermarkVisibility(Toggles.WidgetWatermark.Value) end)
setWidgetVisible(KeybindWidget, false)
setWidgetVisible(AppearanceWidget, Toggles.WidgetAppearance.Value)
ApplyMobileBtn()

Library:OnUnload(function()
    pcall(function() toggleGui:Destroy() end)
    getgenv().aurexa_widgets = nil
end)

-- =====================================================================
--  AIRFLOW COMPATIBILITY LAYER
--  The Arsenal script was written for the Airflow UI. This layer lets it
--  build its tabs / groupboxes / controls inside THIS gui instead.
--  (Everything above is untouched.)
-- =====================================================================
local Airflow = {}
Airflow.Theme = setmetatable({}, {
    __index = function(_, k)
        if k == "Accent" then return Library.AccentColor end
    end,
})
function Airflow:SetDefaultTheme() end

-- swallow-everything object, used for the old Settings tab (this gui has its own)
local sink
sink = setmetatable({}, { __index = function() return function() return sink end end })

local usedIds, idCount = {}, 0
local function newId(base)
    base = tostring(base or "item"):gsub("[^%w]", "")
    if base == "" then base = "item" end
    local id = "af_" .. base
    while usedIds[id] do
        idCount = idCount + 1
        id = "af_" .. base .. idCount
    end
    usedIds[id] = true
    return id
end

local function roundingOf(inc)
    if not inc or inc >= 1 then return 0 end
    local s = string.format("%.4f", inc):gsub("0+$", "")
    local dec = #(s:match("%.(%d*)") or "")
    return math.clamp(dec, 0, 3)
end

local function wrapGroupbox(gb)
    local o = {}

    -- run a callback; if it errors, tell the user instead of failing silently
    local function run(cb, ...)
        if not cb then return end
        local ok, err = pcall(cb, ...)
        if not ok then
            warn("[Aurexa] " .. tostring(err))
            pcall(function() Library:Notify("Error: " .. tostring(err):sub(1, 90), 6) end)
        end
    end

    function o:CreateToggle(opts)
        local id = newId(opts.Flag or opts.Name)
        local t = gb:AddToggle(id, {
            Text = opts.Name or "",
            Default = opts.CurrentValue and true or false,
            Tooltip = opts.Desc,
            Callback = function(v) run(opts.Callback, v) end,
        })
        return {
            Set = function(_, v) pcall(function() t:SetValue(v and true or false) end) end,
            Get = function() return t.Value end,
        }
    end

    function o:CreateSlider(opts)
        local id = newId(opts.Flag or opts.Name)
        local lo, hi = opts.Range[1], opts.Range[2]
        local def = math.clamp(tonumber(opts.CurrentValue) or lo, lo, hi)
        local s = gb:AddSlider(id, {
            Text = opts.Name or "", Default = def, Min = lo, Max = hi,
            Rounding = roundingOf(opts.Increment), Suffix = opts.Suffix or "",
            Callback = function(v) run(opts.Callback, v) end,
        })
        return { Set = function(_, v) pcall(function() s:SetValue(v) end) end }
    end

    function o:CreateDropdown(opts)
        local id = newId(opts.Flag or opts.Name)
        local vals = opts.Options or {}
        local def = opts.CurrentOption
        if type(def) == "table" then def = def[1] end
        if not table.find(vals, def) then def = vals[1] end
        local d = gb:AddDropdown(id, {
            Text = opts.Name or "", Values = vals, Default = def, Multi = false,
            Callback = function(v) run(opts.Callback, v) end,
        })
        return {
            Set = function(_, v) pcall(function() d:SetValue(v) end) end,
            SetValues = function(_, vals) pcall(function() d:SetValues(vals) end) end,
        }
    end

    function o:CreateColorPicker(opts)
        local id = newId(opts.Flag or opts.Name)
        gb:AddLabel(opts.Name or ""):AddColorPicker(id, {
            Default = opts.Color or Color3.new(1, 1, 1),
            Title = opts.Name or "",
            Callback = function(c) run(opts.Callback, c) end,
        })
    end

    function o:CreateButton(opts)
        gb:AddButton(opts.Name or "", function()
            run(opts.Callback)
        end)
    end

    function o:CreateParagraph(opts)
        local title = opts.Title and (tostring(opts.Title) .. ": ") or ""
        gb:AddLabel(title .. tostring(opts.Content or ""), true)
    end

    function o:CreateInput(opts)
        local id = newId(opts.Flag or opts.Name)
        gb:AddInput(id, {
            Text = opts.Name or "", Default = "", Placeholder = opts.Placeholder or "",
            Finished = true,
            Callback = function(v) run(opts.Callback, v) end,
        })
    end

    function o:CreateLabel(opts)
        gb:AddLabel(type(opts) == "table" and tostring(opts.Text or "") or tostring(opts))
    end

    function o:CreateDivider()
        pcall(function() gb:AddDivider() end)
    end

    return o
end

-- where each Arsenal tab / sub tab / groupbox lands in this gui
local ROUTE = {
    Visual   = "Visual",
    Cosmetic = "Cosmetic",
    Account  = "Account",
    Farm     = "Farm",
    Player   = { CHARACTER = "Char" },
    Combat   = { LEGIT = "Legit", RAGE = "Rage", SEMI = "Semi" },
    Misc     = { WORLD = "World", PERFORMANCE = "Perf", SERVER = "Server" },
}
local WEAPONS_GROUPS = { ["Gun Master"] = true, ["Weapon Info"] = true }

local function routeTab(tabName, subName, groupName)
    if tabName == "Weapon" then
        if subName == "VISUAL SKIN" then return Tabs.Skin end
        return WEAPONS_GROUPS[groupName] and Tabs.Weapons or Tabs.Guns
    end
    local r = ROUTE[tabName]
    if type(r) == "string" then return Tabs[r] end
    if type(r) == "table" then return Tabs[r[subName]] end
    return nil
end

local function makeTab(tabName, subName)
    local t = {}
    function t:CreateGroupbox(opts)
        if tabName == "Settings" then return sink end
        local el = routeTab(tabName, subName, opts.Name)
        if not el then return sink end
        local gb = (opts.Side == "Right") and el:AddRightGroupbox(opts.Name) or el:AddLeftGroupbox(opts.Name)
        return wrapGroupbox(gb)
    end
    function t:CreateSubTab(opts)
        return makeTab(tabName, opts and opts.Name)
    end
    function t:CreateConfigManager() end
    function t:CreateThemeManager() end
    return t
end

local autoloaded = false
local function loadConfigOnce()
    if autoloaded then return end
    autoloaded = true
    pcall(function() SaveManager:LoadAutoloadConfig() end)
end
task.delay(15, loadConfigOnce) -- fallback if nothing calls LoadAutoload

local AirWindow = {}
function AirWindow:CreateTab(opts)
    return makeTab(opts and opts.Name)
end
function AirWindow:Notify(o)
    pcall(function()
        local head = o.Title and (tostring(o.Title) .. ": ") or ""
        Library:Notify(head .. tostring(o.Content or ""), o.Duration or 4)
    end)
end
function AirWindow:LoadAutoload() loadConfigOnce() end
function AirWindow:Destroy()
    if Library.Unloaded then return end
    pcall(function() Library:Unload() end)
end

function Airflow:CreateWindow()
    return AirWindow
end

-- simple confirm dialog
function Airflow:Confirm(o)
    local gui = Instance.new("ScreenGui")
    gui.Name = "aurexa_confirm"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 100001
    if not pcall(function() gui.Parent = (gethui and gethui()) or CoreGui end) then
        pcall(function() gui.Parent = CoreGui end)
    end

    local frame = Instance.new("Frame")
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Position = UDim2.fromScale(0.5, 0.5)
    frame.Size = UDim2.fromOffset(280, 140)
    frame.BackgroundColor3 = Library.MainColor
    frame.BorderColor3 = Library.AccentColor
    frame.Parent = gui

    local function label(text, y, h, size)
        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.Position = UDim2.fromOffset(10, y)
        l.Size = UDim2.new(1, -20, 0, h)
        l.Text = text
        l.TextWrapped = true
        l.TextSize = size
        l.TextColor3 = Library.FontColor
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.TextYAlignment = Enum.TextYAlignment.Top
        l.Parent = frame
    end
    label(tostring(o.Title or "Confirm"), 8, 20, 16)
    label(tostring(o.Content or ""), 34, 60, 14)

    local function button(text, x, cb)
        local b = Instance.new("TextButton")
        b.Position = UDim2.new(x, x == 0 and 10 or -130, 1, -38)
        b.Size = UDim2.fromOffset(120, 28)
        b.BackgroundColor3 = Library.BackgroundColor
        b.BorderColor3 = Library.OutlineColor
        b.TextColor3 = Library.FontColor
        b.TextSize = 14
        b.Text = text
        b.Parent = frame
        b.MouseButton1Click:Connect(function()
            gui:Destroy()
            if cb then pcall(cb) end
        end)
    end
    button(tostring(o.CancelText or "Cancel"), 0, nil)
    button(tostring(o.ConfirmText or "OK"), 1, o.Callback)
end

-- =====================================================================
--  GUI TOGGLE BUTTON  (tap = hide/show the menu, drag = move it, stays on screen)
-- =====================================================================
do
    local BUTTON_IMAGE = "rbxassetid://130132682494072" -- change to any image id
    local BUTTON_SIZE  = 50                             -- change to resize

    local gui = Instance.new("ScreenGui")
    gui.Name = "aurexa_menu_button"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 100002
    pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
    if not pcall(function() gui.Parent = (gethui and gethui()) or CoreGui end) then
        pcall(function() gui.Parent = CoreGui end)
    end

    local button = Instance.new("ImageButton")
    button.Name = "MenuToggle"
    button.Image = BUTTON_IMAGE
    button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    button.BackgroundTransparency = 0.35
    button.BorderSizePixel = 0
    button.AutoButtonColor = false
    button.ScaleType = Enum.ScaleType.Fit
    button.AnchorPoint = Vector2.new(0, 0)
    button.Size = UDim2.fromOffset(BUTTON_SIZE, BUTTON_SIZE)
    button.Position = UDim2.new(1, -(BUTTON_SIZE + 95), 0.5, -BUTTON_SIZE / 2)
    button.ZIndex = 10
    button.Parent = gui

    local stroke = Instance.new("UIStroke")
    stroke.Color = Library.AccentColor
    stroke.Thickness = 1.5
    stroke.Parent = button

    local fallback = Instance.new("TextLabel")
    fallback.BackgroundTransparency = 1
    fallback.Size = UDim2.fromScale(1, 1)
    fallback.Text = "A"
    fallback.Font = Enum.Font.SourceSansBold
    fallback.TextSize = 22
    fallback.TextColor3 = Library.AccentColor
    fallback.Visible = false
    fallback.ZIndex = 11
    fallback.Parent = button
    task.spawn(function()
        local t0 = os.clock()
        while not button.IsLoaded and os.clock() - t0 < 4 do task.wait(0.2) end
        if not button.IsLoaded then fallback.Visible = true end
    end)

    local function buttonPos()
        local scr, p = gui.AbsoluteSize, button.Position
        return Vector2.new(p.X.Scale * scr.X + p.X.Offset, p.Y.Scale * scr.Y + p.Y.Offset)
    end
    local function clamp(pos)
        local scr = gui.AbsoluteSize
        return UDim2.fromOffset(
            math.clamp(pos.X, 0, math.max(0, scr.X - BUTTON_SIZE)),
            math.clamp(pos.Y, 0, math.max(0, scr.Y - BUTTON_SIZE))
        )
    end
    button.Position = clamp(buttonPos())
    gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        button.Position = clamp(buttonPos())
    end)

    local dragInput, startPos, startMouse, moved = nil, nil, nil, false
    local lastToggle = 0
    local function busy(i) return i ~= nil and i.UserInputState ~= Enum.UserInputState.End end

    button.InputBegan:Connect(function(input)
        if (input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1) and not busy(dragInput) then
            dragInput = input
            startPos = buttonPos()
            startMouse = Vector2.new(input.Position.X, input.Position.Y)
            moved = false
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if not dragInput then return end
        local same = input == dragInput
            or (dragInput.UserInputType == Enum.UserInputType.MouseButton1
                and input.UserInputType == Enum.UserInputType.MouseMovement
                and UIS.MouseEnabled)
        if not same then return end
        local delta = Vector2.new(input.Position.X, input.Position.Y) - startMouse
        if delta.Magnitude > 8 then moved = true end
        if moved then button.Position = clamp(startPos + delta) end
    end)
    UIS.InputEnded:Connect(function(input)
        if input ~= dragInput then return end
        dragInput = nil
        if not moved and os.clock() - lastToggle > 0.3 then
            lastToggle = os.clock()
            pcall(function() Library:Toggle() end)
        end
    end)

    Library:OnUnload(function() pcall(function() gui:Destroy() end) end)
end

-- turning this gui off also turns the Arsenal features off
Library:OnUnload(function()
    if _G.__ARHUB_CLEAN then pcall(_G.__ARHUB_CLEAN) end
end)

return Airflow

end)()

--------------------------------------------------------------------------------
-- ARSENAL FEATURES  (built inside the Aurexa GUI above; Home + old Settings removed)
--------------------------------------------------------------------------------
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local lp = Players.LocalPlayer
local camera = workspace.CurrentCamera

if _G.__ARHUB_CLEAN then
	pcall(_G.__ARHUB_CLEAN)
end
local GEN = (_G.__ARHUB or 0) + 1
_G.__ARHUB = GEN

local HAS_DRAW = (typeof(Drawing) == "table") or (type(Drawing) == "userdata")

local H = {}
local CFG = {}
local STAT = { fps = 0, ping = 0 }

local CLEAN = {}
local CONNS = {}
local function onUnload(fn) CLEAN[#CLEAN + 1] = fn end
local function track(c) CONNS[#CONNS + 1] = c return c end
local function running() return _G.__ARHUB == GEN end

local function bindFrame(name, priority, fn)
	local key = "ARHub_" .. name
	pcall(function() RunService:UnbindFromRenderStep(key) end)
	RunService:BindToRenderStep(key, priority, function(dt)
		if _G.__ARHUB ~= GEN then
			pcall(function() RunService:UnbindFromRenderStep(key) end)
			return
		end
		local ok, err = pcall(fn, dt)
		if not ok then warn("[ARHub:" .. name .. "] " .. tostring(err)) end
	end)
	onUnload(function() pcall(function() RunService:UnbindFromRenderStep(key) end) end)
end

local function loop(interval, fn, name)
	task.spawn(function()
		while running() do
			local ok, err = pcall(fn)
			if not ok then warn("[ARHub:" .. tostring(name or "loop") .. "] " .. tostring(err)) end
			task.wait(interval)
		end
	end)
end

local function pick(v)
	if type(v) == "table" then return v[1] end
	return v
end

local guiParent
pcall(function() guiParent = gethui and gethui() end)
guiParent = guiParent or lp:WaitForChild("PlayerGui")

-- drawing pool
local pool = {}
local dummy = setmetatable({}, {
	__newindex = function() end,
	__index = function() return function() end end,
})

local function make(kind, props)
	if not HAS_DRAW then return dummy end
	local ok, obj = pcall(Drawing.new, kind)
	if not ok or not obj then return dummy end
	obj.Visible = false
	for k, v in pairs(props or {}) do pcall(function() obj[k] = v end) end
	pool[#pool + 1] = obj
	return obj
end

local function kill(obj)
	if obj and obj ~= dummy then pcall(function() obj:Remove() end) end
end

onUnload(function()
	for _, o in ipairs(pool) do kill(o) end
	pool = {}
end)

H.make, H.kill = make, kill

-- game data (Arsenal): Status / NRPBS / ScoreFolder / wkspc
local function pv(p, folder, child, fallback)
	local f = p:FindFirstChild(folder)
	if not f then return fallback end
	local v = f:FindFirstChild(child)
	if not v then return fallback end
	local ok, value = pcall(function() return v.Value end)
	if not ok then return fallback end
	return value
end

local function levelOf(p) return tonumber(pv(p, "Status", "Level", 0)) or 0 end

local function hpOf(p, hum)
	local v = tonumber(pv(p, "NRPBS", "Health", nil))
	if v then return v end
	return hum and hum.Health or 0
end

local function maxHpOf(p, hum)
	local v = tonumber(pv(p, "NRPBS", "MaxHealth", nil))
	if v and v > 0 then return v end
	return hum and hum.MaxHealth or 100
end

local LevelsFolder = RS:FindFirstChild("Levels")
local function weaponForLevel(lvl)
	if lvl <= 0 then return "" end
	if not LevelsFolder or not LevelsFolder.Parent then
		LevelsFolder = RS:FindFirstChild("Levels")
	end
	local v = LevelsFolder and LevelsFolder:FindFirstChild(tostring(lvl))
	return v and tostring(v.Value) or ""
end

local function toolOf(p)
	local v = pv(p, "NRPBS", "EquippedTool", "")
	return v and tostring(v) or ""
end

local function weaponOf(p)
	local v = toolOf(p)
	if v ~= "" then return v end
	return weaponForLevel(levelOf(p))
end

local function aliveChar(p)
	local char = p.Character
	if not char or not char.Parent then return nil end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return nil end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return nil end
	if pv(p, "Status", "Alive", true) == false then return nil end
	if hpOf(p, hum) <= 0 then return nil end
	return char, hum, root
end

local function statusTeam(p) return tostring(pv(p, "Status", "Team", "")) end

local function ffaFlag()
	local w = RS:FindFirstChild("wkspc")
	local f = w and w:FindFirstChild("FFA")
	if f and f:IsA("BoolValue") then return f.Value end
	return true
end

local function teamGame(mode)
	if mode == "TeamMatch" then return true end
	if mode == "FreeForAll-FFA" then return false end
	return not ffaFlag()
end

local function isMate(p, mode)
	if not teamGame(mode) then return false end
	local mine, theirs = statusTeam(lp), statusTeam(p)
	if mine == "" or theirs == "" then return false end
	return mine == theirs
end

H.pv, H.levelOf, H.hpOf, H.maxHpOf = pv, levelOf, hpOf, maxHpOf
H.toolOf, H.weaponOf, H.weaponForLevel = toolOf, weaponOf, weaponForLevel
H.aliveChar, H.statusTeam, H.ffaFlag, H.teamGame, H.isMate = aliveChar, statusTeam, ffaFlag, teamGame, isMate

local function myRoot()
	local c = lp.Character
	return c and c:FindFirstChild("HumanoidRootPart")
end
local function myHum()
	local c = lp.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end
H.myRoot, H.myHum = myRoot, myHum

-- line of sight (wall check)
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true

local ghosts, ghostMap = {}, nil
local function scanGhosts()
	local map = workspace:FindFirstChild("Map")
	if not map then ghosts = {} ghostMap = nil return end
	local list = {}
	for _, c in ipairs(map:GetDescendants()) do
		if c:IsA("BasePart") and c.Transparency >= 1 and not c.CanCollide then
			list[#list + 1] = c
		end
	end
	ghosts, ghostMap = list, map
end

local function refreshFilter()
	local list = {}
	for _, name in ipairs({ "Ray_Ignore", "Debris", "debris", "Sounds", "Destructable" }) do
		local f = workspace:FindFirstChild(name)
		if f then list[#list + 1] = f end
	end
	local map = workspace:FindFirstChild("Map")
	if map then
		local clips = map:FindFirstChild("Clips")
		if clips then list[#list + 1] = clips end
	end
	for _, part in ipairs(ghosts) do
		if part.Parent then list[#list + 1] = part end
	end
	for _, c in ipairs(workspace:GetChildren()) do
		if c.Name:sub(1, 6) == "HWRAP_" then list[#list + 1] = c end
	end
	for _, p in ipairs(Players:GetPlayers()) do
		if p.Character then list[#list + 1] = p.Character end
	end
	local cam = workspace.CurrentCamera
	if cam then
		local arms = cam:FindFirstChild("Arms")
		if arms then list[#list + 1] = arms end
	end
	rayParams.FilterDescendantsInstances = list
end

loop(1, function()
	local map = workspace:FindFirstChild("Map")
	if map ~= ghostMap then scanGhosts() end
	refreshFilter()
end, "filter")

local function visible(worldPos)
	local cam = workspace.CurrentCamera
	if not cam then return true end
	local origin = cam.CFrame.Position
	return workspace:Raycast(origin, worldPos - origin, rayParams) == nil
end
H.visible = visible

-- click / fire
local VIM
pcall(function() VIM = game:GetService("VirtualInputManager") end)

local clickHow = "none"
if type(mouse1click) == "function" then clickHow = "mouse1click"
elseif type(mouse1press) == "function" and type(mouse1release) == "function" then clickHow = "mouse1press"
elseif VIM then clickHow = "VirtualInputManager" end
H.clickHow = clickHow

local function vimButton(down)
	if not VIM then return false end
	local vp = workspace.CurrentCamera.ViewportSize
	return (pcall(function()
		VIM:SendMouseButtonEvent(math.floor(vp.X / 2), math.floor(vp.Y / 2), 0, down, game, 0)
	end))
end

local holding = false
function H.fireDown()
	if holding then return end
	if type(mouse1press) == "function" then
		pcall(mouse1press) holding = true
	elseif vimButton(true) then
		holding = true
	elseif type(mouse1click) == "function" then
		pcall(mouse1click)
	end
end
function H.fireUp()
	if not holding then return end
	holding = false
	if type(mouse1release) == "function" then
		pcall(mouse1release)
	else
		vimButton(false)
	end
end
function H.fireTap()
	if type(mouse1click) == "function" then
		pcall(mouse1click)
	elseif type(mouse1press) == "function" and type(mouse1release) == "function" then
		pcall(mouse1press) task.wait(0.02) pcall(mouse1release)
	elseif VIM then
		vimButton(true) task.wait(0.02) vimButton(false)
	end
end
onUnload(function() H.fireUp() end)

local ACCENT = Color3.fromHSV(0, 0, 1)

-- floating buttons removed: this stand-in has no GUI, it only keeps the ON/OFF state
function H.floatButton(title, pos)
	local obj = { on = false }
	function obj.setActive(on) obj.on = on and true or false end
	function obj.setText() end
	function obj.setVisible() end
	function obj.reset() end
	H.buttons = H.buttons or {}
	H.buttons[#H.buttons + 1] = obj
	return obj
end

function H.switch(title, pos, tbl, key, onChange)
	local btn = H.floatButton(title, pos)
	local sw = { btn = btn, tog = nil, busy = false }
	function sw.set(v, fromMenu)
		if sw.busy then return end
		sw.busy = true
		tbl[key] = v and true or false
		if onChange then pcall(onChange, tbl[key]) end
		btn.setActive(tbl[key])
		if not fromMenu and sw.tog then
			pcall(function() sw.tog:Set(tbl[key]) end)
		end
		sw.busy = false
	end
	btn.onTap = function() sw.set(not tbl[key], false) end
	return sw
end

-- window + tabs (Home and Settings are not used; the Aurexa GUI has its own)
local Window = Airflow:CreateWindow({})

local function notify(title, content, kind, dur)
	pcall(function()
		Window:Notify({ Title = title, Content = content, Type = kind or "Info", Duration = dur or 4 })
	end)
end
H.notify = notify

local function mkTab(name, icon)
	local ok, tab = pcall(function() return Window:CreateTab({ Name = name, Icon = icon }) end)
	if ok and tab then return tab end
	return Window:CreateTab({ Name = name })
end

local Tabs = {
	Visual = mkTab("Visual", "eye"),
	Combat = mkTab("Combat", "crosshair"),
	Weapon = mkTab("Weapon", "zap"),
	Cosmetic = mkTab("Cosmetic", "palette"),
	Player = mkTab("Player", "user"),
	Farm = mkTab("Farm", "bot"),
	Account = mkTab("Account", "wallet"),
	Misc = mkTab("Misc", "layers"),
}

function H.subTab(tab, name, icon)
	local st = tab:CreateSubTab({ Name = name, Icon = icon })
	return st
end

function H.setAccent(c)
	if typeof(c) ~= "Color3" then return end
	ACCENT = c
	for _, b in ipairs(H.buttons or {}) do
		pcall(function() b.setActive(b.on and true or false) end)
	end
	for _, fn in ipairs(H.accentHooks or {}) do pcall(fn, c) end
end
function H.onAccent(fn)
	H.accentHooks = H.accentHooks or {}
	H.accentHooks[#H.accentHooks + 1] = fn
	pcall(fn, ACCENT)
end
do
	local function readAccent()
		local ok, c = pcall(function() return Airflow.Theme and Airflow.Theme.Accent end)
		if ok and typeof(c) == "Color3" then return c end
	end
	local last = readAccent()
	if last then H.setAccent(last) end
	loop(0.5, function()
		local c = readAccent()
		if c and (not last or c ~= last) then
			last = c
			H.setAccent(c)
		end
	end, "accentsync")
end

function H.gate(title, pos, tbl, keys, after)
	local G = { on = true, button = true, U = {} }
	for _, k in ipairs(keys) do G.U[k] = tbl[k] and true or false end
	function G.sync()
		for _, k in ipairs(keys) do tbl[k] = (G.on and G.U[k]) and true or false end
		if after then pcall(after, G.on) end
	end
	G.sw = H.switch(title, pos, G, "on", G.sync)
	G.sw.btn.setVisible(G.button)
	return G
end

local function flagOf(prefix, name)
	return ((prefix .. name):gsub("[^%w]", ""))
end

local function box(tab, name, side)
	local gb = tab:CreateGroupbox({ Name = name, Side = side })
	local w = { gb = gb }
	function w.toggle(label, desc, tbl, key, cb)
		return gb:CreateToggle({
			Name = label, Desc = desc, Flag = flagOf(name, label), CurrentValue = tbl[key],
			Callback = function(v) tbl[key] = v if cb then cb(v) end end,
		})
	end
	function w.slider(label, lo, hi, inc, suffix, tbl, key, cb)
		return gb:CreateSlider({
			Name = label, Range = { lo, hi }, Increment = inc, Suffix = suffix or "",
			Flag = flagOf(name, label), CurrentValue = tbl[key],
			Callback = function(v) tbl[key] = v if cb then cb(v) end end,
		})
	end
	function w.drop(label, opts, tbl, key, cb, desc)
		return gb:CreateDropdown({
			Name = label, Desc = desc, Options = opts, CurrentOption = tbl[key],
			Flag = flagOf(name, label),
			Callback = function(v) tbl[key] = pick(v) if cb then cb(pick(v)) end end,
		})
	end
	function w.color(label, tbl, key, cb)
		return gb:CreateColorPicker({
			Name = label, Color = tbl[key], Flag = flagOf(name, label),
			Callback = function(c) tbl[key] = c if cb then cb(c) end end,
		})
	end
	function w.button(label, icon, cb, style)
		return gb:CreateButton({ Name = label, Icon = icon, Style = style, Callback = cb })
	end
	function w.info(title, text)
		return gb:CreateParagraph({ Title = title, Content = text })
	end
	return w
end

--------------------------------------------------------------------------------
-- VISUAL : ESP
--------------------------------------------------------------------------------
do
local ELEMENTS = { "Box", "Line", "Name", "Health", "Kill", "Level", "Weapon", "Skeleton", "Distance", "Highlight" }
local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new(0, 0, 0)

local V = {
	active = false, mode = "AutoDetect", position = "Bottom", lineX = 0, lineY = 0, maxDist = 1500, teamCheck = true,
	textSize = 14, lineThick = 1, boxThick = 1, boxStyle = "Corner",
	boxFill = false, fillColor = Color3.fromRGB(255, 59, 127), fillTrans = 75,

	headCircle = false, headSize = 6, headColor = Color3.fromRGB(255, 255, 255),
	offscreen = true, arrowSize = 12, arrowPov = 170,
	arrowEnemy = Color3.fromRGB(255, 72, 88), arrowTeam = Color3.fromRGB(80, 190, 255),

	visCheck = true, outline = true,
	selTeam = false, selEnemy = true,

	el = {
		Box = true, Line = false, Name = true, Health = true, Kill = false,
		Level = false, Weapon = false, Skeleton = false, Distance = true, Highlight = false,
	},

	hpJar = false, ammoBox = false,
	hpCol = { Name = Color3.fromRGB(80, 255, 120), Distance = Color3.fromRGB(200, 200, 200), Highlight = Color3.fromRGB(80, 255, 120) },
	ammoCol = { Name = Color3.fromRGB(255, 210, 60), Distance = Color3.fromRGB(200, 200, 200), Highlight = Color3.fromRGB(255, 210, 60) },

	debug = false, debugScale = 100, debugTrans = 20,
	debugBorder = Color3.fromRGB(255, 59, 127), debugText = Color3.fromRGB(245, 245, 247),

	enemy = {
		Box = Color3.fromRGB(255, 72, 88), Line = Color3.fromRGB(255, 72, 88),
		Name = Color3.fromRGB(255, 255, 255), Health = Color3.fromRGB(90, 220, 120),
		Kill = Color3.fromRGB(255, 200, 70), Level = Color3.fromRGB(120, 200, 255),
		Weapon = Color3.fromRGB(230, 230, 230), Skeleton = Color3.fromRGB(255, 72, 88),
		Distance = Color3.fromRGB(200, 200, 200), Highlight = Color3.fromRGB(255, 72, 88),
	},
	team = {
		Box = Color3.fromRGB(80, 190, 255), Line = Color3.fromRGB(80, 190, 255),
		Name = Color3.fromRGB(255, 255, 255), Health = Color3.fromRGB(90, 220, 120),
		Kill = Color3.fromRGB(255, 200, 70), Level = Color3.fromRGB(120, 200, 255),
		Weapon = Color3.fromRGB(230, 230, 230), Skeleton = Color3.fromRGB(80, 190, 255),
		Distance = Color3.fromRGB(200, 200, 200), Highlight = Color3.fromRGB(80, 190, 255),
	},
}
CFG.v = V
local VS = { players = 0, drawn = 0, hpJars = 0, ammoBoxes = 0 }

local hlFolder = Instance.new("Folder")
hlFolder.Name = "ARHub_HL"
hlFolder.Parent = guiParent
onUnload(function() pcall(function() hlFolder:Destroy() end) end)

local BONES = {
	{ "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
	{ "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
	{ "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
	{ "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
	{ "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
}
local TEXT_ORDER = { "Name", "Level", "Weapon", "Kill", "Distance" }

local sets, highlights, visCache = {}, {}, {}

local function newSet()
	local s = { lines = {}, shadow = {}, bone = {}, t = {} }
	for i = 1, 12 do
		s.shadow[i] = make("Line", { Thickness = 3, Color = BLACK, Transparency = 0.55 })
	end
	for i = 1, 12 do s.lines[i] = make("Line", { Thickness = 1 }) end
	for i = 1, #BONES do s.bone[i] = make("Line", { Thickness = 1 }) end
	s.fill = make("Square", { Filled = true, Transparency = 0.25 })
	s.tracerSh = make("Line", { Thickness = 3, Color = BLACK, Transparency = 0.5 })
	s.tracer = make("Line", { Thickness = 1 })
	s.hpBg = make("Square", { Filled = true, Color = Color3.fromRGB(8, 8, 10), Transparency = 0.8 })
	s.hp = make("Square", { Filled = true })
	s.hpTxt = make("Text", { Center = true, Outline = true, Font = 2, Size = 11 })
	s.headSh = make("Circle", { Filled = false, NumSides = 20, Thickness = 3, Color = BLACK, Transparency = 0.5 })
	s.head = make("Circle", { Filled = false, NumSides = 20, Thickness = 1 })
	s.arrow = make("Triangle", { Filled = true, Thickness = 1, Transparency = 0.8 })
	for _, k in ipairs(TEXT_ORDER) do
		s.t[k] = make("Text", { Center = true, Outline = true, Font = 2, Size = 14 })
	end
	return s
end

local function hideList(list)
	for _, o in ipairs(list) do o.Visible = false end
end

local function hideSet(s)
	hideList(s.lines) hideList(s.shadow) hideList(s.bone)
	s.fill.Visible = false s.tracer.Visible = false s.tracerSh.Visible = false
	s.hpBg.Visible = false s.hp.Visible = false s.hpTxt.Visible = false
	s.head.Visible = false s.headSh.Visible = false
	s.arrow.Visible = false
	for _, o in pairs(s.t) do o.Visible = false end
end

local function removeSet(p)
	local s = sets[p]
	if s then
		for _, o in ipairs(s.lines) do kill(o) end
		for _, o in ipairs(s.shadow) do kill(o) end
		for _, o in ipairs(s.bone) do kill(o) end
		kill(s.fill) kill(s.tracer) kill(s.tracerSh) kill(s.hpBg) kill(s.hp) kill(s.hpTxt)
		kill(s.head) kill(s.headSh) kill(s.arrow)
		for _, o in pairs(s.t) do kill(o) end
		sets[p] = nil
	end
	local h = highlights[p]
	if h then pcall(function() h:Destroy() end) highlights[p] = nil end
	visCache[p] = nil
end

local function setHighlight(p, char, color)
	local h = highlights[p]
	if not color then
		if h then h.Enabled = false h.Adornee = nil end
		return
	end
	if not h or not h.Parent then
		h = Instance.new("Highlight")
		h.FillTransparency = 0.55
		h.OutlineTransparency = 0
		h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		h.Parent = hlFolder
		highlights[p] = h
	end
	h.Adornee = char
	h.FillColor = color
	h.OutlineColor = color
	h.Enabled = true
end

local function seg(line, sh, a, b, color, thick)
	if V.outline then
		sh.From = a sh.To = b sh.Thickness = thick + 2 sh.Visible = true
	else
		sh.Visible = false
	end
	line.From = a line.To = b line.Color = color line.Thickness = thick line.Visible = true
end

local EDGES3D = {
	{ 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 1 }, { 5, 6 }, { 6, 7 }, { 7, 8 }, { 8, 5 },
	{ 1, 5 }, { 2, 6 }, { 3, 7 }, { 4, 8 },
}
local SIGNS = {
	{ -1, -1, -1 }, { 1, -1, -1 }, { 1, -1, 1 }, { -1, -1, 1 },
	{ -1, 1, -1 }, { 1, 1, -1 }, { 1, 1, 1 }, { -1, 1, 1 },
}

local function drawBox(s, style, minX, minY, w, h, root, color, thick)
	hideList(s.lines) hideList(s.shadow)
	local L, SH = s.lines, s.shadow
	if style == "3D" then
		local cf = root.CFrame
		local pts = {}
		for i, sg in ipairs(SIGNS) do
			local wp = (cf * CFrame.new(sg[1] * 1.4, sg[2] * 2.9, sg[3] * 1.0)).Position
			local sp = camera:WorldToViewportPoint(wp)
			if sp.Z <= 0 then return end
			pts[i] = Vector2.new(sp.X, sp.Y)
		end
		for i, e in ipairs(EDGES3D) do seg(L[i], SH[i], pts[e[1]], pts[e[2]], color, thick) end
		return
	end
	local tl, tr = Vector2.new(minX, minY), Vector2.new(minX + w, minY)
	local br, bl = Vector2.new(minX + w, minY + h), Vector2.new(minX, minY + h)
	if style == "2D" then
		seg(L[1], SH[1], tl, tr, color, thick)
		seg(L[2], SH[2], tr, br, color, thick)
		seg(L[3], SH[3], br, bl, color, thick)
		seg(L[4], SH[4], bl, tl, color, thick)
	else
		local c = math.min(w, h) * 0.28
		local dx, dy = Vector2.new(c, 0), Vector2.new(0, c)
		seg(L[1], SH[1], tl, tl + dx, color, thick)
		seg(L[2], SH[2], tl, tl + dy, color, thick)
		seg(L[3], SH[3], tr, tr - dx, color, thick)
		seg(L[4], SH[4], tr, tr + dy, color, thick)
		seg(L[5], SH[5], br, br - dx, color, thick)
		seg(L[6], SH[6], br, br - dy, color, thick)
		seg(L[7], SH[7], bl, bl + dx, color, thick)
		seg(L[8], SH[8], bl, bl - dy, color, thick)
	end
end

local function projBounds(char, root)
	local head = char:FindFirstChild("Head")
	local topPos = head and (head.Position + Vector3.new(0, 0.95, 0))
		or (root.Position + Vector3.new(0, 3, 0))
	local lf, rf = char:FindFirstChild("LeftFoot"), char:FindFirstChild("RightFoot")
	local low = lf or rf
	if lf and rf then low = (lf.Position.Y <= rf.Position.Y) and lf or rf end
	local botPos = low and (low.Position - Vector3.new(0, low.Size.Y / 2, 0))
		or (root.Position - Vector3.new(0, 3, 0))
	local sTop = camera:WorldToViewportPoint(topPos)
	local sBot = camera:WorldToViewportPoint(botPos)
	if sTop.Z <= 0 or sBot.Z <= 0 then return nil end
	local h = math.max(math.abs(sBot.Y - sTop.Y), 4)
	local w = h * 0.52
	local cx = (sTop.X + sBot.X) / 2
	return cx - w / 2, math.min(sTop.Y, sBot.Y), w, h
end

local function hpColor(frac, full)
	local red, yellow = Color3.fromRGB(235, 70, 60), Color3.fromRGB(245, 205, 70)
	if frac < 0.5 then return red:Lerp(yellow, frac * 2) end
	return yellow:Lerp(full, (frac - 0.5) * 2)
end

local function drawArrow(s, root, color, vp)
	if not V.offscreen then s.arrow.Visible = false return end
	local mid = Vector2.new(vp.X / 2, vp.Y / 2)
	local rel = camera.CFrame:PointToObjectSpace(root.Position)
	local dir = Vector2.new(rel.X, -rel.Z)
	if dir.Magnitude < 0.01 then s.arrow.Visible = false return end
	dir = dir.Unit
	local r = math.min(V.arrowPov, math.min(vp.X, vp.Y) * 0.48)
	local pos = mid + Vector2.new(dir.X, -dir.Y) * r
	local d = Vector2.new(dir.X, -dir.Y)
	local side = Vector2.new(-d.Y, d.X)
	local k = V.arrowSize / 12
	s.arrow.PointA = pos + d * (11 * k)
	s.arrow.PointB = pos - d * (7 * k) + side * (8 * k)
	s.arrow.PointC = pos - d * (7 * k) - side * (8 * k)
	s.arrow.Color = color
	s.arrow.Visible = true
end

local function textWidth(o, str, ts)
	o.Size = ts
	o.Text = str
	local okb, tb = pcall(function() return o.TextBounds end)
	return (okb and typeof(tb) == "Vector2" and tb.X > 0) and tb.X or (#str * ts * 0.52)
end

local function renderPlayer(p, camPos, vp, now)
	local s = sets[p]
	if not s then s = newSet() sets[p] = s end

	local char, hum, root = aliveChar(p)
	if not char then hideSet(s) setHighlight(p, nil, nil) return false end

	local mate = isMate(p, V.mode)
	if mate and (V.teamCheck or not V.selTeam) then hideSet(s) setHighlight(p, nil, nil) return false end
	if (not mate) and not V.selEnemy then hideSet(s) setHighlight(p, nil, nil) return false end

	local dist = (camPos - root.Position).Magnitude
	if dist > V.maxDist then hideSet(s) setHighlight(p, nil, nil) return false end

	local pal = mate and V.team or V.enemy
	local el = V.el

	if el.Highlight then setHighlight(p, char, pal.Highlight) else setHighlight(p, nil, nil) end

	local vc = visCache[p]
	if not vc then vc = { t = 0, v = true } visCache[p] = vc end
	if V.visCheck and now - vc.t > 0.12 then
		vc.t = now
		local head = char:FindFirstChild("Head") or root
		vc.v = visible(head.Position)
	elseif not V.visCheck then
		vc.v = true
	end
	local function tint(c)
		if vc.v then return c end
		return c:Lerp(BLACK, 0.5)
	end

	local minX, minY, w, h = projBounds(char, root)
	if not minX then
		hideSet(s)
		drawArrow(s, root, mate and V.arrowTeam or V.arrowEnemy, vp)
		return false
	end
	s.arrow.Visible = false
	local maxY = minY + h
	local cx = minX + w / 2
	local ts = V.textSize
	local lineH = ts + 2
	local nameTop = minY - lineH - 4
	local lvl = el.Level and levelOf(p) or 0
	local hasTopText = el.Name or lvl > 0

	if el.Box then
		drawBox(s, V.boxStyle, minX, minY, w, h, root, tint(pal.Box), V.boxThick)
	else
		hideList(s.lines) hideList(s.shadow)
	end
	if V.boxFill and V.boxStyle ~= "3D" then
		s.fill.Position = Vector2.new(minX, minY)
		s.fill.Size = Vector2.new(w, h)
		s.fill.Color = V.fillColor
		s.fill.Transparency = math.clamp(1 - V.fillTrans / 100, 0, 1)
		s.fill.Visible = true
	else
		s.fill.Visible = false
	end

	if el.Line then
		local o, target
		if V.position == "Center" then
			o = Vector2.new(vp.X / 2, vp.Y / 2)
			target = Vector2.new(cx, minY + h / 2)
		elseif V.position == "Custom" then
			o = Vector2.new(vp.X / 2 + vp.X * V.lineX / 100, vp.Y / 2 + vp.Y * V.lineY / 100)
			target = Vector2.new(cx, minY + h / 2)
		elseif V.position == "Top" then
			o = Vector2.new(vp.X / 2, 0)
			target = Vector2.new(cx, hasTopText and (nameTop - 2) or minY)
		else
			o = Vector2.new(vp.X / 2, vp.Y)
			target = Vector2.new(cx, maxY)
		end
		if V.outline then
			s.tracerSh.From = o s.tracerSh.To = target
			s.tracerSh.Thickness = V.lineThick + 2 s.tracerSh.Visible = true
		else
			s.tracerSh.Visible = false
		end
		s.tracer.From = o s.tracer.To = target
		s.tracer.Color = tint(pal.Line) s.tracer.Thickness = V.lineThick s.tracer.Visible = true
	else
		s.tracer.Visible = false s.tracerSh.Visible = false
	end

	local hpNow = hpOf(p, hum)
	local frac = math.clamp(hpNow / math.max(maxHpOf(p, hum), 1), 0, 1)
	if el.Health then
		local bx = minX - 7
		s.hpBg.Position = Vector2.new(bx - 1, minY - 1)
		s.hpBg.Size = Vector2.new(5, h + 2)
		s.hpBg.Visible = true
		s.hp.Position = Vector2.new(bx, minY + h * (1 - frac))
		s.hp.Size = Vector2.new(3, h * frac)
		s.hp.Color = hpColor(frac, pal.Health)
		s.hp.Visible = true
		s.hpTxt.Size = math.max(9, V.textSize - 4)
		s.hpTxt.Text = tostring(math.floor(hpNow))
		s.hpTxt.Color = hpColor(frac, pal.Health)
		s.hpTxt.Position = Vector2.new(bx - 10, minY + h * (1 - frac) - 5)
		s.hpTxt.Visible = true
	else
		s.hpBg.Visible = false s.hp.Visible = false s.hpTxt.Visible = false
	end

	if el.Skeleton then
		for i, bone in ipairs(BONES) do
			local line = s.bone[i]
			local a, b = char:FindFirstChild(bone[1]), char:FindFirstChild(bone[2])
			if a and b then
				local pa, pb = camera:WorldToViewportPoint(a.Position), camera:WorldToViewportPoint(b.Position)
				if pa.Z > 0 and pb.Z > 0 then
					line.From = Vector2.new(pa.X, pa.Y) line.To = Vector2.new(pb.X, pb.Y)
					line.Color = tint(pal.Skeleton) line.Thickness = V.lineThick line.Visible = true
				else
					line.Visible = false
				end
			else
				line.Visible = false
			end
		end
	else
		hideList(s.bone)
	end

	if V.headCircle then
		local head = char:FindFirstChild("Head")
		local sp = head and camera:WorldToViewportPoint(head.Position)
		if sp and sp.Z > 0 then
			local r = math.max(2, h * 0.012 * V.headSize)
			local pos = Vector2.new(sp.X, sp.Y)
			s.headSh.Position = pos s.headSh.Radius = r s.headSh.Visible = V.outline
			s.head.Position = pos s.head.Radius = r s.head.Color = V.headColor s.head.Visible = true
		else
			s.head.Visible = false s.headSh.Visible = false
		end
	else
		s.head.Visible = false s.headSh.Visible = false
	end

	for _, o in pairs(s.t) do o.Visible = false end

	if hasTopText then
		local nm, lv = s.t.Name, s.t.Level
		local nameStr = el.Name and p.DisplayName or nil
		local lvStr = (lvl > 0) and ("[Lv " .. lvl .. "]") or nil
		local wN = nameStr and textWidth(nm, nameStr, ts) or 0
		local wL = lvStr and textWidth(lv, lvStr, ts) or 0
		local gap = (nameStr and lvStr) and 5 or 0
		local x = cx - (wN + gap + wL) / 2
		if nameStr then
			nm.Center = false nm.Position = Vector2.new(x, nameTop)
			nm.Color = tint(pal.Name) nm.Visible = true
		end
		if lvStr then
			lv.Center = false lv.Position = Vector2.new(x + wN + gap, nameTop)
			lv.Color = tint(pal.Level) lv.Visible = true
		end
	end

	local y = maxY + 3
	local function put(key, str, col)
		local o = s.t[key]
		o.Size = ts o.Text = str o.Center = true
		o.Color = tint(col)
		o.Position = Vector2.new(cx, y)
		o.Visible = true
		y = y + lineH
	end
	if el.Distance then put("Distance", string.format("[ %dm ]", math.floor(dist)), pal.Distance) end
	if el.Weapon then
		local wn = weaponOf(p)
		if wn ~= "" then put("Weapon", wn, pal.Weapon) end
	end
	if el.Kill then
		local k = tonumber(pv(p, "ScoreFolder", "Kills", 0)) or 0
		put("Kill", "Kills: " .. k, pal.Kill)
	end
	return true
end

local items = {}

local function instPos(inst)
	if inst:IsA("BasePart") then return inst.Position end
	if inst:IsA("Model") then
		local ok, cf = pcall(function() return inst:GetPivot() end)
		if ok and cf then return cf.Position end
	end
	return nil
end

local function removeItem(inst)
	local it = items[inst]
	if it then
		kill(it.text) kill(it.dist) kill(it.dot) kill(it.dotSh)
		if it.hl then pcall(function() it.hl:Destroy() end) end
		items[inst] = nil
	end
end

local function itemFolder()
	return workspace:FindFirstChild("Debris") or workspace:FindFirstChild("debris")
end

local function renderItems(camPos)
	local used = {}
	local jars, boxes = 0, 0
	local folder = itemFolder()
	if folder then
		for _, inst in ipairs(folder:GetChildren()) do
			local kind
			if inst.Name == "DeadHP" then kind = "hp" end
			if inst.Name == "DeadAmmo" then kind = "ammo" end
			if kind then
				if kind == "hp" then jars = jars + 1 else boxes = boxes + 1 end
				local sel = (kind == "hp") and V.hpJar or V.ammoBox
				local cols = (kind == "hp") and V.hpCol or V.ammoCol
				local el = V.el
				local showText = sel and (el.Name or el.Distance)
				local hlOn = sel and el.Highlight
				local pos = instPos(inst)
				if pos and (showText or hlOn) and (camPos - pos).Magnitude <= V.maxDist then
					used[inst] = true
					local it = items[inst]
					if not it then
						it = {
							text = make("Text", { Center = true, Outline = true, Font = 2, Size = 14 }),
							dist = make("Text", { Center = true, Outline = true, Font = 2, Size = 14 }),
							dotSh = make("Circle", { Filled = true, NumSides = 16, Radius = 5, Color = BLACK, Transparency = 0.6 }),
							dot = make("Circle", { Filled = true, NumSides = 16, Radius = 3.5 }),
						}
						items[inst] = it
					end
					local sp = camera:WorldToViewportPoint(pos)
					if showText and sp.Z > 0 then
						local label = (kind == "hp") and "HP Jar" or "Ammo Box"
						local ts = V.textSize
						it.dotSh.Position = Vector2.new(sp.X, sp.Y)
						it.dot.Position = Vector2.new(sp.X, sp.Y)
						it.dot.Color = cols.Name
						it.dotSh.Visible = true
						it.dot.Visible = true
						if el.Name then
							it.text.Position = Vector2.new(sp.X, sp.Y - ts - 6)
							it.text.Size = ts
							it.text.Color = cols.Name
							it.text.Text = label
							it.text.Visible = true
						else
							it.text.Visible = false
						end
						if el.Distance then
							it.dist.Position = Vector2.new(sp.X, sp.Y + 6)
							it.dist.Size = ts
							it.dist.Color = cols.Distance
							it.dist.Text = string.format("[ %dm ]", math.floor((camPos - pos).Magnitude))
							it.dist.Visible = true
						else
							it.dist.Visible = false
						end
					else
						it.text.Visible = false it.dist.Visible = false it.dot.Visible = false it.dotSh.Visible = false
					end
					if hlOn then
						if not it.hl or not it.hl.Parent then
							it.hl = Instance.new("Highlight")
							it.hl.FillTransparency = 0.55
							it.hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
							it.hl.Parent = hlFolder
						end
						it.hl.Adornee = inst
						it.hl.FillColor = cols.Highlight
						it.hl.OutlineColor = cols.Highlight
						it.hl.Enabled = true
					elseif it.hl then
						it.hl.Enabled = false
					end
				end
			end
		end
	end
	for inst in pairs(items) do
		if not used[inst] or not inst.Parent then removeItem(inst) end
	end
	VS.hpJars, VS.ammoBoxes = jars, boxes
end

local function clearItems()
	for inst in pairs(items) do removeItem(inst) end
end

-- debug panel (draggable)
local dbgGui = Instance.new("ScreenGui")
dbgGui.Name = "ARHub_Debug"
dbgGui.ResetOnSpawn = false
dbgGui.IgnoreGuiInset = true
dbgGui.DisplayOrder = 900
dbgGui.Parent = guiParent
onUnload(function() pcall(function() dbgGui:Destroy() end) end)

local DBG_W, DBG_H = 240, 138
local dbgFrame = Instance.new("Frame")
dbgFrame.Size = UDim2.fromOffset(DBG_W, DBG_H)
dbgFrame.Position = UDim2.fromOffset(16, 120)
dbgFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
dbgFrame.BorderSizePixel = 0
dbgFrame.Visible = false
dbgFrame.Active = true
dbgFrame.Parent = dbgGui
Instance.new("UICorner", dbgFrame).CornerRadius = UDim.new(0, 10)
local dbgStroke = Instance.new("UIStroke", dbgFrame)
dbgStroke.Thickness = 1.5

local dbgText = Instance.new("TextLabel")
dbgText.BackgroundTransparency = 1
dbgText.Size = UDim2.new(1, -16, 1, -12)
dbgText.Position = UDim2.fromOffset(8, 6)
dbgText.Font = Enum.Font.Code
dbgText.TextXAlignment = Enum.TextXAlignment.Left
dbgText.TextYAlignment = Enum.TextYAlignment.Top
dbgText.TextSize = 13
dbgText.Text = ""
dbgText.Parent = dbgFrame

local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
dbgFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging, dragInput = true, input
		dragStart, startPos = input.Position, dbgFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)
track(UserInputService.InputChanged:Connect(function(input)
	if dragging and input == dragInput then
		local d = input.Position - dragStart
		dbgFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end))

local function applyDebugStyle()
	local k = V.debugScale / 100
	dbgFrame.Size = UDim2.fromOffset(DBG_W * k, DBG_H * k)
	dbgFrame.BackgroundTransparency = V.debugTrans / 100
	dbgStroke.Color = V.debugBorder
	dbgText.TextColor3 = V.debugText
	dbgText.TextSize = math.floor(13 * k + 0.5)
end

local dbgAt = 0
local function updateDebug()
	dbgFrame.Visible = V.debug
	if not V.debug then return end
	local now = os.clock()
	if now - dbgAt < 0.25 then return end
	dbgAt = now
	applyDebugStyle()
	local tg = teamGame(V.mode)
	dbgText.Text = table.concat({
		"AUREXA  |  ESP DEBUG",
		string.format("Active    : %s", V.active and "ON" or "OFF"),
		string.format("Mode      : %s", V.mode),
		string.format("Team game : %s (FFA flag %s)", tg and "yes" or "no", ffaFlag() and "true" or "false"),
		string.format("Players   : %d  drawn %d", VS.players, VS.drawn),
		string.format("HP Jar    : %d  Ammo Box %d", VS.hpJars, VS.ammoBoxes),
		string.format("FPS %d  Ping %dms", STAT.fps, STAT.ping),
		string.format("Drawing   : %s", HAS_DRAW and "ok" or "NOT SUPPORTED"),
	}, "\n")
end

bindFrame("ESP", Enum.RenderPriority.Camera.Value + 2, function()
	camera = workspace.CurrentCamera
	if not camera then return end
	if not V.active then
		for p, s in pairs(sets) do
			hideSet(s)
			local h = highlights[p]
			if h then h.Enabled = false h.Adornee = nil end
		end
		clearItems()
		VS.drawn = 0
		VS.players = #Players:GetPlayers() - 1
		updateDebug()
		return
	end
	local camPos = camera.CFrame.Position
	local vp = camera.ViewportSize
	local now = os.clock()
	local drawn = 0
	local list = Players:GetPlayers()
	for _, p in ipairs(list) do
		if p ~= lp then
			if renderPlayer(p, camPos, vp, now) then drawn = drawn + 1 end
		end
	end
	VS.drawn, VS.players = drawn, #list - 1
	renderItems(camPos)
	updateDebug()
end)

track(Players.PlayerRemoving:Connect(function(p) removeSet(p) end))
onUnload(function()
	for p in pairs(sets) do removeSet(p) end
	clearItems()
end)

H.espStats = VS

-- UI
local SubManager = H.subTab(Tabs.Visual, "MANAGER", "sliders-horizontal")
local SubColor = H.subTab(Tabs.Visual, "COLLOR", "palette")

local Manager = box(SubManager, "Esp Master", "Left")
Manager.toggle("Active", "Turn on all ESP", V, "active")
Manager.drop("Esp Mode", { "AutoDetect", "TeamMatch", "FreeForAll-FFA" }, V, "mode", nil, "AutoDetect reads the FFA flag from the game")
Manager.drop("Esp Position", { "Top", "Center", "Bottom", "Custom" }, V, "position", nil, "Where the ESP line starts on screen. Custom uses the X/Y offsets below")
Manager.slider("Esp Line X Offset", -50, 50, 1, "%", V, "lineX")
Manager.slider("Esp Line Y Offset", -50, 50, 1, "%", V, "lineY")
Manager.slider("Esp Max Distance", 100, 3000, 50, " studs", V, "maxDist")
Manager.toggle("Visible Check", "Enemies behind walls are dimmed, bright again when not blocked", V, "visCheck")
Manager.toggle("Team Check", "Teammates are hidden (overrides the Team toggle in Esp Selected)", V, "teamCheck")
Manager.slider("Text Size", 10, 24, 1, "", V, "textSize")
Manager.slider("Line Thickness", 1, 5, 1, "", V, "lineThick")
Manager.slider("Box Thickness", 1, 5, 1, "", V, "boxThick")
Manager.drop("Box Style", { "Corner", "2D", "3D" }, V, "boxStyle")
Manager.toggle("Fill Box", "Fill the box with a color (not for 3D)", V, "boxFill")
Manager.color("Fill Color", V, "fillColor")
Manager.slider("Fill Transparency", 0, 100, 5, "%", V, "fillTrans")

local Element = box(SubManager, "Esp Element", "Left")
for _, name in ipairs(ELEMENTS) do
	Element.toggle("Esp " .. name, nil, V.el, name)
end

local Debug = box(SubManager, "Debug Esp", "Right")
Debug.toggle("Debug ESP", "Info panel you can drag with your finger", V, "debug", applyDebugStyle)
Debug.slider("Debug Size", 70, 160, 5, "%", V, "debugScale", applyDebugStyle)
Debug.slider("Debug Transparency", 0, 90, 5, "%", V, "debugTrans", applyDebugStyle)
Debug.color("Debug Border Color", V, "debugBorder", applyDebugStyle)
Debug.color("Debug Text Color", V, "debugText", applyDebugStyle)
Debug.button("Reset Position", "refresh-cw", function()
	dbgFrame.Position = UDim2.fromOffset(16, 120)
end)

local Selected = box(SubManager, "Esp Selected", "Right")
Selected.toggle("Team", "Also draw teammates (only when Team Check is off)", V, "selTeam")
Selected.toggle("Enemy", "Draw enemies", V, "selEnemy")
Selected.toggle("Hp Jar", "Draw HP Jars on the map", V, "hpJar")
Selected.toggle("Ammo Box", "Draw Ammo Boxes on the map", V, "ammoBox")

local Extra = box(SubManager, "Esp Extra", "Right")
Extra.toggle("Head Circle", nil, V, "headCircle")
Extra.slider("Head Circle Size", 1, 20, 1, "", V, "headSize")
Extra.color("Head Circle Color", V, "headColor")
Extra.toggle("Off-Screen Arrows", "Arrows pointing to enemies that are off screen", V, "offscreen")
Extra.slider("Arrows Size", 6, 30, 1, "", V, "arrowSize")
Extra.slider("Arrows POV", 60, 400, 5, " px", V, "arrowPov")
Extra.color("Arrows Enemy Color", V, "arrowEnemy")
Extra.color("Arrows Team Color", V, "arrowTeam")

local function colorGroup(title, tbl, side, names)
	local gb = box(SubColor, title, side)
	for _, name in ipairs(names) do
		gb.color(name .. " Color", tbl, name)
	end
end
colorGroup("Esp Team Color", V.team, "Left", ELEMENTS)
colorGroup("Esp Enemy Color", V.enemy, "Right", ELEMENTS)
colorGroup("Esp Ammo Box Color", V.ammoCol, "Left", { "Name", "Distance", "Highlight" })
colorGroup("Esp HP Jar Color", V.hpCol, "Right", { "Name", "Distance", "Highlight" })

applyDebugStyle()
end

--------------------------------------------------------------------------------
-- COMBAT : Aimbot, Silent Aim, Hitbox Expander, Hit Feedback
--------------------------------------------------------------------------------
do
local PRIORITIES = { "Closest", "LowHP", "NearestDistance" }

local A = {
	on = false, button = true, speed = 35, strength = 100,
	part = "Head", priority = "Closest", pov = true, povSize = 140, povColor = Color3.fromRGB(255, 59, 127),
	wall = true, team = true, maxDist = 1500,
	target = nil,
}
local SA = {
	on = false, button = true, hitChance = 100, predict = false, predictAmt = 120,
	part = "Head", priority = "Closest", pov = true, povSize = 180, povColor = Color3.fromRGB(255, 120, 200),
	visible = true, team = true, maxDist = 1500,
}
local HB = {
	on = false, button = true, part = "Hitbox", mode = "AutoDetect", size = 8,
	color = Color3.fromRGB(255, 59, 127), trans = 70,
}
local HF = {
	hitSound = false, killSound = false, hitSnd = "Hitmarker", killSnd = "Kill", vol = 0.6,
	marker = true, markerColor = Color3.fromRGB(255, 255, 255), markerHsColor = Color3.fromRGB(255, 59, 127), markerSize = 10,
}
CFG.a, CFG.sa, CFG.hb, CFG.hf = A, SA, HB, HF

local function viewMid()
	local vp = workspace.CurrentCamera.ViewportSize
	return Vector2.new(vp.X / 2, vp.Y / 2)
end

local function selfAlive()
	local c = lp.Character
	if not c then return false end
	local hum = c:FindFirstChildOfClass("Humanoid")
	if not hum then return false end
	return hpOf(lp, hum) > 0
end

local function partFor(char, which, mid)
	local root = char:FindFirstChild("HumanoidRootPart")
	if which == "Random" then
		which = (math.random() < 0.5) and "Head" or "Torso"
	end
	if which == "Torso" then
		return char:FindFirstChild("UpperTorso") or root
	elseif which == "Hitbox" then
		return char:FindFirstChild("Hitbox") or char:FindFirstChild("UpperTorso") or root
	elseif which == "Nearest" then
		local cam = workspace.CurrentCamera
		local best, bestD
		for _, n in ipairs({ "HeadHB", "Head", "UpperTorso", "Hitbox", "HumanoidRootPart" }) do
			local part = char:FindFirstChild(n)
			if part then
				local sp = cam:WorldToViewportPoint(part.Position)
				if sp.Z > 0 then
					local d = (Vector2.new(sp.X, sp.Y) - mid).Magnitude
					if not bestD or d < bestD then best, bestD = part, d end
				end
			end
		end
		return best
	end
	return char:FindFirstChild("HeadHB") or char:FindFirstChild("Head") or root
end

local function pickTarget(o)
	local cam = workspace.CurrentCamera
	if not cam then return nil end
	local mid = viewMid()
	local camPos = cam.CFrame.Position
	local best, bestScore
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= lp then
			local char, hum, root = aliveChar(p)
			if char and not (o.team and isMate(p, "AutoDetect")) then
				local d = (camPos - root.Position).Magnitude
				if d <= o.maxDist then
					local part = partFor(char, o.part, mid)
					if part then
						local sp = cam:WorldToViewportPoint(part.Position)
						if sp.Z > 0 then
							local px = (Vector2.new(sp.X, sp.Y) - mid).Magnitude
							if px <= o.fov and ((not o.wall) or visible(part.Position)) then
								local score
								if o.priority == "LowHP" then score = hpOf(p, hum)
								elseif o.priority == "NearestDistance" then score = d
								else score = px end
								if not bestScore or score < bestScore then
									best = { player = p, part = part, px = px }
									bestScore = score
								end
							end
						end
					end
				end
			end
		end
	end
	return best
end
H.pickTarget = pickTarget

-- AIMBOT (camlock)
local aimCircle = make("Circle", { Thickness = 1.5, NumSides = 64, Filled = false, Transparency = 0.8 })
local aimSw = H.switch("Aimbot", UDim2.new(0.07, 0, 0.30, 0), A, "on", function(v)
	if not v then A.target = nil end
end)
local aimBtn = aimSw.btn
aimBtn.setVisible(A.button)

local function aimActive()
	return A.on and selfAlive()
end

bindFrame("Aimbot", Enum.RenderPriority.Camera.Value + 1, function(dt)
	local cam = workspace.CurrentCamera
	if not cam then return end

	aimCircle.Visible = A.on and A.pov
	if aimCircle.Visible then
		aimCircle.Position = viewMid()
		aimCircle.Radius = A.povSize
		aimCircle.Color = A.povColor
	end

	if not aimActive() then A.target = nil return end

	local pick
	if A.target then
		local char = aliveChar(A.target)
		if char then
			local part = partFor(char, A.part, viewMid())
			if part then
				local sp = cam:WorldToViewportPoint(part.Position)
				local px = (Vector2.new(sp.X, sp.Y) - viewMid()).Magnitude
				if sp.Z > 0 and px <= A.povSize * 1.3 and ((not A.wall) or visible(part.Position)) then
					pick = { player = A.target, part = part }
				end
			end
		end
	end
	if not pick then
		pick = pickTarget({
			part = A.part, priority = A.priority, fov = A.povSize,
			wall = A.wall, team = A.team, maxDist = A.maxDist,
		})
	end
	if not pick then A.target = nil return end
	A.target = pick.player

	local cf = cam.CFrame
	local want = CFrame.lookAt(cf.Position, pick.part.Position)
	local alpha = 1
	if A.speed < 100 then
		alpha = 1 - math.exp(-A.speed * 0.35 * dt)
	end
	alpha = math.clamp(alpha * (A.strength / 100), 0, 1)
	cam.CFrame = cf:Lerp(want, alpha)
end)

-- SILENT AIM
local GREF = {}
H.hookStatus = "not installed yet"
H.saPart = nil

local function upvalueWhere(fn, pred)
	local ok, ups = pcall(debug.getupvalues, fn)
	if not ok or type(ups) ~= "table" then return nil end
	for _, v in pairs(ups) do
		local hit = false
		pcall(function() hit = pred(v) end)
		if hit then return v end
	end
	return nil
end

local function resolveGame()
	if GREF.done then return end
	GREF.done = true
	pcall(function()
		local client = game:GetService("ReplicatedFirst"):FindFirstChild("Client")
		local wmod = client and client:FindFirstChild("Game") and client.Game:FindFirstChild("Weapons")
		local W = wmod and require(wmod)
		if type(W) == "table" and type(W.reload) == "function" then
			GREF.state = upvalueWhere(W.reload, function(v)
				return type(v) == "table" and rawget(v, "ammocount") ~= nil and rawget(v, "currentspread") ~= nil
			end)
			local bus = upvalueWhere(W.reload, function(v)
				return type(v) == "table" and type(rawget(v, "FireBullet")) == "table"
			end)
			local head = bus and bus.FireBullet._handlerListHead
			local fb = head and head._fn
			if type(fb) == "function" then
				GREF.shake = upvalueWhere(fb, function(v)
					return type(v) == "function" and debug.info(v, "n") == "ShakeCam"
				end)
			end
		end
	end)
	pcall(function()
		local gf = RS:FindFirstChild("Modules") and RS.Modules:FindFirstChild("GeneralFunctions")
		GREF.GF = gf and require(gf)
	end)
end
H.game = GREF
H.resolveGame = resolveGame

local function redirect(origin, direction)
	if typeof(origin) ~= "Vector3" or typeof(direction) ~= "Vector3" then return nil end
	local len = direction.Magnitude
	if len < 100 then return nil end
	local cam = workspace.CurrentCamera
	if not cam or (origin - cam.CFrame.Position).Magnitude > 12 then return nil end
	local part = H.saPart
	if SA.on and part and part.Parent and math.random(100) <= SA.hitChance then
		local point = part.Position
		if SA.predict then
			local ok, vel = pcall(function() return part.AssemblyLinearVelocity end)
			if ok and vel then point = point + vel * (SA.predictAmt / 1000) end
		end
		return (point - origin).Unit * len
	end
	local W = CFG.w
	if W and W.noSpreadV2 then
		local vp = cam.ViewportSize
		local r = cam:ViewportPointToRay(vp.X / 2, vp.Y / 2)
		return r.Direction.Unit * len
	end
	return nil
end

local function castHandler(old, ray, list, ...)
	if _G.__ARHUB ~= GEN then return old(ray, list, ...) end
	local newRay
	local ok = pcall(function()
		if typeof(ray) == "Ray" then
			local nd = redirect(ray.Origin, ray.Direction)
			if nd then newRay = Ray.new(ray.Origin, nd) end
		end
	end)
	local r = newRay or ray
	if H.wbCast and typeof(r) == "Ray" then
		local okw, nr = pcall(H.wbCast, r)
		if okw and nr then r = nr end
	end
	if r ~= ray then return old(r, list, ...) end
	return old(ray, list, ...)
end

function H.installHooks()
	resolveGame()
	local status = {}
	if type(hookfunction) == "function" and GREF.GF and type(GREF.GF.cast) == "function" then
		if not _G.__ARHUB_CASTHOOK then
			local ok = pcall(function()
				local old
				old = hookfunction(GREF.GF.cast, function(...)
					local h = _G.__ARHUB_CAST_H
					if h then return h(old, ...) end
					return old(...)
				end)
			end)
			if ok then _G.__ARHUB_CASTHOOK = true end
		end
		_G.__ARHUB_CAST_H = castHandler
		if _G.__ARHUB_CASTHOOK then status[#status + 1] = "cast" end
	elseif type(hookmetamethod) == "function" and type(getnamecallmethod) == "function"
		and type(checkcaller) == "function" then
		if not _G.__ARHUB_NCHOOK then
			local ok = pcall(function()
				local old
				old = hookmetamethod(game, "__namecall", function(self, ...)
					local h = _G.__ARHUB_NC_H
					if h and self == workspace and not checkcaller() then
						local m = getnamecallmethod()
						if m == "Raycast" then
							local args = { ... }
							local okp, nd = pcall(h, args[1], args[2])
							if okp and nd then
								args[2] = nd
								return old(self, unpack(args))
							end
						end
					end
					return old(self, ...)
				end)
			end)
			if ok then _G.__ARHUB_NCHOOK = true end
		end
		_G.__ARHUB_NC_H = function(o, d)
			if _G.__ARHUB ~= GEN then return nil end
			return redirect(o, d)
		end
		if _G.__ARHUB_NCHOOK then status[#status + 1] = "namecall" end
	end
	if GREF.shake and type(hookfunction) == "function" then
		if not _G.__ARHUB_SHAKEHOOK then
			local ok = pcall(function()
				local old
				old = hookfunction(GREF.shake, function(...)
					if _G.__ARHUB_NORECOIL and _G.__ARHUB == GEN then return end
					return old(...)
				end)
			end)
			if ok then _G.__ARHUB_SHAKEHOOK = true end
		end
		if _G.__ARHUB_SHAKEHOOK then status[#status + 1] = "recoil" end
	end
	H.hookStatus = (#status > 0) and table.concat(status, " + ") or "NO hook could be installed"
	return #status > 0
end

onUnload(function()
	_G.__ARHUB_NORECOIL = false
	_G.__ARHUB_CAST_H = nil
	_G.__ARHUB_NC_H = nil
end)

local saCircle = make("Circle", { Thickness = 1.5, NumSides = 64, Filled = false, Transparency = 0.8 })
local saSw
saSw = H.switch("S-Aim", UDim2.new(0.07, 0, 0.42, 0), SA, "on", function(v)
	if v and not H.installHooks() then
		SA.on = false
		pcall(function() saSw.tog:Set(false) end)
		notify("Silent Aim", "Your executor doesn't support hooks: " .. tostring(H.hookStatus), "Warning", 6)
	end
end)
local saBtn = saSw.btn
saBtn.setVisible(SA.button)

bindFrame("SilentAim", Enum.RenderPriority.Camera.Value + 1, function()
	local cam = workspace.CurrentCamera
	if not cam then return end
	saCircle.Visible = SA.on and SA.pov
	if saCircle.Visible then
		saCircle.Position = viewMid()
		saCircle.Radius = SA.povSize
		saCircle.Color = SA.povColor
	end
	if not SA.on or not selfAlive() then H.saPart = nil return end
	local pick = pickTarget({
		part = SA.part, priority = SA.priority, fov = SA.povSize,
		wall = SA.visible, team = SA.team, maxDist = SA.maxDist,
	})
	H.saPart = pick and pick.part or nil
end)

-- HITBOX EXPANDER
local HB_PARTS = {
	Hitbox = { "Hitbox" }, HeadHB = { "HeadHB" }, Head = { "Head", "HeadHB" },
	All = { "Hitbox", "HeadHB", "Head" },
}
local hbSaved = {}

local function hbRestore(part)
	local old = hbSaved[part]
	if not old then return end
	hbSaved[part] = nil
	pcall(function()
		if part.Parent then
			part.Size = old.size part.Transparency = old.trans part.CanCollide = old.col
			part.Color = old.color part.Material = old.mat part.Massless = old.massless
		end
	end)
end

local function hbRestoreAll()
	for part in pairs(hbSaved) do hbRestore(part) end
end

local function hbApply()
	local names = HB_PARTS[HB.part] or HB_PARTS.Hitbox
	local wanted = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= lp and p.Character and not isMate(p, HB.mode) then
			for _, n in ipairs(names) do
				local part = p.Character:FindFirstChild(n)
				if part and part:IsA("BasePart") then
					wanted[part] = true
					if not hbSaved[part] then
						hbSaved[part] = {
							size = part.Size, trans = part.Transparency, col = part.CanCollide,
							color = part.Color, mat = part.Material, massless = part.Massless,
						}
					end
					part.CanCollide = false
					part.Massless = true
					part.Size = Vector3.new(HB.size, HB.size, HB.size)
					part.Transparency = HB.trans / 100
					part.Color = HB.color
					part.Material = Enum.Material.Neon
				end
			end
		end
	end
	for part in pairs(hbSaved) do
		if not wanted[part] then hbRestore(part) end
	end
end

local hbWas = false
loop(0.12, function()
	if HB.on then
		hbApply()
		hbWas = true
	elseif hbWas then
		hbRestoreAll()
		hbWas = false
	end
end, "hitbox")
onUnload(hbRestoreAll)

local hbSw = H.switch("Hitbox", UDim2.new(0.07, 0, 0.66, 0), HB, "on", function(v)
	if not v then hbRestoreAll() end
end)
local hbBtn = hbSw.btn
hbBtn.setVisible(HB.button)

-- HIT FEEDBACK
local SOUNDS = {
	Hitmarker = "rbxassetid://160248522", Headshot = "rbxassetid://6383936267",
	Kill = "rbxassetid://3120609515", Click = "rbxassetid://7286442500", Bell = "rbxassetid://8214292746",
}
local SOUND_LIST = { "Hitmarker", "Headshot", "Kill", "Click", "Bell" }

local function playSound(id, vol)
	pcall(function()
		local s = Instance.new("Sound")
		s.SoundId = id
		s.Volume = vol
		s.Parent = workspace
		s:Play()
		s.Ended:Connect(function() s:Destroy() end)
		task.delay(4, function() pcall(function() s:Destroy() end) end)
	end)
end

local mk = {}
for i = 1, 4 do mk[i] = make("Line", { Thickness = 2 }) end
local mkUntil, mkKill, mkHead = 0, false, false

local function showMarker(isKill, isHead)
	if H.onHit then pcall(H.onHit, isKill) end
	if not HF.marker then return end
	mkUntil = os.clock() + (isKill and 0.45 or 0.25)
	mkKill = isKill
	mkHead = isHead and true or false
end

bindFrame("HitMarker", Enum.RenderPriority.Camera.Value + 3, function()
	local now = os.clock()
	if now >= mkUntil then
		for i = 1, 4 do mk[i].Visible = false end
		return
	end
	local mid = viewMid()
	local fade = math.clamp((mkUntil - now) / 0.25, 0, 1)
	local size = HF.markerSize * (mkKill and 1.5 or 1)
	local gap = 4
	local col = mkKill and Color3.fromRGB(255, 70, 70) or (mkHead and HF.markerHsColor or HF.markerColor)
	local dirs = { Vector2.new(-1, -1), Vector2.new(1, -1), Vector2.new(-1, 1), Vector2.new(1, 1) }
	for i = 1, 4 do
		local d = dirs[i]
		mk[i].From = mid + d * gap
		mk[i].To = mid + d * (gap + size)
		mk[i].Color = col
		mk[i].Transparency = fade
		mk[i].Visible = true
	end
end)

local prevStat = { dmg = nil, kills = nil, hs = nil }
loop(0.05, function()
	local sf = lp:FindFirstChild("ScoreFolder")
	if not sf then prevStat.dmg, prevStat.kills, prevStat.hs = nil, nil, nil return end
	local function num(n)
		local v = sf:FindFirstChild(n)
		return v and tonumber(v.Value) or 0
	end
	local dmg, kills, hs = num("Damage"), num("Kills"), num("Headshots")
	if prevStat.dmg ~= nil then
		local killed = kills > prevStat.kills
		if killed then
			showMarker(true, hs > prevStat.hs)
			if HF.killSound then playSound(SOUNDS[HF.killSnd] or SOUNDS.Kill, HF.vol) end
		elseif dmg > prevStat.dmg or hs > prevStat.hs then
			showMarker(false, hs > prevStat.hs)
			if HF.hitSound then playSound(SOUNDS[HF.hitSnd] or SOUNDS.Hitmarker, HF.vol) end
		end
	end
	prevStat.dmg, prevStat.kills, prevStat.hs = dmg, kills, hs
end, "hitfeedback")

-- UI
H.combatSub = {
	LEGIT = H.subTab(Tabs.Combat, "LEGIT", "crosshair"),
	RAGE = H.subTab(Tabs.Combat, "RAGE", "flame"),
	SEMI = H.subTab(Tabs.Combat, "SEMI", "flask-conical"),
}
local Aim = box(H.combatSub.LEGIT, "Aimbot", "Left")
aimSw.tog = Aim.toggle("Aimbot", "Camlock: the camera stays locked on the target while ON", A, "on", function(v) aimSw.set(v, true) end)
Aim.slider("Aim Speed", 1, 100, 1, "", A, "speed")
Aim.slider("Aim Strength", 1, 100, 1, "%", A, "strength")
Aim.drop("Aim Part", { "Head", "Torso", "Hitbox", "Nearest" }, A, "part")
Aim.drop("Target Priority", PRIORITIES, A, "priority", nil, "Closest = nearest to your crosshair")
Aim.toggle("Show POV", nil, A, "pov")
Aim.slider("POV Size", 30, 500, 5, " px", A, "povSize")
Aim.color("POV Color", A, "povColor")
Aim.toggle("Wall Check", "Don't lock onto enemies behind walls", A, "wall")
Aim.toggle("Team Check", "Ignore your own team", A, "team")
Aim.slider("Max Distance", 100, 3000, 50, " studs", A, "maxDist")

local Hit = box(H.combatSub.LEGIT, "Hitbox Expander", "Right")
hbSw.tog = Hit.toggle("Hitbox", "Enlarge enemy hitbox parts on your client", HB, "on", function(v) hbSw.set(v, true) end)
Hit.drop("Hitbox Part", { "Hitbox", "HeadHB", "Head", "All" }, HB, "part", function() hbRestoreAll() end)
Hit.drop("Hitbox Mode", { "AutoDetect", "TeamMatch", "FreeForAll-FFA" }, HB, "mode", function() hbRestoreAll() end)
Hit.slider("Hitbox Size", 4, 30, 1, "", HB, "size")
Hit.color("Hitbox Color", HB, "color")
Hit.slider("Hitbox Transparency", 0, 100, 5, "%", HB, "trans")
Hit.info("Note", "Original Hitbox part size is 4.5 x 4 x 4. If the server judges hits from client data, you will feel the effect. All parts are restored when turned off.")

local Sil = box(H.combatSub.RAGE, "Silent Aim", "Left")
saSw.tog = Sil.toggle("Silent Aim", "Bends bullets toward the target, the camera does not move", SA, "on", function(v) saSw.set(v, true) end)
Sil.slider("Hit Chance", 1, 100, 1, "%", SA, "hitChance")
Sil.toggle("Hit Prediction", "Predict the enemy's movement", SA, "predict")
Sil.slider("Prediction Amount", 0, 400, 10, " ms", SA, "predictAmt")
Sil.drop("Hit Part", { "Head", "Torso", "Random" }, SA, "part")
Sil.drop("Target Priority", PRIORITIES, SA, "priority")
Sil.toggle("Show POV", nil, SA, "pov")
Sil.slider("POV Size", 30, 600, 5, " px", SA, "povSize")
Sil.color("POV Color", SA, "povColor")
Sil.toggle("Visible Only", "Only visible targets (no walls in between)", SA, "visible")
Sil.toggle("Team Check", "Ignore your own team", SA, "team")
Sil.slider("Max Distance", 100, 3000, 50, " studs", SA, "maxDist")
Sil.button("Hook Status", "info", function()
	H.installHooks()
	notify("Hook Status", H.hookStatus, "Info", 6)
end)

local Fb = box(H.combatSub.LEGIT, "Hit Feedback", "Right")
Fb.toggle("Hit Sound", "Play a sound on every hit", HF, "hitSound")
Fb.drop("Hit Sound Type", SOUND_LIST, HF, "hitSnd")
Fb.toggle("Kill Sound", "Play a sound on every kill", HF, "killSound")
Fb.drop("Kill Sound Type", SOUND_LIST, HF, "killSnd")
Fb.slider("Sound Volume", 0.1, 2, 0.1, "", HF, "vol")
Fb.toggle("Hit Marker", "X mark on the crosshair on hit / kill", HF, "marker")
Fb.color("Marker Color", HF, "markerColor")
Fb.color("Marker Headshot Color", HF, "markerHsColor")
Fb.slider("Marker Size", 4, 24, 1, "", HF, "markerSize")
Fb.button("Test Hit", "play", function()
	showMarker(false)
	playSound(SOUNDS[HF.hitSnd] or SOUNDS.Hitmarker, HF.vol)
end)
end

--------------------------------------------------------------------------------
-- TRIGERBOT + joystick
--------------------------------------------------------------------------------
do
local T = {
	on = false, button = true,
	method = "Auto", mode = "Crosshair", assist = false,
	pov = true, povSize = 60, povColor = Color3.fromRGB(255, 200, 60),
	reactMax = 120, delay = 30,
	visible = true, team = true,
	joy = true, joySet = false, joySize = 140, joyOpacity = 60,
	joyColor = Color3.fromRGB(255, 59, 127), dead = 15,
	joyX = 0.16, joyY = 0.70,
}
CFG.t = T

local GuiService = game:GetService("GuiService")
local VIMt
pcall(function() VIMt = game:GetService("VirtualInputManager") end)

local function midPoint()
	local vp = workspace.CurrentCamera.ViewportSize
	return math.floor(vp.X / 2), math.floor(vp.Y / 2)
end

local function vimClick()
	if not VIMt then return false end
	local x, y = midPoint()
	local ok = pcall(function()
		VIMt:SendMouseButtonEvent(x, y, 0, true, game, 0)
		task.wait(0.03)
		VIMt:SendMouseButtonEvent(x, y, 0, false, game, 0)
	end)
	return ok
end

local fireBtn, fireScan = nil, -10
local function findFireButton()
	if fireBtn and fireBtn.Parent then return fireBtn end
	if os.clock() - fireScan < 3 then return nil end
	fireScan = os.clock()
	local pg = lp:FindFirstChild("PlayerGui")
	if not pg then return nil end
	for _, d in ipairs(pg:GetDescendants()) do
		if (d:IsA("TextButton") or d:IsA("ImageButton")) and d.Visible then
			local n = d.Name:lower()
			if n:find("fire") or n:find("shoot") then
				fireBtn = d
				return d
			end
		end
	end
	return nil
end

local function touchFire()
	local b = findFireButton()
	if not (b and VIMt) then return false end
	local inset = GuiService:GetGuiInset()
	local c = b.AbsolutePosition + b.AbsoluteSize / 2 + inset
	return (pcall(function()
		VIMt:SendTouchEvent(9, 0, c.X, c.Y)
		task.wait(0.04)
		VIMt:SendTouchEvent(9, 2, c.X, c.Y)
	end))
end

local function shoot()
	local m = T.method
	if m == "Mouse1Click" then
		if type(mouse1click) == "function" then pcall(mouse1click) else H.fireTap() end
	elseif m == "Mouse1Press-Release" then
		if type(mouse1press) == "function" and type(mouse1release) == "function" then
			pcall(mouse1press) task.wait(0.03) pcall(mouse1release)
		else
			H.fireTap()
		end
	elseif m == "VirtualInputManager" then
		if not vimClick() then H.fireTap() end
	elseif m == "Touch Fire Button" then
		if not touchFire() then H.fireTap() end
	else
		if UserInputService.TouchEnabled then
			if not vimClick() then H.fireTap() end
		else
			H.fireTap()
		end
	end
end

local tgParams = RaycastParams.new()
tgParams.FilterType = Enum.RaycastFilterType.Include

local function enemyChars()
	local list = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= lp then
			local char = aliveChar(p)
			if char and not (T.team and isMate(p, "AutoDetect")) then
				list[#list + 1] = char
			end
		end
	end
	return list
end

local function rayAt(cam, x, y, chars)
	local r = cam:ViewportPointToRay(x, y)
	tgParams.FilterDescendantsInstances = chars
	local res = workspace:Raycast(r.Origin, r.Direction * 3000, tgParams)
	if not res then return false end
	if T.visible and not H.visible(res.Position) then return false end
	return true
end

local AIMPARTS = { "Head", "HeadHB", "UpperTorso", "Hitbox", "HumanoidRootPart" }

local function scan()
	local cam = workspace.CurrentCamera
	if not cam then return false, nil end
	local chars = enemyChars()
	if #chars == 0 then return false, nil end
	local x, y = midPoint()
	if rayAt(cam, x, y, chars) then return true, nil end
	if T.mode == "DrawPOV" then
		local mid = Vector2.new(x, y)
		local bestPos, bestD
		for _, char in ipairs(chars) do
			for _, n in ipairs(AIMPARTS) do
				local part = char:FindFirstChild(n)
				if part then
					local sp, on = cam:WorldToViewportPoint(part.Position)
					if on and sp.Z > 0 then
						local d = (Vector2.new(sp.X, sp.Y) - mid).Magnitude
						if d <= T.povSize and (not bestD or d < bestD) then
							if not T.visible or H.visible(part.Position) then
								bestPos, bestD = part.Position, d
							end
						end
					end
				end
			end
		end
		if bestPos then return true, bestPos end
	end
	return false, nil
end

local povCircle = make("Circle", { Thickness = 1.5, NumSides = 48, Filled = false, Transparency = 0.8 })
local pending, lastShot = false, 0

bindFrame("Trigger", Enum.RenderPriority.Camera.Value + 2, function()
	local show = T.on and T.pov
	povCircle.Visible = show
	if show then
		local x, y = midPoint()
		povCircle.Position = Vector2.new(x, y)
		povCircle.Radius = (T.mode == "DrawPOV") and T.povSize or 6
		povCircle.Color = T.povColor
	end
	if not T.on then return end
	local c = lp.Character
	local hum = c and c:FindFirstChildOfClass("Humanoid")
	if not hum or hpOf(lp, hum) <= 0 then return end
	local hit, aimPos = scan()
	if T.assist and aimPos and T.mode == "DrawPOV" then
		local cam = workspace.CurrentCamera
		cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, aimPos), 0.35)
	end
	if pending or not hit then return end
	if os.clock() - lastShot < 0.09 then return end
	pending = true
	local lo = math.min(T.delay, T.reactMax)
	local hi = math.max(T.delay, T.reactMax)
	local wait = (lo + math.random() * (hi - lo)) / 1000
	task.delay(wait, function()
		if running() and T.on and (scan()) then
			shoot()
			lastShot = os.clock()
		end
		pending = false
	end)
end)

local trSw = H.switch("Trigger", UDim2.new(0.07, 0, 0.54, 0), T, "on")
local trBtn = trSw.btn
trBtn.setVisible(T.button)

-- custom joystick
local joyGui = Instance.new("ScreenGui")
joyGui.Name = "ARHub_Joystick"
joyGui.ResetOnSpawn = false
joyGui.IgnoreGuiInset = true
joyGui.DisplayOrder = 940
joyGui.Parent = guiParent
onUnload(function() pcall(function() joyGui:Destroy() end) end)

local base = Instance.new("Frame")
base.AnchorPoint = Vector2.new(0.5, 0.5)
base.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
base.BorderSizePixel = 0
base.Active = true
base.Visible = false
base.Parent = joyGui
Instance.new("UICorner", base).CornerRadius = UDim.new(1, 0)
local baseStroke = Instance.new("UIStroke")
baseStroke.Thickness = 2
baseStroke.Parent = base

local knob = Instance.new("Frame")
knob.AnchorPoint = Vector2.new(0.5, 0.5)
knob.BorderSizePixel = 0
knob.Position = UDim2.fromScale(0.5, 0.5)
knob.Parent = base
Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

local setLbl = Instance.new("TextLabel")
setLbl.BackgroundTransparency = 1
setLbl.Size = UDim2.fromScale(1, 0.3)
setLbl.Position = UDim2.fromScale(0, -0.32)
setLbl.Font = Enum.Font.GothamBold
setLbl.TextSize = 12
setLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
setLbl.Text = "DRAG TO MOVE"
setLbl.Visible = false
setLbl.Parent = base

local joyVec = Vector2.zero
local joyInput, dragFrom, dragStartPos = nil, nil, nil

local function layoutJoy()
	local s = T.joySize
	base.Size = UDim2.fromOffset(s, s)
	base.Position = UDim2.fromScale(T.joyX, T.joyY)
	knob.Size = UDim2.fromOffset(s * 0.42, s * 0.42)
	local tr = 1 - T.joyOpacity / 100
	base.BackgroundTransparency = math.clamp(0.35 + tr * 0.65, 0, 1)
	baseStroke.Transparency = tr
	baseStroke.Color = T.joyColor
	knob.BackgroundColor3 = T.joyColor
	knob.BackgroundTransparency = math.clamp(tr * 0.7, 0, 1)
end
layoutJoy()

local function joyUpdate(pos)
	local c = base.AbsolutePosition + base.AbsoluteSize / 2
	local r = base.AbsoluteSize.X / 2
	local d = Vector2.new(pos.X, pos.Y) - c
	local mag = d.Magnitude
	if mag > r then d = d / mag * r mag = r end
	knob.Position = UDim2.new(0.5, d.X, 0.5, d.Y)
	local n = mag / math.max(r, 1)
	if n * 100 < T.dead then joyVec = Vector2.zero
	else joyVec = d / r end
end

local function joyReset()
	joyInput, joyVec = nil, Vector2.zero
	knob.Position = UDim2.fromScale(0.5, 0.5)
end

track(base.InputBegan:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
	if joyInput then return end
	joyInput = input
	if T.joySet then
		dragFrom = Vector2.new(input.Position.X, input.Position.Y)
		dragStartPos = Vector2.new(T.joyX, T.joyY)
	else
		joyUpdate(input.Position)
	end
end))

track(UserInputService.InputChanged:Connect(function(input)
	if not joyInput then return end
	local isMove = input == joyInput or input.UserInputType == Enum.UserInputType.MouseMovement
	if not isMove then return end
	if T.joySet and dragFrom then
		local vp = workspace.CurrentCamera.ViewportSize
		local dlt = Vector2.new(input.Position.X, input.Position.Y) - dragFrom
		T.joyX = math.clamp(dragStartPos.X + dlt.X / vp.X, 0.05, 0.95)
		T.joyY = math.clamp(dragStartPos.Y + dlt.Y / vp.Y, 0.1, 0.95)
		layoutJoy()
	elseif not T.joySet then
		joyUpdate(input.Position)
	end
end))

track(UserInputService.InputEnded:Connect(function(input)
	if joyInput and input == joyInput then joyReset() dragFrom = nil end
end))

local hiddenStick = {}
local function setNativeStick(hide)
	local pg = lp:FindFirstChild("PlayerGui")
	local tg = pg and pg:FindFirstChild("TouchGui")
	local frame = tg and tg:FindFirstChild("TouchControlFrame")
	if not frame then return end
	for _, n in ipairs({ "DynamicThumbstickFrame", "ThumbstickFrame" }) do
		local f = frame:FindFirstChild(n)
		if f then
			if hide then
				if hiddenStick[f] == nil then hiddenStick[f] = f.Visible end
				f.Visible = false
			elseif hiddenStick[f] ~= nil then
				f.Visible = hiddenStick[f]
				hiddenStick[f] = nil
			end
		end
	end
end

local joyOn = false
bindFrame("JoystickMove", Enum.RenderPriority.Input.Value + 1, function()
	local want = T.on and T.joy
	if want ~= joyOn then
		joyOn = want
		if not want then joyReset() end
	end
	base.Visible = want
	setLbl.Visible = want and T.joySet
	setNativeStick(want)
	if not want then return end
	local hum = myHum()
	if hum and joyVec.Magnitude > 0 and not T.joySet then
		pcall(function() hum:Move(Vector3.new(joyVec.X, 0, joyVec.Y), true) end)
	end
end)
onUnload(function() setNativeStick(false) pcall(function() povCircle.Visible = false end) end)

-- UI
local Tr = box(H.combatSub.RAGE, "Triggerbot", "Right")
trSw.tog = Tr.toggle("Triggerbot", "Shoots automatically when an enemy is on your crosshair", T, "on", function(v) trSw.set(v, true) end)
Tr.drop("Methods", { "Auto", "Mouse1Click", "Mouse1Press-Release", "VirtualInputManager", "Touch Fire Button" }, T, "method", nil,
	"Auto = Virtual Input Manager on phones. Mouse1* often has no effect on mobile executors. Touch Fire Button is experimental")
Tr.drop("Triggerbot Mode", { "Crosshair", "DrawPOV" }, T, "mode", nil, "Crosshair = exactly in the center, DrawPOV = also inside the circle area")
Tr.toggle("DrawPOV Assist", "DrawPOV mode: slowly pulls the camera to an enemy inside the circle before shooting", T, "assist")
Tr.toggle("Show POV", nil, T, "pov")
Tr.slider("POV Size", 10, 300, 5, " px", T, "povSize")
Tr.color("POV Color", T, "povColor")
Tr.slider("Reaction Max", 0, 500, 5, " ms", T, "reactMax")
Tr.slider("Trigger Delay", 0, 500, 5, " ms", T, "delay")
Tr.toggle("Visible Only", "Don't shoot targets behind walls", T, "visible")
Tr.toggle("Team Check", "Ignore your own team", T, "team")
Tr.toggle("Joystick Active", "Custom joystick appears while Triggerbot is on (the game joystick is hidden)", T, "joy")
Tr.toggle("Setting Position", "Drag the joystick with your finger, turn this off again when it is in place", T, "joySet", function(v)
	if not v then joyReset() end
end)
Tr.slider("Joystick Size", 80, 260, 5, "", T, "joySize", layoutJoy)
Tr.slider("Joystick Opacity", 10, 100, 5, "%", T, "joyOpacity", layoutJoy)
Tr.color("Joystick Color", T, "joyColor", layoutJoy)
Tr.slider("Dead Zone", 0, 50, 1, "%", T, "dead")
Tr.button("Reset Position", "refresh-cw", function()
	T.joyX, T.joyY = 0.16, 0.70
	layoutJoy()
	trBtn.reset()
end)
end

--------------------------------------------------------------------------------
-- WALLBANG + PROJECTILE (SEMI)
--------------------------------------------------------------------------------
do
local W = {
	on = false, button = true, method = "Map Ignore", range = 12, jitter = 0.3,
}
local PJ = {
	noDrop = false,
	aim = false, part = "Hitbox Top (Headshot)", lead = true, fov = 220, visible = true, team = true, maxDist = 1500,
	point = nil,
}
CFG.wb, CFG.pj = W, PJ

H.wbStatus = "not installed yet"

local function idxHandler(self)
	if _G.__ARHUB ~= GEN or not (W.on and W.method == "Map Ignore") then return nil end
	if typeof(self) == "Instance" and self.Name == "Map" and self.Parent == workspace then return self end
	return nil
end

local function installIndexHook()
	_G.__ARHUB_IDX_H = idxHandler
	if _G.__ARHUB_IDXHOOK then return true end
	if not (type(hookmetamethod) == "function" and type(newcclosure) == "function" and type(checkcaller) == "function") then
		return false
	end
	local ok = pcall(function()
		local old
		old = hookmetamethod(game, "__index", newcclosure(function(self, key)
			if key == "Clips" then
				local h = _G.__ARHUB_IDX_H
				if h and not checkcaller() then
					local okh, r = pcall(h, self)
					if okh and r then return r end
				end
			end
			return old(self, key)
		end))
	end)
	if ok then _G.__ARHUB_IDXHOOK = true end
	return ok
end

function H.wbCast(ray)
	if _G.__ARHUB ~= GEN or not (W.on and W.method == "Origin Shift") then return nil end
	local o, d = ray.Origin, ray.Direction
	if d.Magnitude < 100 then return nil end
	local cam = workspace.CurrentCamera
	if not cam or (o - cam.CFrame.Position).Magnitude > 12 then return nil end
	local dir = d.Unit
	local newO = o + dir * W.range
	if W.jitter > 0 then
		local r = W.jitter
		newO = newO + Vector3.new((math.random() - 0.5) * 2 * r, (math.random() - 0.5) * 2 * r, (math.random() - 0.5) * 2 * r)
	end
	return Ray.new(newO, d - dir * W.range)
end

local function applyWallbang()
	if not W.on then return true end
	if W.method == "Map Ignore" then
		local ok = installIndexHook()
		H.wbStatus = ok and "Map Ignore active" or "hookmetamethod/newcclosure/checkcaller not available"
		return ok
	else
		local ok = H.installHooks and H.installHooks()
		H.wbStatus = ok and ("Origin Shift active (" .. tostring(H.hookStatus) .. ")") or "cast hook could not be installed"
		return ok
	end
end

local wbSw
wbSw = H.switch("Wallbang", UDim2.new(0.07, 0, 0.78, 0), W, "on", function(v)
	if v and not applyWallbang() then
		W.on = false
		pcall(function() wbSw.tog:Set(false) end)
		H.notify("Wallbang", "Failed: " .. tostring(H.wbStatus), "Warning", 6)
	end
end)
local wbBtn = wbSw.btn
wbBtn.setVisible(W.button)

onUnload(function()
	W.on = false
	_G.__ARHUB_IDX_H = nil
	H.wbCast = nil
end)

H.pjStatus = "not installed yet"
local pjModGrav, pjOrigShoot
local pjClient, pjOrigCreate

local function installProjectile()
	local st = {}
	pcall(function()
		local M = require(RS.Modules.GravityRaycastModule)
		if type(M) == "table" and type(M.projectileshoot) == "function" then
			if not pjOrigShoot then
				pjOrigShoot = M.projectileshoot
				pjModGrav = M
				M.projectileshoot = function(p5, p6, p7, p8, ...)
					if _G.__ARHUB == GEN and PJ.noDrop and typeof(p8) == "Vector3" then p8 = Vector3.zero end
					return pjOrigShoot(p5, p6, p7, p8, ...)
				end
			end
			st[#st + 1] = "no-drop"
		end
	end)
	pcall(function()
		local rf = game:GetService("ReplicatedFirst")
		local cf = rf:FindFirstChild("Client") and rf.Client:FindFirstChild("Utility") and rf.Client.Utility:FindFirstChild("ClientFunctions")
		local C = cf and require(cf)
		if type(C) == "table" and type(C.CreateProjectile) == "function" then
			if not pjOrigCreate then
				pjOrigCreate = C.CreateProjectile
				pjClient = C
				C.CreateProjectile = function(...)
					if _G.__ARHUB == GEN and PJ.aim and PJ.point then
						local a = table.pack(...)
						if a[1] == lp.Name and (a[2] == "Baseball" or a[2] == "Arrow") then
							a[4] = PJ.point
							return pjOrigCreate(table.unpack(a, 1, a.n))
						end
					end
					return pjOrigCreate(...)
				end
			end
			st[#st + 1] = "aim"
		end
	end)
	H.pjStatus = (#st > 0) and table.concat(st, " + ") or "projectile module not found"
	return #st > 0
end
onUnload(function()
	PJ.noDrop, PJ.aim, PJ.point = false, false, nil
	pcall(function() if pjModGrav and pjOrigShoot then pjModGrav.projectileshoot = pjOrigShoot end end)
	pcall(function() if pjClient and pjOrigCreate then pjClient.CreateProjectile = pjOrigCreate end end)
end)

local pjCircle = make("Circle", { Thickness = 1.5, NumSides = 64, Filled = false, Transparency = 0.8 })
bindFrame("ProjectileAim", Enum.RenderPriority.Camera.Value + 2, function()
	local cam = workspace.CurrentCamera
	if not cam then return end
	pjCircle.Visible = PJ.aim
	if PJ.aim then
		local vp = cam.ViewportSize
		pjCircle.Position = Vector2.new(vp.X / 2, vp.Y / 2)
		pjCircle.Radius = PJ.fov
		pjCircle.Color = Color3.fromRGB(120, 200, 255)
	end
	PJ.point = nil
	if not PJ.aim or not H.pickTarget then return end
	local hum = H.myHum()
	if not hum or H.hpOf(lp, hum) <= 0 then return end
	local pick = H.pickTarget({
		part = (PJ.part == "Head") and "Head" or "Hitbox", priority = "Closest", fov = PJ.fov,
		wall = PJ.visible, team = PJ.team, maxDist = PJ.maxDist,
	})
	if not pick then return end
	local char = pick.player.Character
	local part = pick.part
	local point = part.Position
	if PJ.part == "Hitbox Top (Headshot)" then
		local hb = char and char:FindFirstChild("Hitbox")
		if hb then point = hb.Position + Vector3.new(0, hb.Size.Y * 0.3, 0) end
	end
	if PJ.lead then
		local gun = nil
		pcall(function()
			local tool = H.toolOf(lp)
			gun = tool ~= "" and RS.Weapons:FindFirstChild(tool)
		end)
		local spd = gun and gun:FindFirstChild("Speed") and gun.Speed.Value * 0.07
		if spd and spd > 0 then
			local okv, vel = pcall(function() return part.AssemblyLinearVelocity end)
			if okv and vel then
				local dist = (point - cam.CFrame.Position).Magnitude
				point = point + vel * (dist / spd)
			end
		end
	end
	PJ.point = point
end)

local Wb = box(H.combatSub.SEMI, "Wallbang", "Right")
wbSw.tog = Wb.toggle("Wallbang (Server Validation?)", "Bullets go through walls (UNTESTED, the server may reject the hit)", W, "on", function(v) wbSw.set(v, true) end)
Wb.drop("Wallbang Method", { "Map Ignore", "Origin Shift" }, W, "method", function()
	if W.on then applyWallbang() end
end, "Map Ignore = the whole Map is ignored by bullet rays. Origin Shift = the ray starts a few studs further ahead (needs hookfunction)")
Wb.slider("Shift Range", 2, 60, 1, " studs", W, "range")
Wb.slider("WB Jitter Radius", 0, 5, 0.1, " studs", W, "jitter")
Wb.button("Test Shot", "crosshair", function()
	local ok = applyWallbang()
	H.notify("Wallbang", (ok and "OK: " or "Failed: ") .. tostring(H.wbStatus) .. ". Test shot sent, aim at an enemy behind a wall.", ok and "Info" or "Warning", 6)
	if H.fireTap then pcall(H.fireTap) end
end)

local Pj = box(H.combatSub.SEMI, "Projectile Weapons", "Left")
Pj.toggle("Silent Aim Projectile (Work)", "Projectile bullets are aimed at the enemy closest to your crosshair", PJ, "aim", function(v)
	if v and not installProjectile() then
		PJ.aim = false
		H.notify("Projectile", "Failed: " .. tostring(H.pjStatus), "Warning", 6)
	end
end)
Pj.drop("Projectile Part", { "Hitbox Top (Headshot)", "Hitbox Center", "Head" }, PJ, "part", nil,
	"Projectile bullets hit the Hitbox part. A hit in the top 80% of the Hitbox counts as a headshot")
Pj.toggle("Lead Target", "Aim ahead of moving enemies (uses the weapon's Speed x 0.07)", PJ, "lead")
Pj.slider("Projectile FOV", 30, 500, 5, " px", PJ, "fov")
Pj.toggle("Visible Only", "Ignore enemies behind walls", PJ, "visible")
Pj.toggle("Team Check", "Ignore your own team", PJ, "team")
Pj.toggle("No Bullet Drop (?)", "Projectile bullet gravity is set to zero", PJ, "noDrop", function(v)
	if v and not installProjectile() then
		PJ.noDrop = false
		H.notify("Projectile", "Failed: " .. tostring(H.pjStatus), "Warning", 6)
	end
end)
Pj.slider("Projectile Max Dist", 100, 3000, 50, " studs", PJ, "maxDist")
Pj.info("Scope", "Only weapons whose bullets are created by the client (Slingshot, Ice Stars, Crossbow/Arrow, etc.). Rocket & Grenade (M79, Arm Cannon) are simulated by the server, so they are not affected.")
end

--------------------------------------------------------------------------------
-- WEAPON : Gun Mods + skins
--------------------------------------------------------------------------------
do
local W = {
	inf1 = false, inf2 = false, inf3 = false, infRange = false,
	rapid = false, rapidMul = 2, auto = false, bullet = false, bulletMul = 3,
	fastReload = false, reloadSpeed = 10,
	noRecoil = false, noRecoilV2 = false, noSpread = false, noSpreadV2 = false,
}
CFG.w = W

local function wkspc(name)
	local w = RS:FindFirstChild("wkspc")
	return w and w:FindFirstChild(name)
end

local function heldName()
	local n = toolOf(lp)
	if n ~= "" then return n end
	local cam = workspace.CurrentCamera
	local ok, real = pcall(function()
		local arms = cam and cam:FindFirstChild("Arms")
		return arms and arms:GetAttribute("Real")
	end)
	if ok and type(real) == "string" and real ~= "" then return real end
	return weaponForLevel(levelOf(lp))
end

local function heldGun()
	local st = H.game and H.game.state
	local g = st and rawget(st, "gun")
	if typeof(g) == "Instance" and g.Parent then return g end
	local wf = RS:FindFirstChild("Weapons")
	local n = heldName()
	return (wf and n ~= "") and wf:FindFirstChild(n) or nil
end

local FIELDS = {
	rapid = { FireRate = true, BFireRate = true, FireDelay = true },
	auto = { Auto = true, AutoFire = true, Automatic = true, AutoShoot = true, AutoGun = true },
	fastReload = { ReloadTime = true, EReloadTime = true },
	noRecoil = { RecoilControl = true, Recoil = true, CamShake = true },
	noSpread = { MaxSpread = true, Spread = true, SpreadControl = true },
	infRange = { Range = true },
	bullet = { Bullets = true, BulletCount = true, Pellets = true, ShotCount = true, ShotgunBullets = true, NumBullets = true },
}

local saved = {}
local targets = {}
local scanAt = -10

local function rescan()
	local list = {}
	local wf = RS:FindFirstChild("Weapons")
	if wf then
		for _, d in ipairs(wf:GetDescendants()) do
			if d:IsA("ValueBase") then
				for mod, names in pairs(FIELDS) do
					if names[d.Name] then list[#list + 1] = { v = d, mod = mod } end
				end
			end
		end
	end
	targets = list
	scanAt = os.clock()
end

local function restoreAllMods()
	for v, orig in pairs(saved) do
		pcall(function() if v.Parent then v.Value = orig end end)
		saved[v] = nil
	end
end

local function applyMods()
	if os.clock() - scanAt > 5 then rescan() end
	local want = {}
	for _, t in ipairs(targets) do
		local v, mod = t.v, t.mod
		if v.Parent and W[mod] then
			local orig = saved[v]
			if orig == nil then orig = v.Value end
			local val
			if mod == "rapid" then
				if type(orig) == "number" then val = orig / math.max(1, W.rapidMul) end
			elseif mod == "auto" then
				val = true
			elseif mod == "fastReload" then
				if type(orig) == "number" then val = orig / math.max(1, W.reloadSpeed) end
			elseif mod == "bullet" then
				if type(orig) == "number" then val = math.max(1, math.floor(orig * math.max(1, W.bulletMul))) end
			elseif mod == "infRange" then
				if type(orig) == "number" then val = 100000 end
			else
				if type(orig) == "number" then val = 0 end
			end
			if val ~= nil then
				if saved[v] == nil then saved[v] = orig end
				if v.Value ~= val then v.Value = val end
				want[v] = true
			end
		end
	end
	for v in pairs(saved) do
		if not want[v] then
			pcall(function() if v.Parent then v.Value = saved[v] end end)
			saved[v] = nil
		end
	end
end

loop(0.2, applyMods, "gunmods")
onUnload(restoreAllMods)

local function setCurse(on)
	local c = wkspc("CurrentCurse")
	if c then pcall(function() c.Value = on and "Infinite Ammo" or "" end) end
end

loop(0.05, function()
	if not W.inf2 then return end
	local vars = lp.PlayerGui:FindFirstChild("GUI")
	vars = vars and vars:FindFirstChild("Client")
	vars = vars and vars:FindFirstChild("Variables")
	if not vars then return end
	local a, b = vars:FindFirstChild("ammocount"), vars:FindFirstChild("ammocount2")
	if a then a.Value = 99 end
	if b then b.Value = 99 end
end, "inf2")

loop(0.05, function()
	if not W.inf3 then return end
	local st = H.game and H.game.state
	if not st then return end
	local gun = heldGun()
	local mag = gun and gun:FindFirstChild("Ammo")
	if mag and tonumber(mag.Value) then
		local cur = rawget(st, "ammocount")
		if type(cur) == "number" and cur < mag.Value then st.ammocount = mag.Value end
	end
end, "inf3")

onUnload(function()
	if W.inf1 then setCurse(false) end
	_G.__ARHUB_NORECOIL = false
end)

-- arms & gun skin (first person viewmodel)
local K = {
	arm = false, armMat = "ForceField", armColor = Color3.fromRGB(255, 59, 127),
	gun = false, gunMat = "Neon", gunColor = Color3.fromRGB(80, 255, 140),
	armRainbow = false, armRainbowSpeed = 5,
	gunRainbow = false, gunRainbowSpeed = 5,
}
CFG.k = K
local MATS = {
	"ForceField", "Neon", "Glass", "SmoothPlastic", "Plastic", "Metal", "DiamondPlate", "Foil",
	"Ice", "Grass", "Marble", "Granite", "Brick", "Wood", "Pebble", "Sand", "Fabric", "Slate", "Concrete", "Cobblestone",
}
local function matOf(n)
	local ok, m = pcall(function() return Enum.Material[n] end)
	return (ok and m) or Enum.Material.Plastic
end

local skinSaved = setmetatable({}, { __mode = "k" })
local armsRef, partsArm, partsGun, scanT = nil, {}, {}, 0

local function isArmPart(d)
	local n = d.Name:lower()
	return n:find("arm", 1, true) or n:find("hand", 1, true) or n:find("glove", 1, true)
		or n:find("sleeve", 1, true) or n:find("finger", 1, true) or n:find("wrist", 1, true)
end

local function rescanSkin(arms)
	partsArm, partsGun = {}, {}
	for _, d in ipairs(arms:GetDescendants()) do
		if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" and (d.Transparency < 0.99 or skinSaved[d]) then
			if isArmPart(d) then partsArm[#partsArm + 1] = d else partsGun[#partsGun + 1] = d end
		end
	end
end

local function skinApply(d, mat, col, isArm)
	local s = skinSaved[d]
	if not s then
		s = { arm = isArm, color = d.Color, mat = d.Material, sa = {} }
		if d:IsA("MeshPart") then s.tex = d.TextureID end
		skinSaved[d] = s
		for _, c in ipairs(d:GetChildren()) do
			if c:IsA("SurfaceAppearance") then s.sa[#s.sa + 1] = c end
		end
	end
	if d.Material ~= mat then d.Material = mat end
	if d.Color ~= col then d.Color = col end
	if s.tex ~= nil and d.TextureID ~= "" then d.TextureID = "" end
	for _, c in ipairs(s.sa) do
		if c.Parent == d then c.Parent = nil end
	end
end

local function skinRestore(onlyArm)
	for d, s in pairs(skinSaved) do
		if onlyArm == nil or s.arm == onlyArm then
			pcall(function()
				d.Color = s.color
				d.Material = s.mat
				if s.tex ~= nil then d.TextureID = s.tex end
				for _, c in ipairs(s.sa) do c.Parent = d end
			end)
			skinSaved[d] = nil
		end
	end
end

bindFrame("Skin", Enum.RenderPriority.Camera.Value + 6, function()
	if not (K.arm or K.gun) then return end
	local cam = workspace.CurrentCamera
	local arms = cam and cam:FindFirstChild("Arms")
	if not arms then return end
	local now = os.clock()
	if arms ~= armsRef or now - scanT > 0.4 then
		armsRef, scanT = arms, now
		rescanSkin(arms)
	end
	if K.arm then
		local m = matOf(K.armMat)
		local rbA = K.armRainbow and Color3.fromHSV((now * K.armRainbowSpeed * 0.08) % 1, 1, 1) or nil
		local c = rbA or K.armColor
		for _, d in ipairs(partsArm) do if d.Parent then skinApply(d, m, c, true) end end
	end
	if K.gun then
		local m = matOf(K.gunMat)
		local rbG = K.gunRainbow and Color3.fromHSV((now * K.gunRainbowSpeed * 0.08) % 1, 1, 1) or nil
		local c = rbG or K.gunColor
		for _, d in ipairs(partsGun) do if d.Parent then skinApply(d, m, c, false) end end
	end
end)
onUnload(function() skinRestore(nil) end)

-- UI
local GKEYS = { "inf1", "inf2", "inf3", "infRange", "rapid", "auto", "fastReload", "noRecoil", "noRecoilV2", "bullet", "noSpread", "noSpreadV2" }
local lastCurse = false
local G
G = H.gate("Gun Mods", UDim2.new(0.93, 0, 0.14, 0), W, GKEYS, function()
	if W.inf1 ~= lastCurse then
		lastCurse = W.inf1
		setCurse(W.inf1)
	end
	_G.__ARHUB_NORECOIL = W.noRecoilV2 and true or false
	if W.inf3 then H.resolveGame() end
	if W.noRecoilV2 or W.noSpreadV2 then
		if not H.installHooks() then
			notify("Gun Mods", "Hook could not be installed on this executor (" .. tostring(H.hookStatus) .. ")", "Warning", 6)
		end
	end
end)
local gsw = G.sw
onUnload(function() if gsw and gsw.btn then pcall(function() gsw.btn.setVisible(false) end) end end)

local GT = H.subTab(Tabs.Weapon, "GUN MODS", "crosshair")

local function gm(gb, label, desc, key) gb.toggle(label, desc, G.U, key, function() G.sync() end) end

local Ammo = box(GT, "Ammo & Range", "Left")
gm(Ammo, "Infinite AmmoV1", "The game's built-in curse: bullets never run out", "inf1")
gm(Ammo, "Infinite AmmoV2", "Force the on-screen ammo number to 99", "inf2")
gm(Ammo, "Infinite AmmoV3", "Refill the magazine through the game's internal state", "inf3")
gm(Ammo, "Infinite Range", "Extreme shooting range", "infRange")

local Info = box(GT, "Weapon Info", "Left")
Info.button("Show Current Gun", "info", function()
	local gun = heldGun()
	if not gun then notify("Weapon", "Weapon not detected yet", "Warning") return end
	local function val(n)
		local v = gun:FindFirstChild(n)
		return v and tostring(v.Value) or "-"
	end
	notify("Weapon: " .. gun.Name, string.format("FireRate %s | Ammo %s | Reload %s | Range %s | Auto %s",
		val("FireRate"), val("Ammo"), val("ReloadTime"), val("Range"), val("Auto")), "Info", 7)
end)
Info.button("Check Hooks", "shield", function()
	H.installHooks()
	notify("Hooks", H.hookStatus, "Info", 6)
end)
Info.button("Restore All Weapon Values", "undo", function()
	for _, k in ipairs({ "rapid", "auto", "fastReload", "noRecoil", "noSpread", "infRange", "bullet" }) do
		W[k] = false
		G.U[k] = false
	end
	restoreAllMods()
	notify("Weapon", "Original values restored. Turn off any toggles that are still on in the UI.", "Info", 5)
end)
Info.info("Note", "All weapon value changes are client-side only and the original values are saved, so they can be safely restored. Whether the server accepts the changed fire rate / ammo cannot be guaranteed, so use them reasonably.")

local Fire = box(GT, "Fire & Reload", "Right")
gm(Fire, "Rapid Fire Multiplier", "Speed up weapon fire rate", "rapid")
Fire.slider("Rapid Fire Rate", 2, 8, 1, "x", W, "rapidMul")
gm(Fire, "Always Auto", "Every weapon becomes full auto", "auto")
gm(Fire, "Fast Reload", "Much faster reload", "fastReload")
Fire.slider("Reload Speed", 2, 40, 1, "x", W, "reloadSpeed")
gm(Fire, "Bullet Multiplier (?)", "Multiply the number of bullets per shot. Doesn't work on projectile weapons", "bullet")
Fire.slider("Bullet Multiplier Value", 2, 10, 1, "x", W, "bulletMul")

local Acc = box(GT, "Accuracy", "Right")
gm(Acc, "No Recoil", "V1: sets the weapon RecoilControl to zero", "noRecoil")
gm(Acc, "No RecoilV2", "V2: skips the game's ShakeCam (hook)", "noRecoilV2")
gm(Acc, "No Spread", "V1: sets the weapon MaxSpread to zero", "noSpread")
gm(Acc, "No SpreadV2", "V2: bullets always go straight to the crosshair (hook)", "noSpreadV2")

local VSkin = H.subTab(Tabs.Weapon, "VISUAL SKIN", "palette")
local Arms = box(VSkin, "Arms Visual", "Left")
Arms.toggle("Arm Skin", "Change arm material & color (first person)", K, "arm", function(v)
	if not v then skinRestore(true) end
end)
Arms.drop("Arm Material", MATS, K, "armMat")
Arms.color("Arm Color", K, "armColor")
Arms.toggle("Arm Rainbow Color Skin", "Arm color cycles through rainbow (overrides Arm Color)", K, "armRainbow")
Arms.slider("Arm Rainbow Color Speed", 1, 30, 1, "", K, "armRainbowSpeed")

local GunV = box(VSkin, "Gun Visual", "Right")
GunV.toggle("Gun Skin", "Change gun material & color (first person)", K, "gun", function(v)
	if not v then skinRestore(false) end
end)
GunV.drop("Gun Material", MATS, K, "gunMat")
GunV.color("Gun Color", K, "gunColor")
GunV.toggle("Gun Rainbow Color Skin", "Gun color cycles through rainbow (overrides Gun Color)", K, "gunRainbow")
GunV.slider("Gun Rainbow Color Speed", 1, 30, 1, "", K, "gunRainbowSpeed")
end

--------------------------------------------------------------------------------
-- COSMETIC + ACCOUNT
--------------------------------------------------------------------------------
do
local C = {
	melee = "", ann = "", crate = "", skin = "", card = "",
	meleeQ = "", annQ = "", skinQ = "", cardQ = "",
}
CFG.c = C
local ACCT = {
	active = false, level = 100, kill = 5000, kd = 2.5, hs = 35, win = 60,
	roundsWon = 300, roundsPlayed = 500, total = 500,
}
CFG.ac = ACCT

local NONE = "(not loaded)"

local function imagesFolder(cat)
	local idata = RS:FindFirstChild("ItemData")
	local imgs = idata and idata:FindFirstChild("Images")
	return imgs and imgs:FindFirstChild(cat)
end

local function listOf(cat)
	local f = imagesFolder(cat)
	local out = {}
	if f then
		for _, c in ipairs(f:GetChildren()) do out[#out + 1] = c.Name end
	end
	table.sort(out)
	if #out == 0 then out = { NONE } end
	return out
end

pcall(function()
	local idata = RS:WaitForChild("ItemData", 6)
	if idata then idata:WaitForChild("Images", 4) end
end)

local LISTS = {
	Melees = listOf("Melees"), Skins = listOf("Skins"), Announcers = listOf("Announcers"),
	Cards = listOf("Cards"), Crate = listOf("Crate"),
}
C.melee, C.skin, C.ann, C.card, C.crate = LISTS.Melees[1], LISTS.Skins[1], LISTS.Announcers[1], LISTS.Cards[1], LISTS.Crate[1]

local pvGui = Instance.new("ScreenGui")
pvGui.Name = "ARHub_Preview"
pvGui.ResetOnSpawn = false
pvGui.IgnoreGuiInset = true
pvGui.DisplayOrder = 930
pvGui.Parent = guiParent
onUnload(function() pcall(function() pvGui:Destroy() end) end)
local pvImg = Instance.new("ImageLabel")
pvImg.AnchorPoint = Vector2.new(1, 0)
pvImg.Position = UDim2.new(1, -12, 0, 60)
pvImg.Size = UDim2.fromOffset(110, 110)
pvImg.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
pvImg.BackgroundTransparency = 0.2
pvImg.Visible = false
pvImg.Parent = pvGui
Instance.new("UICorner", pvImg).CornerRadius = UDim.new(0, 8)
local pvStroke = Instance.new("UIStroke")
pvStroke.Color = Color3.fromRGB(255, 59, 127)
pvStroke.Thickness = 1.5
pvStroke.Parent = pvImg
local pvToken = 0
local function preview(cat, name)
	local f = imagesFolder(cat)
	local it = f and f:FindFirstChild(name)
	if not it then return end
	local img
	if it:IsA("StringValue") then img = it.Value
	elseif it:IsA("ImageLabel") or it:IsA("ImageButton") then img = it.Image end
	if type(img) ~= "string" or img == "" then return end
	if not img:find("rbxassetid") and tonumber(img) then img = "rbxassetid://" .. img end
	pvImg.Image = img
	pvImg.Visible = true
	pvToken = pvToken + 1
	local my = pvToken
	task.delay(3, function() if pvToken == my then pvImg.Visible = false end end)
end

local function findMatch(cat, q)
	q = (q or ""):lower()
	if q == "" then return nil end
	for _, n in ipairs(LISTS[cat]) do
		if n:lower():find(q, 1, true) then return n end
	end
	return nil
end

local FIELD = { Melees = "Melee", Skins = "Skin", Announcers = "Announcer", Cards = "Card" }
local applied = {}
local origVal = {}

local function dataFolder() return lp:FindFirstChild("Data") or lp:WaitForChild("Data", 2) end

local function refreshSkin(name)
	pcall(function()
		if firesignal then
			firesignal(RS.Events.CharacterLoaded.OnClientEvent, lp.Character, name)
		end
	end)
end

local function refreshMelee()
	task.spawn(function()
		task.wait(0.15)
		local d = dataFolder()
		local sk = d and d:FindFirstChild("Skin")
		refreshSkin(sk and sk.Value or "")
	end)
end

local function writeField(cat, name)
	local d = dataFolder()
	local v = d and d:FindFirstChild(FIELD[cat])
	if not v then return false end
	if origVal[cat] == nil then origVal[cat] = v.Value end
	pcall(function() v.Value = name end)
	if cat == "Skins" then
		local sl = v:FindFirstChild("Sleeve")
		if sl then pcall(function() sl.Value = name end) end
		refreshSkin(name)
	elseif cat == "Melees" then
		refreshMelee()
	end
	return true
end

local function doApply(cat, selKey, qKey)
	local name = findMatch(cat, C[qKey]) or C[selKey]
	if not name or name == NONE then notify(FIELD[cat], "Item list not loaded in this game yet", "Warning") return end
	if writeField(cat, name) then
		applied[cat] = name
		preview(cat, name)
		notify(FIELD[cat], "Applied: " .. name .. ((cat == "Skins" or cat == "Melees") and " (respawn if you do not see it)" or ""), "Success", 5)
	else
		local d = dataFolder()
		local names = {}
		if d then for _, c in ipairs(d:GetChildren()) do names[#names + 1] = c.Name end end
		notify(FIELD[cat], "Field '" .. FIELD[cat] .. "' not found in your Data. Found: " .. (#names > 0 and table.concat(names, ", ") or "no Data folder"), "Error", 9)
	end
end

local function doReset(cat)
	local d = dataFolder()
	local v = d and d:FindFirstChild(FIELD[cat])
	if v and origVal[cat] ~= nil then
		pcall(function() v.Value = origVal[cat] end)
		if cat == "Skins" then
			local sl = v:FindFirstChild("Sleeve")
			if sl then pcall(function() sl.Value = origVal[cat] end) end
			refreshSkin(origVal[cat])
		elseif cat == "Melees" then
			refreshMelee()
		end
	end
	applied[cat] = nil
	origVal[cat] = nil
	notify(FIELD[cat], "Restored to the original value", "Info")
end

loop(2, function()
	for cat, name in pairs(applied) do
		local d = dataFolder()
		local v = d and d:FindFirstChild(FIELD[cat])
		if v and v.Value ~= name then writeField(cat, name) end
	end
end, "cosreapply")
track(lp.CharacterAdded:Connect(function()
	task.wait(1.5)
	if applied.Skins then refreshSkin(applied.Skins) end
end))
onUnload(function()
	for cat in pairs(applied) do pcall(doReset, cat) end
end)

local function search(gb, label, key, cat, selKey)
	local ok = pcall(function()
		gb.gb:CreateInput({
			Name = label, Placeholder = "type a name...",
			Callback = function(v)
				C[key] = tostring(v or "")
				local m = findMatch(cat, C[key])
				if m then C[selKey] = m preview(cat, m) notify(label, "Match: " .. m, "Info", 3) end
			end,
		})
	end)
	if not ok then gb.info(label, "Text input isn't supported by this library, use the dropdown.") end
end

local DROPS = {}
local function pickDrop(gb, label, cat, selKey)
	local d = gb.drop(label, LISTS[cat], C, selKey, function(v) preview(cat, v) end)
	DROPS[#DROPS + 1] = { d = d, cat = cat, key = selKey }
	return d
end

local function refreshLists()
	LISTS.Melees, LISTS.Skins, LISTS.Announcers = listOf("Melees"), listOf("Skins"), listOf("Announcers")
	LISTS.Cards, LISTS.Crate = listOf("Cards"), listOf("Crate")
	for _, x in ipairs(DROPS) do
		pcall(function() x.d:SetValues(LISTS[x.cat]) end)
		if not table.find(LISTS[x.cat], C[x.key]) then C[x.key] = LISTS[x.cat][1] end
	end
end

-- COSMETIC
local Mel = box(Tabs.Cosmetic, "Melee Skin", "Left")
pickDrop(Mel, "Select Melee", "Melees", "melee")
search(Mel, "Search Melee", "meleeQ", "Melees", "melee")
Mel.button("Apply Melee", "check", function() doApply("Melees", "melee", "meleeQ") end)
Mel.button("Reset Melee", "undo", function() doReset("Melees") end)
Mel.button("Refresh Item Lists", "refresh-cw", function()
	refreshLists()
	notify("Cosmetic", string.format("Lists refreshed: %d melees, %d skins, %d announcers, %d cards, %d crates",
		#LISTS.Melees, #LISTS.Skins, #LISTS.Announcers, #LISTS.Cards, #LISTS.Crate), "Info", 6)
end)

local Ann = box(Tabs.Cosmetic, "Announcer", "Left")
pickDrop(Ann, "Select Announcer", "Announcers", "ann")
search(Ann, "Search Announcer", "annQ", "Announcers", "ann")
Ann.button("Apply Announcer", "check", function() doApply("Announcers", "ann", "annQ") end)
Ann.button("Reset Announcer", "undo", function() doReset("Announcers") end)

local Cr = box(Tabs.Cosmetic, "Crates", "Left")
pickDrop(Cr, "Select Crate", "Crate", "crate")
Cr.button("Crate Info", "info", function()
	local f = imagesFolder("Crate")
	local it = f and f:FindFirstChild(C.crate)
	if not it then notify("Crates", "Crate not loaded yet", "Warning") return end
	preview("Crate", C.crate)
	notify("Crate", C.crate .. " | crates found: " .. #LISTS.Crate, "Info", 5)
end)
Cr.button("Open Crate", "box", function()
	if C.crate == NONE then notify("Crates", "Crate not loaded yet", "Warning") return end
	Airflow:Confirm({
		Title = "Open Crate?",
		Content = "This BUYS and then opens " .. C.crate .. " with your in-game money through the game server. Continue?",
		ConfirmText = "Buy & Open", CancelText = "Cancel",
		Callback = function()
			local ok1 = pcall(function() RS.Events.BuyItem:FireServer({ "BuyItem", "Crate", C.crate }) end)
			task.wait(0.4)
			local ok2 = pcall(function() RS.Events.OpenCase:FireServer(C.crate) end)
			notify("Crates", (ok1 and ok2) and "Request sent to the server" or "Crate remote not found", (ok1 and ok2) and "Info" or "Error", 5)
		end,
	})
end, "Primary")

local Sk = box(Tabs.Cosmetic, "Skin", "Right")
pickDrop(Sk, "Select Skin", "Skins", "skin")
search(Sk, "Search Skin", "skinQ", "Skins", "skin")
Sk.button("Apply Skin", "check", function() doApply("Skins", "skin", "skinQ") end)
Sk.button("Reset Skin", "undo", function() doReset("Skins") end)
Sk.info("Note", "A skin in Arsenal is one global choice, not per weapon. The effect shows on your side; whether other players see it depends on the game.")

local Cd = box(Tabs.Cosmetic, "Card", "Right")
pickDrop(Cd, "Select Card", "Cards", "card")
search(Cd, "Search Card", "cardQ", "Cards", "card")
Cd.button("Apply Card", "check", function() doApply("Cards", "card", "cardQ") end)
Cd.button("Reset Card", "undo", function() doReset("Cards") end)

-- ACCOUNT : stats spoofer (local screen only)
local function fireStats()
	local ok = pcall(function()
		firesignal(RS.Events.GetStatData.OnClientEvent, {
			Level = ACCT.level, Kills = ACCT.kill, KDR = ACCT.kd,
			HeadshotPercent = ACCT.hs, WinPercent = ACCT.win,
			RoundsWon = ACCT.roundsWon, RoundsPlayed = ACCT.roundsPlayed,
			TotalRounds = ACCT.total,
			Card = (applied.Cards or C.card) ~= NONE and (applied.Cards or C.card) or "Default",
		})
	end)
	return ok
end
loop(1, function()
	if ACCT.active then fireStats() end
end, "statspoof")

local St = box(Tabs.Account, "Stats Spoofer", "Left")
St.slider("Level", 1, 9999, 1, "", ACCT, "level")
St.slider("Kill", 0, 999999, 100, "", ACCT, "kill")
St.slider("K/D Ratio", 0, 50, 0.1, "", ACCT, "kd")
St.slider("Headshot %", 0, 100, 1, "%", ACCT, "hs")
St.slider("Win %", 0, 100, 1, "%", ACCT, "win")
St.slider("Rounds Won", 0, 99999, 10, "", ACCT, "roundsWon")
St.slider("Rounds Played", 0, 99999, 10, "", ACCT, "roundsPlayed")
St.slider("Total Rounds", 0, 99999, 10, "", ACCT, "total")
St.toggle("Active Modify Stats", "Show the numbers above on your stats screen (only on your side)", ACCT, "active", function(v)
	if v and not firesignal then
		ACCT.active = false
		notify("Stats", "Your executor doesn't support firesignal", "Warning", 5)
	elseif v then
		if fireStats() then notify("Stats", "Stats shown. This only applies on your screen.", "Success", 4)
		else notify("Stats", "Game stats event not found", "Error", 5) end
	end
end)
St.button("Scan Game Data", "search", function()
	local lines = {}
	local function dump(inst, depth, prefix)
		if depth > 3 then return end
		for _, c in ipairs(inst:GetChildren()) do
			if #lines > 700 then return end
			lines[#lines + 1] = prefix .. c.Name .. " [" .. c.ClassName .. "]" .. (c:IsA("ValueBase") and (" = " .. tostring(c.Value)) or "")
			dump(c, depth + 1, prefix .. "  ")
		end
	end
	lines[#lines + 1] = "== Player =="
	dump(lp, 1, "")
	lines[#lines + 1] = "== ReplicatedStorage =="
	dump(RS, 1, "")
	local txt = table.concat(lines, "\n")
	if setclipboard then
		pcall(setclipboard, txt)
		notify("Scan", #lines .. " lines copied to the clipboard. Paste them into chat.", "Success", 6)
	else
		notify("Scan", "Your executor doesn't support the clipboard", "Warning")
	end
end)
end

--------------------------------------------------------------------------------
-- PLAYER (Char): camera, movement, extra movement, anti-aim
--------------------------------------------------------------------------------
do
local P = {
	fov = 70, fovSet = false,
	tp = false, tpDist = 6, tpHeight = 2, tpX = 0, hideArm = false, hideChar = false,
	walk = false, walkMethod = "CFrame", walkSpeed = 40,
	jump = false, jumpMethod = "Velocity", jumpPower = 60,
	fly = false, flySpeed = 60,
	grav = false, gravValue = 56,
	noclip = false, infJump = false, bunny = false, bhop = false, bhopBoost = 6,
	aa = false, aaMode = "Spin", aaSpeed = 30, aaJitter = 80,
	aaScrRange = 2, aaScrRate = 6,
	aaRollSpeed = 20, aaRollRate = 2, aaScrRot = 4,
	btnCam = true, btnAA = true,
}
CFG.p = P

local function fixCollision(char)
	char = char or lp.Character
	if not char then return end
	for _, p in ipairs(char:GetDescendants()) do
		if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
			pcall(function() p.CanCollide = true end)
		end
	end
end

local flyBV
local function stopFly()
	if flyBV then flyBV:Destroy() flyBV = nil end
	local hum = myHum()
	if hum then hum.PlatformStand = false end
end

local GROUND = {
	[Enum.HumanoidStateType.Running] = true,
	[Enum.HumanoidStateType.Landed] = true,
	[Enum.HumanoidStateType.RunningNoPhysics] = true,
}

bindFrame("PlayerMove", Enum.RenderPriority.Character.Value + 1, function(dt)
	local cam = workspace.CurrentCamera
	local hum, root = myHum(), myRoot()
	if not (hum and root and cam) then return end

	if P.fly then
		if not flyBV or not flyBV.Parent then
			flyBV = Instance.new("BodyVelocity")
			flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
			flyBV.Velocity = Vector3.zero
			flyBV.Parent = root
		end
		hum.PlatformStand = true
		local cf = cam.CFrame
		local move = hum.MoveDirection
		if move.Magnitude > 0.05 then
			local look, right = cf.LookVector, cf.RightVector
			local fl = Vector3.new(look.X, 0, look.Z)
			local fr = Vector3.new(right.X, 0, right.Z)
			local fwd = (fl.Magnitude > 0) and move:Dot(fl.Unit) or 0
			local side = (fr.Magnitude > 0) and move:Dot(fr.Unit) or 0
			flyBV.Velocity = (look * fwd + right * side) * P.flySpeed
		else
			flyBV.Velocity = Vector3.zero
		end
		if not P.aa then
			root.CFrame = CFrame.new(root.Position, root.Position + Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z))
		end
	elseif flyBV then
		stopFly()
	end

	if P.walk and not P.fly then
		local md = hum.MoveDirection
		if md.Magnitude > 0.05 then
			if P.walkMethod == "CFrame" then
				local extra = math.max(P.walkSpeed - 16, 0)
				root.CFrame = root.CFrame + Vector3.new(md.X, 0, md.Z) * extra * dt
			elseif P.walkMethod == "Velocity" then
				local v = md * P.walkSpeed
				root.AssemblyLinearVelocity = Vector3.new(v.X, root.AssemblyLinearVelocity.Y, v.Z)
			else
				hum.WalkSpeed = P.walkSpeed
			end
		end
	end

	if (P.bunny or P.bhop) and not P.fly and GROUND[hum:GetState()] then
		local md = hum.MoveDirection
		local moving = md.Magnitude > 0.1
		if P.bunny or moving then
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
			if P.bhop and moving then
				root.AssemblyLinearVelocity = root.AssemblyLinearVelocity + Vector3.new(md.X, 0, md.Z) * P.bhopBoost
			end
		end
	end

	if P.noclip then
		local c = lp.Character
		if c then
			for _, part in ipairs(c:GetDescendants()) do
				if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
			end
		end
	end
end)

local blockSpinRef

local function bindJump(char)
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	track(hum.Jumping:Connect(function(active)
		if not (P.jump and active) then return end
		local root = char:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local m = P.jumpMethod
		if m == "Velocity" then
			root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, P.jumpPower, root.AssemblyLinearVelocity.Z)
		elseif m == "Impulse" then
			root:ApplyImpulse(Vector3.new(0, P.jumpPower * root.AssemblyMass, 0))
		elseif m == "CFrame" then
			root.CFrame = root.CFrame + Vector3.new(0, P.jumpPower * 0.12, 0)
		end
	end))
end
track(lp.CharacterAdded:Connect(function(c)
	task.wait(0.5)
	bindJump(c)
	fixCollision(c)
	flyBV = nil
	if P.aa then blockSpinRef(c) end
end))
bindJump(lp.Character)

track(UserInputService.JumpRequest:Connect(function()
	if not P.infJump then return end
	local hum = myHum()
	if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end))

-- anti-aim
local aaAngle, aaSign = 0, 1
local aaBlock, aaRot
local function blockSpin(char)
	char = char or lp.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if aaBlock then aaBlock:Disconnect() aaBlock = nil end
	if aaRot then aaRot:Disconnect() aaRot = nil end
	if hum then hum.AutoRotate = false end
	if not char then return end
	aaBlock = char.ChildAdded:Connect(function(c)
		if c:IsA("BodyGyro") or c:IsA("AlignOrientation") or c:IsA("BodyAngularVelocity") then
			pcall(function() c:Destroy() end)
		end
	end)
	if hum then
		aaRot = hum:GetPropertyChangedSignal("AutoRotate"):Connect(function() hum.AutoRotate = false end)
	end
end
blockSpinRef = function(c) blockSpin(c) end

local function unblockSpin()
	if aaBlock then aaBlock:Disconnect() aaBlock = nil end
	if aaRot then aaRot:Disconnect() aaRot = nil end
	local hum = myHum()
	if hum then hum.AutoRotate = true end
	local root = myRoot()
	if root then root.AssemblyAngularVelocity = Vector3.zero end
end
onUnload(function() unblockSpin() stopFly() end)

local SLOTS = { "Neck", "RightShoulder", "LeftShoulder", "RightHip", "LeftHip" }
local EXTRA = { "RightElbow", "LeftElbow", "RightKnee", "LeftKnee", "Waist" }
local ROOTS = { "Root", "RootJoint" }
local joints = setmetatable({}, { __mode = "k" })
local scrambled, scrAcc = false, 0
local rollAxis, rollDir, rollAngle, rollAcc = Vector3.new(0, 1, 0), 1, 0, 0
local rollJoint
local cleanAcc = 0

local function restoreJoints()
	for m, c0 in pairs(joints) do
		pcall(function() if m.Parent then m.C0 = c0 end end)
		joints[m] = nil
	end
	rollJoint = nil
end

local function jointOf(char, n)
	local m = char:FindFirstChild(n, true)
	if m and m:IsA("Motor6D") then
		if joints[m] == nil then joints[m] = m.C0 end
		return m
	end
end

local function randUnit()
	local v = Vector3.new(math.random() * 2 - 1, math.random() * 2 - 1, math.random() * 2 - 1)
	if v.Magnitude < 0.05 then return Vector3.new(0, 0, 1) end
	return v.Unit
end

local function scramble(char)
	local k = math.clamp(P.aaScrRange / 8, 0, 1)
	local rk = math.clamp(P.aaScrRot / 8, 0, 1)
	local ms = {}
	for _, n in ipairs(SLOTS) do
		local m = jointOf(char, n)
		if m then ms[#ms + 1] = m end
	end
	if #ms >= 2 and k > 0 then
		local perm = {}
		for i = 1, #ms do perm[i] = i end
		for i = #perm, 2, -1 do
			local j = math.random(1, i)
			perm[i], perm[j] = perm[j], perm[i]
		end
		for i, m in ipairs(ms) do
			local own = joints[m]
			local srcPos = joints[ms[perm[i]]].Position
			local newPos = own.Position + (srcPos - own.Position) * k
			local rot = CFrame.Angles(
				(math.random() * 2 - 1) * math.pi * rk,
				(math.random() * 2 - 1) * math.pi * rk,
				(math.random() * 2 - 1) * math.pi * rk)
			pcall(function() m.C0 = CFrame.new(newPos) * (own - own.Position) * rot end)
		end
	elseif rk > 0 then
		for _, m in ipairs(ms) do
			local own = joints[m]
			pcall(function()
				m.C0 = own * CFrame.Angles(
					(math.random() * 2 - 1) * math.pi * rk,
					(math.random() * 2 - 1) * math.pi * rk,
					(math.random() * 2 - 1) * math.pi * rk)
			end)
		end
	end
	for _, n in ipairs(EXTRA) do
		local m = jointOf(char, n)
		if m and rk > 0 then
			local own = joints[m]
			pcall(function()
				m.C0 = own * CFrame.Angles(
					(math.random() * 2 - 1) * math.pi * rk,
					(math.random() * 2 - 1) * math.pi * rk,
					(math.random() * 2 - 1) * math.pi * rk)
			end)
		end
	end
end

local function rollStep(char, dt)
	if not (rollJoint and rollJoint.Parent) then
		rollJoint = nil
		for _, n in ipairs(ROOTS) do
			rollJoint = jointOf(char, n)
			if rollJoint then break end
		end
	end
	if not rollJoint then return end
	rollAcc = rollAcc + dt
	if rollAcc >= 1 / math.max(P.aaRollRate, 0.5) then
		rollAcc = 0
		rollAxis = randUnit()
		rollDir = (math.random() < 0.5) and -1 or 1
	end
	rollAngle = (rollAngle + rollDir * P.aaRollSpeed * 12 * dt) % 360
	local base = joints[rollJoint]
	if base then
		pcall(function() rollJoint.C0 = base * CFrame.fromAxisAngle(rollAxis, math.rad(rollAngle)) end)
	end
end

local function softBody(char)
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part.CanCollide then
			pcall(function() part.CanCollide = false end)
		end
	end
end
onUnload(function()
	restoreJoints()
	fixCollision()
end)

bindFrame("AntiAim", Enum.RenderPriority.Character.Value + 3, function(dt)
	local chaosOn = P.aa and P.aaMode == "Chaos"
	if scrambled and not chaosOn then
		restoreJoints()
		if not P.noclip then fixCollision() end
		scrambled = false
	end
	if not P.aa then return end
	local hum, root = myHum(), myRoot()
	local cam = workspace.CurrentCamera
	if not (hum and root and cam) then return end
	local pos = root.Position
	if P.aaMode == "Chaos" then
		local char = lp.Character
		if char then
			scrambled = true
			cleanAcc = cleanAcc + dt
			if cleanAcc > 0.3 then
				cleanAcc = 0
				softBody(char)
			end
			scrAcc = scrAcc + dt
			if scrAcc >= 1 / math.max(P.aaScrRate, 1) then
				scrAcc = 0
				scramble(char)
			end
			rollStep(char, dt)
		end
		root.AssemblyAngularVelocity = Vector3.zero
		return
	end
	if P.aaMode == "Spin" then
		aaAngle = (aaAngle + P.aaSpeed * 36 * dt) % 360
		root.CFrame = CFrame.new(pos) * CFrame.Angles(0, math.rad(aaAngle), 0)
	else
		local look = cam.CFrame.LookVector
		local flat = Vector3.new(look.X, 0, look.Z)
		if flat.Magnitude < 0.01 then return end
		local base = CFrame.lookAt(pos, pos - flat)
		if P.aaMode == "Jitter" then
			aaSign = -aaSign
			base = base * CFrame.Angles(0, math.rad(aaSign * P.aaJitter), 0)
		end
		root.CFrame = base
	end
	root.AssemblyAngularVelocity = Vector3.zero
end)

-- camera
bindFrame("CameraFOV", Enum.RenderPriority.Camera.Value + 5, function()
	if not P.fovSet then return end
	local cam = workspace.CurrentCamera
	if not cam then return end
	local st = H.game and H.game.state
	local ads = st and rawget(st, "ads") == true
	if not ads then cam.FieldOfView = P.fov end
end)

bindFrame("CameraTP", Enum.RenderPriority.Camera.Value + 4, function()
	local cam = workspace.CurrentCamera
	if not cam then return end
	if P.tp then
		cam.CFrame = cam.CFrame * CFrame.new(P.tpX, P.tpHeight, P.tpDist)
		local char = lp.Character
		if char then
			local mod = P.hideChar and 1 or 0
			for _, part in ipairs(char:GetDescendants()) do
				if (part:IsA("BasePart") or part:IsA("Decal")) and part.LocalTransparencyModifier ~= mod then
					part.LocalTransparencyModifier = mod
				end
			end
		end
	end
	if P.hideArm then
		local arms = cam:FindFirstChild("Arms")
		if arms then pcall(function() arms:PivotTo(CFrame.new(0, -9999, 0)) end) end
	end
end)

local origGrav = workspace.Gravity
local gravWas = false
loop(0.1, function()
	if P.grav then
		if not gravWas then origGrav = workspace.Gravity end
		gravWas = true
		if workspace.Gravity ~= P.gravValue then workspace.Gravity = P.gravValue end
	elseif gravWas then
		gravWas = false
		workspace.Gravity = origGrav
	end
end, "gravity")
onUnload(function()
	if gravWas then pcall(function() workspace.Gravity = origGrav end) end
end)

-- UI
local GKEYS_M = { "walk", "jump", "grav", "fly" }
local GKEYS_X = { "noclip", "infJump", "bunny", "bhop" }

local GM
GM = H.gate("Movement", UDim2.new(0.93, 0, 0.26, 0), P, GKEYS_M, function()
	if not P.fly then stopFly() end
end)
local msw = GM.sw

local GX
GX = H.gate("Extra Move", UDim2.new(0.93, 0, 0.38, 0), P, GKEYS_X, function()
	if not P.noclip then fixCollision() end
end)
local xsw = GX.sw

local camSw = H.switch("Camera", UDim2.new(0.93, 0, 0.50, 0), P, "tp")
camSw.btn.setVisible(true)
local aaSw = H.switch("Anti-Aim", UDim2.new(0.93, 0, 0.62, 0), P, "aa", function(v)
	if v then blockSpin() else unblockSpin() end
end)
aaSw.btn.setVisible(true)

local function gmv(gb, G, label, desc, key) gb.toggle(label, desc, G.U, key, function() G.sync() end) end

local Sub = H.subTab(Tabs.Player, "CHARACTER", "user")

local Move = box(Sub, "Movement", "Left")
gmv(Move, GM, "Speed Hack", "Moves the root part (the game resets the real WalkSpeed)", "walk")
Move.drop("Speed Methods", { "CFrame", "Velocity", "WalkSpeed" }, P, "walkMethod")
Move.slider("Speed Value", 16, 200, 1, "", P, "walkSpeed")
gmv(Move, GM, "Jump Hack", nil, "jump")
Move.drop("Jump Methods", { "Velocity", "Impulse", "CFrame" }, P, "jumpMethod")
Move.slider("Jump Value", 30, 300, 5, "", P, "jumpPower")
gmv(Move, GM, "Gravity Hack", "Change world gravity on your client", "grav")
Move.slider("Gravity Value", 0, 300, 5, "", P, "gravValue")
gmv(Move, GM, "Fly Hack", "Joystick = camera direction. Tilt the camera up to go up", "fly")
Move.slider("Fly Speed", 10, 300, 5, "", P, "flySpeed")

local Reg = box(Sub, "Extra Movement", "Left")
gmv(Reg, GX, "No Clip", "Walk through walls", "noclip")
gmv(Reg, GX, "Infinite Jump", "Keep jumping in mid-air", "infJump")
gmv(Reg, GX, "Bunny Hop", "Jumps automatically all the time, even when standing still", "bunny")
gmv(Reg, GX, "Bhop", "Jumps automatically only while moving", "bhop")
Reg.slider("Bhop Boost", 0, 20, 1, "", P, "bhopBoost")

local Cam = box(Sub, "Camera", "Right")
Cam.slider("Camera POV", 60, 120, 1, "", P, "fov", function() P.fovSet = true end)
camSw.tog = Cam.toggle("Third Person", "Camera behind the character", P, "tp", function(v) camSw.set(v, true) end)
Cam.slider("TP Distance", -15, 15, 1, "", P, "tpDist")
Cam.slider("TP Height", 0, 10, 1, "", P, "tpHeight")
Cam.slider("Tp X Offset", -10, 10, 1, "", P, "tpX")
Cam.toggle("Hide Arm", "Hide first-person arms & weapon", P, "hideArm")
Cam.toggle("Hide Character", "Hide your own character in Third Person", P, "hideChar")

local AA = box(Sub, "Anti-Aim", "Right")
aaSw.tog = AA.toggle("Anti-Aim", "Your body keeps spinning / jittering / scrambling, even while running / jumping / flying", P, "aa", function(v) aaSw.set(v, true) end)
AA.drop("Anti-Aim Mode", { "Spin", "Jitter", "Backwards", "Chaos" }, P, "aaMode", nil, "Chaos = limbs swap places + random rotation, the body rolls in random directions (without flying)")
AA.slider("Spin Speed", 5, 100, 5, "", P, "aaSpeed")
AA.slider("Jitter Angle", 10, 180, 5, "", P, "aaJitter")
AA.slider("Scramble Range", 0, 8, 1, "/8", P, "aaScrRange")
AA.slider("Scramble Rate", 1, 30, 1, "/s", P, "aaScrRate")
AA.slider("Scramble Rotation", 0, 8, 1, "/8", P, "aaScrRot")
AA.slider("Roll Speed", 1, 50, 1, "", P, "aaRollSpeed")
AA.slider("Roll Change Rate", 1, 10, 1, "/s", P, "aaRollRate")
end

--------------------------------------------------------------------------------
-- FARM
--------------------------------------------------------------------------------
do
local F = {
	on = false, priority = "NearestDistance", behind = 3, height = 2,
	look = true, fire = true, curse = true, speedUp = false, speedValue = 6,
	collect = false, collectSel = "Both", delay = 150, range = 150, minHp = 100,
	hold = 0.12, heal = false, healBelow = 60, healRange = 150,
}
CFG.f = F

local function wkspc(name)
	local w = RS:FindFirstChild("wkspc")
	return w and w:FindFirstChild(name)
end

local farm = { target = nil, lastDead = 0, startKills = 0, startAt = 0, origCurse = nil, origScale = nil }

local function killsNow()
	local sf = lp:FindFirstChild("ScoreFolder")
	local k = sf and sf:FindFirstChild("Kills")
	return k and tonumber(k.Value) or 0
end

local function pickFarmTarget()
	local root = myRoot()
	if not root then return nil end
	local best, bestScore
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= lp and not isMate(p, "AutoDetect") then
			local char, hum, r = aliveChar(p)
			if char and r.Position.Y > -200 then
				local score
				if F.priority == "LowHP" then score = hpOf(p, hum)
				else score = (root.Position - r.Position).Magnitude end
				if not bestScore or score < bestScore then best, bestScore = p, score end
			end
		end
	end
	return best
end

local function farmSetup(on)
	local curse, ts = wkspc("CurrentCurse"), wkspc("TimeScale")
	if on then
		farm.startKills, farm.startAt = killsNow(), os.clock()
		if curse and F.curse then
			farm.origCurse = curse.Value
			pcall(function() curse.Value = "Infinite Ammo" end)
		end
		if ts and F.speedUp then
			farm.origScale = ts.Value
			pcall(function() ts.Value = F.speedValue end)
		end
	else
		H.fireUp()
		farm.target = nil
		if curse and farm.origCurse ~= nil then pcall(function() curse.Value = farm.origCurse end) farm.origCurse = nil end
		if ts and farm.origScale ~= nil then pcall(function() ts.Value = farm.origScale end) farm.origScale = nil end
	end
end
onUnload(function() if F.on then farmSetup(false) end end)

bindFrame("Farm", Enum.RenderPriority.Camera.Value + 1, function()
	if not F.on then return end
	local root, hum = myRoot(), myHum()
	local cam = workspace.CurrentCamera
	if not (root and hum and cam) then H.fireUp() return end
	if hpOf(lp, hum) <= 0 then H.fireUp() farm.target = nil return end

	if farm.target then
		local char = aliveChar(farm.target)
		if not char then
			farm.target = nil
			farm.lastDead = os.clock()
			H.fireUp()
		end
	end
	if not farm.target then
		if (os.clock() - farm.lastDead) * 1000 < F.delay then return end
		farm.target = pickFarmTarget()
		if not farm.target then H.fireUp() return end
	end

	local char, _, troot = aliveChar(farm.target)
	if not char then return end
	local head = char:FindFirstChild("Head") or troot
	local pos = troot.Position - troot.CFrame.LookVector * F.behind + Vector3.new(0, F.height, 0)
	root.CFrame = CFrame.lookAt(pos, Vector3.new(head.Position.X, pos.Y, head.Position.Z))
	root.AssemblyLinearVelocity = Vector3.zero
	if F.look then
		cam.CFrame = CFrame.lookAt(cam.CFrame.Position, head.Position)
	end
	if F.fire then H.fireDown() else H.fireUp() end
end)

local colBusy = false
local colTried = setmetatable({}, { __mode = "k" })
loop(0.12, function()
	if colBusy or not (F.collect or F.heal) then return end
	local root = myRoot()
	local df = workspace:FindFirstChild("Debris") or workspace:FindFirstChild("debris")
	if not (root and df) then return end
	local hum = myHum()
	if not hum or hpOf(lp, hum) <= 0 then return end
	local pct = hpOf(lp, hum) / math.max(maxHpOf(lp, hum), 1) * 100
	local now = os.clock()
	local best, bestD, bestPos
	for _, item in ipairs(df:GetChildren()) do
		local nm = item.Name
		if (nm == "DeadHP" or nm == "DeadAmmo") and not (colTried[item] and now - colTried[item] < 2.5) then
			local want, rng = false, F.range
			if F.collect and (F.collectSel == "Both" or nm == F.collectSel) then
				want = true
				if nm == "DeadHP" and pct > F.minHp then want = false end
			end
			if not want and F.heal and nm == "DeadHP" and pct <= F.healBelow then
				want, rng = true, F.healRange
			end
			if want then
				local ok, ipos = pcall(function()
					return item:IsA("BasePart") and item.Position or item:GetPivot().Position
				end)
				if ok then
					local d = (ipos - root.Position).Magnitude
					if d <= rng and (not bestD or d < bestD) then best, bestD, bestPos = item, d, ipos end
				end
			end
		end
	end
	if not best then return end
	colBusy = true
	colTried[best] = now
	local back = root.CFrame
	pcall(function()
		root.CFrame = CFrame.new(bestPos) + Vector3.new(0, 1, 0)
		root.AssemblyLinearVelocity = Vector3.zero
	end)
	task.wait(F.hold)
	pcall(function()
		local r = myRoot()
		if r then
			r.CFrame = back
			r.AssemblyLinearVelocity = Vector3.zero
		end
	end)
	colBusy = false
end, "farmcollect")

local Auto = box(Tabs.Farm, "Auto Farm", "Left")
Auto.toggle("Auto Farm Kill", "Teleports behind the enemy, aims at the head, shoots (BAN RISK)", F, "on", farmSetup)
Auto.drop("Farm Priority", { "NearestDistance", "LowHP" }, F, "priority")
Auto.slider("Distance Behind", 1, 10, 1, "", F, "behind")
Auto.slider("Height Offset", 0, 8, 1, "", F, "height")
Auto.slider("Retarget Delay", 0, 1000, 25, " ms", F, "delay")
Auto.toggle("Look At Target", "Camera faces the target's head", F, "look")
Auto.toggle("Auto Fire", "Shoots automatically when there is a target", F, "fire")
Auto.toggle("Infinite Ammo Curse", "Turns on automatically while farming", F, "curse")
Auto.toggle("Game Speed Up", "Raises the game TimeScale while farming (higher risk)", F, "speedUp")
Auto.slider("Game Speed", 2, 12, 1, "x", F, "speedValue")

local Util = box(Tabs.Farm, "Farm Utility", "Right")
Util.toggle("Auto Collect", "Your body briefly moves to an HP Jar / Ammo Box and then back (Teleport Self)", F, "collect")
Util.drop("Collect Object", { "DeadHP", "DeadAmmo", "Both" }, F, "collectSel")
Util.slider("Pickup Range", 10, 500, 10, " studs", F, "range")
Util.slider("Min Health %", 1, 100, 1, "%", F, "minHp")
Util.slider("Hold Time", 0.03, 0.5, 0.01, " s", F, "hold")
Util.toggle("Auto Heal", "When HP is below the limit: grabs the nearest HP Jar (works on its own, without Auto Farm)", F, "heal")
Util.slider("Heal Below %", 5, 100, 5, "%", F, "healBelow")
Util.slider("Heal Range", 10, 500, 10, " studs", F, "healRange")
Util.button("Farm Stats", "bar-chart-3", function()
	local secs = math.max(os.clock() - farm.startAt, 1)
	local gained = killsNow() - farm.startKills
	if farm.startAt == 0 then notify("Farm Stats", "No farm session yet", "Info") return end
	notify("Farm Stats", string.format("Kills this session: %d | %.1f kills/min | %ds", gained, gained / secs * 60, math.floor(secs)), "Info", 6)
end)
Util.info("Click method", "Auto fire uses: " .. tostring(H.clickHow) .. ". If it says 'none', your executor has no way to click and Auto Fire can't shoot.")
end

--------------------------------------------------------------------------------
-- MISC : World, Performance, Server
--------------------------------------------------------------------------------
do
local M = {
	fullbright = false, noFog = false, xray = false,
	timeOn = false, timeValue = 14,
	atmoOn = false, atmoDensity = 0.3, atmoHaze = 0, atmoColor = Color3.fromRGB(199, 170, 107),
	ambOn = false, ambColor = Color3.fromRGB(150, 150, 170),
	ccOn = false, brightness = 1, contrast = 0, saturation = 0,
	fovOn = false, fov = 90,
	shadows = true, killBricks = false, antiAfk = false,
	fpsBoost = false, antiLag = false, rmParticle = false, rmEffect = false, rmShadow = false,
	showStats = false, cardStyle = "Compact", cardText = Color3.fromRGB(255, 255, 255),
	cardBorder = Color3.fromRGB(255, 59, 127), cardBg = Color3.fromRGB(14, 14, 18), cardTrans = 25, cardLock = false,
}
CFG.m = M

local fpsAcc, fpsN = 0, 0
bindFrame("Stats", Enum.RenderPriority.Last.Value, function(dt)
	fpsAcc, fpsN = fpsAcc + dt, fpsN + 1
	if fpsAcc >= 0.5 then
		STAT.fps = math.floor(fpsN / fpsAcc + 0.5)
		fpsAcc, fpsN = 0, 0
		local ok, ping = pcall(function() return lp:GetNetworkPing() * 1000 end)
		STAT.ping = ok and math.floor(ping) or 0
	end
end)

local function makeDraggable(obj, isLocked)
	local dragging, dInput, dStart, sPos = false, nil, nil, nil
	obj.InputBegan:Connect(function(input)
		if isLocked() then return end
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging, dInput, dStart, sPos = true, input, input.Position, obj.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	track(UserInputService.InputChanged:Connect(function(input)
		if dragging and input == dInput then
			local d = input.Position - dStart
			obj.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + d.X, sPos.Y.Scale, sPos.Y.Offset + d.Y)
		end
	end))
end

local hudGui = Instance.new("ScreenGui")
hudGui.Name = "ARHub_Hud"
hudGui.ResetOnSpawn = false
hudGui.IgnoreGuiInset = true
hudGui.DisplayOrder = 940
hudGui.Parent = guiParent
onUnload(function() pcall(function() hudGui:Destroy() end) end)

local STAT_HOME = UDim2.new(0.5, -60, 0, 4)
local statLbl = Instance.new("TextLabel")
statLbl.Active = true
statLbl.Size = UDim2.fromOffset(120, 24)
statLbl.Position = STAT_HOME
statLbl.Font = Enum.Font.GothamBold
statLbl.TextSize = 13
statLbl.Visible = false
statLbl.Parent = hudGui
local statStroke
do
	local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, 6) c.Parent = statLbl
	statStroke = Instance.new("UIStroke") statStroke.Thickness = 1 statStroke.Parent = statLbl
end
makeDraggable(statLbl, function() return M.cardLock end)
local function styleCard()
	statLbl.BackgroundColor3 = M.cardBg
	statLbl.BackgroundTransparency = M.cardTrans / 100
	statLbl.TextColor3 = M.cardText
	statStroke.Color = M.cardBorder
end
styleCard()
loop(0.5, function()
	statLbl.Visible = M.showStats
	if not M.showStats then return end
	local fps, ping = STAT.fps or 0, STAT.ping or 0
	if M.cardStyle == "Detailed" then
		statLbl.Size = UDim2.fromOffset(96, 40)
		statLbl.Text = string.format("FPS  %d\nPing %d ms", fps, ping)
	elseif M.cardStyle == "Minimal" then
		statLbl.Size = UDim2.fromOffset(84, 24)
		statLbl.Text = string.format("%d | %d", fps, ping)
	else
		statLbl.Size = UDim2.fromOffset(120, 24)
		statLbl.Text = string.format("FPS %d | %d ms", fps, ping)
	end
end, "statlabel")

local orig = {
	Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, GlobalShadows = Lighting.GlobalShadows,
	Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
	FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart,
}
local function restoreLighting(keys)
	for _, k in ipairs(keys) do pcall(function() Lighting[k] = orig[k] end) end
end

local function cc()
	local e = Lighting:FindFirstChild("ARHub_CC")
	if not e then
		e = Instance.new("ColorCorrectionEffect")
		e.Name = "ARHub_CC"
		e.Parent = Lighting
	end
	return e
end
local function applyCC()
	if not M.ccOn or (M.contrast == 0 and M.saturation == 0 and M.brightness == 1) then
		local e = Lighting:FindFirstChild("ARHub_CC")
		if e then e:Destroy() end
	else
		local e = cc()
		e.Contrast = M.contrast / 100
		e.Saturation = M.saturation / 100
		e.Brightness = (M.brightness - 1) * 0.2
	end
end

local was = {}
local atmoOrig, atmoMade, atmoWas = nil, nil, false
loop(0.2, function()
	if M.fullbright or M.ambOn then
		if M.fullbright then
			Lighting.Brightness = 2
			Lighting.Ambient = Color3.new(1, 1, 1)
			Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
		else
			Lighting.Ambient = M.ambColor
			Lighting.OutdoorAmbient = M.ambColor
		end
		was.light = true
	elseif was.light then
		restoreLighting({ "Brightness", "Ambient", "OutdoorAmbient" })
		was.light = false
	end
	if M.fullbright or M.rmShadow or not M.shadows then
		Lighting.GlobalShadows = false
		was.shadow = true
	elseif was.shadow then
		restoreLighting({ "GlobalShadows" })
		was.shadow = false
	end
	if M.timeOn then
		Lighting.ClockTime = M.timeValue
		was.time = true
	elseif was.time then
		restoreLighting({ "ClockTime" })
		was.time = false
	end
	if M.noFog then
		Lighting.FogEnd = 1e9
		Lighting.FogStart = 1e9 - 1
		was.fog = true
	elseif was.fog then
		restoreLighting({ "FogEnd", "FogStart" })
		was.fog = false
	end
	if M.atmoOn or M.noFog then
		local a = Lighting:FindFirstChildOfClass("Atmosphere")
		if not a then
			a = Instance.new("Atmosphere")
			a.Name = "ARHub_Atmo"
			a.Parent = Lighting
			atmoMade = a
		end
		if not atmoOrig then atmoOrig = { Density = a.Density, Haze = a.Haze, Color = a.Color } end
		if M.atmoOn then
			a.Density = M.atmoDensity
			a.Haze = M.atmoHaze
			a.Color = M.atmoColor
		end
		if M.noFog then a.Density = 0 a.Haze = 0 end
		atmoWas = true
	elseif atmoWas then
		atmoWas = false
		if atmoMade then
			pcall(function() atmoMade:Destroy() end)
			atmoMade = nil
		else
			local a = Lighting:FindFirstChildOfClass("Atmosphere")
			if a and atmoOrig then
				pcall(function()
					a.Density, a.Haze, a.Color = atmoOrig.Density, atmoOrig.Haze, atmoOrig.Color
				end)
			end
		end
		atmoOrig = nil
	end
end, "world")
onUnload(function()
	restoreLighting({ "Brightness", "ClockTime", "GlobalShadows", "Ambient", "OutdoorAmbient", "FogEnd", "FogStart" })
	local e = Lighting:FindFirstChild("ARHub_CC")
	if e then e:Destroy() end
	if atmoMade then pcall(function() atmoMade:Destroy() end) end
	if atmoOrig and not atmoMade then
		local a = Lighting:FindFirstChildOfClass("Atmosphere")
		if a then pcall(function() a.Density, a.Haze, a.Color = atmoOrig.Density, atmoOrig.Haze, atmoOrig.Color end) end
	end
end)

local origFov
bindFrame("FovChanger", Enum.RenderPriority.Camera.Value + 5, function()
	local cam = workspace.CurrentCamera
	if not cam then return end
	if M.fovOn then
		if not origFov then origFov = cam.FieldOfView end
		cam.FieldOfView = M.fov
	elseif origFov then
		cam.FieldOfView = origFov
		origFov = nil
	end
end)

local xSaved = setmetatable({}, { __mode = "k" })
local function xray(on)
	if on then
		local map = workspace:FindFirstChild("Map")
		if not map then return end
		for _, d in ipairs(map:GetDescendants()) do
			if d:IsA("BasePart") and d.Transparency < 0.6 then
				if xSaved[d] == nil then xSaved[d] = d.Transparency end
				pcall(function() d.Transparency = 0.6 end)
			end
		end
	else
		for d, v in pairs(xSaved) do
			pcall(function() d.Transparency = v end)
			xSaved[d] = nil
		end
	end
end
loop(4, function() if M.xray then xray(true) end end, "xray")
onUnload(function() xray(false) end)

local fxSaved = setmetatable({}, { __mode = "k" })
local fxConn
local function fxWant(d)
	if M.antiLag and (d:IsA("Decal") or d:IsA("Texture")) then return "Transparency", 1 end
	if M.rmParticle and (d:IsA("ParticleEmitter") or d:IsA("Beam") or d:IsA("Trail") or d:IsA("Fire")
		or d:IsA("Smoke") or d:IsA("Sparkles")) then
		return "Enabled", false
	end
	return nil
end
local function fxApply(d)
	local prop, val = fxWant(d)
	if prop then
		if fxSaved[d] == nil then fxSaved[d] = { prop, d[prop] } end
		d[prop] = val
	end
end
local function fxRefresh()
	for d, s in pairs(fxSaved) do
		if not fxWant(d) then
			pcall(function() d[s[1]] = s[2] end)
			fxSaved[d] = nil
		end
	end
	if M.antiLag or M.rmParticle then
		for _, d in ipairs(workspace:GetDescendants()) do pcall(fxApply, d) end
		if not fxConn then
			fxConn = workspace.DescendantAdded:Connect(function(d) pcall(fxApply, d) end)
		end
	elseif fxConn then
		fxConn:Disconnect()
		fxConn = nil
	end
end
onUnload(function()
	M.antiLag, M.rmParticle = false, false
	fxRefresh()
end)

local postSaved = {}
local function postRefresh()
	if M.rmEffect then
		for _, e in ipairs(Lighting:GetChildren()) do
			if e:IsA("BloomEffect") or e:IsA("SunRaysEffect") or e:IsA("DepthOfFieldEffect") or e:IsA("BlurEffect") then
				if postSaved[e] == nil then postSaved[e] = e.Enabled end
				e.Enabled = false
			end
		end
	else
		for e, en in pairs(postSaved) do
			pcall(function() e.Enabled = en end)
			postSaved[e] = nil
		end
	end
end
loop(2, function() if M.rmEffect then postRefresh() end end, "posteffects")
onUnload(function() M.rmEffect = false postRefresh() end)

local qOrig, terrOrig
local function boost(on)
	if on then
		pcall(function()
			local r = settings().Rendering
			if qOrig == nil then qOrig = r.QualityLevel end
			r.QualityLevel = Enum.QualityLevel.Level01
		end)
		pcall(function()
			local t = workspace.Terrain
			if not terrOrig then terrOrig = { t.Decoration, t.WaterWaveSize, t.WaterReflectance } end
			t.Decoration = false
			t.WaterWaveSize = 0
			t.WaterReflectance = 0
		end)
	else
		pcall(function()
			if qOrig ~= nil then settings().Rendering.QualityLevel = qOrig qOrig = nil end
		end)
		pcall(function()
			if terrOrig then
				local t = workspace.Terrain
				t.Decoration, t.WaterWaveSize, t.WaterReflectance = terrOrig[1], terrOrig[2], terrOrig[3]
				terrOrig = nil
			end
		end)
	end
end
onUnload(function() boost(false) end)

local kbSaved = setmetatable({}, { __mode = "k" })
local function kbScan(on)
	if on then
		local map = workspace:FindFirstChild("Map")
		local k = map and map:FindFirstChild("Killers")
		if not k then return end
		for _, d in ipairs(k:GetDescendants()) do
			if d:IsA("BasePart") then
				if kbSaved[d] == nil then kbSaved[d] = d.CanTouch end
				pcall(function() d.CanTouch = false end)
			end
		end
	else
		for d, v in pairs(kbSaved) do
			pcall(function() d.CanTouch = v end)
			kbSaved[d] = nil
		end
	end
end
loop(5, function() if M.killBricks then kbScan(true) end end, "killbricks")
onUnload(function() kbScan(false) end)

pcall(function()
	local vu = game:GetService("VirtualUser")
	track(lp.Idled:Connect(function()
		if not M.antiAfk then return end
		pcall(function()
			vu:CaptureController()
			vu:ClickButton2(Vector2.new())
		end)
	end))
end)

local function hop(pickKind)
	local req = (syn and syn.request) or http_request or request or (http and http.request)
	local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
	local body
	if req then
		local ok, res = pcall(req, { Url = url, Method = "GET" })
		if ok and res and res.Body then body = res.Body end
	end
	if not body then
		local ok, res = pcall(function() return game:HttpGet(url) end)
		if ok then body = res end
	end
	if not body then notify("Server", "Failed to get the server list", "Error") return end
	local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
	if not ok or type(data) ~= "table" or not data.data then notify("Server", "Invalid server data", "Error") return end
	local best
	for _, s in ipairs(data.data) do
		if s.id ~= game.JobId and s.playing < s.maxPlayers then
			if not best then best = s
			elseif pickKind == "low" and s.playing < best.playing then best = s
			elseif pickKind == "high" and s.playing > best.playing then best = s end
		end
	end
	if best then
		notify("Server", "Switching server...", "Info")
		TeleportService:TeleportToPlaceInstance(game.PlaceId, best.id, lp)
	else
		notify("Server", "No suitable server found", "Warning")
	end
end

local function rejoin()
	if #Players:GetPlayers() <= 1 then
		lp:Kick("Rejoining...")
		task.wait()
		TeleportService:Teleport(game.PlaceId, lp)
	else
		TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp)
	end
end

-- UI
local TW = H.subTab(Tabs.Misc, "WORLD", "globe")
local TP = H.subTab(Tabs.Misc, "PERFORMANCE", "gauge")
local TS = H.subTab(Tabs.Misc, "SERVER", "server")

local World = box(TW, "World", "Left")
World.toggle("Fullbright", "Everything bright, no shadows", M, "fullbright")
World.toggle("No Fog", nil, M, "noFog")
World.toggle("X Ray", "The map becomes see-through (can be restored)", M, "xray", xray)
World.toggle("FOV Changer", nil, M, "fovOn")
World.slider("FOV Value", 40, 120, 1, "", M, "fov")
World.toggle("Global Shadows", "OFF = world shadows are turned off", M, "shadows")
World.toggle("Remove Kill Bricks", "Disable touch on parts in Map.Killers", M, "killBricks", kbScan)

local Cc = box(TW, "Color Correction", "Left")
Cc.toggle("Game Custom", "Enables the sliders below. Turn off = back to the original settings", M, "ccOn", applyCC)
Cc.slider("Game Brightness", 0.2, 3, 0.1, "x", M, "brightness", applyCC)
Cc.slider("Contrast", -50, 100, 5, "%", M, "contrast", applyCC)
Cc.slider("Saturation", -100, 100, 5, "%", M, "saturation", applyCC)

local Ta = box(TW, "Time & Atmosphere", "Right")
Ta.toggle("Time Changer", "Locks the world clock to Time Value", M, "timeOn")
Ta.slider("Time Value", 0, 24, 0.5, " h", M, "timeValue")
Ta.toggle("Atmosphere", "Adjust atmosphere fog: Density, Haze, Color", M, "atmoOn")
Ta.slider("Atmosphere Density", 0, 1, 0.05, "", M, "atmoDensity")
Ta.slider("Atmosphere Haze", 0, 10, 0.5, "", M, "atmoHaze")
Ta.color("Atmosphere Color", M, "atmoColor")
Ta.toggle("Ambient Color", "Ambient light color", M, "ambOn")
Ta.color("Ambient Color Picker", M, "ambColor")

local Perf = box(TP, "Performance", "Left")
Perf.toggle("Anti Lag", "Hide decals & textures (can be restored)", M, "antiLag", fxRefresh)
Perf.toggle("FPS Boost", "Lowers graphics quality + turns off terrain decoration (can be restored)", M, "fpsBoost", boost)
Perf.toggle("Remove Particle", "Turn off particles, beams, trails, fire, smoke", M, "rmParticle", fxRefresh)
Perf.toggle("Remove Effect", "Turn off bloom, blur, sun rays, depth of field", M, "rmEffect", postRefresh)
Perf.toggle("Remove Shadow", "Turn off global shadows", M, "rmShadow")
Perf.toggle("Anti AFK", "Prevent idle kick", M, "antiAfk")

local Card = box(TP, "FPS Card", "Right")
Card.toggle("Show FPS & Ping", "FPS and ping card on screen", M, "showStats")
Card.drop("Card Style", { "Compact", "Detailed", "Minimal" }, M, "cardStyle")
Card.color("Text Color", M, "cardText", styleCard)
Card.color("Card Border Color", M, "cardBorder", styleCard)
Card.color("Background Color", M, "cardBg", styleCard)
Card.slider("Background Transparency", 0, 100, 5, "%", M, "cardTrans", styleCard)
Card.toggle("Lock Card", "ON = the card cannot be moved. OFF = drag it with your finger", M, "cardLock")

local Srv = box(TS, "Server", "Left")
Srv.button("Reset Character", "refresh-cw", function()
	local hum = myHum()
	if hum then hum.Health = 0 end
end)
Srv.button("Server Hop", "shuffle", function() hop("any") end)
Srv.button("Low Server", "users", function() hop("low") end)
Srv.button("High Server", "users", function() hop("high") end)
Srv.button("Rejoin Server", "log-in", function()
	Airflow:Confirm({
		Title = "Rejoin?", Content = "You will rejoin this server.",
		ConfirmText = "Rejoin", CancelText = "Cancel", Callback = rejoin,
	})
end, "Primary")
Srv.button("Copy JobId", "clipboard-copy", function()
	if setclipboard then
		pcall(setclipboard, game.JobId)
		notify("Server", "JobId copied", "Success")
	else
		notify("Server", "Your executor doesn't support the clipboard", "Warning")
	end
end)
Srv.button("Executor Check", "shield", function()
	local env = (getgenv and getgenv()) or _G
	local function line(name, feature)
		local v = env[name]
		if name == "Drawing" then v = HAS_DRAW end
		notify(feature, name .. ": " .. (v and "OK" or "MISSING"), v and "Success" or "Warning", 7)
	end
	line("Drawing", "ESP boxes / lines")
	line("hookfunction", "Silent Aim, No Recoil V2, No Spread V2")
	line("hookmetamethod", "Wallbang (Map Ignore)")
	line("firesignal", "Cosmetic refresh, Stats Spoofer")
	notify("Auto fire", "Click method: " .. tostring(H.clickHow), H.clickHow ~= "none" and "Success" or "Warning", 7)
end)
end

--------------------------------------------------------------------------------
-- unload hook + finish (the old Settings tab is not used; the Aurexa GUI has its own)
--------------------------------------------------------------------------------
do
	local function unload()
		for _, fn in ipairs(CLEAN) do pcall(fn) end
		CLEAN = {}
		for _, c in ipairs(CONNS) do
			pcall(function() if c and c.Disconnect then c:Disconnect() end end)
		end
		CONNS = {}
		_G.__ARHUB = (_G.__ARHUB or 0) + 1
		_G.__ARHUB_CLEAN = nil
		pcall(function() Window:Destroy() end)
	end
	_G.__ARHUB_CLEAN = unload
end

pcall(function() Window:LoadAutoload() end)

notify("Aurexa Hub", HAS_DRAW and "Ready. Turn on Active in the Visual tab, then set up Legit / Rage." or
	"Your executor doesn't support Drawing: ESP lines/boxes won't show, only Highlight.",
	HAS_DRAW and "Success" or "Warning", 6)
