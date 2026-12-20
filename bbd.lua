local LIBRARY_URL = "https://raw.githubusercontent.com/Alwaystappingwit/BlossomUi/refs/heads/main/Blossom_Luau.luau"
local HUB_IMAGE = "rbxassetid://119215218420273"

local RS = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local alive = true
local startClock = os.clock()
local FX, Sim, Config, Court, HUD, Input

local CFG = {

    enabled = false,
    requireInMatch = true,
    autoShoot = true,
    autoDribble = true,
    autoDrive = true,
    autoWiggle = true,
    autoGuard = true,
    autoSteal = true,
    autoBlock = true,
    antiAnkle = true,

    aimbot = true,
    releaseMode = "Perfect",
    humanize = 0,
    greenChance = 100,
    missStyle = "Early",
    earlyBias = 0,
    triggerLead = 0,
    releaseTiming = "Exact",

    stateMaxAge = 0.25,
    liveGrace = 0.35,

    possMin = 0.5,
    minDribbles = 1,
    stuckAfter = 1.6,
    clearSettle = 0.25,
    crossCd = 0.42,
    dribbleMoves = { "cross", "bag2", "bag3", "step", "drive", "spin" },

    antiGuard = true,
    pressureRange = 8,
    evadeDist = 4,
    pressureCd = 0.25,
    blockSafeDist = 3,
    shootSafeDist = 5.5,
    forceAfter = 1.2,
    evadeCommit = 0.5,
    moveLockout = 0.3,
    ankleMoves = { "cross", "bag2", "bag3", "spin" },

    driveDist = 18,
    wiggleRadius = 1.6,
    wiggleSpeed = 2.4,
    wiggleMove = 0.5,

    guardDist = 2.6,
    guardLead = 0.2,
    mateCut = 3,
    stealRange = 3.8,
    stealCd = 0.45,
    blockRange = 8.6,
    blockLead = 0.18,
    blockCd = 0.8,
}

local S = {
    st = nil, stAt = 0, liveSince = 0,
    localIdx = nil, localP = nil, localTeam = nil,
    gather = nil, fired = false, pending = nil,
    possAt = nil, dribbles = 0, nextCross = 0, dribbleIndex = 0,
    clearHoldAt = nil, wasClearing = false, clearUntil = 0,
    foe = nil, pressureSince = nil, lastDribbleAt = 0,
    evadeX = nil, evadeY = nil, evadeUntil = 0,
    nextShoot = 0, nextSteal = 0, nextBlock = 0,

    shots = 0, greens = 0, misses = 0, streak = 0, bestStreak = 0,
    crosses = 0, steals = 0, blocks = 0, clears = 0, recoveries = 0,
}
do
    local previous = getgenv().AUTOBOT
    if previous and type(previous.cleanup) == "function" then pcall(previous.cleanup) end
end
getgenv().AUTOBOT = { cfg = CFG, s = S }

local function resetStats()
    for _, key in { "shots", "greens", "misses", "streak", "bestStreak", "crosses", "steals", "blocks", "clears", "recoveries" } do
        S[key] = 0
    end
    startClock = os.clock()
end

local function loadLibrary()
    local lastError = "unknown"
    for attempt = 1, 3 do
        local fetched, body = pcall(function() return game:HttpGet(LIBRARY_URL, true) end)
        if fetched and type(body) == "string" and #body > 0 then
            local chunk, compileError = loadstring(body)
            if chunk then
                local ran, library = pcall(chunk)
                if ran and type(library) == "table" and type(library.new) == "function" then
                    return library
                end
                lastError = ran and "library returned no constructor" or tostring(library)
            else
                lastError = tostring(compileError)
            end
        else
            lastError = fetched and "empty response" or tostring(body)
        end
        task.wait(0.5 * attempt)
    end
    return nil, lastError
end

local Blossom, libraryError = loadLibrary()
if not Blossom then
    warn("[Aurexa] Blossom UI failed to load: " .. tostring(libraryError))
    return
end

local previousWindow = getgenv().__BlossomWindow
if previousWindow then pcall(function() previousWindow:Destroy() end) end

local Window
do
    local created, result = pcall(function()
        return Blossom.new({
            Title = "Aurexa Hub",
            Script = "aurexa.lua",
            Build = "discord.gg/Sv84UA2gQ9",
            MenuKey = Enum.KeyCode.LeftControl,
            Background = HUB_IMAGE,
            WatermarkImage = HUB_IMAGE,
            KeybindsImage = HUB_IMAGE,
            NotificationImage = HUB_IMAGE,
        })
    end)
    if not created or not result then
        warn("[Aurexa] Blossom window failed: " .. tostring(result))
        return
    end
    Window = result
end
getgenv().__BlossomWindow = Window

local ui = {}

local function addToggle(sec, name, key, opts)
    opts = opts or {}
    opts.Name = name
    opts.Default = CFG[key]
    opts.Callback = function(v) CFG[key] = v end
    local el = sec:Toggle(opts)
    ui[key] = el
    return el
end

local function addSlider(sec, name, key, min, max, decimals, suffix)
    local el = sec:Slider({
        Name = name, Min = min, Max = max, Default = CFG[key],
        Decimals = decimals or 0, Suffix = suffix or "",
        Callback = function(v) CFG[key] = v end,
    })
    ui[key] = el
    return el
end

Window:Category("Combat")

local Shooting = Window:Tab({ Name = "Shooting", Icon = "target" })

local Auto = Shooting:Section({ Name = "Auto Play", Icon = "robot", Side = 1 })
Auto:Toggle({
    Name = "Enabled", Default = CFG.enabled, Keybind = Enum.KeyCode.G, KeybindName = "Auto Play",
    Callback = function(v) CFG.enabled = v end,
})
addToggle(Auto, "Only In Match", "requireInMatch")
Auto:Dropdown({
    Name = "Preset",
    Options = { "Legit", "Balanced", "Aggressive" },
    Default = "Balanced",
    NoSave = true,
    Callback = function(name)
        local presets = {
            Legit      = { possMin = 1.3, minDribbles = 3, crossCd = 0.6,  stealCd = 0.7,  blockCd = 1.1 },
            Balanced   = { possMin = 0.9, minDribbles = 2, crossCd = 0.42, stealCd = 0.45, blockCd = 0.8 },
            Aggressive = { possMin = 0.5, minDribbles = 1, crossCd = 0.3,  stealCd = 0.3,  blockCd = 0.5 },
        }
        local preset = presets[name]
        if not preset then return end
        for key, value in preset do
            if ui[key] then ui[key]:Set(value) end
        end
    end,
})
Auto:Divider()
addToggle(Auto, "Auto Shoot", "autoShoot")
addToggle(Auto, "Auto Dribble", "autoDribble")
addToggle(Auto, "Auto Drive", "autoDrive")
addToggle(Auto, "Auto Wiggle", "autoWiggle")
addToggle(Auto, "Auto Guard", "autoGuard")
addToggle(Auto, "Auto Steal", "autoSteal")
addToggle(Auto, "Auto Block", "autoBlock")

local Aim = Shooting:Section({ Name = "Aimbot", Icon = "bullet", Side = 2 })
Aim:Toggle({
    Name = "Enabled", Default = CFG.aimbot, Keybind = Enum.KeyCode.H, KeybindName = "Aimbot",
    Callback = function(v) CFG.aimbot = v end,
})
Aim:Dropdown({
    Name = "Release Mode",
    Options = { "Perfect", "Humanized", "Random In Window" },
    Default = CFG.releaseMode,
    Callback = function(v) CFG.releaseMode = v end,
})
Aim:Dropdown({
    Name = "Release Timing",
    Options = { "Exact", "Instant" },
    Default = CFG.releaseTiming,
    Callback = function(v) CFG.releaseTiming = v end,
})
addSlider(Aim, "Humanize Amount", "humanize", 0, 0.45, 2)
addSlider(Aim, "Green Chance", "greenChance", 0, 100, 0, "%")
Aim:Dropdown({
    Name = "Miss Style",
    Options = { "Early", "Late", "Random" },
    Default = CFG.missStyle,
    Callback = function(v) CFG.missStyle = v end,
})
Aim:Divider()
addSlider(Aim, "Release Offset", "earlyBias", 0, 0.5, 2)
Aim:Textbox({
    Name = "Custom Release Offset",
    Placeholder = "Type offset (0 - 0.5) + Enter",
    NoSave = true,
    Callback = function(text)
        local n = tonumber(text)
        if n then ui.earlyBias:Set(math.clamp(n, 0, 0.5)) end
    end,
})
addSlider(Aim, "Trigger Lead", "triggerLead", 0.1, 1, 2)

local Dribbling = Window:Tab({ Name = "Dribbling", Icon = "smile" })

local Drib = Dribbling:Section({ Name = "Dribbling", Icon = "smile", Side = 1 })
local moveOrder = { "cross", "bag2", "bag3", "step", "drive", "spin" }
Drib:Dropdown({
    Name = "Dribble Moves",
    Options = moveOrder,
    Multi = true,
    Default = CFG.dribbleMoves,
    Callback = function(selected)
        local list = {}
        for _, move in moveOrder do
            if selected[move] then table.insert(list, move) end
        end
        if #list == 0 then list = { "cross" } end
        CFG.dribbleMoves = list
        S.dribbleIndex = 0
    end,
})
addSlider(Drib, "Move Cooldown", "crossCd", 0.15, 1.5, 2, "s")

local ShotTiming = Dribbling:Section({ Name = "Shot Timing", Icon = "target", Side = 2 })
addSlider(ShotTiming, "Min Hold Time", "possMin", 0.2, 3, 1, "s")
addSlider(ShotTiming, "Min Dribbles Before Shot", "minDribbles", 0, 8)
addSlider(ShotTiming, "Force Shot After", "stuckAfter", 0.8, 5, 1, "s")

Window:Category("Handles")

local Defense = Window:Tab({ Name = "Defense", Icon = "user" })

local Guard = Defense:Section({ Name = "Guard", Icon = "user", Side = 1 })
addSlider(Guard, "Guard Distance", "guardDist", 1, 6, 1)
addSlider(Guard, "Teammate Cut Offset", "mateCut", 0, 8, 1)

local Steal = Defense:Section({ Name = "Steal", Icon = "bomb", Side = 1 })
addSlider(Steal, "Steal Range", "stealRange", 1, 8, 1)
addSlider(Steal, "Steal Cooldown", "stealCd", 0.2, 2, 2, "s")

local Block = Defense:Section({ Name = "Block", Icon = "bomb", Side = 2 })
addSlider(Block, "Block Range", "blockRange", 2, 15, 1)
addSlider(Block, "Block Lead", "blockLead", 0, 0.6, 2, "s")
addSlider(Block, "Block Cooldown", "blockCd", 0.2, 3, 2, "s")
addToggle(Block, "Anti Ankle Break", "antiAnkle")

local Movement = Window:Tab({ Name = "Movement", Icon = "layout" })

local Drive = Movement:Section({ Name = "Drive", Icon = "layout", Side = 1 })
addSlider(Drive, "Drive Until Distance", "driveDist", 5, 35, 1)

local Wiggle = Movement:Section({ Name = "Wiggle", Icon = "layout", Side = 2 })
addSlider(Wiggle, "Wiggle Radius", "wiggleRadius", 0.5, 4, 1)
addSlider(Wiggle, "Wiggle Speed", "wiggleSpeed", 0.5, 6, 1)
addSlider(Wiggle, "Wiggle Move Strength", "wiggleMove", 0.1, 1, 2)

local AntiGuard = Movement:Section({ Name = "Anti Guard", Icon = "user", Side = 1 })
addToggle(AntiGuard, "Keep Ball Away", "antiGuard")
addSlider(AntiGuard, "Pressure Range", "pressureRange", 3, 14, 1)
addSlider(AntiGuard, "Evade Distance", "evadeDist", 1, 8, 1)
addSlider(AntiGuard, "Pressure Dribble Delay", "pressureCd", 0.1, 0.8, 2, "s")
addSlider(AntiGuard, "Block Safe Distance", "blockSafeDist", 1, 6, 1)
addSlider(AntiGuard, "Shoot Safe Distance", "shootSafeDist", 2, 10, 1)
addSlider(AntiGuard, "Evade Commit Time", "evadeCommit", 0.1, 1.5, 2, "s")
addSlider(AntiGuard, "Force Shot After", "forceAfter", 0.2, 2, 1, "s")

Window:Category("Environment")

local World = Window:Tab({ Name = "World", Icon = "globe" })

local Sync = World:Section({ Name = "Game Sync", Icon = "globe", Side = 1 })
addSlider(Sync, "State Max Age", "stateMaxAge", 0.05, 1, 2, "s")
addSlider(Sync, "Live Grace", "liveGrace", 0, 1.5, 2, "s")

local Visuals = Window:Tab({ Name = "Visuals", Icon = "file" })

local StatsSec = Visuals:Section({ Name = "Stats", Icon = "file", Side = 1 })
local MoreSec = Visuals:Section({ Name = "More Stats", Icon = "file", Side = 2 })

local function pct(a, b)
    if b <= 0 then return "0%" end
    return string.format("%.0f%%", a / b * 100)
end
local function fmtTime(sec)
    return string.format("%d:%02d", math.floor(sec / 60), math.floor(sec % 60))
end

local statRows = {
    { StatsSec, "Shots",         function() return S.shots end },
    { StatsSec, "Greens",        function() return S.greens end },
    { StatsSec, "Misses",        function() return S.misses end },
    { StatsSec, "Green Rate",    function() return pct(S.greens, S.greens + S.misses) end },
    { StatsSec, "Shots / Min",   function() return string.format("%.1f", S.shots / math.max(0.25, (os.clock() - startClock) / 60)) end },
    { MoreSec,  "Green Streak",  function() return S.streak end },
    { MoreSec,  "Best Streak",   function() return S.bestStreak end },
    { MoreSec,  "Dribble Moves", function() return S.crosses end },
    { MoreSec,  "Steals",        function() return S.steals end },
    { MoreSec,  "Blocks",        function() return S.blocks end },
    { MoreSec,  "Clears",        function() return S.clears end },
    { MoreSec,  "Recoveries",    function() return S.recoveries end },
    { MoreSec,  "Greens / Min",  function() return string.format("%.1f", S.greens / math.max(0.25, (os.clock() - startClock) / 60)) end },
    { MoreSec,  "Session Time",  function() return fmtTime(os.clock() - startClock) end },
}
for _, row in statRows do
    row.label = row[1]:Label({ Name = row[2] .. ": -" })
end

local statRate, liveStats = 0.5, true
StatsSec:Divider()
StatsSec:Toggle({ Name = "Live Update", Default = true, Callback = function(v) liveStats = v end })
StatsSec:Slider({
    Name = "Refresh Rate", Min = 0.1, Max = 2, Default = statRate, Decimals = 1, Suffix = "s",
    Callback = function(v) statRate = v end,
})
StatsSec:Button({ Name = "Reset Stats", Callback = resetStats })

local function paintStats()
    for _, row in statRows do
        row.label:Set(row[2] .. ": " .. tostring(row[3]()))
    end
end
paintStats()
task.spawn(function()
    while alive and Window.Screen and Window.Screen.Parent do
        if liveStats then paintStats() end
        task.wait(statRate)
    end
end)

local blockOk, blockErr = pcall(function()
    local Lighting = game:GetService("Lighting")
    local Workspace = game:GetService("Workspace")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer
    local running = true

    local WF = {
        timeMode = "Default", timeValue = 14,
        weather = "Off", weatherRate = 50, weatherHeight = 35, weatherWind = 0,
        fogOn = false, fogDensity = 0.35, fogColor = Color3.fromRGB(190, 200, 215),
        atmoOn = false, atmoHaze = 1.5, atmoGlare = 0.3, atmoOffset = 0, atmoColor = Color3.fromRGB(120, 130, 160), atmoDensity = 0.3,
        ambientOn = false, ambientColor = Color3.fromRGB(110, 110, 125),
        outdoorOn = false, outdoorColor = Color3.fromRGB(135, 135, 150),
        shadowsSet = false, shadows = true, softnessSet = false, softness = 0.5,
        bloomOn = false, bloomIntensity = 0.8, bloomSize = 24, bloomThreshold = 1,
        ccOn = false, ccSaturation = 0, ccContrast = 0, ccBrightness = 0, ccTint = Color3.new(1, 1, 1),
        blurOn = false, blurSize = 8,
        dofOn = false, dofFar = 0.5, dofFocus = 60, dofRadius = 30, dofNear = 0,
        raysOn = false, raysIntensity = 0.25, raysSpread = 1,
        espColor = Color3.fromRGB(255, 120, 190), fillTransparency = 0.45,
        ballESP = false, ballChams = false, ballHighlight = false, ballGlow = false, ballOutline = false, ballDistance = false,
        ballMode = "Outline", ballBox = true, ballPulse = false,
        ballTrail = false, trailColor = Color3.fromRGB(255, 120, 190), trailLife = 0.6,
        trailWidth = 0.35, trailLayers = 3, trailGlow = false,
        ballTracer = false, tracerColor = Color3.fromRGB(120, 200, 255), tracerWidth = 0.12,
        hoopESP = false, hoopColor = Color3.fromRGB(120, 200, 255),
        hoopMode = "Outline", hoopBox = true, hoopDistance = true, hoopPulse = false,
        hoopBeam = false, hoopBeamColor = Color3.fromRGB(120, 200, 255), partFill = 0.55,
        rimHighlight = false, rimColor = Color3.fromRGB(255, 120, 60),
        backboardHighlight = false, backboardColor = Color3.fromRGB(255, 255, 255),
        netHighlight = false, netColor = Color3.fromRGB(255, 240, 160),
        threePoint = false, lineColor = Color3.fromRGB(255, 255, 255),
        courtGrid = false, gridColor = Color3.fromRGB(120, 200, 255), gridCells = 12,
        spectatorHighlight = false, spectatorColor = Color3.fromRGB(255, 200, 80),
        scoreboardHighlight = false, scoreColor = Color3.fromRGB(255, 120, 190),
        ballSkinOn = false, ballPreset = "Gold", ballColor = Color3.fromRGB(255, 200, 40), ballMaterial = "SmoothPlastic", ballTexture = "", ballName = "",
        courtSkinOn = false, courtPreset = "Ice", courtColor = Color3.fromRGB(190, 235, 255), courtMaterial = "SmoothPlastic", courtTexture = "", courtName = "",
        jerseyOn = false, jerseyAll = false, jerseyShirt = "", jerseyPants = "", jerseyColor = Color3.fromRGB(200, 30, 50),
        walkSpeedOn = false, walkSpeed = 25,
    }

    local EMPTY = {}
    local warned = {}
    local Fx = Instance.new("Folder")
    Fx.Name = "AurexaFx"
    Fx.Parent = Workspace

    local function destroy(inst)
        if inst then pcall(function() inst:Destroy() end) end
    end

    local function safe(fn, ...)
        local ok, err = pcall(fn, ...)
        if not ok then
            local key = tostring(err)
            if not warned[key] then
                warned[key] = true
                warn("[Aurexa] " .. key)
            end
        end
    end

    local function playerGui()
        return LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
    end

    local function myRoot()
        local char = LocalPlayer and LocalPlayer.Character
        return char and char:FindFirstChild("HumanoidRootPart")
    end

    local function normalizeId(text)
        text = text or ""
        if text == "" then return "" end
        if tonumber(text) then return "rbxassetid://" .. text end
        return text
    end

    local LIGHT_PROPS = { "ClockTime", "Brightness", "Ambient", "OutdoorAmbient", "FogColor", "FogStart", "FogEnd", "GlobalShadows", "ShadowSoftness", "ColorShift_Top" }
    local origLight = {}
    for _, prop in LIGHT_PROPS do origLight[prop] = Lighting[prop] end
    local owned = {}
    local flashUntil, nextFlash = 0, 0

    local function computeWant()
        local want = {}
        local mode = WF.timeMode
        if mode == "Day" then
            want.ClockTime = 14
            want.Brightness = 3
        elseif mode == "Night" then
            want.ClockTime = 0
            want.Brightness = 1.2
            want.Ambient = Color3.fromRGB(35, 40, 70)
            want.OutdoorAmbient = Color3.fromRGB(45, 50, 85)
        elseif mode == "Sunset" then
            want.ClockTime = 18.1
            want.Brightness = 2
            want.ColorShift_Top = Color3.fromRGB(255, 150, 90)
            want.OutdoorAmbient = Color3.fromRGB(190, 120, 100)
        elseif mode == "Custom" then
            want.ClockTime = WF.timeValue
        end
        if WF.weather == "Storm" then
            want.Ambient = want.Ambient or Color3.fromRGB(55, 60, 75)
            want.OutdoorAmbient = want.OutdoorAmbient or Color3.fromRGB(65, 70, 90)
            want.Brightness = (want.Brightness or origLight.Brightness) * 0.6
            if os.clock() < flashUntil then want.Brightness = 8 end
        end
        if WF.fogOn then
            want.FogColor = WF.fogColor
            want.FogStart = 0
            want.FogEnd = 30 + 3970 * (1 - WF.fogDensity) ^ 2
        end
        if WF.ambientOn then want.Ambient = WF.ambientColor end
        if WF.outdoorOn then want.OutdoorAmbient = WF.outdoorColor end
        if WF.shadowsSet then want.GlobalShadows = WF.shadows end
        if WF.softnessSet then want.ShadowSoftness = WF.softness end
        return want
    end

    local function applyLighting()
        local want = computeWant()
        for _, prop in LIGHT_PROPS do
            local value = want[prop]
            if value ~= nil then
                owned[prop] = true
                if Lighting[prop] ~= value then Lighting[prop] = value end
            elseif owned[prop] then
                owned[prop] = nil
                Lighting[prop] = origLight[prop]
            end
        end
    end

    local atmo, atmoCreated, atmoOrig, atmoActive

    local function getAtmo()
        if atmo and atmo.Parent then return atmo end
        atmo = Lighting:FindFirstChildOfClass("Atmosphere")
        if atmo then
            atmoCreated = false
            if not atmoOrig then
                atmoOrig = { Density = atmo.Density, Offset = atmo.Offset, Color = atmo.Color, Decay = atmo.Decay, Glare = atmo.Glare, Haze = atmo.Haze }
            end
        else
            atmo = Instance.new("Atmosphere")
            atmo.Name = "AurexaAtmosphere"
            atmo.Parent = Lighting
            atmoCreated = true
        end
        return atmo
    end

    local function restoreAtmo()
        if not atmoActive then return end
        atmoActive = false
        if atmo and atmo.Parent then
            if atmoCreated then
                destroy(atmo)
                atmo = nil
            elseif atmoOrig then
                for prop, value in atmoOrig do atmo[prop] = value end
            end
        end
    end

    local function applyAtmo()
        if WF.atmoOn or WF.fogOn then
            local a = getAtmo()
            atmoActive = true
            if WF.atmoOn then
                a.Haze = WF.atmoHaze
                a.Glare = WF.atmoGlare
                a.Offset = WF.atmoOffset
                a.Decay = WF.atmoColor
            end
            if WF.atmoOn then a.Density = WF.atmoDensity end
            if WF.fogOn then
                a.Density = WF.fogDensity * 0.8
                a.Color = WF.fogColor
            end
        else
            restoreAtmo()
        end
    end

    local fx = {}

    local function effect(class, key)
        local e = fx[key]
        if e and e.Parent then return e end
        e = Instance.new(class)
        e.Name = "Aurexa" .. class
        e.Enabled = false
        e.Parent = Lighting
        fx[key] = e
        return e
    end

    local function applyEffects()
        if WF.bloomOn then
            local e = effect("BloomEffect", "bloom")
            e.Enabled = true
            e.Intensity, e.Size, e.Threshold = WF.bloomIntensity, WF.bloomSize, WF.bloomThreshold
        elseif fx.bloom then
            fx.bloom.Enabled = false
        end
        if WF.ccOn then
            local e = effect("ColorCorrectionEffect", "cc")
            e.Enabled = true
            e.Saturation, e.Contrast, e.Brightness, e.TintColor = WF.ccSaturation, WF.ccContrast, WF.ccBrightness, WF.ccTint
        elseif fx.cc then
            fx.cc.Enabled = false
        end
        if WF.blurOn then
            local e = effect("BlurEffect", "blur")
            e.Enabled = true
            e.Size = WF.blurSize
        elseif fx.blur then
            fx.blur.Enabled = false
        end
        if WF.dofOn then
            local e = effect("DepthOfFieldEffect", "dof")
            e.Enabled = true
            e.FarIntensity, e.FocusDistance, e.InFocusRadius, e.NearIntensity = WF.dofFar, WF.dofFocus, WF.dofRadius, WF.dofNear
        elseif fx.dof then
            fx.dof.Enabled = false
        end
        if WF.raysOn then
            local e = effect("SunRaysEffect", "rays")
            e.Enabled = true
            e.Intensity, e.Spread = WF.raysIntensity, WF.raysSpread
        elseif fx.rays then
            fx.rays.Enabled = false
        end
    end

    local weatherPart, weatherEmitter, weatherKind

    local function stopWeather()
        destroy(weatherPart)
        weatherPart, weatherEmitter, weatherKind = nil, nil, nil
    end

    local function buildWeather(kind)
        stopWeather()
        local part = Instance.new("Part")
        part.Name = "AurexaWeather"
        part.Anchored = true
        part.CanCollide = false
        part.CanQuery = false
        part.CanTouch = false
        part.Transparency = 1
        part.Size = Vector3.new(80, 1, 80)
        part.Parent = Fx
        local emitter = Instance.new("ParticleEmitter")
        emitter.Name = "AurexaEmitter"
        emitter.EmissionDirection = Enum.NormalId.Bottom
        emitter.LockedToPart = false
        emitter.Parent = part
        if kind == "Snow" then
            emitter.Lifetime = NumberRange.new(6, 8)
            emitter.Speed = NumberRange.new(7, 11)
            emitter.SpreadAngle = Vector2.new(25, 25)
            emitter.Size = NumberSequence.new(0.4)
            emitter.Transparency = NumberSequence.new(0.2)
            emitter.Color = ColorSequence.new(Color3.new(1, 1, 1))
            emitter.RotSpeed = NumberRange.new(-60, 60)
        else
            emitter.Lifetime = NumberRange.new(0.9, 1.1)
            emitter.Speed = NumberRange.new(95, 115)
            emitter.SpreadAngle = Vector2.new(2, 2)
            emitter.Size = NumberSequence.new(0.3)
            emitter.Transparency = NumberSequence.new(0.45)
            emitter.Color = ColorSequence.new(Color3.fromRGB(175, 200, 255))
            emitter.Orientation = Enum.ParticleOrientation.VelocityParallel
            emitter.LightEmission = 0.4
        end
        weatherPart, weatherEmitter, weatherKind = part, emitter, kind
    end

    local function updateWeather(now)
        local kind = WF.weather
        if kind == "Off" then
            if weatherPart then stopWeather() end
            return
        end
        local camera = Workspace.CurrentCamera
        if not camera then return end
        if not weatherPart or not weatherPart.Parent or weatherKind ~= kind then buildWeather(kind) end
        local drift = math.sin(now * 0.45) * WF.weatherWind
        weatherPart.CFrame = CFrame.new(camera.CFrame.Position + Vector3.new(drift, WF.weatherHeight, 0))
        weatherEmitter.Rate = WF.weatherRate * (kind == "Snow" and 5 or 12)
        if kind == "Storm" and now >= nextFlash then
            flashUntil = now + 0.12
            nextFlash = now + 5 + math.random() * 8
        end
    end

    local heartbeat = RunService.Heartbeat:Connect(function()
        local now = os.clock()
        safe(updateWeather, now)
        safe(applyLighting)
        safe(applyAtmo)
        safe(applyEffects)
    end)

    local KIND = {
        ball = { ball = true, basketball = true },
        hoop = { hoop = true, basket = true, goal = true },
        rim = { rim = true },
        backboard = { backboard = true },
        net = { net = true },
        court = { court = true, floor = true, hardwood = true, parquet = true },
        lines = { threepoint = true, ["3pt"] = true, arc = true, line = true, lines = true, three = true },
        crowd = { spectator = true, spectators = true, crowd = true, audience = true, fan = true, fans = true, bleachers = true, stands = true },
        board = { scoreboard = true, scorebug = true },
    }

    local found = {}

    local function nameTokens(name)
        local spaced = string.lower((string.gsub(name, "(%l)(%u)", "%1 %2")))
        local set = {}
        for token in string.gmatch(spaced, "%w+") do set[token] = true end
        return set
    end

    local function scan()
        local chars = {}
        for _, pl in Players:GetPlayers() do
            if pl.Character then chars[#chars + 1] = pl.Character end
        end
        local result, matched = {}, {}
        for kind in KIND do
            result[kind] = {}
            matched[kind] = {}
        end
        local custom = { ball = string.lower(WF.ballName), court = string.lower(WF.courtName) }
        local count = 0
        for _, inst in Workspace:GetDescendants() do
            count += 1
            if count % 1500 == 0 then task.wait() end
            if (inst:IsA("BasePart") or inst:IsA("Model")) and not inst:IsA("Terrain") and not string.find(inst.Name, "^Aurexa") then
                local skip = false
                for _, char in chars do
                    if inst == char or inst:IsDescendantOf(char) then
                        skip = true
                        break
                    end
                end
                if not skip then
                    local tokens = nameTokens(inst.Name)
                    local lowered = string.lower(inst.Name)
                    for kind, words in KIND do
                        local hit = false
                        for word in words do
                            if tokens[word] then
                                hit = true
                                break
                            end
                        end
                        local extra = custom[kind]
                        if extra and extra ~= "" and string.find(lowered, extra, 1, true) then hit = true end
                        if hit and #result[kind] < 40 then
                            local nested, parent = false, inst.Parent
                            while parent and parent ~= Workspace do
                                if matched[kind][parent] then
                                    nested = true
                                    break
                                end
                                parent = parent.Parent
                            end
                            if not nested then
                                matched[kind][inst] = true
                                result[kind][#result[kind] + 1] = inst
                            end
                        end
                    end
                end
            end
        end

        local liveBall = Workspace:FindFirstChild("Ball")
        result.ball = liveBall and { liveBall } or {}

        local okCourt, Court = pcall(function() return require(RS.Iso.Court) end)
        local okConfig, Config = pcall(function() return require(RS.Iso.Config) end)
        local hoopWorld = nil
        if okCourt and okConfig and type(Court.toWorld) == "function" then
            pcall(function() hoopWorld = Court.toWorld(Config.HOOP.x, 0, Config.HOOP.y) end)
        end

        local activeHoop, best = nil, math.huge
        for _, inst in Workspace:GetDescendants() do
            if inst:IsA("Model") and string.find(string.lower(inst.Name), "hoop")
                    and not inst:FindFirstChildOfClass("Humanoid") then
                local okPivot, pos = pcall(function() return inst:GetPivot().Position end)
                if okPivot and hoopWorld then
                    local d = (pos - hoopWorld).Magnitude
                    if d < best then best, activeHoop = d, inst end
                end
            end
        end
        if not activeHoop then
            local arena = Workspace:FindFirstChild("Arena")
            activeHoop = arena and arena:FindFirstChild("Hoop") or nil
        end
        local function inActive(inst)
            if not activeHoop then return false end
            local node = inst
            while node do
                if node == activeHoop then return true end
                node = node.Parent
            end
            return false
        end
        for _, kind in { "hoop", "rim", "backboard", "net" } do
            local kept = {}
            for _, inst in result[kind] do
                if inActive(inst) then kept[#kept + 1] = inst end
            end
            result[kind] = kept
        end
        result.hoop = activeHoop and { activeHoop } or {}

        local courtPart, courtBest = nil, math.huge
        for _, inst in result.court do
            if inst:IsA("BasePart") and hoopWorld then
                local full = inst:GetFullName()
                if not string.find(full, "GymLobby") and not string.find(full, "LockerRoomStage")
                        and not string.find(full, "StadiumCrowd") and not string.find(full, "CourtFocus")
                        and inst.Size.X * inst.Size.Z > 50 then
                    local okPivot, pos = pcall(function() return inst:GetPivot().Position end)
                    if okPivot then
                        local d = (pos - hoopWorld).Magnitude
                        if d < courtBest then courtBest, courtPart = d, inst end
                    end
                end
            end
        end
        result.court = courtPart and { courtPart } or {}

        local activeMap = courtPart and courtPart.Parent and courtPart.Parent.Parent or nil
        if activeMap then
            local kept = {}
            for _, inst in result.lines do
                if inst:IsDescendantOf(activeMap) then kept[#kept + 1] = inst end
            end
            result.lines = kept
        end
        local stadium = Workspace:FindFirstChild("StadiumCrowd")
        if stadium then
            local kept = {}
            for _, inst in result.crowd do
                if inst:IsDescendantOf(stadium) then kept[#kept + 1] = inst end
            end
            result.crowd = kept
        end

        found = result
    end

    local function primary(inst)
        if inst:IsA("BasePart") then return inst end
        if inst:IsA("Model") then return inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true) end
        return nil
    end

    local function partsOf(inst)
        local list = {}
        if inst:IsA("BasePart") then list[1] = inst end
        for _, d in inst:GetDescendants() do
            if d:IsA("BasePart") then list[#list + 1] = d end
        end
        return list
    end

    local function largest(inst)
        local best, area
        for _, p in partsOf(inst) do
            local a = p.Size.X * p.Size.Z
            if not area or a > area then best, area = p, a end
        end
        return best
    end

    local deco = setmetatable({}, { __mode = "k" })

    local function slot(owner, key, make)
        local d = deco[owner]
        if not d then
            d = {}
            deco[owner] = d
        end
        local e = d[key]
        if e and e.Parent then return e end
        local extras
        e, extras = make()
        d[key] = e
        d[key .. "_x"] = extras
        return e
    end

    local function release(owner, key)
        local d = deco[owner]
        if not d then return end
        destroy(d[key])
        d[key] = nil
        local extras = d[key .. "_x"]
        if extras then
            for _, e in extras do destroy(e) end
            d[key .. "_x"] = nil
        end
    end

    local function destroyDeco(d)
        for key, e in d do
            if typeof(e) == "Instance" then
                destroy(e)
            elseif type(e) == "table" then
                for _, x in e do destroy(x) end
            end
        end
    end

    local function setHighlight(owner, key, on, color, fillT, outlineT, depth)
        if not on then
            release(owner, key)
            return
        end
        local h = slot(owner, key, function()
            local created = Instance.new("Highlight")
            created.Name = "AurexaHighlight"
            created.Adornee = owner
            created.Parent = Fx
            return created
        end)
        h.FillColor = color
        h.OutlineColor = color
        h.FillTransparency = fillT
        h.OutlineTransparency = outlineT
        h.DepthMode = depth
        h.Enabled = true
    end

    local function newBillboard(adornee, title)
        local gui = Instance.new("BillboardGui")
        gui.Name = "AurexaBillboard"
        gui.Adornee = adornee
        gui.AlwaysOnTop = true
        gui.Size = UDim2.fromOffset(110, 110)
        gui.LightInfluence = 0
        gui.ResetOnSpawn = false
        local box = Instance.new("Frame")
        box.Name = "Box"
        box.BackgroundTransparency = 1
        box.Size = UDim2.fromScale(1, 1)
        box.Parent = gui
        local stroke = Instance.new("UIStroke")
        stroke.Thickness = 1.5
        stroke.Parent = box
        for _, spec in { { "Title", UDim2.new(0, 0, 0, -18), title }, { "Dist", UDim2.new(0, 0, 1, 2), "" } } do
            local label = Instance.new("TextLabel")
            label.Name = spec[1]
            label.BackgroundTransparency = 1
            label.Size = UDim2.new(1, 0, 0, 16)
            label.Position = spec[2]
            label.Text = spec[3]
            label.Font = Enum.Font.GothamBold
            label.TextSize = 13
            label.TextStrokeTransparency = 0.4
            label.Parent = gui
        end
        gui.Parent = playerGui()
        return gui
    end

    local function updateBillboard(gui, part, showBox, showTitle, showDist, color)
        gui.Enabled = showBox or showTitle or showDist
        local box, title, dist = gui:FindFirstChild("Box"), gui:FindFirstChild("Title"), gui:FindFirstChild("Dist")
        if box then
            box.Visible = showBox
            local stroke = box:FindFirstChildOfClass("UIStroke")
            if stroke then stroke.Color = color end
        end
        if title then
            title.Visible = showTitle
            title.TextColor3 = color
        end
        if dist then
            dist.Visible = showDist
            dist.TextColor3 = color
            local root = myRoot()
            dist.Text = root and string.format("%d studs", (part.Position - root.Position).Magnitude) or "?"
        end
    end

    local function hoopRigRoot()
        local name = LocalPlayer and LocalPlayer.Name
        local rig = name and Workspace:FindFirstChild(name .. "_Court") or nil
        if not rig and name then rig = Workspace:FindFirstChild(name .. "_Duel") end
        rig = rig or (LocalPlayer and LocalPlayer.Character)
        return rig and rig:FindFirstChild("HumanoidRootPart") or nil
    end

    local function handleBall(ball)
        local part = primary(ball)
        if not part then return end
        local pulse = WF.ballPulse and (0.5 + 0.5 * math.sin(os.clock() * 4)) or 0
        local color = WF.ballPulse and WF.espColor:Lerp(Color3.new(1, 1, 1), pulse * 0.2) or WF.espColor
        local mode = WF.ballMode
        local chamsOn = WF.ballChams or mode == "Chams"
        local plainFill = WF.ballHighlight or mode == "Fill"
        local plainOutline = WF.ballOutline or mode == "Outline"
        if chamsOn then

            for i = 1, 2 do release(ball, "chamsShell" .. i) end
            release(part, "chamsLight")
            setHighlight(ball, "hl", true, color:Lerp(Color3.new(1, 1, 1), 0.25 + pulse * 0.2),
                math.max(0.05, 0.18 - pulse * 0.1), 0, Enum.HighlightDepthMode.AlwaysOnTop)
        else
            for i = 1, 2 do release(ball, "chamsShell" .. i) end
            release(part, "chamsLight")
            setHighlight(ball, "hl", (plainFill or plainOutline) and mode ~= "Off", color,
                plainFill and math.clamp(WF.fillTransparency - pulse * 0.15, 0, 1) or 1,
                plainOutline and 0 or 1, Enum.HighlightDepthMode.Occluded)
        end

        if WF.ballGlow then
            local attachment = slot(part, "glow", function()
                local a = Instance.new("Attachment")
                a.Name = "AurexaGlowAtt"
                a.Parent = part
                local light = Instance.new("PointLight")
                light.Name = "AurexaGlow"
                light.Parent = a
                return a
            end)
            local light = attachment:FindFirstChild("AurexaGlow")
            if light then
                light.Color = color
                light.Range = 16 + pulse * 8
                light.Brightness = 3 + pulse * 2
            end
        else
            release(part, "glow")
        end

        local layers = math.clamp(math.floor(WF.trailLayers), 1, 6)
        for i = 1, 6 do
            if WF.ballTrail and i <= layers then
                local key = "trail" .. i
                local ang = (i - 1) * (math.pi * 2 / math.max(1, layers))
                local r = math.clamp(WF.trailWidth, 0.05, 1) * 0.5
                local p0 = Vector3.new(math.cos(ang) * r, math.sin(ang) * r, 0)
                local p1 = Vector3.new(-p0.X, -p0.Y, 0)
                local trail = slot(part, key, function()
                    local a0 = Instance.new("Attachment")
                    a0.Name = "AurexaTrailA" .. i
                    a0.Position = p0
                    local a1 = Instance.new("Attachment")
                    a1.Name = "AurexaTrailB" .. i
                    a1.Position = p1
                    a0.Parent, a1.Parent = part, part
                    local t = Instance.new("Trail")
                    t.Name = "AurexaTrail" .. i
                    t.Attachment0, t.Attachment1 = a0, a1
                    t.LightEmission = 1
                    t.FaceCamera = true
                    t.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1),
                    })
                    t.Parent = part
                    return t, { a0, a1 }
                end)
                local d = deco[part]
                local extras = d and d[key .. "_x"]
                if extras and extras[1] and extras[2] then
                    extras[1].Position = p0
                    extras[2].Position = p1
                end
                trail.Lifetime = WF.trailLife
                trail.Color = ColorSequence.new(WF.trailColor:Lerp(Color3.new(1, 1, 1), (i - 1) / math.max(1, layers) * 0.5))
            else
                release(part, "trail" .. i)
            end
        end

        if WF.trailGlow then
            local attachment = slot(part, "trailGlow", function()
                local a = Instance.new("Attachment")
                a.Name = "AurexaTrailGlowAtt"
                a.Parent = part
                local light = Instance.new("PointLight")
                light.Name = "AurexaTrailGlow"
                light.Parent = a
                return a
            end)
            local light = attachment:FindFirstChild("AurexaTrailGlow")
            if light then
                light.Color = WF.trailColor
                light.Range = 12
                light.Brightness = 2 + pulse * 2
            end
        else
            release(part, "trailGlow")
        end

        local root = hoopRigRoot()
        if WF.ballTracer and root then
            local a0 = slot(root, "tracer0", function()
                local a = Instance.new("Attachment")
                a.Name = "AurexaTracer0"
                a.Parent = root
                return a
            end)
            local a1 = slot(part, "tracer1", function()
                local a = Instance.new("Attachment")
                a.Name = "AurexaTracer1"
                a.Parent = part
                return a
            end)
            local beam = slot(ball, "beam", function()
                local b = Instance.new("Beam")
                b.Name = "AurexaBeam"
                b.FaceCamera = true
                b.LightEmission = 1
                b.Segments = 1
                b.Parent = Fx
                return b
            end)
            beam.Attachment0, beam.Attachment1 = a0, a1
            beam.Width0 = WF.tracerWidth + pulse * 0.05
            beam.Width1 = WF.tracerWidth * 0.5
            beam.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, WF.tracerColor),
                ColorSequenceKeypoint.new(1, WF.trailColor),
            })
            beam.Transparency = NumberSequence.new(0.15)
        else
            release(ball, "beam")
            release(part, "tracer1")
            if root then release(root, "tracer0") end
        end

        if WF.ballESP or WF.ballDistance then
            local gui = slot(part, "bb", function() return newBillboard(part, "BALL") end)
            updateBillboard(gui, part, WF.ballBox and WF.ballESP, WF.ballESP, WF.ballDistance, color)
            local distLabel = gui:FindFirstChild("Dist")
            if distLabel and distLabel.Visible then
                distLabel.Text = root and string.format("%d studs", (part.Position - root.Position).Magnitude) or "?"
            end
        else
            release(part, "bb")
        end
    end

    local function handleHoop(hoop)
        local rim = hoop:FindFirstChild("Rim")
        local part = (rim and primary(rim)) or primary(hoop)
        local color = WF.hoopColor
        local pulse = WF.hoopPulse and (0.5 + 0.5 * math.sin(os.clock() * 4)) or 0
        local shownColor = WF.hoopPulse and color:Lerp(Color3.new(1, 1, 1), pulse * 0.25) or color

        local mode = WF.hoopMode
        local fillT, outlineT, depth = 1, 0, Enum.HighlightDepthMode.Occluded
        if mode == "Chams" then
            fillT = 0.55 - pulse * 0.3
            outlineT = 0
            depth = Enum.HighlightDepthMode.AlwaysOnTop
        elseif mode == "Fill" then
            fillT = 0.45 - pulse * 0.2
            outlineT = 1
        elseif mode == "Off" then
            fillT, outlineT = 1, 1
        end
        setHighlight(hoop, "hl", WF.hoopESP and mode ~= "Off", shownColor, fillT, outlineT, depth)

        if not part then
            release(hoop, "hoopBeam")
            return
        end

        if WF.hoopESP then
            local gui = slot(part, "bb", function() return newBillboard(part, "HOOP") end)
            updateBillboard(gui, part, WF.hoopBox, true, WF.hoopDistance, shownColor)
            local distLabel = gui:FindFirstChild("Dist")
            if distLabel and distLabel.Visible then
                local root = hoopRigRoot()
                distLabel.Text = root and string.format("%d studs", (part.Position - root.Position).Magnitude) or "?"
            end
        else
            release(part, "bb")
        end

        local root = hoopRigRoot()
        if WF.hoopBeam and root then
            local a0 = slot(root, "hoopBeam0", function()
                local a = Instance.new("Attachment")
                a.Name = "AurexaHoopBeam0"
                a.Parent = root
                return a
            end)
            local a1 = slot(part, "hoopBeam1", function()
                local a = Instance.new("Attachment")
                a.Name = "AurexaHoopBeam1"
                a.Parent = part
                return a
            end)
            local beam = slot(hoop, "hoopBeam", function()
                local b = Instance.new("Beam")
                b.Name = "AurexaHoopBeam"
                b.FaceCamera = true
                b.LightEmission = 1
                b.Parent = Fx
                return b
            end)
            beam.Attachment0, beam.Attachment1 = a0, a1
            beam.Color = ColorSequence.new(WF.hoopBeamColor)
            beam.Transparency = NumberSequence.new(0.25)
            beam.Width0 = 0.08 + pulse * 0.06
            beam.Width1 = 0.14 + pulse * 0.08
        else
            release(hoop, "hoopBeam")
            release(part, "hoopBeam1")
            if root then release(root, "hoopBeam0") end
        end
    end

    local function handleSimple(inst, key, on, color, top)
        local pulse = WF.hoopPulse and (0.5 + 0.5 * math.sin(os.clock() * 4)) or 0
        local fill = math.clamp(WF.partFill - pulse * 0.15, 0, 1)
        local shown = WF.hoopPulse and color:Lerp(Color3.new(1, 1, 1), pulse * 0.2) or color
        setHighlight(inst, key, on, shown, fill, 0, top and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded)
    end

    local function buildGrid(gui)
        gui:ClearAllChildren()
        local cells = math.max(2, math.floor(WF.gridCells))
        for i = 0, cells do
            local v = Instance.new("Frame")
            v.BorderSizePixel = 0
            v.BackgroundColor3 = WF.gridColor
            v.AnchorPoint = Vector2.new(0.5, 0)
            v.Position = UDim2.fromScale(i / cells, 0)
            v.Size = UDim2.new(0, 3, 1, 0)
            v.Parent = gui
            local h = Instance.new("Frame")
            h.BorderSizePixel = 0
            h.BackgroundColor3 = WF.gridColor
            h.AnchorPoint = Vector2.new(0, 0.5)
            h.Position = UDim2.fromScale(0, i / cells)
            h.Size = UDim2.new(1, 0, 0, 3)
            h.Parent = gui
        end
    end

    local function handleCourtGrid(court)
        local part = largest(court)
        if not part then return end
        if WF.courtGrid then
            local gui = slot(part, "grid", function()
                local g = Instance.new("SurfaceGui")
                g.Name = "AurexaGrid"
                g.Face = Enum.NormalId.Top
                g.Adornee = part
                g.AlwaysOnTop = false
                g.LightInfluence = 0
                g.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
                g.CanvasSize = Vector2.new(1024, 1024)
                g.Parent = playerGui()
                return g
            end)
            local signature = tostring(WF.gridCells) .. tostring(WF.gridColor)
            if gui:GetAttribute("sig") ~= signature then
                buildGrid(gui)
                gui:SetAttribute("sig", signature)
            end
        else
            release(part, "grid")
        end
    end

    local BALL_PRESETS = {
        Gold = { Color3.fromRGB(255, 200, 40), "Metal" },
        Silver = { Color3.fromRGB(210, 215, 225), "Metal" },
        ["Neon Blue"] = { Color3.fromRGB(40, 160, 255), "Neon" },
        ["Neon Pink"] = { Color3.fromRGB(255, 80, 190), "Neon" },
        Lava = { Color3.fromRGB(255, 80, 20), "Neon" },
        Ice = { Color3.fromRGB(170, 230, 255), "Ice" },
    }
    local BALL_ORDER = { "Gold", "Silver", "Neon Blue", "Neon Pink", "Lava", "Ice", "Custom" }
    local COURT_PRESETS = {
        Asphalt = { Color3.fromRGB(60, 60, 64), "Asphalt" },
        Ice = { Color3.fromRGB(190, 235, 255), "Ice" },
        Gold = { Color3.fromRGB(255, 200, 40), "Metal" },
        ["Neon Night"] = { Color3.fromRGB(15, 15, 25), "SmoothPlastic" },
        Grass = { Color3.fromRGB(70, 140, 60), "Grass" },
        Sand = { Color3.fromRGB(220, 200, 140), "Sand" },
        Marble = { Color3.fromRGB(235, 235, 240), "Marble" },
    }
    local COURT_ORDER = { "Asphalt", "Ice", "Gold", "Neon Night", "Grass", "Sand", "Marble", "Custom" }
    local MATERIALS = { "SmoothPlastic", "Plastic", "Neon", "Metal", "Wood", "WoodPlanks", "Marble", "Granite", "Ice", "Glass", "Slate", "Concrete", "Foil", "Asphalt", "Grass", "Sand" }

    local skinStore = { ball = setmetatable({}, { __mode = "k" }), court = setmetatable({}, { __mode = "k" }) }

    local function skinTexture(part, group, id)
        local existing = part:FindFirstChild("AurexaSkinTexture")
        if group == "court" then
            if id == "" then
                destroy(existing)
                return
            end
            if not existing then
                existing = Instance.new("Texture")
                existing.Name = "AurexaSkinTexture"
                existing.Face = Enum.NormalId.Top
                existing.StudsPerTileU = 12
                existing.StudsPerTileV = 12
                existing.Parent = part
            end
            if existing.Texture ~= id then existing.Texture = id end
        else

            if part:IsA("MeshPart") then
                if part.TextureID ~= id then part.TextureID = id end
            else
                local mesh = part:FindFirstChildOfClass("SpecialMesh")
                if mesh and mesh.TextureId ~= id then mesh.TextureId = id end
            end
        end
    end

    local function applySkin(group, list, on, preset, presets, customColor, customMaterial, texture)
        local store = skinStore[group]
        if on then
            local color, material
            if preset == "Custom" then
                color, material = customColor, customMaterial
            elseif presets[preset] then
                color, material = presets[preset][1], presets[preset][2]
            end
            if not color then return end
            local mat = Enum.Material[material] or Enum.Material.SmoothPlastic
            local id = normalizeId(texture)
            for _, inst in list do
                for _, part in partsOf(inst) do
                    if not store[part] then
                        local snapshot = { Color = part.Color, Material = part.Material }
                        if part:IsA("MeshPart") then snapshot.TextureID = part.TextureID end
                        local mesh = part:FindFirstChildOfClass("SpecialMesh")
                        if mesh then snapshot.MeshTexture = mesh.TextureId end
                        store[part] = snapshot
                    end
                    if part.Color ~= color then part.Color = color end
                    if part.Material ~= mat then part.Material = mat end
                    skinTexture(part, group, id)
                end
            end
        else
            for part, snapshot in store do
                if part.Parent then
                    part.Color = snapshot.Color
                    part.Material = snapshot.Material
                    if snapshot.TextureID then part.TextureID = snapshot.TextureID end
                    local mesh = part:FindFirstChildOfClass("SpecialMesh")
                    if mesh and snapshot.MeshTexture then mesh.TextureId = snapshot.MeshTexture end
                    destroy(part:FindFirstChild("AurexaSkinTexture"))
                end
                store[part] = nil
            end
        end
    end

    local okJersey, Jersey = pcall(function() return require(RS.Iso.Jersey) end)
    if not okJersey then Jersey = nil end
    local STYLE_KEY = "AurexaCustom"
    local origDress = Jersey and type(Jersey.dress) == "function" and Jersey.dress or nil
    local origCustom = Jersey and Jersey.STYLES and Jersey.STYLES[STYLE_KEY] or nil
    local origPants = Jersey and Jersey.BLANK and Jersey.BLANK.pants or nil
    local jerseySig = nil

    local function assetNumber(text)
        text = text or ""
        local n = tonumber(text)
        if n then return math.floor(n) end
        local id = string.match(text, "(%d+)")
        return id and tonumber(id) or nil
    end

    local function jerseyTargets()
        local list = {}
        if WF.jerseyAll then
            for _, inst in Workspace:GetDescendants() do
                if inst:IsA("Model") and inst:FindFirstChildOfClass("Humanoid")
                        and not string.find(inst:GetFullName(), "Aurexa") then
                    list[#list + 1] = inst
                end
            end
        elseif LocalPlayer.Character then
            list[1] = LocalPlayer.Character
        end
        return list
    end

    if Jersey and origDress then
        Jersey.STYLES = Jersey.STYLES or {}
        Jersey.BLANK = Jersey.BLANK or {}
        local custom = origCustom or {}
        custom.word = custom.word or "AUREXA"
        custom.number = custom.number or 0
        custom.fill = custom.fill or Color3.new(1, 1, 1)
        custom.edge = custom.edge or Color3.new(0, 0, 0)
        custom.font = custom.font or Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy)
        custom.num = custom.num or custom.font
        Jersey.STYLES[STYLE_KEY] = custom

        Jersey.dress = function(char, away, kit)
            if WF.jerseyOn and char and char:IsA("Model") then
                pcall(function() char:SetAttribute("JerseyStyle", STYLE_KEY) end)
            end
            local result = origDress(char, away, kit)
            if WF.jerseyOn and char and char.Parent then
                pcall(function()
                    local shirt = char:FindFirstChild("Jersey")
                    local pants = char:FindFirstChild("Shorts")
                    if shirt then shirt.Color3 = WF.jerseyColor end
                    if pants then pants.Color3 = WF.jerseyColor end
                end)
            end
            return result
        end
    end

    local function restoreJerseyModule()
        if not Jersey then return end
        if origDress then Jersey.dress = origDress end
        if Jersey.STYLES then
            if origCustom == nil then Jersey.STYLES[STYLE_KEY] = nil else Jersey.STYLES[STYLE_KEY] = origCustom end
        end
        if origPants ~= nil and Jersey.BLANK then Jersey.BLANK.pants = origPants end
        jerseySig = nil
    end

    local function syncJersey()
        if not Jersey or not origDress then return end
        if not WF.jerseyOn then
            if jerseySig ~= nil then
                for _, char in jerseyTargets() do
                    pcall(function() char:SetAttribute("JerseyStyle", nil) end)
                    pcall(function() Jersey.dress(char, false, nil) end)
                end
                jerseySig = nil
            end
            return
        end
        local shirtId = assetNumber(WF.jerseyShirt)
        local pantsId = assetNumber(WF.jerseyPants)
        local sig = tostring(WF.jerseyAll) .. "|" .. tostring(shirtId) .. "|" .. tostring(pantsId) .. "|" .. tostring(WF.jerseyColor)
        if sig == jerseySig then return end
        jerseySig = sig
        local custom = Jersey.STYLES[STYLE_KEY]
        if shirtId then custom.shirt = shirtId end
        if pantsId then Jersey.BLANK.pants = "rbxassetid://" .. tostring(pantsId) end
        for _, char in jerseyTargets() do
            pcall(function() char:SetAttribute("JerseyStyle", STYLE_KEY) end)
            pcall(function() Jersey.dress(char, false, nil) end)
        end
    end

    local function applyScoreStroke()
        local gui = playerGui()
        local hud = gui and gui:FindFirstChild("IsoHUD")
        local root = hud and hud:FindFirstChild("Root")
        local bug = root and root:FindFirstChild("Scorebug")
        if not bug then return end
        local stroke = bug:FindFirstChild("AurexaStroke")
        if WF.scoreboardHighlight then
            if not stroke then
                stroke = Instance.new("UIStroke")
                stroke.Name = "AurexaStroke"
                stroke.Thickness = 2
                stroke.Parent = bug
            end
            stroke.Color = WF.scoreColor
        else
            destroy(stroke)
        end
    end

    local function list(kind)
        return found[kind] or EMPTY
    end

    local function syncAll()
        for owner, d in deco do
            if not owner.Parent then
                destroyDeco(d)
                deco[owner] = nil
            end
        end
        for _, ball in list("ball") do safe(handleBall, ball) end
        for _, hoop in list("hoop") do safe(handleHoop, hoop) end
        for _, inst in list("rim") do safe(handleSimple, inst, "hl", WF.rimHighlight, WF.rimColor, true) end
        for _, inst in list("backboard") do safe(handleSimple, inst, "hl", WF.backboardHighlight, WF.backboardColor, true) end
        for _, inst in list("net") do safe(handleSimple, inst, "hl", WF.netHighlight, WF.netColor, true) end
        for _, inst in list("lines") do safe(handleSimple, inst, "hl", WF.threePoint, WF.lineColor, false) end
        for _, inst in list("crowd") do safe(handleSimple, inst, "hl", WF.spectatorHighlight, WF.spectatorColor, true) end
        for _, inst in list("board") do safe(handleSimple, inst, "hl", WF.scoreboardHighlight, WF.scoreColor, true) end
        for _, court in list("court") do safe(handleCourtGrid, court) end
        safe(applySkin, "ball", list("ball"), WF.ballSkinOn, WF.ballPreset, BALL_PRESETS, WF.ballColor, WF.ballMaterial, WF.ballTexture)
        safe(applySkin, "court", list("court"), WF.courtSkinOn, WF.courtPreset, COURT_PRESETS, WF.courtColor, WF.courtMaterial, WF.courtTexture)
        safe(syncJersey)
        safe(applyScoreStroke)
    end

    local moveSaved = setmetatable({}, { __mode = "k" })

    local function speedRig()
        local name = LocalPlayer and LocalPlayer.Name
        if not name then return nil end
        for _, suffix in { "_Court", "_Duel" } do
            local rig = Workspace:FindFirstChild(name .. suffix)
            local h = rig and rig:FindFirstChildOfClass("Humanoid")
            if h then return h end
        end
        local ch = LocalPlayer.Character
        return ch and ch:FindFirstChildOfClass("Humanoid") or nil
    end

    local function syncMovement()
        local h = speedRig()
        if not h then return end
        if WF.walkSpeedOn then

            if not moveSaved[h] then moveSaved[h] = { w = h.WalkSpeed } end

            local ok, err = pcall(function() h.WalkSpeed = WF.walkSpeed end)
            if not ok then

                local meta = getmetatable(h)
                if meta and meta.__index then
                    local oldIdx = meta.__index
                    setmetatable(h, { __index = function(self, prop)
                        if prop == "WalkSpeed" then return WF.walkSpeed end
                        return oldIdx(self, prop)
                    end })
                end
            end

            if h.Parent then
                local rootPart = h:FindFirstChild("RootPart") or h:FindFirstChild("UpperTorso") or h:FindFirstChild("LowerTorso")
                if rootPart then
                    rootPart.AssemblyLinearVelocity = rootPart.AssemblyLinearVelocity * (WF.walkSpeed / (h.WalkSpeed or 16))
                end
            end
        elseif moveSaved[h] then
            local ok, err = pcall(function() h.WalkSpeed = moveSaved[h].w end)
            if not ok then

                local meta = getmetatable(h)
                if meta and meta.__index then
                    setmetatable(h, meta.__index)
                end
            end
            moveSaved[h] = nil
        end
    end

    local scanKeys = {
        "ballESP", "ballChams", "ballHighlight", "ballGlow", "ballOutline", "ballDistance", "ballPulse", "ballTrail", "ballTracer", "trailGlow",
        "hoopESP", "hoopBox", "hoopDistance", "hoopPulse", "hoopBeam", "rimHighlight", "backboardHighlight", "netHighlight", "threePoint", "courtGrid",
        "spectatorHighlight", "scoreboardHighlight", "ballSkinOn", "courtSkinOn",
    }

    local function wantsScan()
        for _, key in scanKeys do
            if WF[key] then return true end
        end
        return false
    end

    local function report()
        local counts = {}
        for kind, items in found do
            counts[#counts + 1] = kind .. " " .. #items
            for _, inst in items do print("[Aurexa] " .. kind .. ": " .. inst:GetFullName()) end
        end
        table.sort(counts)
        Window:Notify({ Text = table.concat(counts, " | "), Duration = 6 })
    end

    local function printTree()
        for _, child in Workspace:GetChildren() do
            print("[Aurexa] " .. child.ClassName .. " " .. child.Name)
            if not child:IsA("Terrain") and not Players:GetPlayerFromCharacter(child) then
                for _, sub in child:GetChildren() do
                    print("[Aurexa]     " .. sub.ClassName .. " " .. sub.Name)
                end
            end
        end
        Window:Notify({ Text = "Workspace tree printed to console (F9)", Duration = 4 })
    end

    local function cleanup()
        if not running then return end
        running = false
        heartbeat:Disconnect()
        for prop in owned do Lighting[prop] = origLight[prop] end
        table.clear(owned)
        restoreAtmo()
        for _, e in fx do destroy(e) end
        stopWeather()
        for _, d in deco do destroyDeco(d) end
        applySkin("ball", EMPTY, false)
        applySkin("court", EMPTY, false)
        restoreJerseyModule()
        for h, o in moveSaved do
            if h.Parent then pcall(function() h.WalkSpeed = o.w end) end
        end
        table.clear(moveSaved)
        local gui = playerGui()
        local bug = gui and gui:FindFirstChild("IsoHUD") and gui.IsoHUD:FindFirstChild("Root") and gui.IsoHUD.Root:FindFirstChild("Scorebug")
        if bug then destroy(bug:FindFirstChild("AurexaStroke")) end
        destroy(Fx)
    end
    getgenv().AUTOBOT.cleanup = cleanup

    local tracked, trackedDefaults, syncing = {}, {}, false
    local function track(key, object, kind)
        tracked[key] = tracked[key] or {}
        table.insert(tracked[key], { object = object, kind = kind })
        if trackedDefaults[key] == nil then trackedDefaults[key] = WF[key] end
        return object
    end
    local function propagate(key, value, source)
        if syncing then return end
        syncing = true
        for _, entry in tracked[key] or EMPTY do
            if entry.object ~= source then
                pcall(function()
                    if entry.kind == "color" then
                        entry.object:Set(value, nil, true)
                    else
                        entry.object:Set(value, true)
                    end
                end)
            end
        end
        syncing = false
    end
    local function tog(sec, name, key)
        local object
        object = sec:Toggle({ Name = name, Default = WF[key], Callback = function(v)
            WF[key] = v
            propagate(key, v, object)
        end })
        return track(key, object, "value")
    end
    local function sld(sec, name, key, minimum, maximum, decimals, suffix)
        local object
        object = sec:Slider({
            Name = name, Min = minimum, Max = maximum, Default = WF[key],
            Decimals = decimals or 0, Suffix = suffix or "",
            Callback = function(v)
                WF[key] = v
                propagate(key, v, object)
            end,
        })
        return track(key, object, "value")
    end
    local function col(sec, name, key, after)
        local object
        object = sec:Colorpicker({ Name = name, Default = WF[key], Callback = function(v)
            WF[key] = v
            propagate(key, v, object)
            if after then after(v) end
        end })
        return track(key, object, "color")
    end
    local function dd(sec, name, key, options, after)
        local object
        object = sec:Dropdown({ Name = name, Options = options, Default = WF[key], Callback = function(v)
            WF[key] = v
            propagate(key, v, object)
            if after then after(v) end
        end })
        return track(key, object, "value")
    end
    local function txt(sec, name, key, placeholder, after)
        return sec:Textbox({
            Name = name, Placeholder = placeholder,
            Callback = function(text)
                WF[key] = text
                if after then after() end
            end,
        })
    end
    local worldKeys = {
        "timeMode", "timeValue", "weather", "weatherRate", "weatherHeight", "weatherWind",
        "fogOn", "fogDensity", "atmoOn", "atmoDensity", "atmoHaze", "atmoGlare", "atmoOffset",
        "ambientOn", "outdoorOn", "shadowsSet", "softnessSet",
        "bloomOn", "ccOn", "blurOn", "dofOn", "raysOn",
    }
    local function resetWorld()
        for _, key in ipairs(worldKeys) do
            local def = trackedDefaults[key]
            if def ~= nil then
                WF[key] = def
                for _, entry in tracked[key] or EMPTY do
                    if entry.kind ~= "color" and type(entry.object.Set) == "function" then
                        pcall(function() entry.object:Set(def, true) end)
                    end
                end
            end
        end
        pcall(applyLighting)
        pcall(applyAtmo)
        pcall(applyEffects)
        pcall(stopWeather)
    end
    local Time = World:Section({ Name = "Time Of Day", Icon = "globe", Side = 1 })
    dd(Time, "Time Mode", "timeMode", { "Default", "Day", "Night", "Sunset", "Custom" })
    sld(Time, "Custom Time", "timeValue", 0, 24, 1, "h")

    local Weather = World:Section({ Name = "Weather", Icon = "globe", Side = 1 })
    dd(Weather, "Weather Changer", "weather", { "Off", "Rain", "Snow", "Storm" })
    sld(Weather, "Intensity", "weatherRate", 5, 100)
    sld(Weather, "Height", "weatherHeight", 5, 80, 1)
    sld(Weather, "Wind", "weatherWind", 0, 30, 1)

    local Fog = World:Section({ Name = "Fog", Icon = "globe", Side = 2 })
    tog(Fog, "Fog Changer", "fogOn")
    sld(Fog, "Fog Density", "fogDensity", 0, 1, 2)
    col(Fog, "Fog Color", "fogColor")

    local Atmosphere = World:Section({ Name = "Atmosphere", Icon = "globe", Side = 2 })
    tog(Atmosphere, "Atmosphere Changer", "atmoOn")
    sld(Atmosphere, "Density", "atmoDensity", 0, 1, 2)
    sld(Atmosphere, "Haze", "atmoHaze", 0, 10, 1)
    sld(Atmosphere, "Glare", "atmoGlare", 0, 10, 1)
    sld(Atmosphere, "Offset", "atmoOffset", 0, 1, 2)
    col(Atmosphere, "Decay Color", "atmoColor")

    local Ambient = World:Section({ Name = "Ambient", Icon = "globe", Side = 1 })
    tog(Ambient, "Ambient Color", "ambientOn")
    col(Ambient, "Ambient", "ambientColor")
    tog(Ambient, "Outdoor Ambient", "outdoorOn")
    col(Ambient, "Outdoor", "outdoorColor")

    local Shadows = World:Section({ Name = "Shadows", Icon = "globe", Side = 2 })
    Shadows:Toggle({ Name = "Global Shadows", Default = Lighting.GlobalShadows, Callback = function(v)
        WF.shadowsSet = true
        WF.shadows = v
    end })
    Shadows:Slider({ Name = "Shadow Softness", Min = 0, Max = 1, Default = Lighting.ShadowSoftness, Decimals = 2, Callback = function(v)
        WF.softnessSet = true
        WF.softness = v
    end })

    local TrailWorld = World:Section({ Name = "Ball Trail", Icon = "globe", Side = 1 })
    tog(TrailWorld, "Trail", "ballTrail")
    col(TrailWorld, "Trail Color", "trailColor")
    sld(TrailWorld, "Trail Length", "trailLife", 0.1, 3, 2, "s")
    sld(TrailWorld, "Trail Width", "trailWidth", 0.05, 1, 2)
    sld(TrailWorld, "Trail Layers", "trailLayers", 1, 6)
    tog(TrailWorld, "Trail Glow", "trailGlow")
    TrailWorld:Divider()
    tog(TrailWorld, "Tracer", "ballTracer")
    col(TrailWorld, "Tracer Color", "tracerColor")
    sld(TrailWorld, "Tracer Width", "tracerWidth", 0.02, 0.5, 2)
    TrailWorld:Button({ Name = "Reset World", Callback = resetWorld })

    local Bloom = Visuals:Section({ Name = "Bloom Effect", Icon = "layout", Side = 1 })
    tog(Bloom, "Enabled", "bloomOn")
    sld(Bloom, "Intensity", "bloomIntensity", 0, 3, 2)
    sld(Bloom, "Size", "bloomSize", 0, 56)
    sld(Bloom, "Threshold", "bloomThreshold", 0, 4, 2)
    local Color = Visuals:Section({ Name = "Color Correction", Icon = "layout", Side = 1 })
    tog(Color, "Enabled", "ccOn")
    sld(Color, "Saturation", "ccSaturation", -1, 1, 2)
    sld(Color, "Contrast", "ccContrast", -1, 1, 2)
    sld(Color, "Brightness", "ccBrightness", -1, 1, 2)
    col(Color, "Tint", "ccTint")
    local Blur = Visuals:Section({ Name = "Blur Effect", Icon = "layout", Side = 2 })
    tog(Blur, "Enabled", "blurOn")
    sld(Blur, "Size", "blurSize", 0, 56)
    local Dof = Visuals:Section({ Name = "Depth Of Field", Icon = "layout", Side = 2 })
    tog(Dof, "Enabled", "dofOn")
    sld(Dof, "Far Intensity", "dofFar", 0, 1, 2)
    sld(Dof, "Near Intensity", "dofNear", 0, 1, 2)
    sld(Dof, "Focus Distance", "dofFocus", 0, 500)
    sld(Dof, "In Focus Radius", "dofRadius", 0, 500)
    local Rays = Visuals:Section({ Name = "Sun Rays", Icon = "layout", Side = 1 })
    tog(Rays, "Enabled", "raysOn")
    sld(Rays, "Intensity", "raysIntensity", 0, 1, 2)
    sld(Rays, "Spread", "raysSpread", 0, 1, 2)

    local BallSec = Visuals:Section({ Name = "Ball", Icon = "target", Side = 1 })
    tog(BallSec, "Ball ESP", "ballESP")
    dd(BallSec, "Highlight Mode", "ballMode", { "Outline", "Chams", "Fill", "Off" })
    tog(BallSec, "Show Box", "ballBox")
    tog(BallSec, "Ball Chams", "ballChams")
    tog(BallSec, "Ball Highlight", "ballHighlight")
    tog(BallSec, "Ball Glow", "ballGlow")
    tog(BallSec, "Ball Outline", "ballOutline")
    tog(BallSec, "Ball Distance", "ballDistance")
    tog(BallSec, "Pulse", "ballPulse")
    col(BallSec, "Ball Color", "espColor")
    sld(BallSec, "Fill Transparency", "fillTransparency", 0, 1, 2)

    local TrailSec = Visuals:Section({ Name = "Trail And Tracer", Icon = "target", Side = 1 })
    tog(TrailSec, "Ball Trail", "ballTrail")
    col(TrailSec, "Ball Trail Color", "trailColor")
    sld(TrailSec, "Trail Length", "trailLife", 0.1, 3, 2, "s")
    tog(TrailSec, "Ball Tracer", "ballTracer")
    col(TrailSec, "Tracer Color", "tracerColor")

    local HoopSec = Visuals:Section({ Name = "Hoop", Icon = "target", Side = 2 })
    tog(HoopSec, "Hoop ESP", "hoopESP")
    dd(HoopSec, "Highlight Mode", "hoopMode", { "Outline", "Chams", "Fill", "Off" })
    tog(HoopSec, "Show Box", "hoopBox")
    tog(HoopSec, "Show Distance", "hoopDistance")
    tog(HoopSec, "Pulse", "hoopPulse")
    col(HoopSec, "Hoop Color", "hoopColor")
    HoopSec:Divider()
    tog(HoopSec, "Hoop Beam", "hoopBeam")
    col(HoopSec, "Beam Color", "hoopBeamColor")
    HoopSec:Divider()
    sld(HoopSec, "Part Fill", "partFill", 0, 1, 2)
    tog(HoopSec, "Rim Highlight", "rimHighlight")
    col(HoopSec, "Rim Color", "rimColor")
    tog(HoopSec, "Backboard Highlight", "backboardHighlight")
    col(HoopSec, "Backboard Color", "backboardColor")
    tog(HoopSec, "Net Highlight", "netHighlight")
    col(HoopSec, "Net Color", "netColor")

    local CourtSec = Visuals:Section({ Name = "Court", Icon = "target", Side = 2 })
    tog(CourtSec, "Three-Point Line", "threePoint")
    col(CourtSec, "Line Color", "lineColor")
    tog(CourtSec, "Court Grid", "courtGrid")
    col(CourtSec, "Grid Color", "gridColor")
    sld(CourtSec, "Grid Cells", "gridCells", 4, 40)

    local ArenaSec = Visuals:Section({ Name = "Arena", Icon = "target", Side = 1 })
    tog(ArenaSec, "Spectator Highlight", "spectatorHighlight")
    col(ArenaSec, "Spectator Color", "spectatorColor")
    tog(ArenaSec, "Scoreboard Highlight", "scoreboardHighlight")
    col(ArenaSec, "Scoreboard Color", "scoreColor")

    local DebugSec = Visuals:Section({ Name = "Scan", Icon = "search", Side = 2 })
    DebugSec:Button({ Name = "Scan Workspace", Callback = function()
        task.spawn(function()
            scan()
            report()
        end)
    end })
    DebugSec:Button({ Name = "Print Workspace Tree", Callback = printTree })

    local rescan = function() task.spawn(scan) end

    local BallSkin = Visuals:Section({ Name = "Ball Skin", Icon = "smile", Side = 1 })
    tog(BallSkin, "Enabled", "ballSkinOn")
    local ballPresetDD = dd(BallSkin, "Preset", "ballPreset", BALL_ORDER)
    local function useBallCustom()
        if Window.Loading then return end
        WF.ballPreset = "Custom"
        if ballPresetDD then ballPresetDD:Set("Custom", true) end
    end
    col(BallSkin, "Custom Color", "ballColor", useBallCustom)
    dd(BallSkin, "Custom Material", "ballMaterial", MATERIALS, useBallCustom)
    txt(BallSkin, "Texture Id", "ballTexture", "Texture asset id")
    txt(BallSkin, "Ball Name Match", "ballName", "Part name contains...", rescan)

    local CourtSkin = Visuals:Section({ Name = "Court Skin", Icon = "smile", Side = 2 })
    tog(CourtSkin, "Enabled", "courtSkinOn")
    local courtPresetDD = dd(CourtSkin, "Preset", "courtPreset", COURT_ORDER)
    local function useCourtCustom()
        if Window.Loading then return end
        WF.courtPreset = "Custom"
        if courtPresetDD then courtPresetDD:Set("Custom", true) end
    end
    col(CourtSkin, "Custom Color", "courtColor", useCourtCustom)
    dd(CourtSkin, "Custom Material", "courtMaterial", MATERIALS, useCourtCustom)
    txt(CourtSkin, "Texture Id", "courtTexture", "Texture asset id")
    txt(CourtSkin, "Court Name Match", "courtName", "Part name contains...", rescan)

    local JerseySec = Visuals:Section({ Name = "Jersey Changer", Icon = "user", Side = 1 })
    local jerseyEnabled = tog(JerseySec, "Enabled", "jerseyOn")
    tog(JerseySec, "Apply To Everyone", "jerseyAll")
    txt(JerseySec, "Shirt Asset Id", "jerseyShirt", "asset id or rbxassetid://...", syncJersey)
    txt(JerseySec, "Pants Asset Id", "jerseyPants", "asset id or rbxassetid://...", syncJersey)
    col(JerseySec, "Jersey Color", "jerseyColor")
    JerseySec:Button({ Name = "Reapply Jersey", Callback = function()
        WF.jerseyOn = true
        if jerseyEnabled then jerseyEnabled:Set(true, true) end
        jerseySig = nil
        safe(syncJersey)
    end })

    local PlayerMove = Movement:Section({ Name = "Player Movement", Icon = "user", Side = 1 })
    local speedSlider
    local function showSpeed(on)
        if not speedSlider then return end
        speedSlider.Item.Visible = on
        speedSlider.Item.Frame.Visible = on
        PlayerMove:Layout(false)
    end
    PlayerMove:Toggle({ Name = "Walk Speed", Default = WF.walkSpeedOn, Callback = function(v)
        WF.walkSpeedOn = v
        showSpeed(v)
    end })
    speedSlider = sld(PlayerMove, "Speed", "walkSpeed", 5, 120, 1)
    showSpeed(WF.walkSpeedOn)

    task.spawn(function()
        local lastScan, wasWanted = 0, false
        while running and alive and Window.Screen and Window.Screen.Parent do
            local wanted = wantsScan()
            if wanted and (not wasWanted or os.clock() - lastScan > 4) then
                safe(scan)
                lastScan = os.clock()
            end
            wasWanted = wanted
            syncAll()
            safe(syncMovement)
            task.wait(0.25)
        end
        cleanup()
    end)
end)
if not blockOk then warn("[Aurexa] " .. tostring(blockErr)) end

blockOk, blockErr = pcall(function()
    local UserInputService = game:GetService("UserInputService")
    local iso = RS:FindFirstChild("Iso")
    local remote = iso and iso:FindFirstChild("DeviceRE")
    local state = getgenv().AurexaDevice
    if not state then
        state = { choice = "Off" }
        getgenv().AurexaDevice = state
    end
    state.remote = remote

    local TUPLES = {
        { "PC", "Mobile", "Console" }, { "pc", "mobile", "console" }, { "Desktop", "Mobile", "Console" },
        { "Computer", "Phone", "Console" }, { "Keyboard", "Touch", "Gamepad" }, { "keyboard", "touch", "gamepad" },
        { "KeyboardMouse", "Touch", "Gamepad" }, { "PC", "Mobile", "Controller" }, { "pc", "mobile", "controller" },
        { "Desktop", "Tablet", "Controller" },
    }
    local INDEX = { PC = 1, Mobile = 2, Controller = 3 }

    local function swap(value, depth)
        if type(value) == "string" then
            local target = INDEX[state.choice]
            if target then
                for _, tuple in TUPLES do
                    for _, word in tuple do
                        if word == value then return tuple[target], true end
                    end
                end
            end
        elseif type(value) == "table" and depth < 3 then
            local copy, changed = {}, false
            for k, v in value do
                local nv, c = swap(v, depth + 1)
                copy[k] = nv
                if c then changed = true end
            end
            if changed then return copy, true end
        end
        return value, false
    end

    local function spoof(args)
        local out = { n = args.n }
        for i = 1, args.n do out[i] = (swap(args[i], 0)) end
        return out
    end

    local function installHook()
        if state.hooked or not remote or type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then return end
        state.hooked = true
        local wrap = newcclosure or function(f) return f end
        local old
        old = hookmetamethod(game, "__namecall", wrap(function(self, ...)
            if self == state.remote and getnamecallmethod() == "FireServer" and not (checkcaller and checkcaller()) then
                local args = table.pack(...)
                state.lastArgs = args
                if state.choice ~= "Off" then args = spoof(args) end
                return old(self, table.unpack(args, 1, args.n))
            end
            return old(self, ...)
        end))
    end

    local function push()
        if not remote then return end
        local args
        if state.choice == "Off" then
            args = state.lastArgs
        elseif state.lastArgs then
            args = spoof(state.lastArgs)
        else
            args = { n = 1, state.choice == "Controller" and "Console" or state.choice }
        end
        if args then pcall(function() remote:FireServer(table.unpack(args, 1, args.n)) end) end
    end

    local Spoof = Visuals:Section({ Name = "Device Spoof", Icon = "user", Side = 2 })
    Spoof:Dropdown({
        Name = "Device",
        Options = { "Off", "PC", "Mobile", "Controller" },
        Default = "Off",
        Callback = function(v)
            state.choice = v
            if v ~= "Off" then pcall(installHook) end
            if not remote then
                Window:Notify({ Text = "Device remote not found", Duration = 4 })
                return
            end
            push()
        end,
    })

    local connection = UserInputService.InputBegan:Connect(function(input, processed)
        if not processed and input.KeyCode == Enum.KeyCode.RightControl then Window:Toggle() end
    end)

    local previous = getgenv().AUTOBOT.cleanup
    getgenv().AUTOBOT.cleanup = function()
        state.choice = "Off"
        connection:Disconnect()
        if previous then previous() end
    end
end)
if not blockOk then warn("[Aurexa] " .. tostring(blockErr)) end

Window:Category("Settings")

local SettingsTab = Window:Tab({ Name = "Settings", Icon = "gear" })

Window:BuildSettings(SettingsTab)

blockOk, blockErr = pcall(function()
    local UserInputService = game:GetService("UserInputService")
    local Workspace = game:GetService("Workspace")
    local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local MIN_VISIBLE = 20
    local gui
    local connections = {}
    local savedPosition

    local function destroyButton()
        for _, c in connections do c:Disconnect() end
        table.clear(connections)
        if gui then pcall(function() gui:Destroy() end) end
        gui = nil
        getgenv().MobileToggleGui = nil
    end

    local function createButton()
        destroyButton()
        gui = Instance.new("ScreenGui")
        gui.Name = "\0"
        gui.IgnoreGuiInset = true
        gui.ResetOnSpawn = false
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Global
        pcall(function() gui.ScreenInsets = Enum.ScreenInsets.None end)
        gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
        getgenv().MobileToggleGui = gui

        local function viewport()
            local size = gui.AbsoluteSize
            if size.X > 0 and size.Y > 0 then return size end
            return Workspace.CurrentCamera.ViewportSize
        end

        local button = Instance.new("ImageButton")
        button.Name = "\0"
        button.Size = UDim2.fromOffset(58, 58)
        button.Position = savedPosition or UDim2.fromOffset(20, math.max(viewport().Y - 78, 0))
        button.BackgroundColor3 = Color3.fromRGB(25, 25, 29)
        button.BorderSizePixel = 0
        button.AutoButtonColor = false
        button.Image = HUB_IMAGE
        button.ScaleType = Enum.ScaleType.Crop
        button.ClipsDescendants = true
        button.Parent = gui

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 12)
        corner.Parent = button

        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(23, 23, 29)
        stroke.Thickness = 1.5
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke.Parent = button

        local tracked, moved, start, startPos

        local function isPress(input)
            return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
        end

        connections[#connections + 1] = button.InputBegan:Connect(function(input)
            if isPress(input) and not tracked then
                tracked, moved = input, false
                start = Vector2.new(input.Position.X, input.Position.Y)
                startPos = Vector2.new(button.Position.X.Offset, button.Position.Y.Offset)
            end
        end)

        connections[#connections + 1] = UserInputService.InputEnded:Connect(function(input)
            if not tracked then return end
            local same = input == tracked or (tracked.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1)
            if same then
                tracked = nil
                if not moved then Window:Toggle() end
            end
        end)

        connections[#connections + 1] = UserInputService.WindowFocusReleased:Connect(function()
            tracked = nil
        end)

        connections[#connections + 1] = UserInputService.InputChanged:Connect(function(input)
            if not tracked then return end
            if tracked.UserInputType == Enum.UserInputType.Touch then
                if input ~= tracked then return end
            elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end
            local dx, dy = input.Position.X - start.X, input.Position.Y - start.Y
            if not moved and (dx * dx + dy * dy) > 16 then moved = true end
            if not moved then return end
            local vp, size = viewport(), button.AbsoluteSize
            local x = math.clamp(startPos.X + dx, -(size.X - MIN_VISIBLE), vp.X - MIN_VISIBLE)
            local y = math.clamp(startPos.Y + dy, -(size.Y - MIN_VISIBLE), vp.Y - MIN_VISIBLE)
            button.Position = UDim2.fromOffset(x, y)
            savedPosition = button.Position
        end)
    end

    local MobileSec = SettingsTab:Section({ Name = "Mobile Button", Icon = "layout", Side = 2 })
    MobileSec:Toggle({
        Name = "Show Button",
        Default = isMobile,
        Callback = function(v)
            if v then createButton() else destroyButton() end
        end,
    })
    MobileSec:Button({ Name = "Reset Position", Callback = function()
        savedPosition = nil
        if gui then createButton() end
    end })

    if isMobile then pcall(createButton) end

    local previous = getgenv().AUTOBOT.cleanup
    getgenv().AUTOBOT.cleanup = function()
        destroyButton()
        if previous then previous() end
    end
end)
if not blockOk then warn("[Aurexa] " .. tostring(blockErr)) end

local function initBot()
    FX = require(RS.Iso.FX)
    Sim = require(RS.Iso.Sim)
    Config = require(RS.Iso.Config)
    Court = require(RS.Iso.Court)
    HUD = require(RS.Iso.HUD)
    Input = require(RS.Iso.Input)

    local function greenOn()
        return CFG.aimbot or CFG.enabled
    end

    local function dist(ax, ay, bx, by)
        local dx, dy = ax - bx, ay - by
        return math.sqrt(dx * dx + dy * dy)
    end

    local function windowOf(st, p)
        local ok, window = pcall(Sim.greenWindow, st, p)
        if ok and window and window > 0 then return window end
        return Config.play.green or 0.04
    end

    local function beyondArc(x, y)
        local ok, three = pcall(Court.isThree, x, y)
        if ok then return three == true end
        return dist(x, y, Config.HOOP.x, Config.HOOP.y) >= (Config.R3 or 23.75)
    end

    local function findIdx(st, p)
        if p.idx then return p.idx end
        for i, other in st.players do
            if other == p then return i end
        end
        return nil
    end

    local function capture(st, idx)
        if not st or not st.ball or not st.players then return end
        S.st = st
        S.stAt = os.clock()
        if idx and st.players[idx] then
            S.localIdx = idx
            S.localP = st.players[idx]
            S.localTeam = st.players[idx].team or S.localTeam
        end
        if st.phase == "live" then
            if S.liveSince == 0 then S.liveSince = os.clock() end
        else
            S.liveSince = 0
        end
    end

    local origShootUp = Input.verbs.shootUp
    local origPoll = Input.poll
    local origMeter = FX.meter
    local origHudUpdate = HUD.update
    local origFxUpdate = FX.update

    local antiAnkle = { applyAction = nil, reach = nil, index = nil, installed = false }
    if type(Sim.predictOwn) == "function" and type(debug.getupvalues) == "function" then
        local ups = debug.getupvalues(Sim.predictOwn)
        for i = 1, #ups do
            local v = ups[i]
            if type(v) == "function" and debug.getinfo(v).name == "applyAction" then
                antiAnkle.applyAction = v
            end
        end
    end
    if antiAnkle.applyAction then
        local aups = debug.getupvalues(antiAnkle.applyAction)
        for i = 1, #aups do
            local v = aups[i]
            if type(v) == "function" and debug.getinfo(v).name == "reach" then
                antiAnkle.index = i
                antiAnkle.reach = v
                break
            end
        end
    end
    if antiAnkle.applyAction and antiAnkle.reach then
        local origReach = antiAnkle.reach
        local applyAction = antiAnkle.applyAction
        debug.setupvalue(applyAction, antiAnkle.index, function(st, reacher, a3)
            if CFG.antiAnkle and st and st.ball then
                local ball = st.ball
                if ball.state == "held" and ball.owner ~= 0 and ball.owner ~= nil then
                    local victim = st.players and st.players[ball.owner]
                    if victim and victim.idx == S.localIdx and reacher and reacher.idx ~= S.localIdx then
                        return false
                    end
                end
            end
            return origReach(st, reacher, a3)
        end)
        antiAnkle.installed = true
    end

    Input.verbs.shootUp = function(...)
        local g = S.gather
        if greenOn() and g and g.fill and g.fill > 0 and (g.t or 0) < g.fill * 1.25 then
            return
        end
        return origShootUp(...)
    end

    HUD.update = function(st, idx, ...)
        capture(st, idx)
        return origHudUpdate(st, idx, ...)
    end

    FX.update = function(st, ...)
        capture(st, nil)
        return origFxUpdate(st, ...)
    end

    local function planRelease(window)
        local FE = Config.FE
        local ratio

        local greenChance = CFG.greenChance * (1 - math.clamp(CFG.humanize, 0, 0.9))
        if math.random() * 100 > greenChance then
            local style = CFG.missStyle
            if style == "Random" then style = math.random() < 0.5 and "Early" or "Late" end
            local shift = 0.9 + math.random() * 1.1
            S.misses += 1
            S.streak = 0
            ratio = style == "Late" and FE + window * shift or FE - window * shift
        else
            local shift = CFG.earlyBias
            if CFG.releaseMode == "Random In Window" then
                shift = (math.random() * 2 - 1) * 0.45
            elseif CFG.releaseMode == "Humanized" then
                shift += (math.random() * 2 - 1) * CFG.humanize
            end

            shift = math.clamp(shift, -0.48, 0.48)
            S.greens += 1
            S.streak += 1
            if S.streak > S.bestStreak then S.bestStreak = S.streak end
            ratio = FE - window * shift
        end
        return math.clamp(ratio, 0.035, 0.965)
    end

    local function armGreen(p, g, window)
        local fill = g.fill
        if not fill or fill <= 0 then return end
        local target = planRelease(window) * fill

        S.pending = { team = S.localIdx or p.team, t = target, at = os.clock() }
        S.fired = true

        if WF then WF.fillTransparency = 0.2 end
        origShootUp()
    end

    local function forceShot(p, me, now)
        if now < S.nextShoot then return end
        S.recoveries += 1
        if me.gather then
            local fill = me.gather.fill
            fill = fill and fill > 0 and fill or 1
            S.pending = { team = S.localIdx or p.team, t = Config.FE * fill, at = os.clock() }
            S.fired = true

            if WF then WF.fillTransparency = 0.2 end
            origShootUp()
            S.gather = nil
            S.nextShoot = now + 0.6
        end
    end

    local function doDribble(dx, dy, now)
        local pressure = S.foe ~= nil
        local moves = pressure and CFG.ankleMoves or CFG.dribbleMoves
        if #moves == 0 then moves = CFG.dribbleMoves end
        if #moves == 0 then return end
        local move = moves[(S.dribbleIndex % #moves) + 1]
        S.dribbleIndex += 1
        S.dribbles += 1
        S.crosses += 1
        S.lastDribbleAt = now

        if move == "cross" then
            Input.verbs.cross(dx, dy)
        elseif move == "bag2" then
            Input.verbs.dribble(2, dx, dy)
        elseif move == "bag3" then
            Input.verbs.dribble(3, dx, dy)
        elseif move == "step" then
            Input.verbs.step(dx, dy)
        elseif move == "drive" then
            Input.verbs.drive()
        elseif move == "spin" then
            Input.verbs.drive()
            Input.verbs.cross(dx, dy)
        end

        local extra = (move == "step" and 0.35) or (move == "drive" and 0.25)
            or (move == "spin" and 0.45) or 0
        S.nextCross = now + (pressure and CFG.pressureCd or CFG.crossCd) + (pressure and 0 or extra)
    end

    local function bot(out)
        local st = S.st
        if not st or not st.ball or not st.players or st.phase ~= "live" then return end
        local now = os.clock()
        if now - S.stAt > CFG.stateMaxAge then return end
        if now - S.liveSince < CFG.liveGrace then return end

        if CFG.requireInMatch then
            local lp = Players.LocalPlayer
            local im = lp and lp:GetAttribute("InMatch")
            if im ~= true and im ~= "true" then return end
        end

        local me = (S.localIdx and st.players[S.localIdx]) or S.localP
        if not me or not S.localIdx then return end

        if not me.gather then
            S.gather = nil
            S.fired = false
        end

        local ball, hoop = st.ball, Config.HOOP
        local myTeam = me.team or S.localTeam
        local holder = (ball.state == "held" and ball.owner ~= 0) and st.players[ball.owner] or nil
        local isMate = holder and (holder.idx == S.localIdx or (myTeam ~= nil and holder.team == myTeam)) or false
        local enemyHolder = holder and not isMate and holder or nil
        local tx, ty, moveScale = nil, nil, 1
        local directMX, directMY, directMove = nil, nil, false

        S.foe = nil
        if CFG.antiGuard then
            for _, p in pairs(st.players) do
                if p and p.idx and p.idx ~= S.localIdx and (myTeam == nil or p.team ~= myTeam) then
                    local d = dist(me.x or 0, me.y or 0, p.x or 0, p.y or 0)
                    if d < CFG.pressureRange and (not S.foe or d < S.foe.dist) then
                        S.foe = {
                            x = p.x or 0, y = p.y or 0,
                            vx = p.vx or 0, vy = p.vy or 0,
                            reach = p.reach or 0, dist = d,
                            fall = p.fall or false, z = p.z or 0,
                        }
                    end
                end
            end
        end

        if not S.foe then S.evadeX, S.evadeY = nil, nil end

        if ball.state == "held" and ball.owner == S.localIdx then
            if not S.possAt then
                S.possAt = now
                S.dribbles = 0
                S.nextCross = now
            end
            local heldFor = now - S.possAt
            local ready = heldFor >= CFG.possMin and S.dribbles >= CFG.minDribbles
            local beyond = beyondArc(me.x or 0, me.y or 0)
            local stClear = not st.needClear
            local clear = stClear or beyond

            local needClear = st.needClear and not clear

            if needClear then
                if not S.clearHoldAt then S.clearHoldAt = now end
            else
                S.clearHoldAt = nil
            end

            if needClear then
                S.wasClearing = true
                directMX, directMY = Court.unit((me.x or 0) - hoop.x, (me.y or 0) - hoop.y)
                if directMX == 0 and directMY == 0 then directMX, directMY = 0, 1 end
                directMove = true
                S.nextCross = math.max(S.nextCross, now + 0.5)
                if not S.clearNoted then
                    S.clearNoted = true
                    S.clears += 1
                end
            else
                if S.wasClearing then
                    S.wasClearing = false
                    S.clearUntil = now + (CFG.clearSettle or 0.25)
                end
                S.clearNoted = false
                local foe = S.foe
                if foe then

                    if not S.evadeX or now >= S.evadeUntil then
                        local ax, ay = (me.x or 0) - foe.x, (me.y or 0) - foe.y
                        local m = math.sqrt(ax * ax + ay * ay)
                        if m < 0.001 then ax, ay, m = 0, 1, 1 end
                        ax, ay = ax / m, ay / m
                        local hx, hy = Court.unit(hoop.x - (me.x or 0), hoop.y - (me.y or 0))

                        local side = ax * hy - ay * hx
                        if math.abs(side) < 0.05 then side = 1 end
                        side = side > 0 and 1 or -1
                        local lx, ly = -ay * side, ax * side
                        local sm = math.sqrt(foe.vx * foe.vx + foe.vy * foe.vy)
                        if sm > 0.5 then lx = lx * 0.7 - foe.vx / sm * 0.3; ly = ly * 0.7 - foe.vy / sm * 0.3 end
                        local dx = ax * 0.55 + lx * 0.9 + hx * 0.2
                        local dy = ay * 0.55 + ly * 0.9 + hy * 0.2
                        local dm = math.sqrt(dx * dx + dy * dy)
                        if dm > 0.001 then dx, dy = dx / dm, dy / dm else dx, dy = ax, ay end
                        S.evadeX, S.evadeY = dx, dy
                        S.evadeUntil = now + CFG.evadeCommit
                    end
                    tx = (me.x or 0) + S.evadeX * CFG.evadeDist
                    ty = (me.y or 0) + S.evadeY * CFG.evadeDist
                    moveScale = 1
                elseif CFG.autoDrive and dist(me.x or 0, me.y or 0, hoop.x, hoop.y) > CFG.driveDist then
                    tx, ty = hoop.x, hoop.y
                elseif CFG.autoWiggle then
                    local a = now * CFG.wiggleSpeed + S.possAt
                    tx = (me.x or 0) + math.cos(a) * CFG.wiggleRadius
                    ty = (me.y or 0) + math.sin(a) * CFG.wiggleRadius
                    moveScale = CFG.wiggleMove
                end
            end

            local free = true
            local blocker = S.foe

            if blocker and not blocker.fall and (blocker.z or 0) >= 0.3
                    and blocker.dist < CFG.blockSafeDist then
                free = false
            end
            if blocker and not free and not S.pressureSince then S.pressureSince = now end
            if free or not blocker then S.pressureSince = nil end
            if S.pressureSince and now - S.pressureSince > CFG.forceAfter
                    and (not blocker or blocker.dist >= CFG.blockSafeDist) then
                free = true
            end

            local settled = (now - S.lastDribbleAt) >= CFG.moveLockout

            local shootClear = clear and now >= (S.clearUntil or 0)
            if CFG.autoShoot and ready and shootClear and not me.gather and now >= S.nextShoot
                    and free and settled then
                S.nextShoot = now + 0.6
                Input.verbs.shootDown()
            elseif CFG.autoShoot and heldFor > CFG.stuckAfter and not st.needClear and free and ready then
                forceShot(me, me, now)
            elseif CFG.autoDribble and not ready and not needClear and not me.gather and now >= S.nextCross then

                local dx, dy = 0, 0
                if tx then
                    dx, dy = tx - (me.x or 0), ty - (me.y or 0)
                    local m = math.sqrt(dx * dx + dy * dy)
                    if m > 0.001 then dx, dy = dx / m, dy / m end
                else
                    dx, dy = me.fx or 1, me.fy or 0
                end
                doDribble(dx, dy, now)
            end
        else
            S.possAt = nil
            S.dribbles = 0
            S.clearNoted = false
            S.clearHoldAt = nil
            S.wasClearing = false
            S.pressureSince = nil
        end

        if ball.state == "loose" then
            tx = ball.x or me.x
            ty = ball.y or me.y
        elseif ball.state == "pass" and ball.pass then
            local pass = ball.pass
            if pass.to == S.localIdx or pass.team == myTeam then
                tx = ball.x or me.x
                ty = ball.y or me.y
            end
        elseif enemyHolder then
            if CFG.autoGuard then

                local hx, hy = enemyHolder.x or 0, enemyHolder.y or 0
                local hvx, hvy = enemyHolder.vx or 0, enemyHolder.vy or 0
                local px, py = hx + hvx * CFG.guardLead, hy + hvy * CFG.guardLead
                local vx, vy = hoop.x - px, hoop.y - py
                local m = math.sqrt(vx * vx + vy * vy)
                if m > 0.001 then
                    tx = px + vx / m * CFG.guardDist
                    ty = py + vy / m * CFG.guardDist
                else
                    tx, ty = px, py
                end
            end
            if CFG.autoSteal and now >= S.nextSteal and (me.jumpT or -1) < 0 then
                local d = dist(me.x or 0, me.y or 0, enemyHolder.x or 0, enemyHolder.y or 0)
                if d <= CFG.stealRange then
                    S.nextSteal = now + CFG.stealCd
                    S.steals += 1
                    Input.verbs.steal()
                end
            end
        elseif holder and isMate and CFG.mateCut > 0 then
            local vx, vy = hoop.x - (holder.x or 0), hoop.y - (holder.y or 0)
            local m = math.sqrt(vx * vx + vy * vy)
            if m > 0.001 then
                local side = (S.localIdx % 2 == 0) and 1 or -1
                tx = (holder.x or 0) + vx * 0.45 + (-vy / m) * CFG.mateCut * side
                ty = (holder.y or 0) + vy * 0.45 + (vx / m) * CFG.mateCut * side
            end
        elseif ball.state == "shot" and ball.shot and CFG.autoBlock then
            local shooter = st.players[ball.shot.shooter]
            local shooterIsMate = shooter and (shooter.idx == S.localIdx or (myTeam ~= nil and shooter.team == myTeam)) or false
            local ready = now >= S.nextBlock
                and (me.jumpT or -1) < 0
                and not me.fall
                and (me.stumble or 0) < 0.2
                and (me.z or 0) < 0.1
                and (me.landT == nil or st.time == nil or (st.time - me.landT) >= 0.4)
            if shooter and not shooterIsMate and ready then
                local d = dist(me.x or 0, me.y or 0, shooter.x or 0, shooter.y or 0)
                if d <= CFG.blockRange then
                    S.nextBlock = now + CFG.blockCd
                    S.blocks += 1
                    out.actions = out.actions or {}
                    out.actions[#out.actions + 1] = { t = "jump", lead = CFG.blockLead }
                end
            end
        end

        if directMove then
            out.mx = directMX
            out.my = directMY
        elseif tx then
            tx = math.clamp(tx, 0, 50)
            ty = math.clamp(ty, 0, 35)
            local dx, dy = tx - (me.x or 0), ty - (me.y or 0)
            local m = math.sqrt(dx * dx + dy * dy)
            if m > 0.35 then
                out.mx = dx / m * moveScale
                out.my = dy / m * moveScale
            else
                out.mx = 0
                out.my = 0
            end
        end
    end

    Input.poll = function(...)
        local out = origPoll(...)
        if S.pending then
            FX.shown = { team = S.pending.team, t = S.pending.t, at = os.clock() }
            S.pending = nil
        end

        if WF then WF.fillTransparency = 0.45 end
        if CFG.enabled then bot(out) end
        return out
    end

    FX.meter = function(p, st, show, ...)
        if st and st.ball and st.players and p then
            capture(st, nil)
            local idx = findIdx(st, p)
            if show == false then
                if idx then
                    S.localIdx = idx
                    S.localP = p
                    S.localTeam = p.team or S.localTeam
                end
                S.gather = nil
                S.fired = false
                S.target = nil
            elseif show and p.gather then
                if idx and not S.localIdx then
                    S.localIdx = idx
                    S.localP = p
                    S.localTeam = p.team or S.localTeam
                end

                if not idx or not S.localIdx or idx ~= S.localIdx then
                    return origMeter(p, st, show, ...)
                end
                local g = p.gather
                if S.gather ~= g then
                    S.gather = g
                    S.fired = false
                    S.target = nil
                    S.shots += 1
                end
                if greenOn() and not S.fired and g.fill and g.fill > 0 then
                    local ratio = (g.t or 0) / g.fill
                    local window = windowOf(st, p)
                    if CFG.releaseTiming == "Exact" then
                        if not S.target then S.target = planRelease(window) end
                        if ratio >= S.target then
                            S.fired = true
                            S.pending = { team = S.localIdx or p.team, t = S.target * g.fill, at = os.clock() }
                            origShootUp()
                            S.target = nil
                        end
                    elseif ratio >= Config.FE - window * CFG.triggerLead then
                        S.fired = true
                        armGreen(p, g, window)
                    end
                end
            end
        end
        return origMeter(p, st, show, ...)
    end

    local function registerCleanup(fn)
        if type(STATE) == "table" and type(STATE.onCleanup) == "function" then
            STATE.onCleanup(fn)
        end
    end
    registerCleanup(function()
        alive = false
        CFG.enabled = false
        CFG.aimbot = false
        FX.meter = origMeter
        FX.update = origFxUpdate
        HUD.update = origHudUpdate
        Input.poll = origPoll
        Input.verbs.shootUp = origShootUp
        if antiAnkle.installed then
            debug.setupvalue(antiAnkle.applyAction, antiAnkle.index, antiAnkle.reach)
        end
    end)
end

local ok, err = pcall(initBot)
if not ok then
    warn("[Aurexa] hook failed: " .. tostring(err))
    Window:Notify({ Text = "Hook failed - check console (F9)", Duration = 6 })
else
    Window:Notify({ Text = "Aurexa loaded Join the Discord discord.gg/Sv84UA2gQ9", Duration = 3 })
end

return Window
