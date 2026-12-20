local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local SoundService = game:GetService("SoundService")
local TeleportService = game:GetService("TeleportService")

local lp = Players.LocalPlayer
local camera = Workspace.CurrentCamera

local DrawingAvailable = typeof(Drawing) == "table" and typeof(Drawing.new) == "function"

local LibraryURL = "https://raw.githubusercontent.com/Alwaystappingwit/BlossomUi/refs/heads/main/Blossom_Luau.luau"

local Success, Blossom = pcall(function()
    return loadstring(game:HttpGet(LibraryURL))()
end)

if not Success then
    return
end

if not Blossom or type(Blossom.new) ~= "function" then
    return
end

local Window = Blossom.new({
    Title = "Aurexa Hub",
    Script = "aurexa.lua Prison Life",
    Build = "discord.gg/Sv84UA2gQ9",
    Folder = "Aurexa Hub Prison Life",
    MenuKey = Enum.KeyCode.LeftControl,
    Background = "rbxassetid://119215218420273",
    WatermarkImage = "rbxassetid://119215218420273",
    KeybindsImage = "rbxassetid://119215218420273",
})

local UIS_Check = game:GetService("UserInputService")
local IsMobile = UIS_Check.TouchEnabled and not UIS_Check.KeyboardEnabled

Window:Notify({ Text = "Aurexa loaded", Duration = 3 })

local function hideTabIcon(tab)
    if tab.Icon and tab.Icon.Root then
        tab.Icon.Root.Visible = false
    end
    if tab.Label then
        tab.Label.Position = UDim2.fromOffset(10, tab.Label.Position.Y.Offset)
    end
end

local function hideSectionIcon(section)
    local header = section.Title and section.Title.Parent
    local icon = header and header:FindFirstChild("Icon")
    if icon then
        icon.Visible = false
    end
    if section.Title then
        section.Title.Position = UDim2.fromOffset(10, section.Title.Position.Y.Offset)
    end
end

local genv = getgenv()
local cleanups = genv.__Aurexa_Cleanups
if type(cleanups) ~= "table" then
    cleanups = {}
    genv.__Aurexa_Cleanups = cleanups
end

local ST = STATE
if type(ST) ~= "table" or type(ST.connect) ~= "function" or type(ST.onCleanup) ~= "function" then
    for i = #cleanups, 1, -1 do
        local fn = cleanups[i]
        cleanups[i] = nil
        if type(fn) == "function" then
            pcall(fn)
        end
    end
    ST = {
        onCleanup = function(fn)
            cleanups[#cleanups + 1] = fn
        end,
        connect = function(signal, fn)
            local conn = signal:Connect(fn)
            cleanups[#cleanups + 1] = function()
                conn:Disconnect()
            end
            return conn
        end,
    }
end

ST.onCleanup(function()
    if type(Window.Destroy) == "function" then
        pcall(Window.Destroy, Window)
    end
end)

local alive = true
ST.onCleanup(function()
    alive = false
end)

local DEFAULTS = {
    Silent = {
        Enabled = false,
        FOV = 180,
        TeamCheck = true,
        ForceFieldCheck = true,
        FriendCheck = true,
        HostileCheck = false,
        TrespassCheck = false,
        WallCheck = true,
        MaxDistance = 1500,
        AimPart = "Head",
        Accuracy = 100,
        TargetTeams = { Inmates = true, Guards = true, Criminals = true },
        ShowCircle = true,
        FilledFOV = false,
        GradientFOV = false,
        FOVColor = Color3.new(1, 1, 1),
        GradientColor = Color3.fromRGB(0, 0, 139),
        CircleThickness = 1.5,
        ScanInterval = 1 / 30,
        RedirectTracers = true,
        TracersRedirected = 0,
        ShotsSeen = 0,
        ShotsRedirected = 0,
        ShotsHit = 0,
        DebugShots = false,
        LastDump = "",
        LastTarget = nil,
    },
    Legit = {
        Enabled = false,
        TriggerMode = IsMobile and "Always" or "Hold Key",
        Key = "MouseButton2",
        FOV = 120,
        Smoothness = 0.18,
        AimPart = "Head",
        TeamCheck = true,
        VisibleCheck = true,
        ShowFOV = true,
        FOVColor = Color3.fromRGB(0, 255, 140),

        Triggerbot = false,
        TriggerVisibleCheck = true,
        TriggerSource = "Auto",
        TriggerDelay = 0.08,

        CrosshairOn = false,
        CrosshairColor = Color3.new(1, 1, 1),
        CrosshairSize = 6,
        CrosshairThickness = 2,
        CrosshairGap = 3,

        HitSoundOn = false,
        HitSoundName = "Bell Ping",
        HitSoundVolume = 0.6,

        HitmarkerOn = false,
        HitmarkerColor = Color3.fromRGB(255, 60, 60),
        HitmarkerSize = 7,
    },
    Hitbox = {
        Enabled = false,
        TeamCheck = true,
        Size = 1,
        Transparency = 0.5,
        Shape = "Box",
    },
    Mods = {
        Enabled = false,
        AutoFire = false,
        FastFirerate = false,
        FireRate = 0.01,

        NoRecoil = false,
        NoSpread = false,
        InstantReload = false,
        InfiniteAmmo = false,
        AmmoAmount = 999,

        BulletTracersOn = true,
        BulletColorOn = false,
        BulletColor = Color3.fromRGB(255, 255, 0),

        SkinOn = false,
        SkinColor = Color3.fromRGB(255, 255, 255),
        SkinTransparency = 0,
        SkinMaterial = "SmoothPlastic",

        SoundPack = "None",

        AntiTase = false,
    },
    GunSwitch = {
        Selected = "AK-47",
        AutoEquip = false,
    },
    World = {
        Skybox = "None",

        TimeMode = "Off",
        ClockOn = false,
        ClockTime = 14,

        Weather = "Clear",
        WeatherIntensity = 0.6,

        FogOn = false,
        FogDensity = 0.3,
        FogColor = Color3.fromRGB(190, 200, 215),
        NoFogOn = false,

        AtmoOn = false,
        AtmoDensity = 0.3,
        AtmoOffset = 0,
        AtmoHaze = 0,
        AtmoGlare = 0,

        AmbientOn = false,
        Ambient = Color3.fromRGB(110, 110, 120),
        OutdoorOn = false,
        Outdoor = Color3.fromRGB(140, 140, 150),

        ShadowsOn = false,
        GlobalShadows = true,
        SoftOn = false,
        ShadowSoftness = 0.5,

        FullbrightOn = false,

        BloomOn = false,
        BloomIntensity = 0.6,
        BloomSize = 24,
        BloomThreshold = 1.8,

        CCOn = false,
        Saturation = 0.15,
        Contrast = 0.1,
        Brightness = 0,

        BlurOn = false,
        BlurSize = 6,
        NoBlurOn = false,

        DofOn = false,
        DofFar = 0.4,
        DofFocus = 40,
        DofRadius = 30,
        DofNear = 0,

        RaysOn = false,
        RaysIntensity = 0.25,
        RaysSpread = 0.8,

        CameraFOVOn = false,
        CameraFOV = 70,

        RemoveGrassOn = false,

        WorldBrightnessOn = false,
        WorldBrightness = 2,

        LightTechOn = false,
        LightTech = "Future",
    },
    ESP = {
        Enabled = false,
        Box = true,
        Name = true,
        Health = true,
        Distance = true,
        Skeleton = false,
        Tracer = false,
        Highlight = true,
        Weapon = false,
        Arrows = false,
        MaxDistance = 2000,
        Teams = { Criminals = true, Guards = true, Inmates = true },
    },
    Misc = {
        AntiAFK = false,
        AutoRespawn = false,
        AutoRejoin = false,
    },
    Prison = {
        Waypoints = {},
        SelectedWaypoint = "Armory",
    },
}

local function fillDefaults(target, defaults)
    for key, value in defaults do
        if target[key] == nil then
            target[key] = value
        elseif type(value) == "table" and type(target[key]) == "table" then
            fillDefaults(target[key], value)
        end
    end
end

local CFG = genv.Aurexa
if type(CFG) ~= "table" then
    CFG = {}
    genv.Aurexa = CFG
end
fillDefaults(CFG, DEFAULTS)

local SilentPart, SilentPos, SilentChar = nil, nil, nil
local LegitPart, LegitPos, LegitChar = nil, nil, nil

local AIM_PART_OPTIONS = {
    "Nearest", "Head", "HumanoidRootPart", "Torso",
    "Left Arm", "Right Arm", "Left Leg", "Right Leg",
}
local AIM_PARTS = { "Head", "HumanoidRootPart", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }
local TEAM_ORDER = { "Inmates", "Guards", "Criminals" }
local GUN_NAMES = { "AK-47", "Remington 870", "M9", "M700", "M4A1", "FAL", "MP5", "Revolver" }

local function enabledList(dict, order)
    local list = {}
    for _, name in order do
        if dict[name] then
            table.insert(list, name)
        end
    end
    return list
end

local function fovParent()
    local ok, h = pcall(function()
        return typeof(gethui) == "function" and gethui() or nil
    end)
    if ok and h then
        return h
    end
    local ok2, c = pcall(function()
        return game:GetService("CoreGui")
    end)
    if ok2 and c then
        return c
    end
    return lp:WaitForChild("PlayerGui")
end

local function teamColorOf(plr)
    if plr.TeamColor then
        return plr.TeamColor.Color
    end
    if plr.Team and plr.Team.TeamColor then
        return plr.Team.TeamColor.Color
    end
    return Color3.fromRGB(255, 0, 0)
end

local function fovCenter()
    local vs = camera.ViewportSize
    return Vector2.new(vs.X * 0.5, vs.Y * 0.5)
end

local function fovRadiusFor(pixelFOV)
    local vs = camera.ViewportSize
    return math.min(pixelFOV, math.min(vs.X, vs.Y) * 0.35)
end

local function isValidPlayer(plr, teamCheckOn)
    if teamCheckOn and plr.TeamColor == lp.TeamColor then
        return false
    end

    local teamName = plr.Team and plr.Team.Name
    if teamName and next(CFG.Silent.TargetTeams) ~= nil then
        if CFG.Silent.TargetTeams[teamName] == false then
            return false
        end
    end

    if CFG.Silent.FriendCheck then
        local ok, friends = pcall(function()
            return lp:IsFriendsWith(plr.UserId)
        end)
        if ok and friends then
            return false
        end
    end

    local char = plr.Character
    if CFG.Silent.ForceFieldCheck and char and char:FindFirstChildOfClass("ForceField") then
        return false
    end

    -- game rule (the other script enforces it too): guards only deal damage to hostile/trespassing inmates
    if char and lp.Team and lp.Team.Name == "Guards" and teamName == "Inmates" then
        if not (char:GetAttribute("Hostile") or char:GetAttribute("Trespassing")) then
            return false
        end
    end

    if (CFG.Silent.HostileCheck or CFG.Silent.TrespassCheck) and char then
        local localTeam = lp.Team and lp.Team.Name
        local isGuardOrCriminal = (localTeam == "Guards" or localTeam == "Criminals")
        local isInmate = (teamName == "Inmates")

        if isGuardOrCriminal and isInmate then
            local hostile = char:GetAttribute("Hostile")
            local trespass = char:GetAttribute("Trespassing")

            if CFG.Silent.HostileCheck and CFG.Silent.TrespassCheck then
                if not hostile and not trespass then
                    return false
                end
            elseif CFG.Silent.HostileCheck then
                if not hostile then
                    return false
                end
            elseif CFG.Silent.TrespassCheck then
                if not trespass then
                    return false
                end
            end
        end
    end

    return true
end

local function hitPartFor(char, center, cam, aimPartName)
    if aimPartName == "Nearest" then
        local best, bestDist
        for _, name in AIM_PARTS do
            local part = char:FindFirstChild(name)
            if part and part:IsA("BasePart") then
                local sp = cam:WorldToViewportPoint(part.Position)
                if sp.Z > 0 then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if not bestDist or d < bestDist then
                        bestDist = d
                        best = part
                    end
                end
            end
        end
        return best or char:FindFirstChild("Head")
    end

    local named = char:FindFirstChild(aimPartName)
    if named and named:IsA("BasePart") then
        return named
    end
    return char:FindFirstChild("Head")
end

local losParams = RaycastParams.new()
losParams.FilterType = Enum.RaycastFilterType.Exclude

local function visiblePartFor(char, part)
    local head = lp.Character and lp.Character:FindFirstChild("Head")
    local headOrigin = head and head.Position or camera.CFrame.Position
    local camOrigin = camera.CFrame.Position
    losParams.FilterDescendantsInstances = { lp.Character }

    for _, origin in { headOrigin, camOrigin } do
        local hit = Workspace:Raycast(origin, part.Position - origin, losParams)
        if hit and not (hit.Instance:IsDescendantOf(char) and hit.Instance:IsA("BasePart")) then
            return nil
        end
    end

    return part
end

local function findBestTarget(aimPartName, fovRadiusPx, requireVisible, teamCheckOn)
    local center = fovCenter()
    local myRoot = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    local bestPart, bestPos, bestChar, bestScore

    for _, plr in Players:GetPlayers() do
        if plr ~= lp and isValidPlayer(plr, teamCheckOn) then
            local char = plr.Character
            local humanoid = char and char:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.Health > 0 then
                local root = char:FindFirstChild("HumanoidRootPart")
                if root then
                    local dist3d = myRoot and (root.Position - myRoot.Position).Magnitude or 0
                    if dist3d <= CFG.Silent.MaxDistance then
                        local aimPart = hitPartFor(char, center, camera, aimPartName)
                        if aimPart then
                            local sp = camera:WorldToViewportPoint(aimPart.Position)
                            if sp.Z > 0 then
                                local screenDist = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                                if screenDist <= fovRadiusPx then
                                    local shotPart = aimPart
                                    if requireVisible then
                                        shotPart = visiblePartFor(char, aimPart)
                                    end
                                    if shotPart and (not bestScore or screenDist < bestScore) then
                                        bestScore = screenDist
                                        bestPart = shotPart
                                        bestPos = shotPart.Position
                                        bestChar = char
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return bestPart, bestPos, bestChar
end

local function getEquippedTool()
    local char = lp.Character
    if not char then return nil end
    for _, child in char:GetChildren() do
        if child:IsA("Tool") then
            return child
        end
    end
    return nil
end

local fovGui = Instance.new("ScreenGui")
fovGui.Name = "AurexaFOV"
fovGui.ResetOnSpawn = false
fovGui.IgnoreGuiInset = true
fovGui.DisplayOrder = 999
fovGui.Parent = fovParent()

local blueRing = Instance.new("Frame")
blueRing.AnchorPoint = Vector2.new(0.5, 0.5)
blueRing.BackgroundColor3 = CFG.Silent.GradientColor
blueRing.BackgroundTransparency = 0.55
blueRing.BorderSizePixel = 0
local blueCorner = Instance.new("UICorner")
blueCorner.CornerRadius = UDim.new(0.5, 0)
blueCorner.Parent = blueRing
blueRing.Parent = fovGui

local ring = Instance.new("Frame")
ring.AnchorPoint = Vector2.new(0.5, 0.5)
ring.BackgroundColor3 = Color3.new(1, 1, 1)
ring.BackgroundTransparency = 0.45
ring.BorderSizePixel = 0
local ringCorner = Instance.new("UICorner")
ringCorner.CornerRadius = UDim.new(0.5, 0)
ringCorner.Parent = ring
local ringStroke = Instance.new("UIStroke")
ringStroke.Color = Color3.new(1, 1, 1)
ringStroke.Thickness = 1.5
ringStroke.Parent = ring
ring.Parent = fovGui

local legitRing = Instance.new("Frame")
legitRing.AnchorPoint = Vector2.new(0.5, 0.5)
legitRing.BackgroundTransparency = 1
legitRing.BorderSizePixel = 0
local legitRingCorner = Instance.new("UICorner")
legitRingCorner.CornerRadius = UDim.new(0.5, 0)
legitRingCorner.Parent = legitRing
local legitRingStroke = Instance.new("UIStroke")
legitRingStroke.Color = CFG.Legit.FOVColor
legitRingStroke.Thickness = 1.5
legitRingStroke.Parent = legitRing
legitRing.Parent = fovGui

ST.onCleanup(function()
    fovGui:Destroy()
end)
Window:Category("Aimbot")

local AimTab = Window:Tab({ Name = "Legitbot", Icon = "target" })
hideTabIcon(AimTab)

local LegitSection = AimTab:Section({ Name = "Legit Aimbot", Icon = "target", Side = 1 })

LegitSection:Toggle({
    Name = "Legit Aim Assist", Default = CFG.Legit.Enabled, Keybind = Enum.KeyCode.J, KeybindName = "Legit Aim Assist",
    Callback = function(v) CFG.Legit.Enabled = v end,
})
LegitSection:Dropdown({
    Name = "Trigger Mode", Options = { "Always", "Hold Key" }, Default = CFG.Legit.TriggerMode,
    Callback = function(v) CFG.Legit.TriggerMode = v end,
})
LegitSection:Dropdown({
    Name = "Aim Key",
    Options = { "MouseButton2", "MouseButton1", "E", "Q", "Z", "X", "C", "V", "F", "CapsLock", "LeftShift", "LeftControl", "LeftAlt" },
    Default = CFG.Legit.Key,
    Callback = function(v) CFG.Legit.Key = v end,
})
LegitSection:Divider()
LegitSection:Slider({
    Name = "Aim FOV", Min = 40, Max = 500, Decimals = 0, Suffix = "px",
    Default = CFG.Legit.FOV, Callback = function(v) CFG.Legit.FOV = v end,
})
LegitSection:Toggle({
    Name = "Show FOV", Default = CFG.Legit.ShowFOV,
    Callback = function(v) CFG.Legit.ShowFOV = v end,
})
LegitSection:Colorpicker({
    Name = "FOV Color", Default = CFG.Legit.FOVColor,
    Callback = function(v) CFG.Legit.FOVColor = v end,
})
LegitSection:Slider({
    Name = "Aim Smoothing", Min = 0, Max = 1, Decimals = 2,
    Default = CFG.Legit.Smoothness, Callback = function(v) CFG.Legit.Smoothness = v end,
})
LegitSection:Dropdown({
    Name = "Aim Part", Options = AIM_PART_OPTIONS, Default = CFG.Legit.AimPart,
    Callback = function(v) CFG.Legit.AimPart = v end,
})
LegitSection:Divider()
LegitSection:Toggle({
    Name = "Team Check", Default = CFG.Legit.TeamCheck,
    Callback = function(v) CFG.Legit.TeamCheck = v end,
})
LegitSection:Toggle({
    Name = "Visibility Check", Default = CFG.Legit.VisibleCheck,
    Callback = function(v) CFG.Legit.VisibleCheck = v end,
})
LegitSection:Divider()
LegitSection:Toggle({
    Name = "Triggerbot", Default = CFG.Legit.Triggerbot, Keybind = Enum.KeyCode.T, KeybindName = "Triggerbot",
    Callback = function(v) CFG.Legit.Triggerbot = v end,
})
LegitSection:Toggle({
    Name = "Triggerbot Visibility Check", Default = CFG.Legit.TriggerVisibleCheck,
    Callback = function(v) CFG.Legit.TriggerVisibleCheck = v end,
})
LegitSection:Dropdown({
    Name = "Trigger Source", Options = { "Auto", "Crosshair", "Silent Target" }, Default = CFG.Legit.TriggerSource,
    Callback = function(v) CFG.Legit.TriggerSource = v end,
})
LegitSection:Slider({
    Name = "Trigger Delay", Min = 0, Max = 0.5, Decimals = 2, Suffix = "s",
    Default = CFG.Legit.TriggerDelay, Callback = function(v) CFG.Legit.TriggerDelay = v end,
})

local FeedbackSection = AimTab:Section({ Name = "Combat Feedback", Icon = "check", Side = 1 })

FeedbackSection:Toggle({
    Name = "Crosshair", Default = CFG.Legit.CrosshairOn,
    Callback = function(v) CFG.Legit.CrosshairOn = v end,
})
FeedbackSection:Colorpicker({
    Name = "Crosshair Color", Default = CFG.Legit.CrosshairColor,
    Callback = function(v) CFG.Legit.CrosshairColor = v end,
})
FeedbackSection:Slider({
    Name = "Crosshair Size", Min = 2, Max = 20, Decimals = 0,
    Default = CFG.Legit.CrosshairSize, Callback = function(v) CFG.Legit.CrosshairSize = v end,
})
FeedbackSection:Slider({
    Name = "Crosshair Thickness", Min = 1, Max = 5, Decimals = 0,
    Default = CFG.Legit.CrosshairThickness, Callback = function(v) CFG.Legit.CrosshairThickness = v end,
})
FeedbackSection:Divider()
local HIT_SOUNDS = {
    ["Bell Ping"] = 135474771574127,
    ["Silenced Shot"] = 9341262362,
    ["Bubble Shot"] = 109244508089412,
    ["Laser Shot"] = 109075387966089,
    ["Dart Gun"] = 5924183835,
    ["Energy Shot"] = 113363294416214,
    ["Xbox Live Notification"] = 117934611310434,
}
local hitSoundOrder = {}
for name in HIT_SOUNDS do
    table.insert(hitSoundOrder, name)
end
table.sort(hitSoundOrder)

FeedbackSection:Toggle({
    Name = "Hit Sound", Default = CFG.Legit.HitSoundOn,
    Callback = function(v) CFG.Legit.HitSoundOn = v end,
})
FeedbackSection:Dropdown({
    Name = "Hit Sound Choice", Options = hitSoundOrder, Default = CFG.Legit.HitSoundName,
    Callback = function(v) CFG.Legit.HitSoundName = v end,
})
FeedbackSection:Slider({
    Name = "Hit Sound Volume", Min = 0, Max = 1, Decimals = 2,
    Default = CFG.Legit.HitSoundVolume, Callback = function(v) CFG.Legit.HitSoundVolume = v end,
})
FeedbackSection:Divider()
FeedbackSection:Toggle({
    Name = "Hitmarker", Default = CFG.Legit.HitmarkerOn,
    Callback = function(v) CFG.Legit.HitmarkerOn = v end,
})
FeedbackSection:Colorpicker({
    Name = "Hitmarker Color", Default = CFG.Legit.HitmarkerColor,
    Callback = function(v) CFG.Legit.HitmarkerColor = v end,
})

local HitboxSection = AimTab:Section({ Name = "Hitbox Expander", Icon = "user", Side = 1 })

HitboxSection:Toggle({
    Name = "Enabled", Default = CFG.Hitbox.Enabled, Keybind = Enum.KeyCode.K, KeybindName = "Hitbox Expander",
    Callback = function(v) CFG.Hitbox.Enabled = v end,
})
HitboxSection:Toggle({
    Name = "Team Check", Default = CFG.Hitbox.TeamCheck,
    Callback = function(v) CFG.Hitbox.TeamCheck = v end,
})
HitboxSection:Slider({
    Name = "Size", Min = 0.2, Max = 10, Decimals = 1,
    Default = CFG.Hitbox.Size, Callback = function(v) CFG.Hitbox.Size = v end,
})
HitboxSection:Slider({
    Name = "Transparency", Min = 0, Max = 1, Decimals = 2,
    Default = CFG.Hitbox.Transparency, Callback = function(v) CFG.Hitbox.Transparency = v end,
})
HitboxSection:Dropdown({
    Name = "Shape", Options = { "Box", "Ball" }, Default = CFG.Hitbox.Shape,
    Callback = function(v) CFG.Hitbox.Shape = v end,
})

local AimSection = AimTab:Section({ Name = "Silent Aim", Icon = "target", Side = 2 })
hideSectionIcon(AimSection)

AimSection:Toggle({
    Name = "Enabled", Default = CFG.Silent.Enabled, Keybind = Enum.KeyCode.H, KeybindName = "Silent Aim",
    Callback = function(v) CFG.Silent.Enabled = v end,
})
AimSection:Slider({
    Name = "Max Distance", Min = 50, Max = 1500, Decimals = 0, Suffix = "m",
    Default = CFG.Silent.MaxDistance, Callback = function(v) CFG.Silent.MaxDistance = v end,
})
AimSection:Dropdown({
    Name = "AimPart", Options = AIM_PART_OPTIONS, Default = CFG.Silent.AimPart,
    Callback = function(v) CFG.Silent.AimPart = v end,
})
AimSection:Slider({
    Name = "Accuracy", Min = 0, Max = 100, Decimals = 0, Suffix = "%",
    Default = CFG.Silent.Accuracy, Callback = function(v) CFG.Silent.Accuracy = v end,
})
AimSection:Toggle({
    Name = "Log Shot Format", Default = CFG.Silent.DebugShots,
    Callback = function(v) CFG.Silent.DebugShots = v end,
})
AimSection:Button({
    Name = "Copy Last Shot Format",
    Callback = function()
        local dump = CFG.Silent.LastDump
        if dump ~= "" and type(setclipboard) == "function" then
            setclipboard(dump)
            Window:Notify({ Text = "Shot format copied", Duration = 2 })
        else
            Window:Notify({ Text = "Nothing logged yet - enable Log Shot Format and shoot", Duration = 3 })
        end
    end,
})
AimSection:Button({
    Name = "Show Stats",
    Callback = function()
        Window:Notify({
            Text = string.format("seen %d | redirected %d | hit %d", CFG.Silent.ShotsSeen, CFG.Silent.ShotsRedirected, CFG.Silent.ShotsHit),
            Duration = 4,
        })
    end,
})

local ChecksSection = AimTab:Section({ Name = "Checks", Icon = "check", Side = 2 })

ChecksSection:Toggle({
    Name = "Team Check", Default = CFG.Silent.TeamCheck,
    Callback = function(v) CFG.Silent.TeamCheck = v end,
})
ChecksSection:Toggle({
    Name = "Wall Check", Default = CFG.Silent.WallCheck,
    Callback = function(v) CFG.Silent.WallCheck = v end,
})
ChecksSection:Toggle({
    Name = "Force Field Check", Default = CFG.Silent.ForceFieldCheck,
    Callback = function(v) CFG.Silent.ForceFieldCheck = v end,
})
ChecksSection:Toggle({
    Name = "Friend Check", Default = CFG.Silent.FriendCheck,
    Callback = function(v) CFG.Silent.FriendCheck = v end,
})
ChecksSection:Toggle({
    Name = "Hostile Check", Default = CFG.Silent.HostileCheck,
    Callback = function(v) CFG.Silent.HostileCheck = v end,
})
ChecksSection:Toggle({
    Name = "Trespass Check", Default = CFG.Silent.TrespassCheck,
    Callback = function(v) CFG.Silent.TrespassCheck = v end,
})

local TeamsSection = AimTab:Section({ Name = "Target Teams", Icon = "user", Side = 2 })

TeamsSection:Dropdown({
    Name = "Target Teams", Options = TEAM_ORDER, Multi = true,
    Default = enabledList(CFG.Silent.TargetTeams, TEAM_ORDER),
    Callback = function(selected)
        for _, name in TEAM_ORDER do
            CFG.Silent.TargetTeams[name] = selected[name] and true or false
        end
    end,
})

local CircleSection = AimTab:Section({ Name = "FOV Circle", Icon = "globe", Side = 2 })
hideSectionIcon(CircleSection)

CircleSection:Toggle({
    Name = "Show FOV", Default = CFG.Silent.ShowCircle,
    Callback = function(v) CFG.Silent.ShowCircle = v end,
})
CircleSection:Toggle({
    Name = "Filled FOV", Default = CFG.Silent.FilledFOV,
    Callback = function(v) CFG.Silent.FilledFOV = v end,
})
CircleSection:Toggle({
    Name = "Gradient FOV", Default = CFG.Silent.GradientFOV,
    Callback = function(v) CFG.Silent.GradientFOV = v end,
})
CircleSection:Colorpicker({
    Name = "FOV Color", Default = CFG.Silent.FOVColor,
    Callback = function(v) CFG.Silent.FOVColor = v end,
})
CircleSection:Colorpicker({
    Name = "Gradient Color", Default = CFG.Silent.GradientColor,
    Callback = function(v) CFG.Silent.GradientColor = v end,
})
CircleSection:Slider({
    Name = "FOV Radius", Min = 40, Max = 500, Decimals = 0, Suffix = "px",
    Default = CFG.Silent.FOV, Callback = function(v) CFG.Silent.FOV = v end,
})
CircleSection:Slider({
    Name = "Circle Thickness", Min = 1, Max = 6, Decimals = 0,
    Default = CFG.Silent.CircleThickness, Callback = function(v) CFG.Silent.CircleThickness = v end,
})

local hitSound = Instance.new("Sound")
hitSound.Name = "AurexaHitSound"
hitSound.SoundId = "rbxassetid://" .. tostring(HIT_SOUNDS[CFG.Legit.HitSoundName] or 135474771574127)
hitSound.Volume = CFG.Legit.HitSoundVolume
hitSound.Parent = SoundService

local hitmarkerUntil = 0
local crosshairLines, hitmarkerLines = {}, {}

-- Drawing API when the executor has it, plain GUI frames otherwise (mobile)
do
    local function newLine()
        if DrawingAvailable then
            local line = Drawing.new("Line")
            line.Visible = false
            return line
        end
        local frame = Instance.new("Frame")
        frame.AnchorPoint = Vector2.new(0.5, 0.5)
        frame.BorderSizePixel = 0
        frame.Visible = false
        frame.Parent = fovGui
        local from, to, thickness = Vector2.new(), Vector2.new(), 1
        local function layout()
            local d = to - from
            frame.Size = UDim2.fromOffset(math.max(d.Magnitude, 1), thickness)
            frame.Position = UDim2.fromOffset((from.X + to.X) / 2, (from.Y + to.Y) / 2)
            frame.Rotation = math.deg(math.atan2(d.Y, d.X))
        end
        local proxy = {}
        rawset(proxy, "Remove", function() frame:Destroy() end)
        return setmetatable(proxy, {
            __newindex = function(_, key, value)
                if key == "Visible" then
                    frame.Visible = value
                elseif key == "Color" then
                    frame.BackgroundColor3 = value
                elseif key == "Thickness" then
                    thickness = value
                    layout()
                elseif key == "From" then
                    from = value
                    layout()
                elseif key == "To" then
                    to = value
                    layout()
                end
            end,
        })
    end
    for i = 1, 4 do crosshairLines[i] = newLine() end
    for i = 1, 2 do hitmarkerLines[i] = newLine() end
end

local function registerHit()
    if CFG.Legit.HitSoundOn then
        pcall(function()
            hitSound.SoundId = "rbxassetid://" .. tostring(HIT_SOUNDS[CFG.Legit.HitSoundName] or 135474771574127)
            hitSound.Volume = CFG.Legit.HitSoundVolume
            hitSound:Play()
        end)
    end
    if CFG.Legit.HitmarkerOn then
        hitmarkerUntil = os.clock() + 0.15
    end
end

ST.onCleanup(function()
    pcall(function() hitSound:Destroy() end)
    for _, line in crosshairLines do
        pcall(function() line:Remove() end)
    end
    for _, line in hitmarkerLines do
        pcall(function() line:Remove() end)
    end
end)

-- Silent aim: redirect the game's own shot. Tuple format is { origin, hitPos, hitPart } per pellet.
do
    local GunRemotes = ReplicatedStorage:WaitForChild("GunRemotes", 10)
    local ShootEvent = GunRemotes and GunRemotes:WaitForChild("ShootEvent", 10)
    local getMethod = getnamecallmethod or get_namecall_method
    local setMethod = setnamecallmethod or set_namecall_method
    local isExecutorCall = type(checkcaller) == "function" and checkcaller or function() return false end
    local wrap = type(newcclosure) == "function" and newcclosure or function(f) return f end

    if not ShootEvent or type(hookmetamethod) ~= "function" or not getMethod then
        Window:Notify({ Text = "Silent Aim unavailable (ShootEvent or hookmetamethod missing)", Duration = 5 })
    else
        local hookAlive = true
        local oldNamecall

        local function describe(v)
            local t = typeof(v)
            if t == "Instance" then
                return "Instance<" .. v.ClassName .. " " .. v.Name .. ">"
            elseif t == "table" then
                local n = 0
                for _ in v do n += 1 end
                return "table(" .. n .. ")"
            end
            return t .. "=" .. tostring(v)
        end

        local function dumpShot(shot)
            local out = {}
            for k, v in shot do
                out[#out + 1] = tostring(k) .. "=" .. describe(v)
            end
            return table.concat(out, " | ")
        end

        -- live part/position at fire time, not the 30Hz scan snapshot
        local function liveTarget()
            local part, char = SilentPart, SilentChar
            if not part or not char or not part.Parent then return nil end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not hum or hum.Health <= 0 then return nil end
            return part, part.Position, hum
        end

        -- hitmarker/sound only when the target actually lost health
        local function watchHit(hum)
            local before = hum.Health
            task.spawn(function()
                local deadline = os.clock() + 0.6
                while os.clock() < deadline do
                    task.wait()
                    if hum.Health < before then
                        CFG.Silent.ShotsHit += 1
                        registerHit()
                        return
                    end
                end
            end)
        end

        local function redirectShots(shots, extra)
            if CFG.Silent.DebugShots then
                local lines = { "arg2=" .. describe(extra) }
                for i, shot in shots do
                    lines[#lines + 1] = "[" .. tostring(i) .. "] " .. (type(shot) == "table" and dumpShot(shot) or describe(shot))
                end
                CFG.Silent.LastDump = table.concat(lines, "\n")
                print("[Aurexa] ShootEvent\n" .. CFG.Silent.LastDump)
            end
            if not CFG.Silent.Enabled then return end
            local part, pos, hum = liveTarget()
            if not part then return end
            local redirected = false
            for _, shot in shots do
                if type(shot) == "table" and typeof(shot[1]) == "Vector3" and (math.random() * 100) <= CFG.Silent.Accuracy then
                    shot[2] = pos
                    shot[3] = part
                    redirected = true
                end
            end
            if redirected then
                CFG.Silent.ShotsRedirected += 1
                local owner = Players:GetPlayerFromCharacter(SilentChar)
                CFG.Silent.LastTarget = owner and owner.Name or nil
                watchHit(hum)
            end
        end

        oldNamecall = hookmetamethod(game, "__namecall", wrap(function(self, ...)
            if hookAlive then
                local method = getMethod()
                if method == "FireServer" and self == ShootEvent and not isExecutorCall() then
                    CFG.Silent.ShotsSeen += 1
                    local shots, extra = ...
                    if type(shots) == "table" then
                        pcall(redirectShots, shots, extra)
                    end
                    -- the method calls above overwrite the namecall state; restore it before the real FireServer
                    if setMethod then setMethod(method) end
                end
            end
            return oldNamecall(self, ...)
        end))

        ST.onCleanup(function()
            hookAlive = false
            pcall(hookmetamethod, game, "__namecall", oldNamecall)
        end)
    end
end

local hitboxOriginal = {}
local hitboxModified = {}

local function captureHitboxOriginal(hrp)
    if hitboxOriginal[hrp] then return end
    hitboxOriginal[hrp] = {
        Size = hrp.Size, Transparency = hrp.Transparency, CanCollide = hrp.CanCollide,
        CanQuery = hrp.CanQuery, Material = hrp.Material, Shape = hrp.Shape,
    }
end

local function resetHitboxPart(hrp)
    if not hrp or not hrp.Parent then return end
    local orig = hitboxOriginal[hrp]
    if orig then
        hrp.Size = orig.Size
        hrp.Transparency = orig.Transparency
        hrp.CanCollide = orig.CanCollide
        hrp.CanQuery = orig.CanQuery
        hrp.Material = orig.Material
        hrp.Shape = orig.Shape
    else
        hrp.Size = Vector3.new(2, 2, 1)
        hrp.Transparency = 1
        hrp.CanCollide = false
        hrp.CanQuery = true
        hrp.Material = Enum.Material.Plastic
        hrp.Shape = Enum.PartType.Block
    end
end

local function applyHitboxPart(plr)
    if plr == lp then return end
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    captureHitboxOriginal(hrp)

    if CFG.Hitbox.TeamCheck and lp.Team and plr.Team == lp.Team then
        if hitboxModified[hrp] then
            resetHitboxPart(hrp)
            hitboxModified[hrp] = nil
        end
        return
    end

    local size = CFG.Hitbox.Size
    hrp.Size = Vector3.new(size, size, size)
    hrp.Transparency = CFG.Hitbox.Transparency
    hrp.CanCollide = false
    hrp.CanQuery = true
    hrp.Material = Enum.Material.ForceField
    hrp.Shape = (CFG.Hitbox.Shape == "Ball") and Enum.PartType.Ball or Enum.PartType.Block
    hitboxModified[hrp] = true
end

RunService.Heartbeat:Connect(function()
    if not alive then return end
    if not CFG.Hitbox.Enabled then
        for hrp in hitboxModified do
            resetHitboxPart(hrp)
        end
        table.clear(hitboxModified)
        return
    end
    for _, plr in Players:GetPlayers() do
        if plr ~= lp and plr.Character then
            applyHitboxPart(plr)
        end
    end
end)

Players.PlayerRemoving:Connect(function(plr)
    local char = plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hitboxModified[hrp] = nil
        hitboxOriginal[hrp] = nil
    end
end)

ST.onCleanup(function()
    for hrp in hitboxModified do
        resetHitboxPart(hrp)
    end
    table.clear(hitboxModified)
end)

task.spawn(function()
    while alive do
        if CFG.Legit.Enabled then
            local ok, part, pos, char = pcall(findBestTarget, CFG.Legit.AimPart, fovRadiusFor(CFG.Legit.FOV), CFG.Legit.VisibleCheck, CFG.Legit.TeamCheck)
            if ok then
                LegitPart, LegitPos, LegitChar = part, pos, char
            end
        else
            LegitPart, LegitPos, LegitChar = nil, nil, nil
        end
        task.wait(0.1)
    end
end)

local LEGIT_MOUSE_KEYS = { MouseButton1 = Enum.UserInputType.MouseButton1, MouseButton2 = Enum.UserInputType.MouseButton2 }
local function legitKeyHeld()
    if CFG.Legit.TriggerMode == "Always" or IsMobile then return true end
    local key = CFG.Legit.Key
    local mouseType = LEGIT_MOUSE_KEYS[key]
    if mouseType then
        return UserInputService:IsMouseButtonPressed(mouseType)
    end
    local ok, keyCode = pcall(function() return Enum.KeyCode[key] end)
    if ok and keyCode then
        return UserInputService:IsKeyDown(keyCode)
    end
    return false
end

RunService:BindToRenderStep("AurexaLegitAim", Enum.RenderPriority.Camera.Value + 1, function(dt)
    camera = Workspace.CurrentCamera
    if CFG.Legit.Enabled and legitKeyHeld() and LegitPos then
        local tau = math.max(CFG.Legit.Smoothness, 0.0001) * 1.2
        local alpha = 1 - math.exp(-dt / tau)
        local goal = CFrame.new(camera.CFrame.Position, LegitPos)
        camera.CFrame = camera.CFrame:Lerp(goal, alpha)
    end
end)

ST.onCleanup(function()
    pcall(function() RunService:UnbindFromRenderStep("AurexaLegitAim") end)
end)

-- Triggerbot: crosshair/mouse ray (center of screen on mobile) or the silent-aim target.
-- Fires with an Activate/Deactivate pulse so auto guns don't stay held.
do
    local target, targetTool, since, nextShot = nil, nil, 0, 0
    local pulse, heldTool = 0, nil
    local intervals = {}
    local trigParams = RaycastParams.new()
    trigParams.FilterType = Enum.RaycastFilterType.Exclude
    trigParams.IgnoreWater = true

    local function muzzleOf(tool)
        local m = tool:FindFirstChild("Muzzle", true)
        if m and m:IsA("Attachment") then return m.WorldPosition end
        if m and m:IsA("BasePart") then return m.Position end
        local h = tool:FindFirstChild("Handle", true)
        if h and h:IsA("BasePart") then return h.Position end
        return Workspace.CurrentCamera.CFrame.Position
    end

    local function intervalOf(tool)
        local attr = tool:GetAttribute("FireRate")
        if type(attr) == "number" and attr > 0 then return attr end
        if intervals[tool.Name] then return intervals[tool.Name] end
        local value = 0.12
        local sm = ReplicatedStorage:FindFirstChild("SharedModules")
        local tp = sm and sm:FindFirstChild("ToolProperties")
        local ms = tp and tp:FindFirstChild(tool.Name)
        if ms and ms:IsA("ModuleScript") then
            local ok, props = pcall(require, ms)
            if ok and type(props) == "table" then
                local v = tonumber(props.FireRate or props.Cooldown)
                if v and v >= 0 and v <= 2 then value = v end
            end
        end
        intervals[tool.Name] = value
        return value
    end

    local function release()
        pulse += 1
        local t = heldTool
        heldTool = nil
        if t and t.Parent then
            pcall(function() t:Deactivate() end)
        end
    end

    local function stop()
        release()
        target, targetTool, since = nil, nil, 0
    end

    local function crosshairTarget(tool)
        local cam = Workspace.CurrentCamera
        if not cam then return nil end
        local origin, dir
        if IsMobile then
            origin, dir = cam.CFrame.Position, cam.CFrame.LookVector
        else
            local m = UserInputService:GetMouseLocation()
            local r = cam:ViewportPointToRay(m.X, m.Y)
            origin, dir = r.Origin, r.Direction
        end
        trigParams.FilterDescendantsInstances = { lp.Character, cam }
        local hit = Workspace:Raycast(origin, dir * math.clamp(CFG.Silent.MaxDistance, 100, 3000), trigParams)
        if not hit then return nil end

        local inst, plr = hit.Instance, nil
        while inst and inst ~= Workspace do
            if inst:IsA("Model") then
                plr = Players:GetPlayerFromCharacter(inst)
                if plr then break end
            end
            inst = inst.Parent
        end
        if not plr or plr == lp or not isValidPlayer(plr, CFG.Legit.TeamCheck) then return nil end
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return nil end

        if CFG.Legit.TriggerVisibleCheck then
            local m = muzzleOf(tool)
            local delta = hit.Position - m
            if delta.Magnitude > 0.001 then
                local wall = Workspace:Raycast(m, delta + delta.Unit * 0.05, trigParams)
                if wall and not wall.Instance:IsDescendantOf(char) then return nil end
            end
        end
        return plr
    end

    local function silentTarget()
        if not CFG.Silent.Enabled or not SilentPart or not SilentChar or not SilentPart.Parent then return nil end
        local hum = SilentChar:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return nil end
        if CFG.Legit.TriggerVisibleCheck and not visiblePartFor(SilentChar, SilentPart) then return nil end
        return Players:GetPlayerFromCharacter(SilentChar)
    end

    local function fire(tool, now, interval)
        release()
        nextShot = now + interval
        local myPulse = pulse
        heldTool = tool
        local ok = pcall(function() tool:Activate() end)
        if not ok then
            release()
            return
        end
        task.delay(0.025, function()
            if alive and pulse == myPulse then release() end
        end)
    end

    ST.connect(RunService.Heartbeat, function()
        if not CFG.Legit.Triggerbot or UserInputService:GetFocusedTextBox() then
            stop()
            return
        end
        local tool = getEquippedTool()
        if not tool or not table.find(GUN_NAMES, tool.Name) then
            stop()
            return
        end

        local src = CFG.Legit.TriggerSource
        local plr
        if src ~= "Crosshair" then plr = silentTarget() end
        if not plr and src ~= "Silent Target" then plr = crosshairTarget(tool) end
        if not plr then
            stop()
            return
        end

        local now = os.clock()
        if target ~= plr or targetTool ~= tool then
            release()
            target, targetTool, since = plr, tool, now
        end
        if now - since < CFG.Legit.TriggerDelay or now < nextShot then return end
        fire(tool, now, math.max(0.05, intervalOf(tool)))
    end)

    ST.onCleanup(stop)
end

local silentAccum = CFG.Silent.ScanInterval
ST.connect(RunService.RenderStepped, function(dt)
    camera = Workspace.CurrentCamera

    silentAccum += dt
    if silentAccum >= CFG.Silent.ScanInterval then
        silentAccum = 0
        if CFG.Silent.Enabled then
            local ok, part, pos, char = pcall(findBestTarget, CFG.Silent.AimPart, fovRadiusFor(CFG.Silent.FOV), CFG.Silent.WallCheck, CFG.Silent.TeamCheck)
            if ok then
                SilentPart, SilentPos, SilentChar = part, pos, char
            end
        else
            SilentPart, SilentPos, SilentChar = nil, nil, nil
        end
    end

    local center = fovCenter()

    local silentRadius = fovRadiusFor(CFG.Silent.FOV)
    local silentDiameter = UDim2.fromOffset(silentRadius * 2, silentRadius * 2)
    local silentShown = CFG.Silent.Enabled and CFG.Silent.ShowCircle

    ring.Position = UDim2.fromOffset(center.X, center.Y)
    ring.Size = silentDiameter
    ring.BackgroundColor3 = CFG.Silent.FOVColor
    ring.BackgroundTransparency = (CFG.Silent.FilledFOV or CFG.Silent.GradientFOV) and 0.45 or 1
    ring.Visible = silentShown
    ringStroke.Color = CFG.Silent.FOVColor
    ringStroke.Thickness = CFG.Silent.CircleThickness

    blueRing.Position = UDim2.fromOffset(center.X, center.Y)
    blueRing.Size = silentDiameter
    blueRing.BackgroundColor3 = CFG.Silent.GradientColor
    blueRing.Visible = silentShown and CFG.Silent.GradientFOV

    local legitRadius = fovRadiusFor(CFG.Legit.FOV)
    legitRing.Position = UDim2.fromOffset(center.X, center.Y)
    legitRing.Size = UDim2.fromOffset(legitRadius * 2, legitRadius * 2)
    legitRing.Visible = CFG.Legit.Enabled and CFG.Legit.ShowFOV
    legitRingStroke.Color = CFG.Legit.FOVColor

    do
        local show = CFG.Legit.CrosshairOn
        local size = CFG.Legit.CrosshairSize
        local gap = CFG.Legit.CrosshairGap
        local defs = {
            { Vector2.new(center.X, center.Y - gap - size), Vector2.new(center.X, center.Y - gap) },
            { Vector2.new(center.X, center.Y + gap), Vector2.new(center.X, center.Y + gap + size) },
            { Vector2.new(center.X - gap - size, center.Y), Vector2.new(center.X - gap, center.Y) },
            { Vector2.new(center.X + gap, center.Y), Vector2.new(center.X + gap + size, center.Y) },
        }
        for i, line in crosshairLines do
            line.Visible = show
            line.Thickness = CFG.Legit.CrosshairThickness
            line.Color = CFG.Legit.CrosshairColor
            line.From = defs[i][1]
            line.To = defs[i][2]
        end

        local markerShow = CFG.Legit.HitmarkerOn and os.clock() < hitmarkerUntil
        local msize = CFG.Legit.HitmarkerSize
        local mdefs = {
            { center + Vector2.new(-msize, -msize), center + Vector2.new(msize, msize) },
            { center + Vector2.new(-msize, msize), center + Vector2.new(msize, -msize) },
        }
        for i, line in hitmarkerLines do
            line.Visible = markerShow
            line.Thickness = 2
            line.Color = CFG.Legit.HitmarkerColor
            line.From = mdefs[i][1]
            line.To = mdefs[i][2]
        end
    end
end)
Window:Category("Weapon Modifications")

local ModsTab = Window:Tab({ Name = "Modifications", Icon = "bullet" })

local ModsSection = ModsTab:Section({ Name = "Weapon Mods", Icon = "bullet", Side = 1 })

local ToolPropertiesFolder = nil
pcall(function()
    ToolPropertiesFolder = ReplicatedStorage:WaitForChild("SharedModules", 5):WaitForChild("ToolProperties", 5)
end)

local originalSpread = {}
local NO_RECOIL_ATTRS = { "Recoil", "RecoilAmount", "RecoilIntensity", "CameraKick", "Kickback" }
local originalRecoil = {}
local ammoHooked = {}

local function applyNoSpread(tool)
    if not table.find(GUN_NAMES, tool.Name) then return end
    if originalSpread[tool] == nil then
        originalSpread[tool] = tool:GetAttribute("SpreadRadius")
    end
    if originalSpread[tool] == nil then return end
    if CFG.Mods.NoSpread then
        pcall(function() tool:SetAttribute("SpreadRadius", 0) end)
    else
        pcall(function() tool:SetAttribute("SpreadRadius", originalSpread[tool]) end)
    end
end

local function applyNoRecoil(tool)
    if not table.find(GUN_NAMES, tool.Name) then return end
    originalRecoil[tool] = originalRecoil[tool] or {}
    local store = originalRecoil[tool]

    for _, attr in NO_RECOIL_ATTRS do
        local current = tool:GetAttribute(attr)
        if current ~= nil then
            if store[attr] == nil then store[attr] = current end
            pcall(function()
                tool:SetAttribute(attr, CFG.Mods.NoRecoil and 0 or store[attr])
            end)
        end
    end

    if ToolPropertiesFolder then
        pcall(function()
            local moduleScript = ToolPropertiesFolder:FindFirstChild(tool.Name)
            if not moduleScript then return end
            local props = require(moduleScript)
            for _, key in NO_RECOIL_ATTRS do
                if props[key] ~= nil then
                    local storeKey = "_props_" .. key
                    if store[storeKey] == nil then store[storeKey] = props[key] end
                    props[key] = CFG.Mods.NoRecoil and 0 or store[storeKey]
                end
            end
        end)
    end
end

local function hookAmmoControl(tool)
    if not table.find(GUN_NAMES, tool.Name) then return end
    if ammoHooked[tool] then return end
    ammoHooked[tool] = true

    tool:GetAttributeChangedSignal("Local_ReloadSession"):Connect(function()
        if not CFG.Mods.InstantReload then return end
        local session = tool:GetAttribute("Local_ReloadSession")
        if session and session ~= 0 then
            task.defer(function()
                pcall(function() tool:SetAttribute("Local_ReloadSession", 0) end)
                if CFG.Mods.InfiniteAmmo then
                    pcall(function() tool:SetAttribute("Local_CurrentAmmo", CFG.Mods.AmmoAmount) end)
                end
            end)
        end
    end)

    tool:GetAttributeChangedSignal("Local_CurrentAmmo"):Connect(function()
        if not CFG.Mods.InfiniteAmmo then return end
        local ammo = tool:GetAttribute("Local_CurrentAmmo")
        if ammo and ammo < CFG.Mods.AmmoAmount then
            pcall(function() tool:SetAttribute("Local_CurrentAmmo", CFG.Mods.AmmoAmount) end)
        end
    end)
end

local function applyGunMod(tool)
    if not tool or not tool:IsA("Tool") then return end
    if not table.find(GUN_NAMES, tool.Name) then return end

    hookAmmoControl(tool)
    applyNoSpread(tool)
    applyNoRecoil(tool)

    if CFG.Mods.Enabled then
        -- only touch AutoFire when the toggle is on; never force natively-auto guns to semi
        local store = originalRecoil[tool] or {}
        originalRecoil[tool] = store
        if not store.AutoSaved then
            store.AutoSaved = true
            store.AutoFire = tool:GetAttribute("AutoFire")
        end
        tool:SetAttribute("AutoFire", CFG.Mods.AutoFire and true or store.AutoFire)
        if CFG.Mods.FastFirerate then
            local rate = CFG.Mods.FireRate or 0.01
            tool:SetAttribute("FireRate", rate)
            if ToolPropertiesFolder then
                pcall(function()
                    local moduleScript = ToolPropertiesFolder:FindFirstChild(tool.Name)
                    if moduleScript then
                        local props = require(moduleScript)
                        props.FireRate = rate
                        props.AutoFire = CFG.Mods.AutoFire == true
                    end
                end)
            end
        end
    end

    if CFG.Mods.InfiniteAmmo then
        pcall(function() tool:SetAttribute("Local_CurrentAmmo", CFG.Mods.AmmoAmount) end)
    end
end

local function applyGunModToAllTools()
    local char = lp.Character
    if char then
        for _, tool in char:GetChildren() do
            applyGunMod(tool)
        end
    end
    local backpack = lp:FindFirstChild("Backpack")
    if backpack then
        for _, tool in backpack:GetChildren() do
            applyGunMod(tool)
        end
    end
end

ModsSection:Toggle({
    Name = "Enabled", Default = CFG.Mods.Enabled,
    Callback = function(v) CFG.Mods.Enabled = v; applyGunModToAllTools() end,
})
ModsSection:Toggle({
    Name = "Auto Fire", Default = CFG.Mods.AutoFire,
    Callback = function(v) CFG.Mods.AutoFire = v; applyGunModToAllTools() end,
})
ModsSection:Toggle({
    Name = "Rapid Fire", Default = CFG.Mods.FastFirerate,
    Callback = function(v) CFG.Mods.FastFirerate = v; applyGunModToAllTools() end,
})
ModsSection:Slider({
    Name = "Fire Rate", Min = 0.01, Max = 0.5, Decimals = 2, Suffix = "s",
    Default = CFG.Mods.FireRate,
    Callback = function(v) CFG.Mods.FireRate = v; applyGunModToAllTools() end,
})
ModsSection:Divider()
ModsSection:Toggle({
    Name = "No Recoil", Default = CFG.Mods.NoRecoil,
    Callback = function(v) CFG.Mods.NoRecoil = v; applyGunModToAllTools() end,
})
ModsSection:Toggle({
    Name = "No Spread", Default = CFG.Mods.NoSpread,
    Callback = function(v) CFG.Mods.NoSpread = v; applyGunModToAllTools() end,
})
ModsSection:Toggle({
    Name = "Instant Reload", Default = CFG.Mods.InstantReload,
    Callback = function(v) CFG.Mods.InstantReload = v end,
})
ModsSection:Toggle({
    Name = "Infinite Ammo", Default = CFG.Mods.InfiniteAmmo,
    Callback = function(v) CFG.Mods.InfiniteAmmo = v; applyGunModToAllTools() end,
})
ModsSection:Slider({
    Name = "Ammo Amount", Min = 30, Max = 9999, Decimals = 0,
    Default = CFG.Mods.AmmoAmount, Callback = function(v) CFG.Mods.AmmoAmount = v end,
})

ST.onCleanup(function()
    for tool, orig in originalSpread do
        if tool.Parent then
            pcall(function() tool:SetAttribute("SpreadRadius", orig) end)
        end
    end
    for tool, store in originalRecoil do
        if tool.Parent then
            for _, attr in NO_RECOIL_ATTRS do
                if store[attr] ~= nil then
                    pcall(function() tool:SetAttribute(attr, store[attr]) end)
                end
            end
            if store.AutoSaved then
                pcall(function() tool:SetAttribute("AutoFire", store.AutoFire) end)
            end
        end
    end
end)

local BulletSection = ModsTab:Section({ Name = "Bullet Tracers", Icon = "bullet", Side = 1 })

BulletSection:Toggle({
    Name = "Bullet Tracers", Default = CFG.Mods.BulletTracersOn,
    Callback = function(v) CFG.Mods.BulletTracersOn = v end,
})
BulletSection:Toggle({
    Name = "Custom Bullet Color", Default = CFG.Mods.BulletColorOn,
    Callback = function(v) CFG.Mods.BulletColorOn = v end,
})
BulletSection:Colorpicker({
    Name = "Bullet Color", Default = CFG.Mods.BulletColor,
    Callback = function(v) CFG.Mods.BulletColor = v end,
})

local okTracers, GunTracers = pcall(function()
    return require(ReplicatedStorage.SharedModules.GunTracers)
end)

if okTracers and type(GunTracers) == "table" then
    local wrapped = {}

    local function wrapTracer(name)
        local original = GunTracers[name]
        if type(original) ~= "function" then return end
        wrapped[name] = original

        GunTracers[name] = function(from, to, ...)
            local redirected = to
            if CFG.Mods.BulletTracersOn and CFG.Silent.Enabled and CFG.Silent.RedirectTracers and SilentPos then
                redirected = SilentPos
                CFG.Silent.TracersRedirected += 1
            end

            local a, b, c, d, e = original(from, redirected, ...)

            if CFG.Mods.BulletTracersOn and CFG.Mods.BulletColorOn then
                pcall(function()
                    local dist = (from - redirected).Magnitude
                    local overlay = Instance.new("Part")
                    overlay.Anchored = true
                    overlay.CanCollide = false
                    overlay.CanQuery = false
                    overlay.CanTouch = false
                    overlay.Material = Enum.Material.Neon
                    overlay.Color = CFG.Mods.BulletColor
                    overlay.Size = Vector3.new(0.09, 0.09, dist)
                    overlay.CFrame = CFrame.new((from + redirected) / 2, redirected)
                    overlay.Parent = Workspace.CurrentCamera
                    Debris:AddItem(overlay, 0.12)
                end)
            end

            return a, b, c, d, e
        end
    end

    wrapTracer("createBullet")
    wrapTracer("createSniper")
    wrapTracer("createTaser")

    ST.onCleanup(function()
        for name, original in wrapped do
            GunTracers[name] = original
        end
    end)
end

local SwitchSection = ModsTab:Section({ Name = "Weapon Changer", Icon = "layout", Side = 2 })

local function getTool(name)
    local char = lp.Character
    if char then
        local t = char:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    local backpack = lp:FindFirstChild("Backpack")
    if backpack then
        local t = backpack:FindFirstChild(name)
        if t and t:IsA("Tool") then return t end
    end
    return nil
end

local function equipGun(name)
    local tool = getTool(name)
    if not tool then
        Window:Notify({ Text = "You don't have " .. tostring(name), Duration = 2 })
        return
    end
    local char = lp.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid:EquipTool(tool)
    end
end

SwitchSection:Dropdown({
    Name = "Select Gun", Options = GUN_NAMES, Default = CFG.GunSwitch.Selected,
    Callback = function(v) CFG.GunSwitch.Selected = v end,
})
SwitchSection:Button({
    Name = "Equip Selected", Callback = function() equipGun(CFG.GunSwitch.Selected) end,
})
SwitchSection:Toggle({
    Name = "Auto Re-Equip", Default = CFG.GunSwitch.AutoEquip,
    Callback = function(v) CFG.GunSwitch.AutoEquip = v end,
})

task.spawn(function()
    while alive do
        if CFG.GunSwitch.AutoEquip then
            local char = lp.Character
            local humanoid = char and char:FindFirstChildOfClass("Humanoid")
            local equipped = char and char:FindFirstChildOfClass("Tool")
            if humanoid and (not equipped or equipped.Name ~= CFG.GunSwitch.Selected) then
                equipGun(CFG.GunSwitch.Selected)
            end
        end
        task.wait(1)
    end
end)

local SkinSection = ModsTab:Section({ Name = "Gun Customizer", Icon = "file", Side = 2 })

local originalPartProps = {}
local excludedPartNames = { "Handle", "Muzzle" }
local materialMap = {
    ForceField = Enum.Material.ForceField,
    SmoothPlastic = Enum.Material.SmoothPlastic,
    DiamondPlate = Enum.Material.DiamondPlate,
    Metal = Enum.Material.Metal,
    Marble = Enum.Material.Marble,
    Neon = Enum.Material.Neon,
}

local function storeOriginalProps(tool)
    for _, part in tool:GetDescendants() do
        if part:IsA("BasePart") and not table.find(excludedPartNames, part.Name) and not originalPartProps[part] then
            originalPartProps[part] = {
                Color = part.Color,
                Material = part.Material,
                Transparency = part.Transparency,
                TextureID = part:IsA("MeshPart") and part.TextureID or nil,
            }
        end
    end
end

local function applyWeaponSkin(tool)
    if not tool or not tool:IsA("Tool") then return end
    if not table.find(GUN_NAMES, tool.Name) then return end

    storeOriginalProps(tool)

    for _, part in tool:GetDescendants() do
        if part:IsA("BasePart") and not table.find(excludedPartNames, part.Name) then
            if CFG.Mods.SkinOn then
                part.Color = CFG.Mods.SkinColor
                part.Material = materialMap[CFG.Mods.SkinMaterial] or Enum.Material.SmoothPlastic
                part.Transparency = CFG.Mods.SkinTransparency
                if part:IsA("MeshPart") then
                    part.TextureID = ""
                end
            else
                local orig = originalPartProps[part]
                if orig then
                    part.Color = orig.Color
                    part.Material = orig.Material
                    part.Transparency = orig.Transparency
                    if part:IsA("MeshPart") and orig.TextureID then
                        part.TextureID = orig.TextureID
                    end
                end
            end
        end
    end
end

local function applyWeaponSkinToAllTools()
    local char = lp.Character
    if char then
        for _, tool in char:GetChildren() do
            applyWeaponSkin(tool)
        end
    end
    local backpack = lp:FindFirstChild("Backpack")
    if backpack then
        for _, tool in backpack:GetChildren() do
            applyWeaponSkin(tool)
        end
    end
end

SkinSection:Toggle({
    Name = "Enabled", Default = CFG.Mods.SkinOn,
    Callback = function(v) CFG.Mods.SkinOn = v; applyWeaponSkinToAllTools() end,
})
SkinSection:Colorpicker({
    Name = "Color", Default = CFG.Mods.SkinColor,
    Callback = function(v) CFG.Mods.SkinColor = v; if CFG.Mods.SkinOn then applyWeaponSkinToAllTools() end end,
})
SkinSection:Slider({
    Name = "Transparency", Min = 0, Max = 1, Decimals = 2,
    Default = CFG.Mods.SkinTransparency,
    Callback = function(v) CFG.Mods.SkinTransparency = v; if CFG.Mods.SkinOn then applyWeaponSkinToAllTools() end end,
})
SkinSection:Dropdown({
    Name = "Material", Options = { "SmoothPlastic", "ForceField", "DiamondPlate", "Metal", "Marble", "Neon" },
    Default = CFG.Mods.SkinMaterial,
    Callback = function(v) CFG.Mods.SkinMaterial = v; if CFG.Mods.SkinOn then applyWeaponSkinToAllTools() end end,
})

ST.onCleanup(function()
    for part, orig in originalPartProps do
        if part.Parent then
            pcall(function()
                part.Color = orig.Color
                part.Material = orig.Material
                part.Transparency = orig.Transparency
                if part:IsA("MeshPart") and orig.TextureID then
                    part.TextureID = orig.TextureID
                end
            end)
        end
    end
end)

local SoundSection = ModsTab:Section({ Name = "Sound Pack", Icon = "smile", Side = 2 })

local SoundPacks = {
    ["Silenced Shot"] = 9341262362,
    ["Bubble Shot"] = 109244508089412,
    ["Laser Shot"] = 109075387966089,
    ["Dart Gun"] = 5924183835,
    ["Energy Shot"] = 113363294416214,
    ["Bell Ping"] = 135474771574127,
    ["Xbox Live Notification"] = 117934611310434,
    ["Airhorn"] = 9125823582,
    ["Meme Laugh"] = 9064906698,
    ["Nuke Siren"] = 9046345926,
    ["Anime Wow"] = 9115823763,
    ["Vine Boom"] = 180231009,
}
local soundPackOrder = { "None" }
for name in SoundPacks do
    table.insert(soundPackOrder, name)
end
table.sort(soundPackOrder)

local function applySoundPackToTool(tool)
    if not tool or not tool:IsA("Tool") then return end
    if not table.find(GUN_NAMES, tool.Name) then return end
    if CFG.Mods.SoundPack == "None" then return end

    local handle = tool:FindFirstChild("Handle")
    local shootSound = handle and handle:FindFirstChild("ShootSound")
    if not shootSound then return end

    local id = SoundPacks[CFG.Mods.SoundPack]
    if not id then return end
    shootSound.SoundId = "rbxassetid://" .. id
end

local function applySoundPackToAllTools()
    local char = lp.Character
    if char then
        for _, tool in char:GetChildren() do
            if tool:IsA("Tool") then applySoundPackToTool(tool) end
        end
    end
    local backpack = lp:FindFirstChild("Backpack")
    if backpack then
        for _, tool in backpack:GetChildren() do
            if tool:IsA("Tool") then applySoundPackToTool(tool) end
        end
    end
end

SoundSection:Dropdown({
    Name = "Sound Pack", Options = soundPackOrder, Default = CFG.Mods.SoundPack,
    Callback = function(v) CFG.Mods.SoundPack = v; applySoundPackToAllTools() end,
})

local UtilSection = ModsTab:Section({ Name = "Utilities", Icon = "bomb", Side = 2 })

local antiTaseThread = nil

local function startAntiTase()
    if antiTaseThread then
        task.cancel(antiTaseThread)
        antiTaseThread = nil
    end
    antiTaseThread = task.spawn(function()
        local remote = nil
        pcall(function()
            remote = ReplicatedStorage:WaitForChild("GunRemotes", 5):WaitForChild("PlayerTased", 5)
        end)
        while alive and CFG.Mods.AntiTase do
            if remote then
                local ok, connections = pcall(getconnections, remote.OnClientEvent)
                if ok then
                    for _, conn in connections do
                        conn:Disable()
                    end
                end
            end
            task.wait(0.5)
        end
    end)
end

local function stopAntiTase()
    if antiTaseThread then
        task.cancel(antiTaseThread)
        antiTaseThread = nil
    end
    pcall(function()
        local remote = ReplicatedStorage:WaitForChild("GunRemotes", 5):WaitForChild("PlayerTased", 5)
        local ok, connections = pcall(getconnections, remote.OnClientEvent)
        if ok then
            for _, conn in connections do
                conn:Enable()
            end
        end
    end)
end

UtilSection:Toggle({
    Name = "Anti Tase", Default = CFG.Mods.AntiTase,
    Callback = function(v)
        CFG.Mods.AntiTase = v
        if v then startAntiTase() else stopAntiTase() end
    end,
})

ST.onCleanup(function()
    CFG.Mods.AntiTase = false
    stopAntiTase()
end)

local function onToolAdded(tool)
    if not tool:IsA("Tool") then return end
    task.wait(0.05)
    applyGunMod(tool)
    applyWeaponSkin(tool)
    applySoundPackToTool(tool)
end

local function hookContainer(container)
    if not container then return end
    container.ChildAdded:Connect(onToolAdded)
end

hookContainer(lp:FindFirstChild("Backpack"))
if lp.Character then
    hookContainer(lp.Character)
end

lp.CharacterAdded:Connect(function(char)
    hookContainer(char)
    task.wait(0.3)
    applyGunModToAllTools()
    applyWeaponSkinToAllTools()
    applySoundPackToAllTools()
end)
Window:Category("Environment")

local WorldTab = Window:Tab({ Name = "World", Icon = "globe" })
local Terrain = Workspace.Terrain

local SkyboxSection = WorldTab:Section({ Name = "Skybox", Icon = "globe", Side = 1 })

local skyboxes = {
    ["Gray Skybox"] = { SkyboxBk = "rbxassetid://154987705", SkyboxDn = "rbxassetid://154987705", SkyboxFt = "rbxassetid://154987705", SkyboxLf = "rbxassetid://154987705", SkyboxRt = "rbxassetid://154987705", SkyboxUp = "rbxassetid://154987705" },
    ["2knw & Donk666 Skybox"] = { SkyboxBk = "rbxassetid://121222457209872", SkyboxDn = "rbxassetid://121222457209872", SkyboxFt = "rbxassetid://121222457209872", SkyboxLf = "rbxassetid://121222457209872", SkyboxRt = "rbxassetid://121222457209872", SkyboxUp = "rbxassetid://121222457209872" },
    ["Snow Skybox"] = { SkyboxBk = "rbxassetid://155657655", SkyboxDn = "rbxassetid://155674246", SkyboxFt = "rbxassetid://155657609", SkyboxLf = "rbxassetid://155657671", SkyboxRt = "rbxassetid://155657619", SkyboxUp = "rbxassetid://155674931" },
    ["Cartoon Skybox"] = { SkyboxBk = "rbxassetid://15114954171", SkyboxDn = "rbxassetid://15114958869", SkyboxFt = "rbxassetid://15114963740", SkyboxLf = "rbxassetid://15114957947", SkyboxRt = "rbxassetid://15114955238", SkyboxUp = "rbxassetid://15114948718" },
    ["Lince Skybox"] = { SkyboxBk = "rbxassetid://102112718813044", SkyboxDn = "rbxassetid://102112718813044", SkyboxFt = "rbxassetid://102112718813044", SkyboxLf = "rbxassetid://102112718813044", SkyboxRt = "rbxassetid://102112718813044", SkyboxUp = "rbxassetid://102112718813044" },
    ["Red Skybox"] = { SkyboxBk = "rbxassetid://401664839", SkyboxDn = "rbxassetid://401664862", SkyboxFt = "rbxassetid://401664960", SkyboxLf = "rbxassetid://401664881", SkyboxRt = "rbxassetid://401664901", SkyboxUp = "rbxassetid://401664936" },
    ["Slam Skybox"] = { SkyboxBk = "rbxassetid://111576755001670", SkyboxDn = "rbxassetid://111576755001670", SkyboxFt = "rbxassetid://111576755001670", SkyboxLf = "rbxassetid://111576755001670", SkyboxRt = "rbxassetid://111576755001670", SkyboxUp = "rbxassetid://111576755001670" },
    ["Green Eyeball Skybox"] = { SkyboxBk = "rbxassetid://113857258921684", SkyboxDn = "rbxassetid://131099902234134", SkyboxFt = "rbxassetid://98342317659302", SkyboxLf = "rbxassetid://130914716725043", SkyboxRt = "rbxassetid://93970360759256", SkyboxUp = "rbxassetid://135000456639127" },
    ["Morioh Skybox"] = { SkyboxBk = "rbxassetid://414118015", SkyboxDn = "rbxassetid://414117901", SkyboxFt = "rbxassetid://414117817", SkyboxLf = "rbxassetid://414118150", SkyboxRt = "rbxassetid://414118255", SkyboxUp = "rbxassetid://414118438" },
    ["Rainy Skybox"] = { SkyboxBk = "rbxassetid://4498828382", SkyboxDn = "rbxassetid://4498828812", SkyboxFt = "rbxassetid://4498829917", SkyboxLf = "rbxassetid://4498830911", SkyboxRt = "rbxassetid://4498830417", SkyboxUp = "rbxassetid://4498831746" },
}
local skyboxOrder = { "None" }
for name in skyboxes do
    table.insert(skyboxOrder, name)
end
table.sort(skyboxOrder)

local currentSkybox = nil
local function setSkybox(name)
    if currentSkybox then
        pcall(function()
            local existing = Lighting:FindFirstChild("Aurexa_Sky")
            if existing then existing:Destroy() end
        end)
        currentSkybox = nil
    end
    if not name or name == "None" then return end
    local data = skyboxes[name]
    if not data then return end
    local sky = Instance.new("Sky")
    sky.Name = "Aurexa_Sky"
    for prop, value in data do
        sky[prop] = value
    end
    sky.Parent = Lighting
    currentSkybox = name
end

SkyboxSection:Dropdown({
    Name = "Skybox", Options = skyboxOrder, Default = CFG.World.Skybox,
    Callback = function(v) CFG.World.Skybox = v; setSkybox(v) end,
})

ST.onCleanup(function()
    pcall(function()
        local existing = Lighting:FindFirstChild("Aurexa_Sky")
        if existing then existing:Destroy() end
    end)
end)

local LIGHT_PROPS = {
    "ClockTime", "Brightness", "Ambient", "OutdoorAmbient", "ColorShift_Top", "ColorShift_Bottom",
    "ExposureCompensation", "FogStart", "FogEnd", "FogColor", "GlobalShadows", "ShadowSoftness", "Technology",
}
local lightOrig = {}
for _, prop in LIGHT_PROPS do
    local ok, value = pcall(function() return Lighting[prop] end)
    if ok then lightOrig[prop] = value end
end
local lightManaged = {}

local TIME_PRESETS = {
    Day = {
        ClockTime = 14, Brightness = 2, ExposureCompensation = 0,
        ColorShift_Top = Color3.new(0, 0, 0), ColorShift_Bottom = Color3.new(0, 0, 0),
    },
    Night = {
        ClockTime = 0, Brightness = 1, ExposureCompensation = -0.25,
        Ambient = Color3.fromRGB(28, 34, 58), OutdoorAmbient = Color3.fromRGB(34, 40, 70),
    },
    Sunset = {
        ClockTime = 18.2, Brightness = 1.8,
        ColorShift_Top = Color3.fromRGB(255, 160, 100),
        Ambient = Color3.fromRGB(120, 85, 80), OutdoorAmbient = Color3.fromRGB(165, 110, 90),
    },
}

local function fogEndFor(density)
    return 10 ^ (5 - math.clamp(density, 0, 1) * 3.4)
end

local function computeLighting()
    local want = {}
    local preset = TIME_PRESETS[CFG.World.TimeMode]
    if preset then
        for prop, value in preset do
            want[prop] = value
        end
    end
    if CFG.World.ClockOn then want.ClockTime = CFG.World.ClockTime end
    if CFG.World.AmbientOn then want.Ambient = CFG.World.Ambient end
    if CFG.World.OutdoorOn then want.OutdoorAmbient = CFG.World.Outdoor end

    if CFG.World.NoFogOn then
        want.FogStart = 0
        want.FogEnd = 1000000
    elseif CFG.World.FogOn then
        want.FogStart = 0
        want.FogEnd = fogEndFor(CFG.World.FogDensity)
        want.FogColor = CFG.World.FogColor
    end

    if CFG.World.ShadowsOn then want.GlobalShadows = CFG.World.GlobalShadows end
    if CFG.World.SoftOn then want.ShadowSoftness = CFG.World.ShadowSoftness end
    if CFG.World.LightTechOn then
        want.Technology = Enum.Technology[CFG.World.LightTech] or Enum.Technology.Future
    end
    if CFG.World.WorldBrightnessOn then want.Brightness = CFG.World.WorldBrightness end

    if CFG.World.FullbrightOn then
        want.Ambient = Color3.fromRGB(200, 200, 200)
        want.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
        want.Brightness = 3
        want.GlobalShadows = false
    end

    return want
end

local function applyLighting()
    local want = computeLighting()

    for prop, value in want do
        local ok, current = pcall(function() return Lighting[prop] end)
        if ok and current ~= value then
            pcall(function() Lighting[prop] = value end)
        end
        lightManaged[prop] = true
    end

    local release = {}
    for prop in lightManaged do
        if want[prop] == nil then
            table.insert(release, prop)
        end
    end
    for _, prop in release do
        lightManaged[prop] = nil
        if lightOrig[prop] ~= nil then
            pcall(function() Lighting[prop] = lightOrig[prop] end)
        end
    end

    if CFG.World.NoBlurOn then
        for _, inst in Lighting:GetChildren() do
            if inst:IsA("BlurEffect") and inst.Name ~= "Aurexa_Blur" then
                inst.Enabled = false
            end
        end
    end

    if CFG.World.RemoveGrassOn then
        pcall(function() Terrain.Decoration = false end)
    elseif Terrain.Decoration == false and lightManaged["__grass"] then
        pcall(function() Terrain.Decoration = true end)
    end
    lightManaged["__grass"] = CFG.World.RemoveGrassOn or nil
end

local function ensureEffect(class, name)
    local existing = Lighting:FindFirstChild(name)
    if existing and existing:IsA(class) then return existing end
    local inst = Instance.new(class)
    inst.Name = name
    inst.Enabled = false
    inst.Parent = Lighting
    return inst
end

local bloomFx = ensureEffect("BloomEffect", "Aurexa_Bloom")
local colorFx = ensureEffect("ColorCorrectionEffect", "Aurexa_Color")
local blurFx = ensureEffect("BlurEffect", "Aurexa_Blur")
local dofFx = ensureEffect("DepthOfFieldEffect", "Aurexa_DoF")
local raysFx = ensureEffect("SunRaysEffect", "Aurexa_Rays")

local function applyEffects()
    bloomFx.Enabled = CFG.World.BloomOn
    bloomFx.Intensity = CFG.World.BloomIntensity
    bloomFx.Size = CFG.World.BloomSize
    bloomFx.Threshold = CFG.World.BloomThreshold

    colorFx.Enabled = CFG.World.CCOn
    colorFx.Saturation = CFG.World.Saturation
    colorFx.Contrast = CFG.World.Contrast
    colorFx.Brightness = CFG.World.Brightness

    blurFx.Enabled = CFG.World.BlurOn and not CFG.World.NoBlurOn
    blurFx.Size = CFG.World.BlurSize

    dofFx.Enabled = CFG.World.DofOn
    dofFx.FarIntensity = CFG.World.DofFar
    dofFx.FocusDistance = CFG.World.DofFocus
    dofFx.InFocusRadius = CFG.World.DofRadius
    dofFx.NearIntensity = CFG.World.DofNear

    raysFx.Enabled = CFG.World.RaysOn
    raysFx.Intensity = CFG.World.RaysIntensity
    raysFx.Spread = CFG.World.RaysSpread

    if CFG.World.CameraFOVOn then
        pcall(function() Workspace.CurrentCamera.FieldOfView = CFG.World.CameraFOV end)
    end
end

ST.onCleanup(function()
    for _, inst in { bloomFx, colorFx, blurFx, dofFx, raysFx } do
        pcall(function() inst:Destroy() end)
    end
    if lightOrig.Technology then
        pcall(function() Lighting.Technology = lightOrig.Technology end)
    end
    pcall(function() Terrain.Decoration = true end)
    pcall(function() Workspace.CurrentCamera.FieldOfView = 70 end)
end)

local atmo, atmoCreated, atmoOrig
local atmoManaged = false

local function getAtmosphere()
    if atmo and atmo.Parent then return atmo end
    atmo = Lighting:FindFirstChildOfClass("Atmosphere")
    if atmo then
        atmoCreated = false
        atmoOrig = {
            Density = atmo.Density, Offset = atmo.Offset, Color = atmo.Color,
            Decay = atmo.Decay, Glare = atmo.Glare, Haze = atmo.Haze,
        }
    else
        atmo = Instance.new("Atmosphere")
        atmo.Name = "Aurexa_Atmosphere"
        atmo.Density = 0
        atmo.Offset = 0
        atmo.Glare = 0
        atmo.Haze = 0
        atmo.Parent = Lighting
        atmoCreated = true
        atmoOrig = nil
    end
    return atmo
end

local function wantAtmosphere()
    if CFG.World.AtmoOn then
        return {
            Density = CFG.World.AtmoDensity, Offset = CFG.World.AtmoOffset,
            Haze = CFG.World.AtmoHaze, Glare = CFG.World.AtmoGlare, Color = CFG.World.FogColor,
        }
    end
    if CFG.World.Weather == "Fog" and not CFG.World.NoFogOn then
        return {
            Density = 0.35 + 0.4 * CFG.World.WeatherIntensity, Offset = 0.1,
            Haze = 2, Glare = 0, Color = Color3.fromRGB(190, 195, 205),
        }
    end
    return nil
end

local function applyAtmosphere()
    local want = wantAtmosphere()
    if want then
        local a = getAtmosphere()
        for prop, value in want do
            if a[prop] ~= value then a[prop] = value end
        end
        atmoManaged = true
    elseif atmoManaged then
        atmoManaged = false
        if atmo and atmo.Parent then
            if atmoCreated then
                atmo:Destroy()
                atmo = nil
            elseif atmoOrig then
                for prop, value in atmoOrig do
                    atmo[prop] = value
                end
            end
        end
    end
end

local WEATHER = {
    Cloudy = { cover = 0.65, density = 0.55, color = Color3.fromRGB(215, 215, 220) },
    Rain   = { cover = 0.9,  density = 0.8,  color = Color3.fromRGB(120, 125, 135), particles = "rain" },
    Snow   = { cover = 0.8,  density = 0.6,  color = Color3.fromRGB(235, 240, 250), particles = "snow" },
    Fog    = { cover = 0.4,  density = 0.4,  color = Color3.fromRGB(200, 205, 210) },
}

local clouds, cloudsCreated, cloudsOrig
local rig, emitter, emitterKey
local weatherManaged = false

local function getClouds()
    if clouds and clouds.Parent then return clouds end
    clouds = Terrain:FindFirstChildOfClass("Clouds")
    if clouds then
        cloudsCreated = false
        cloudsOrig = { Cover = clouds.Cover, Density = clouds.Density, Color = clouds.Color, Enabled = clouds.Enabled }
    else
        clouds = Instance.new("Clouds")
        clouds.Name = "Aurexa_Clouds"
        clouds.Parent = Terrain
        cloudsCreated = true
        cloudsOrig = nil
    end
    return clouds
end

local function ensureRig()
    if rig and rig.Parent and emitter then return end
    if rig then rig:Destroy() end
    rig = Instance.new("Part")
    rig.Name = "Aurexa_Weather"
    rig.Anchored = true
    rig.CanCollide = false
    rig.CanQuery = false
    rig.CanTouch = false
    rig.CastShadow = false
    rig.Transparency = 1
    rig.Size = Vector3.new(90, 1, 90)
    emitter = Instance.new("ParticleEmitter")
    emitter.Enabled = false
    emitter.Shape = Enum.ParticleEmitterShape.Box
    emitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    emitter.EmissionDirection = Enum.NormalId.Bottom
    emitter.LockedToPart = false
    emitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    emitter.Parent = rig
    rig.Parent = Workspace.CurrentCamera
    emitterKey = nil
end

local function configureEmitter(kind, intensity)
    local key = kind .. ":" .. string.format("%.2f", intensity)
    if emitterKey == key and emitter.Enabled then return end
    emitterKey = key
    emitter.Enabled = true
    if kind == "rain" then
        emitter.Rate = 250 + 700 * intensity
        emitter.Speed = NumberRange.new(80, 100)
        emitter.Lifetime = NumberRange.new(0.6, 0.7)
        emitter.Size = NumberSequence.new(0.12)
        emitter.Squash = NumberSequence.new(-3)
        emitter.Orientation = Enum.ParticleOrientation.VelocityParallel
        emitter.Acceleration = Vector3.new(0, 0, 0)
        emitter.RotSpeed = NumberRange.new(0, 0)
        emitter.Color = ColorSequence.new(Color3.fromRGB(190, 205, 230))
        emitter.Transparency = NumberSequence.new(0.35)
        emitter.LightEmission = 0.2
    else
        emitter.Rate = 200 + 500 * intensity
        emitter.Speed = NumberRange.new(6, 12)
        emitter.Lifetime = NumberRange.new(5, 6)
        emitter.Size = NumberSequence.new(0.28)
        emitter.Squash = NumberSequence.new(0)
        emitter.Orientation = Enum.ParticleOrientation.FacingCamera
        emitter.Acceleration = Vector3.new(2, 0, 1)
        emitter.RotSpeed = NumberRange.new(-60, 60)
        emitter.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
        emitter.Transparency = NumberSequence.new(0.15)
        emitter.LightEmission = 0.5
    end
end

local function applyWeather()
    local w = (not CFG.World.NoFogOn) and WEATHER[CFG.World.Weather]
    if w then
        weatherManaged = true
        local c = getClouds()
        local k = 0.6 + 0.4 * CFG.World.WeatherIntensity
        c.Enabled = true
        c.Cover = math.clamp(w.cover * k, 0, 1)
        c.Density = math.clamp(w.density * k, 0, 1)
        c.Color = w.color

        if w.particles then
            ensureRig()
            configureEmitter(w.particles, CFG.World.WeatherIntensity)
        elseif emitter then
            emitter.Enabled = false
        end
    elseif weatherManaged then
        weatherManaged = false
        if emitter then emitter.Enabled = false end
        if clouds and clouds.Parent then
            if cloudsCreated then
                clouds:Destroy()
                clouds = nil
            elseif cloudsOrig then
                for prop, value in cloudsOrig do
                    clouds[prop] = value
                end
            end
        end
    end
end

ST.onCleanup(function()
    if emitter then emitter.Enabled = false end
    if rig then pcall(function() rig:Destroy() end) end
    if clouds and clouds.Parent and cloudsCreated then
        pcall(function() clouds:Destroy() end)
    elseif clouds and cloudsOrig then
        for prop, value in cloudsOrig do
            pcall(function() clouds[prop] = value end)
        end
    end
    if atmo and atmo.Parent and atmoCreated then
        pcall(function() atmo:Destroy() end)
    elseif atmo and atmoOrig then
        for prop, value in atmoOrig do
            pcall(function() atmo[prop] = value end)
        end
    end
    for prop in lightManaged do
        if lightOrig[prop] ~= nil then
            pcall(function() Lighting[prop] = lightOrig[prop] end)
        end
    end
end)

local function applyWorld()
    applyLighting()
    applyEffects()
    applyAtmosphere()
    applyWeather()
end

ST.connect(RunService.RenderStepped, function()
    if rig and rig.Parent and emitter and emitter.Enabled then
        rig.CFrame = CFrame.new(Workspace.CurrentCamera.CFrame.Position + Vector3.new(0, 38, 0))
    end
    if CFG.World.CameraFOVOn then
        pcall(function() Workspace.CurrentCamera.FieldOfView = CFG.World.CameraFOV end)
    end
end)

local worldAccum = 0
ST.connect(RunService.Heartbeat, function(dt)
    worldAccum += dt
    if worldAccum >= 0.2 then
        worldAccum = 0
        applyWorld()
    end
end)

local TimeSection = WorldTab:Section({ Name = "Time & Weather", Icon = "globe", Side = 1 })

TimeSection:Dropdown({
    Name = "Time Of Day", Options = { "Off", "Day", "Night", "Sunset" }, Default = CFG.World.TimeMode,
    Callback = function(v) CFG.World.TimeMode = v; applyWorld() end,
})
TimeSection:Toggle({
    Name = "Custom Clock Time", Default = CFG.World.ClockOn,
    Callback = function(v) CFG.World.ClockOn = v; applyWorld() end,
})
TimeSection:Slider({
    Name = "Clock Time", Min = 0, Max = 24, Decimals = 1,
    Default = CFG.World.ClockTime, Callback = function(v) CFG.World.ClockTime = v; applyWorld() end,
})
TimeSection:Divider()
TimeSection:Dropdown({
    Name = "Weather", Options = { "Clear", "Cloudy", "Rain", "Snow", "Fog" }, Default = CFG.World.Weather,
    Callback = function(v) CFG.World.Weather = v; applyWorld() end,
})
TimeSection:Slider({
    Name = "Weather Intensity", Min = 0, Max = 1, Decimals = 2,
    Default = CFG.World.WeatherIntensity, Callback = function(v) CFG.World.WeatherIntensity = v; applyWorld() end,
})

local FogSection = WorldTab:Section({ Name = "Fog & Atmosphere", Icon = "globe", Side = 1 })

FogSection:Toggle({
    Name = "No Fog", Default = CFG.World.NoFogOn,
    Callback = function(v) CFG.World.NoFogOn = v; applyWorld() end,
})
FogSection:Toggle({
    Name = "Fog Changer", Default = CFG.World.FogOn,
    Callback = function(v) CFG.World.FogOn = v; applyWorld() end,
})
FogSection:Slider({
    Name = "Fog Density", Min = 0, Max = 1, Decimals = 2,
    Default = CFG.World.FogDensity, Callback = function(v) CFG.World.FogDensity = v; applyWorld() end,
})
FogSection:Colorpicker({
    Name = "Fog Color", Default = CFG.World.FogColor,
    Callback = function(v) CFG.World.FogColor = v; applyWorld() end,
})
FogSection:Divider()
FogSection:Toggle({
    Name = "Atmosphere Changer", Default = CFG.World.AtmoOn,
    Callback = function(v) CFG.World.AtmoOn = v; applyWorld() end,
})
FogSection:Slider({
    Name = "Atmosphere Density", Min = 0, Max = 1, Decimals = 2,
    Default = CFG.World.AtmoDensity, Callback = function(v) CFG.World.AtmoDensity = v; applyWorld() end,
})
FogSection:Slider({
    Name = "Atmosphere Offset", Min = 0, Max = 1, Decimals = 2,
    Default = CFG.World.AtmoOffset, Callback = function(v) CFG.World.AtmoOffset = v; applyWorld() end,
})
FogSection:Slider({
    Name = "Atmosphere Haze", Min = 0, Max = 10, Decimals = 1,
    Default = CFG.World.AtmoHaze, Callback = function(v) CFG.World.AtmoHaze = v; applyWorld() end,
})
FogSection:Slider({
    Name = "Atmosphere Glare", Min = 0, Max = 10, Decimals = 1,
    Default = CFG.World.AtmoGlare, Callback = function(v) CFG.World.AtmoGlare = v; applyWorld() end,
})

local AmbientSection = WorldTab:Section({ Name = "Ambient & Shadows", Icon = "globe", Side = 2 })

AmbientSection:Toggle({
    Name = "Fullbright", Default = CFG.World.FullbrightOn,
    Callback = function(v) CFG.World.FullbrightOn = v; applyWorld() end,
})
AmbientSection:Divider()
AmbientSection:Toggle({
    Name = "Ambient Color", Default = CFG.World.AmbientOn,
    Callback = function(v) CFG.World.AmbientOn = v; applyWorld() end,
})
AmbientSection:Colorpicker({
    Name = "Ambient", Default = CFG.World.Ambient,
    Callback = function(v) CFG.World.Ambient = v; applyWorld() end,
})
AmbientSection:Toggle({
    Name = "Outdoor Ambient", Default = CFG.World.OutdoorOn,
    Callback = function(v) CFG.World.OutdoorOn = v; applyWorld() end,
})
AmbientSection:Colorpicker({
    Name = "Outdoor", Default = CFG.World.Outdoor,
    Callback = function(v) CFG.World.Outdoor = v; applyWorld() end,
})
AmbientSection:Divider()
AmbientSection:Toggle({
    Name = "No Shadows", Default = CFG.World.ShadowsOn and not CFG.World.GlobalShadows,
    Callback = function(v)
        CFG.World.ShadowsOn = v
        CFG.World.GlobalShadows = not v
        applyWorld()
    end,
})
AmbientSection:Toggle({
    Name = "Override Shadow Softness", Default = CFG.World.SoftOn,
    Callback = function(v) CFG.World.SoftOn = v; applyWorld() end,
})
AmbientSection:Slider({
    Name = "Shadow Softness", Min = 0, Max = 1, Decimals = 2,
    Default = CFG.World.ShadowSoftness, Callback = function(v) CFG.World.ShadowSoftness = v; applyWorld() end,
})
AmbientSection:Divider()
AmbientSection:Toggle({
    Name = "World Brightness", Default = CFG.World.WorldBrightnessOn,
    Callback = function(v) CFG.World.WorldBrightnessOn = v; applyWorld() end,
})
AmbientSection:Slider({
    Name = "Brightness Value", Min = 0, Max = 10, Decimals = 1,
    Default = CFG.World.WorldBrightness, Callback = function(v) CFG.World.WorldBrightness = v; applyWorld() end,
})
AmbientSection:Toggle({
    Name = "Custom Lighting", Default = CFG.World.LightTechOn,
    Callback = function(v) CFG.World.LightTechOn = v; applyWorld() end,
})
AmbientSection:Dropdown({
    Name = "Lighting Technology", Options = { "Voxel", "ShadowMap", "Future", "Compatibility" }, Default = CFG.World.LightTech,
    Callback = function(v) CFG.World.LightTech = v; applyWorld() end,
})
AmbientSection:Divider()
AmbientSection:Toggle({
    Name = "Remove Grass", Default = CFG.World.RemoveGrassOn,
    Callback = function(v) CFG.World.RemoveGrassOn = v; applyWorld() end,
})

local PostSection = WorldTab:Section({ Name = "Post Processing", Icon = "globe", Side = 2 })

PostSection:Toggle({
    Name = "Bloom Effect", Default = CFG.World.BloomOn,
    Callback = function(v) CFG.World.BloomOn = v; applyWorld() end,
})
PostSection:Slider({
    Name = "Bloom Intensity", Min = 0, Max = 3, Decimals = 2,
    Default = CFG.World.BloomIntensity, Callback = function(v) CFG.World.BloomIntensity = v; applyWorld() end,
})
PostSection:Divider()
PostSection:Toggle({
    Name = "Color Correction", Default = CFG.World.CCOn,
    Callback = function(v) CFG.World.CCOn = v; applyWorld() end,
})
PostSection:Slider({
    Name = "Saturation", Min = -1, Max = 2, Decimals = 2,
    Default = CFG.World.Saturation, Callback = function(v) CFG.World.Saturation = v; applyWorld() end,
})
PostSection:Slider({
    Name = "Contrast", Min = -1, Max = 2, Decimals = 2,
    Default = CFG.World.Contrast, Callback = function(v) CFG.World.Contrast = v; applyWorld() end,
})
PostSection:Slider({
    Name = "Brightness", Min = -1, Max = 1, Decimals = 2,
    Default = CFG.World.Brightness, Callback = function(v) CFG.World.Brightness = v; applyWorld() end,
})
PostSection:Divider()
PostSection:Toggle({
    Name = "No Blur", Default = CFG.World.NoBlurOn,
    Callback = function(v) CFG.World.NoBlurOn = v; applyWorld() end,
})
PostSection:Toggle({
    Name = "Blur Effect", Default = CFG.World.BlurOn,
    Callback = function(v) CFG.World.BlurOn = v; applyWorld() end,
})
PostSection:Slider({
    Name = "Blur Size", Min = 0, Max = 56, Decimals = 0,
    Default = CFG.World.BlurSize, Callback = function(v) CFG.World.BlurSize = v; applyWorld() end,
})
PostSection:Divider()
PostSection:Toggle({
    Name = "Depth Of Field", Default = CFG.World.DofOn,
    Callback = function(v) CFG.World.DofOn = v; applyWorld() end,
})
PostSection:Slider({
    Name = "DoF Focus Distance", Min = 0, Max = 200, Decimals = 0,
    Default = CFG.World.DofFocus, Callback = function(v) CFG.World.DofFocus = v; applyWorld() end,
})
PostSection:Divider()
PostSection:Toggle({
    Name = "Sun Rays", Default = CFG.World.RaysOn,
    Callback = function(v) CFG.World.RaysOn = v; applyWorld() end,
})
PostSection:Slider({
    Name = "Sun Rays Intensity", Min = 0, Max = 1, Decimals = 2,
    Default = CFG.World.RaysIntensity, Callback = function(v) CFG.World.RaysIntensity = v; applyWorld() end,
})
PostSection:Divider()
PostSection:Toggle({
    Name = "FOV Changer", Default = CFG.World.CameraFOVOn,
    Callback = function(v)
        CFG.World.CameraFOVOn = v
        if not v then pcall(function() Workspace.CurrentCamera.FieldOfView = 70 end) end
    end,
})
PostSection:Slider({
    Name = "Camera FOV", Min = 30, Max = 120, Decimals = 0,
    Default = CFG.World.CameraFOV, Callback = function(v) CFG.World.CameraFOV = v end,
})
PostSection:Divider()
PostSection:Button({
    Name = "Reset World Settings",
    Callback = function()
        for key, value in DEFAULTS.World do
            CFG.World[key] = value
        end
        setSkybox(nil)
        applyWorld()
        Window:Notify({ Text = "World settings reset", Duration = 2 })
    end,
})

applyWorld()
local VisualsTab = Window:Tab({ Name = "Visuals", Icon = "file" })

local ESPSection = VisualsTab:Section({ Name = "Player ESP", Icon = "file", Side = 1 })
local TeamESPSection = VisualsTab:Section({ Name = "Team ESP", Icon = "user", Side = 1 })
local ExtraESPSection = VisualsTab:Section({ Name = "Extra ESP", Icon = "file", Side = 2 })

if not DrawingAvailable then
    ESPSection:Label({ Name = "No Drawing API here (mobile) - using highlight + name tags. Box/skeleton/tracers/arrows need Drawing." })
end

ESPSection:Toggle({
    Name = "Player ESP", Default = CFG.ESP.Enabled,
    Callback = function(v) CFG.ESP.Enabled = v end,
})
ESPSection:Toggle({
    Name = "Box ESP", Default = CFG.ESP.Box,
    Callback = function(v) CFG.ESP.Box = v end,
})
ESPSection:Toggle({
    Name = "Highlight ESP", Default = CFG.ESP.Highlight,
    Callback = function(v) CFG.ESP.Highlight = v end,
})
ESPSection:Toggle({
    Name = "Name ESP", Default = CFG.ESP.Name,
    Callback = function(v) CFG.ESP.Name = v end,
})
ESPSection:Toggle({
    Name = "Health ESP", Default = CFG.ESP.Health,
    Callback = function(v) CFG.ESP.Health = v end,
})
ESPSection:Toggle({
    Name = "Distance ESP", Default = CFG.ESP.Distance,
    Callback = function(v) CFG.ESP.Distance = v end,
})
ESPSection:Slider({
    Name = "Max ESP Distance", Min = 100, Max = 5000, Decimals = 0, Suffix = "m",
    Default = CFG.ESP.MaxDistance, Callback = function(v) CFG.ESP.MaxDistance = v end,
})

TeamESPSection:Toggle({
    Name = "Criminal ESP", Default = CFG.ESP.Teams.Criminals,
    Callback = function(v) CFG.ESP.Teams.Criminals = v end,
})
TeamESPSection:Toggle({
    Name = "Guard ESP", Default = CFG.ESP.Teams.Guards,
    Callback = function(v) CFG.ESP.Teams.Guards = v end,
})
TeamESPSection:Toggle({
    Name = "Prisoner ESP", Default = CFG.ESP.Teams.Inmates,
    Callback = function(v) CFG.ESP.Teams.Inmates = v end,
})

ExtraESPSection:Toggle({
    Name = "Skeleton ESP", Default = CFG.ESP.Skeleton,
    Callback = function(v) CFG.ESP.Skeleton = v end,
})
ExtraESPSection:Toggle({
    Name = "Tracers", Default = CFG.ESP.Tracer,
    Callback = function(v) CFG.ESP.Tracer = v end,
})
ExtraESPSection:Toggle({
    Name = "Weapon ESP", Default = CFG.ESP.Weapon,
    Callback = function(v) CFG.ESP.Weapon = v end,
})
ExtraESPSection:Toggle({
    Name = "Offscreen Arrows", Default = CFG.ESP.Arrows,
    Callback = function(v) CFG.ESP.Arrows = v end,
})

if DrawingAvailable then
    local ESP_BONES = {
        { "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
        { "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
        { "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
        { "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
        { "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
    }

    local espObjects = {}

    local function newEspFor()
        local obj = {}

        obj.box = Drawing.new("Square")
        obj.box.Thickness = 1
        obj.box.Filled = false
        obj.box.Visible = false

        obj.name = Drawing.new("Text")
        obj.name.Size = 14
        obj.name.Center = true
        obj.name.Outline = true
        obj.name.Visible = false

        obj.healthBg = Drawing.new("Square")
        obj.healthBg.Filled = true
        obj.healthBg.Color = Color3.new(0, 0, 0)
        obj.healthBg.Visible = false

        obj.healthFill = Drawing.new("Square")
        obj.healthFill.Filled = true
        obj.healthFill.Visible = false

        obj.distance = Drawing.new("Text")
        obj.distance.Size = 13
        obj.distance.Center = true
        obj.distance.Outline = true
        obj.distance.Visible = false

        obj.weapon = Drawing.new("Text")
        obj.weapon.Size = 13
        obj.weapon.Center = true
        obj.weapon.Outline = true
        obj.weapon.Visible = false

        obj.tracer = Drawing.new("Line")
        obj.tracer.Thickness = 1
        obj.tracer.Visible = false

        obj.skeleton = {}
        for i = 1, #ESP_BONES do
            local line = Drawing.new("Line")
            line.Thickness = 1
            line.Visible = false
            obj.skeleton[i] = line
        end

        obj.arrow = {}
        for i = 1, 3 do
            local line = Drawing.new("Line")
            line.Thickness = 2
            line.Visible = false
            obj.arrow[i] = line
        end

        obj.highlight = Instance.new("Highlight")
        obj.highlight.Name = "AurexaESP"
        obj.highlight.Enabled = false
        obj.highlight.FillTransparency = 0.7
        obj.highlight.OutlineTransparency = 0

        return obj
    end

    local function hideEsp(obj)
        obj.box.Visible = false
        obj.name.Visible = false
        obj.healthBg.Visible = false
        obj.healthFill.Visible = false
        obj.distance.Visible = false
        obj.weapon.Visible = false
        obj.tracer.Visible = false
        for _, line in obj.skeleton do line.Visible = false end
        for _, line in obj.arrow do line.Visible = false end
        obj.highlight.Enabled = false
        if obj.highlight.Parent then
            obj.highlight.Parent = nil
        end
    end

    local function destroyEsp(obj)
        for _, key in { "box", "name", "healthBg", "healthFill", "distance", "weapon", "tracer" } do
            pcall(function() obj[key]:Remove() end)
        end
        for _, line in obj.skeleton do pcall(function() line:Remove() end) end
        for _, line in obj.arrow do pcall(function() line:Remove() end) end
        pcall(function() obj.highlight:Destroy() end)
    end

    local function updateESP()
        if not CFG.ESP.Enabled then
            for _, obj in espObjects do
                hideEsp(obj)
            end
            return
        end

        local cam = Workspace.CurrentCamera
        local center = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5)
        local myRoot = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")

        for _, plr in Players:GetPlayers() do
            if plr ~= lp then
                local obj = espObjects[plr]
                if not obj then
                    obj = newEspFor()
                    espObjects[plr] = obj
                end

                local char = plr.Character
                local humanoid = char and char:FindFirstChildOfClass("Humanoid")
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local teamName = plr.Team and plr.Team.Name
                local teamAllowed = (not teamName) or (CFG.ESP.Teams[teamName] ~= false)

                local alive2 = char and humanoid and humanoid.Health > 0 and hrp and teamAllowed
                local distance = (alive2 and myRoot) and (hrp.Position - myRoot.Position).Magnitude or 0

                if not alive2 or distance > CFG.ESP.MaxDistance then
                    hideEsp(obj)
                    continue
                end

                local color = teamColorOf(plr)

                local okBox, modelCf, modelSize = pcall(function() return char:GetBoundingBox() end)
                if not okBox then
                    hideEsp(obj)
                    continue
                end

                local minX, minY, maxX, maxY, anyOnscreen = math.huge, math.huge, -math.huge, -math.huge, false
                for _, sx in { -1, 1 } do
                    for _, sy in { -1, 1 } do
                        for _, sz in { -1, 1 } do
                            local corner = modelCf:PointToWorldSpace(Vector3.new(modelSize.X / 2 * sx, modelSize.Y / 2 * sy, modelSize.Z / 2 * sz))
                            local sp = cam:WorldToViewportPoint(corner)
                            if sp.Z > 0 then
                                anyOnscreen = true
                                minX = math.min(minX, sp.X)
                                maxX = math.max(maxX, sp.X)
                                minY = math.min(minY, sp.Y)
                                maxY = math.max(maxY, sp.Y)
                            end
                        end
                    end
                end

                if not anyOnscreen then
                    hideEsp(obj)
                    if CFG.ESP.Arrows then
                        local toTarget = hrp.Position - cam.CFrame.Position
                        local relative = cam.CFrame:VectorToObjectSpace(toTarget)
                        local dir = Vector2.new(relative.X, -relative.Y)
                        if relative.Z > 0 then
                            dir = Vector2.new(-relative.X, -relative.Y)
                        end
                        dir = (dir.Magnitude > 0.001) and dir.Unit or Vector2.new(0, -1)

                        local edgeRadius = math.min(cam.ViewportSize.X, cam.ViewportSize.Y) / 2 - 40
                        local arrowCenter = center + dir * edgeRadius
                        local perp = Vector2.new(-dir.Y, dir.X)
                        local tip = arrowCenter + dir * 14
                        local left = arrowCenter - dir * 8 + perp * 8
                        local right = arrowCenter - dir * 8 - perp * 8

                        obj.arrow[1].Visible = true
                        obj.arrow[1].From = tip
                        obj.arrow[1].To = left
                        obj.arrow[1].Color = color
                        obj.arrow[2].Visible = true
                        obj.arrow[2].From = tip
                        obj.arrow[2].To = right
                        obj.arrow[2].Color = color
                        obj.arrow[3].Visible = true
                        obj.arrow[3].From = left
                        obj.arrow[3].To = right
                        obj.arrow[3].Color = color
                    end
                    continue
                end

                local boxPos = Vector2.new(minX, minY)
                local boxSize = Vector2.new(maxX - minX, maxY - minY)

                obj.box.Visible = CFG.ESP.Box
                if CFG.ESP.Box then
                    obj.box.Position = boxPos
                    obj.box.Size = boxSize
                    obj.box.Color = color
                end

                if CFG.ESP.Highlight then
                    obj.highlight.Parent = char
                    obj.highlight.Enabled = true
                    obj.highlight.FillColor = color
                    obj.highlight.OutlineColor = color
                else
                    obj.highlight.Enabled = false
                end

                obj.name.Visible = CFG.ESP.Name
                if CFG.ESP.Name then
                    obj.name.Position = Vector2.new(boxPos.X + boxSize.X / 2, boxPos.Y - 16)
                    obj.name.Text = plr.Name
                    obj.name.Color = color
                end

                if CFG.ESP.Health then
                    local pct = math.clamp(humanoid.Health / math.max(humanoid.MaxHealth, 1), 0, 1)
                    obj.healthBg.Visible = true
                    obj.healthBg.Position = Vector2.new(boxPos.X - 6, boxPos.Y)
                    obj.healthBg.Size = Vector2.new(3, boxSize.Y)
                    obj.healthFill.Visible = true
                    obj.healthFill.Position = Vector2.new(boxPos.X - 6, boxPos.Y + boxSize.Y * (1 - pct))
                    obj.healthFill.Size = Vector2.new(3, boxSize.Y * pct)
                    obj.healthFill.Color = Color3.fromRGB(255 * (1 - pct), 255 * pct, 0)
                else
                    obj.healthBg.Visible = false
                    obj.healthFill.Visible = false
                end

                obj.distance.Visible = CFG.ESP.Distance
                if CFG.ESP.Distance then
                    obj.distance.Position = Vector2.new(boxPos.X + boxSize.X / 2, boxPos.Y + boxSize.Y + 2)
                    obj.distance.Text = string.format("%.0fm", distance)
                    obj.distance.Color = color
                end

                if CFG.ESP.Weapon then
                    local tool = char:FindFirstChildOfClass("Tool")
                    obj.weapon.Visible = tool ~= nil
                    if tool then
                        obj.weapon.Position = Vector2.new(boxPos.X + boxSize.X / 2, boxPos.Y + boxSize.Y + 16)
                        obj.weapon.Text = tool.Name
                        obj.weapon.Color = color
                    end
                else
                    obj.weapon.Visible = false
                end

                obj.tracer.Visible = CFG.ESP.Tracer
                if CFG.ESP.Tracer then
                    obj.tracer.From = Vector2.new(center.X, cam.ViewportSize.Y)
                    obj.tracer.To = Vector2.new(boxPos.X + boxSize.X / 2, boxPos.Y + boxSize.Y / 2)
                    obj.tracer.Color = color
                end

                if CFG.ESP.Skeleton then
                    for i, bonePair in ESP_BONES do
                        local p1 = char:FindFirstChild(bonePair[1])
                        local p2 = char:FindFirstChild(bonePair[2])
                        local line = obj.skeleton[i]
                        if p1 and p2 then
                            local sp1 = cam:WorldToViewportPoint(p1.Position)
                            local sp2 = cam:WorldToViewportPoint(p2.Position)
                            if sp1.Z > 0 and sp2.Z > 0 then
                                line.Visible = true
                                line.From = Vector2.new(sp1.X, sp1.Y)
                                line.To = Vector2.new(sp2.X, sp2.Y)
                                line.Color = color
                            else
                                line.Visible = false
                            end
                        else
                            line.Visible = false
                        end
                    end
                else
                    for _, line in obj.skeleton do
                        line.Visible = false
                    end
                end

                for _, line in obj.arrow do
                    line.Visible = false
                end
            end
        end

        for plr, obj in espObjects do
            if not plr.Parent then
                destroyEsp(obj)
                espObjects[plr] = nil
            end
        end
    end

    ST.connect(RunService.RenderStepped, updateESP)

    ST.onCleanup(function()
        for _, obj in espObjects do
            destroyEsp(obj)
        end
        table.clear(espObjects)
    end)
else
    -- no Drawing API (most mobile executors): Instance-based ESP (highlight + name/health/distance tag)
    local tagObjs = {}

    local function newTag()
        local hl = Instance.new("Highlight")
        hl.Name = "AurexaESP"
        hl.FillTransparency = 0.7
        hl.OutlineTransparency = 0
        hl.Enabled = false
        local bb = Instance.new("BillboardGui")
        bb.Name = "AurexaTag"
        bb.AlwaysOnTop = true
        bb.Size = UDim2.fromOffset(200, 40)
        bb.StudsOffset = Vector3.new(0, 2.6, 0)
        local tl = Instance.new("TextLabel")
        tl.BackgroundTransparency = 1
        tl.Size = UDim2.fromScale(1, 1)
        tl.Font = Enum.Font.GothamBold
        tl.TextSize = 13
        tl.TextStrokeTransparency = 0.4
        tl.Parent = bb
        return { hl = hl, bb = bb, tl = tl }
    end

    local function hideTag(o)
        o.hl.Enabled = false
        o.hl.Parent = nil
        o.bb.Parent = nil
    end

    local tagAccum = 0
    ST.connect(RunService.Heartbeat, function(dt)
        tagAccum += dt
        if tagAccum < 0.1 then return end
        tagAccum = 0
        local myRoot = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        for _, plr in Players:GetPlayers() do
            if plr ~= lp then
                local o = tagObjs[plr]
                if not o then
                    o = newTag()
                    tagObjs[plr] = o
                end
                local char = plr.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                local head = char and char:FindFirstChild("Head")
                local teamName = plr.Team and plr.Team.Name
                local teamOk = (not teamName) or (CFG.ESP.Teams[teamName] ~= false)
                local dist = (hrp and myRoot) and (hrp.Position - myRoot.Position).Magnitude or 0
                if not CFG.ESP.Enabled or not (hum and hum.Health > 0 and hrp and head and teamOk) or dist > CFG.ESP.MaxDistance then
                    hideTag(o)
                else
                    local color = teamColorOf(plr)
                    if CFG.ESP.Highlight then
                        o.hl.Parent = char
                        o.hl.FillColor = color
                        o.hl.OutlineColor = color
                        o.hl.Enabled = true
                    else
                        o.hl.Enabled = false
                    end
                    local bits = {}
                    if CFG.ESP.Name then bits[#bits + 1] = plr.Name end
                    if CFG.ESP.Health then bits[#bits + 1] = math.floor(hum.Health) .. "hp" end
                    if CFG.ESP.Distance then bits[#bits + 1] = math.floor(dist) .. "m" end
                    if CFG.ESP.Weapon then
                        local tool = char:FindFirstChildOfClass("Tool")
                        if tool then bits[#bits + 1] = tool.Name end
                    end
                    if #bits > 0 then
                        o.tl.Text = table.concat(bits, " | ")
                        o.tl.TextColor3 = color
                        o.bb.Adornee = head
                        o.bb.Parent = head
                    else
                        o.bb.Parent = nil
                    end
                end
            end
        end
        for plr, o in tagObjs do
            if not plr.Parent then
                pcall(function() o.hl:Destroy() end)
                pcall(function() o.bb:Destroy() end)
                tagObjs[plr] = nil
            end
        end
    end)

    ST.onCleanup(function()
        for _, o in tagObjs do
            pcall(function() o.hl:Destroy() end)
            pcall(function() o.bb:Destroy() end)
        end
        table.clear(tagObjs)
    end)
end
Window:Category("Other")

local MiscTab = Window:Tab({ Name = "Miscellaneous", Icon = "gear" })
local MiscSection = MiscTab:Section({ Name = "Miscellaneous", Icon = "gear", Side = 1 })

local VirtualUser = game:GetService("VirtualUser")
lp.Idled:Connect(function()
    if CFG.Misc.AntiAFK then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end)

local function hookRespawn(char)
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    humanoid.Died:Connect(function()
        if CFG.Misc.AutoRespawn then
            task.wait(2)
            pcall(function() lp:LoadCharacter() end)
        end
    end)
end
if lp.Character then hookRespawn(lp.Character) end
lp.CharacterAdded:Connect(hookRespawn)

pcall(function()
    game:BindToClose(function()
        if CFG.Misc.AutoRejoin then
            pcall(function()
                TeleportService:Teleport(game.PlaceId, lp)
            end)
        end
    end)
end)

local function serverHop()
    local HttpService = game:GetService("HttpService")
    pcall(function()
        local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
        local raw = game:HttpGet(url)
        local data = HttpService:JSONDecode(raw)
        local candidates = {}
        if data and data.data then
            for _, server in data.data do
                if server.id ~= game.JobId and server.playing < server.maxPlayers then
                    table.insert(candidates, server.id)
                end
            end
        end
        if #candidates > 0 then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, candidates[math.random(1, #candidates)], lp)
        else
            TeleportService:Teleport(game.PlaceId, lp)
        end
    end)
end

MiscSection:Toggle({
    Name = "Anti-AFK", Default = CFG.Misc.AntiAFK,
    Callback = function(v) CFG.Misc.AntiAFK = v end,
})
MiscSection:Toggle({
    Name = "Auto Respawn", Default = CFG.Misc.AutoRespawn,
    Callback = function(v) CFG.Misc.AutoRespawn = v end,
})
MiscSection:Toggle({
    Name = "Auto Rejoin", Default = CFG.Misc.AutoRejoin,
    Callback = function(v) CFG.Misc.AutoRejoin = v end,
})
MiscSection:Divider()
MiscSection:Button({
    Name = "Server Hop", Callback = serverHop,
})
MiscSection:Button({
    Name = "Copy Job/Server ID",
    Callback = function()
        if type(setclipboard) == "function" then
            setclipboard(game.JobId)
            Window:Notify({ Text = "Job/Server ID copied", Duration = 2 })
        else
            Window:Notify({ Text = "setclipboard isn't available here", Duration = 2 })
        end
    end,
})

local PrisonTab = Window:Tab({ Name = "Prison", Icon = "bomb" })
local TeleSection = PrisonTab:Section({ Name = "Teleportation", Icon = "bomb", Side = 1 })

local WAYPOINT_NAMES = { "Armory", "Prison Yard", "Criminal Base", "Guard Room", "Custom 1", "Custom 2" }

local function teleportByName(name)
    local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    local lowered = name:lower()
    for _, inst in Workspace:GetDescendants() do
        if (inst:IsA("BasePart") or inst:IsA("Model")) and inst.Name:lower():find(lowered, 1, true) then
            local pos
            if inst:IsA("Model") then
                local ok, cf = pcall(function() return inst:GetPivot() end)
                pos = ok and cf.Position or nil
            else
                pos = inst.Position
            end
            if pos then
                hrp.CFrame = CFrame.new(pos + Vector3.new(0, 5, 0))
                return true
            end
        end
    end
    return false
end

local function teleportToWaypoint(name)
    local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local saved = CFG.Prison.Waypoints[name]
    if saved then
        hrp.CFrame = CFrame.new(saved.X, saved.Y + 2, saved.Z)
        return
    end

    if teleportByName(name) then
        return
    end

    Window:Notify({ Text = "No saved spot for '" .. name .. "' yet — walk there and press Set Current Location", Duration = 4 })
end

local function setWaypoint(name)
    local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    CFG.Prison.Waypoints[name] = { X = hrp.Position.X, Y = hrp.Position.Y, Z = hrp.Position.Z }
    Window:Notify({ Text = "Saved current position as '" .. name .. "'", Duration = 2 })
end

TeleSection:Dropdown({
    Name = "Location", Options = WAYPOINT_NAMES, Default = CFG.Prison.SelectedWaypoint,
    Callback = function(v) CFG.Prison.SelectedWaypoint = v end,
})
TeleSection:Button({
    Name = "Teleport", Callback = function() teleportToWaypoint(CFG.Prison.SelectedWaypoint) end,
})
TeleSection:Button({
    Name = "Set Current Location", Callback = function() setWaypoint(CFG.Prison.SelectedWaypoint) end,
})
TeleSection:Button({
    Name = "Clear Saved Location",
    Callback = function()
        CFG.Prison.Waypoints[CFG.Prison.SelectedWaypoint] = nil
        Window:Notify({ Text = "Cleared '" .. CFG.Prison.SelectedWaypoint .. "'", Duration = 2 })
    end,
})
Window:Category("Settings")

local SettingsTab = Window:Tab({ Name = "Settings", Icon = "gear" })

Window:BuildSettings(SettingsTab)

if IsMobile then
    pcall(function()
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

            local button = Instance.new("TextButton")
            button.Name = "\0"
            button.Size = UDim2.fromOffset(75, 50)
            button.Position = savedPosition or UDim2.fromOffset(20, math.max(viewport().Y - 70, 0))
            button.BackgroundColor3 = Color3.fromRGB(25, 25, 29)
            button.BorderSizePixel = 0
            button.AutoButtonColor = false
            button.Text = ""
            button.Parent = gui

            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 10)
            corner.Parent = button

            local stroke = Instance.new("UIStroke")
            stroke.Color = Color3.fromRGB(23, 23, 29)
            stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            stroke.Parent = button

            local label = Instance.new("TextLabel")
            label.Name = "\0"
            label.Size = UDim2.fromScale(1, 1)
            label.BackgroundTransparency = 1
            label.BorderSizePixel = 0
            label.Text = "toggle ui"
            label.TextColor3 = Color3.fromRGB(245, 245, 245)
            label.TextSize = 14
            label.Font = Enum.Font.GothamMedium
            label.ZIndex = 2
            label.Parent = button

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
            Default = true,
            Callback = function(v)
                if v then createButton() else destroyButton() end
            end,
        })
        MobileSec:Button({ Name = "Reset Position", Callback = function()
            savedPosition = nil
            if gui then createButton() end
        end })

        createButton()

        ST.onCleanup(destroyButton)
    end)
end

return Window
