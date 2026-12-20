local g = getinfo or debug.getinfo
local d = false
local h = {}

local x, y

setthreadidentity(2)

for i, v in getgc(true) do
    if typeof(v) == "table" then
        local a = rawget(v, "Detected")
        local b = rawget(v, "Kill")

        if typeof(a) == "function" and not x then
            x = a

            local o; o = hookfunction(x, function(c, f, n)
                if c ~= "_" then
                    if d then

                    end
                end

                return true
            end)

            table.insert(h, x)
        end

        if rawget(v, "Variables") and rawget(v, "Process") and typeof(b) == "function" and not y then
            y = b
            local o; o = hookfunction(y, function(f)
                if d then

                end
            end)

            table.insert(h, y)
        end
    end
end

local o; o = hookfunction(getrenv().debug.info, newcclosure(function(...)
    local a, f = ...

    if x and a == x then
        if d then

        end

        return coroutine.yield(coroutine.running())
    end

    return o(...)
end))

setthreadidentity(7)

local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local IsMobile = UIS.TouchEnabled and not UIS.KeyboardEnabled
local WindowSize = IsMobile and UDim2.new(0, 520, 0, 350) or UDim2.new(0, 750, 0, 550)

local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/cwrnage/wreregwefwefwefwe/refs/heads/main/rgerfewfwefwe.lua"))();
local ui = {
    window = nil,
    tabs = {}
}

local window = library:New({
    Title = "Aurexa Hub",
    Size = WindowSize,
    Icon = "rbxassetid://87751981012813",
    LogoRGB = Color3.fromRGB(255, 40, 40)
})

local flags = library.Flags

pcall(function()
    local Sidebar = library.Holder.Inline.Sidebar
    local Logo = Sidebar.Logo
    Logo.Size = UDim2.fromOffset(40, 40)
    Logo.Position = UDim2.new(0.5, 0, 0, 26)
    local Brand = Instance.new("TextLabel")
    Brand.Name = "BrandText"
    Brand.BackgroundTransparency = 1
    Brand.Position = UDim2.fromOffset(0, 6)
    Brand.Size = UDim2.new(1, 0, 0, 18)
    Brand.Text = "Aurexa Hub"
    Brand.TextColor3 = Color3.fromRGB(255, 255, 255)
    Brand.Font = Enum.Font.GothamBold
    Brand.TextSize = 14
    Brand.ZIndex = 53
    Brand.Parent = Sidebar
end)

task.spawn(function()
    local Players = game:GetService("Players")
    local lp = Players.LocalPlayer
    local okSb, Sidebar = pcall(function() return library.Holder.Inline.Sidebar end)
    if not okSb or not Sidebar then return end
    local card = Sidebar:WaitForChild("PlayerCard", 15)
    local frame = card and card:WaitForChild("AvatarFrame", 5)
    local img = frame and frame:WaitForChild("Avatar", 5)
    if not img then return end
    local url = "rbxthumb://type=AvatarHeadShot&id=" .. lp.UserId .. "&w=150&h=150"
    img.Image = url
    for _ = 1, 8 do
        local ok, content, ready = pcall(Players.GetUserThumbnailAsync, Players, lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
        if ok and content and content ~= "" then
            img.Image = content
            if ready then return end
        end
        task.wait(1.5)
    end
    img.Image = url
end)

window:Seperator({Name = "legit"});

ui.tabs["combat"] = window:Page({
    Name = "Legitbot",
    Icon = "http://www.roblox.com/asset/?id=6031094670"
})

window:Seperator({Name = "blatant"});

ui.tabs["rage"] = window:Page({
    Name = "Rage",
    Icon = "http://www.roblox.com/asset/?id=6023426921"
})

window:Seperator({Name = "visual"});

ui.tabs["visuals"] = window:Page({Name = "Visuals", Icon = "http://www.roblox.com/asset/?id=6034684930"});
ui.tabs["world"] = window:Page({Name = "World", Icon = "http://www.roblox.com/asset/?id=6034684930"});

window:Seperator({Name = "3"});

ui.tabs["config"] = window:Page({
    Name = "Settings",
    Icon = "http://www.roblox.com/asset/?id=6031280882"
})

local Library = library
local Window = window
Library.Flags = flags
if not Library.Notification then
    Library.Notification = function(_, text, duration)

    end
end
if not Library.ChangeAccent then Library.ChangeAccent = function() end end
if not Library.Update then Library.Update = function() end end

local ConfigRegistry = {}
local ConfigValues = {}
local ConfigExclude = {}

local function track(section)
    local proxy = {}
    for _, kind in ipairs({"Toggle", "Textbox", "List", "Colorpicker"}) do
        proxy[kind] = function(_, opts)
            local flag = opts.Flag
            local callback = opts.Callback
            local tracked = flag and not ConfigExclude[flag]
            if tracked then
                ConfigValues[flag] = opts.Default
                opts.Callback = function(v)
                    ConfigValues[flag] = v
                    if callback then return callback(v) end
                end
            end
            local element = section[kind](section, opts)
            if tracked then
                ConfigRegistry[flag] = {kind = kind, callback = callback, element = element}
            end
            return element
        end
    end
    return proxy
end

setfpscap(1000)

cuo = true
zony = true
tuff = true
dahood = true
vear = true

function LPH_NO_VIRTUALIZE(f) return f end

startTime = os.clock()
repeat wait() until game:IsLoaded()

LocalPlayer = game:GetService("Players").LocalPlayer

Players = game:GetService("Players")
RunService = game:GetService("RunService")
UserInputService = game:GetService("UserInputService")
Camera = workspace.CurrentCamera
Mouse = LocalPlayer:GetMouse()
TweenService = game:GetService("TweenService")
MarketplaceService = game:GetService("MarketplaceService")
CoreGui = game:GetService("CoreGui")

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    Camera = workspace.CurrentCamera
end)

Workspace = workspace

function GetMousePos()
    return UserInputService:GetMouseLocation()
end

function HiddenParent()
    return (gethui and gethui()) or game:GetService("CoreGui")
end

Stream = {On = false, Entries = {}}

function Stream.Hidden()
    if gethui then
        local ok, h = pcall(gethui)
        if ok and h then return h end
    end
    return CoreGui
end

function Stream.HasDrawing()
    local ok, res = pcall(function() return Drawing ~= nil and Drawing.new ~= nil end)
    return ok and res == true
end

function Stream.Protect(gui)
    pcall(function()
        if protectgui then protectgui(gui)
        elseif protect_gui then protect_gui(gui)
        elseif syn and syn.protect_gui then syn.protect_gui(gui) end
    end)
end

function Stream.Track(gui, home)
    Stream.Entries[#Stream.Entries + 1] = {Gui = gui, Home = home or CoreGui}
    if Stream.On then
        Stream.Protect(gui)
        pcall(function() gui.Parent = Stream.Hidden() end)
    end
    return gui
end

function Stream.Register(gui, home)
    home = home or CoreGui
    pcall(function() gui.Parent = Stream.On and Stream.Hidden() or home end)
    return Stream.Track(gui, home)
end

function Stream.Apply(on)
    Stream.On = on and true or false
    local keep = {}
    for _, e in ipairs(Stream.Entries) do
        local g = e.Gui
        if g and g.Parent then
            keep[#keep + 1] = e
            if Stream.On then Stream.Protect(g) end
            pcall(function() g.Parent = Stream.On and Stream.Hidden() or e.Home end)
        end
    end
    Stream.Entries = keep
end

PartOptions = {"Head", "Torso", "Right Arm", "Left Arm", "Right Leg", "Left Leg", "Toes", "Dick", "Closest Part"}

VW = {}

VW.SilentAim = {
    Enabled = false,
    Prediction = 0.132,
    Method = 'Raycast',
    Accuracy = 100,
    ShowFOV = false,
    FOVSize = 150,
    FOVType = 'Circle',
    FOVPosition = 'Center',
    WallCheck = false,
    TeamCheck = false,
    TargetPlayer = nil,
    AimPart = nil,
    AimPosition = nil,
    KOCheck = false,
    HitPartPriority = {"Head","UpperTorso","LowerTorso","HumanoidRootPart","LeftUpperArm","RightUpperArm","LeftLowerArm","RightLowerArm","LeftHand","RightHand","LeftUpperLeg","RightUpperLeg","LeftLowerLeg","RightLowerLeg","LeftFoot","RightFoot"},
    ShiftLockFOVBoost = 1.2,
    HitPart = "Root",
    HitboxClamp = true,
    AntiAimViewer = false,
    FOVRadius = 100,
    Resolver = false,
    UndergroundThreshold = -50,
    ResolverMode = "Standard",
    AntiCurve = false,
    CurveThreshold = 15,
    UseVerticalPred = false,
    HorizontalPred = 0.132,
    VerticalPred = 0.132,
    UseFireServer = false,
    UseRaycast = false,
    TargetAim = false,
    TargetAimMethod = "FireServer",
    AimType = "Raycast",
    TargetAimType = "FireServer",
    PelletSpread = false,
    CurrentPred = 0.132,
    TargetAimPrediction = 0.132,
    TargetAimAutoPrediction = false,
    TargetAimAPMODE = "Sets Based",
    DeathCheck = false,
    AutoPrediction = false,
    APMODE = "Sets Based",
    HighlightTarget = false,
    HighlightColor = Color3.fromRGB(255, 0, 0),
    BodyPartHumanization = false,
    HumanizationInterval = 3,
    LastHumanization = 0,
    MinRayLength = 50,
    CameraSlack = 20,
    Offsets = {
        Jump = 0,
        Fall = 0,
        Enabled = false
    }
}
VW.Ragebot = {
    Enabled = false,
    AimPart = "Head",
    Prediction = 0.132,
    Accuracy = 100,
    Method = "FireServer",
    Locked = false,
    TargetPlayer = nil,
    TargetPart = nil,
    ResolvedPosition = nil,
}

VW.TargetStrafe = {
    Enabled = false,
    Speed = 5,
    Distance = 10,
    Height = 5,
    Type = "Orbit",
    Connection = nil,
    Angle = 0,
    Dir = 1,
    Phase = 0,
    ArcCenter = nil,
    LastTarget = nil,
    LastGood = nil,
    Smoothed = nil,
    SpikeTime = 0,
    NextRoll = 0,
    RadiusMul = 1,
    RadiusCur = 1,
    SpeedMul = 1,
    RayParams = nil,
    RayChars = nil,
    RayMine = nil,
    LastApply = nil,
}

VW.Desync = {
    Enabled = false,
    Mode = 'Smart Mix',
    RandomAmount = 20,
    TargetPosition = nil,
    RealPosition = nil,
    ActiveMode = 'Smart Mix',
    State = {
        Timer = 0,
        PhaseTimer = 0,
        Phase = 'Decoy',
        Decoy = Vector3.new(0, 0, 0),
        DecoyVel = Vector3.new(0, 0, 0),
    },
    Indicator = {
        Enabled = false,
        Spin = false,
        Size = 55,
        Color = Color3.fromRGB(255, 255, 255),
        Rotation = 0,
        Gui = nil,
        Root = nil,
        Image = nil,
        Label = nil,
        Connection = nil,
    },
}

desync_setback = nil

VW.AimAssist = {
    Enabled = false,
    AimPart = "Head",
    OffsetX = 0,
    OffsetY = 0,
    LockIcon = nil,
    LockGui = nil
}

VW.CamlockTarget = nil
VW.CamlockTargetPart = nil
VW.LockStartTime = 0
VW.LastValidLockTime = 0
VW.IsLocked = false

VW.AimAssistSettings = {
    Prediction = 0.05, Smoothness = 0.25, WallCheck = false, TeamCheck = false,
    AcquireFOV = 60, MaintainFOV = 120, MaxLockDistance = 500, LockTimeout = 3,
    EasingStyle = "Sine", EasingDirection = "Out", UseEasing = false,
    DynamicSmoothness = false, MinSmoothness = 0.15, MaxSmoothness = 0.35,
    AutoAir = false, AirDelay = 0.1, LastJumpTime = 0, IsJumping = false,
}

Highlight = Instance.new("Highlight")
Highlight.FillColor = Color3.fromRGB(255, 0, 0)
Highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
Highlight.FillTransparency = 0.4
Highlight.OutlineTransparency = 0
Highlight.Parent = CoreGui
Highlight.Enabled = false

VW.SilentAimHighlight = Instance.new("Highlight")
VW.SilentAimHighlight.FillColor = Color3.fromRGB(255, 0, 0)
VW.SilentAimHighlight.OutlineColor = Color3.fromRGB(255, 0, 0)
VW.SilentAimHighlight.FillTransparency = 0.4
VW.SilentAimHighlight.OutlineTransparency = 0
VW.SilentAimHighlight.Parent = CoreGui
VW.SilentAimHighlight.Enabled = false

function IsPlayerValid(player)
    if not player or player == LocalPlayer then return false end
    local character = player.Character
    if not character then return false end
    local humanoid = character:FindFirstChildOfClass('Humanoid')
    local root = character:FindFirstChild('HumanoidRootPart')
    if not humanoid or not root then return false end
    if humanoid.Health <= 0 then return false end
    return true
end

function IsSameTeam(player)
    if not player then return true end
    local myTeam = LocalPlayer.Team
    local theirTeam = player.Team
    if not myTeam or not theirTeam then return false end
    return myTeam == theirTeam
end

function GetFOVCenter()
    if VW.SilentAim.FOVPosition == 'Mouse' then
        return GetMousePos()
    else
        return Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    end
end

function GetClosestPlayerToCenter()
    local fovCenter = GetFOVCenter()
    local mousePos = GetMousePos()
    local closestDist = VW.SilentAim.FOVSize
    local closestMouseDist = math.huge
    local closestPlayer = nil
    local closestPart = nil

    for _, player in ipairs(Players:GetPlayers()) do
        if IsPlayerValid(player) and not (VW.SilentAim.TeamCheck and IsSameTeam(player))
            and not (VW.SilentAim.KOCheck and IsPlayerDownedOrDead(player)) then
            local character = player.Character
            local head = character:FindFirstChild('Head')
            if head then
                local pos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local distToFov = (Vector2.new(pos.X, pos.Y) - fovCenter).Magnitude
                    if distToFov < closestDist then
                        if not VW.SilentAim.WallCheck or IsVisible(head) then
                            local distToMouse = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                            if distToMouse < closestMouseDist then
                                closestMouseDist = distToMouse
                                closestDist = distToFov
                                closestPlayer = player
                                closestPart = head
                            end
                        end
                    end
                end
            end
        end
    end

    return closestPlayer, closestPart
end

function GetBestAimPart(character, hitPart)
    if not character then return nil end
    local part = character:FindFirstChild(hitPart or 'HumanoidRootPart')
    if part then return part end

    local priority = {
        'Head', 'UpperTorso', 'HumanoidRootPart', 'LowerTorso',
        'LeftUpperArm', 'RightUpperArm', 'LeftLowerArm', 'RightLowerArm',
        'LeftHand', 'RightHand', 'LeftUpperLeg', 'RightUpperLeg',
        'LeftLowerLeg', 'RightLowerLeg', 'LeftFoot', 'RightFoot'
    }

    for _, partName in ipairs(priority) do
        local p = character:FindFirstChild(partName)
        if p then
            return p
        end
    end
    return character:FindFirstChild('HumanoidRootPart') or character:FindFirstChild('Head')
end

function SmoothLerp(current, target, smoothness, deltaTime)
    if smoothness >= 1 then return target end
    local alpha = 1 - math.pow(1 - math.clamp(smoothness, 0.01, 0.5), deltaTime * 60)
    return current:Lerp(target, alpha)
end

FOVGui = Instance.new("ScreenGui")
FOVGui.Name = "FOVGui"
FOVGui.ResetOnSpawn = false
FOVGui.IgnoreGuiInset = true
Stream.Register(FOVGui, HiddenParent())

FOVCircle = Instance.new("Frame")
FOVCircle.Name = "FOV"
FOVCircle.Size = UDim2.fromOffset(300, 300)
FOVCircle.Position = UDim2.fromScale(0.5, 0.5)
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.BackgroundTransparency = 1
FOVCircle.BorderSizePixel = 0
FOVCircle.Visible = false
FOVCircle.Parent = FOVGui

FOVCircleCorner = Instance.new("UICorner")
FOVCircleCorner.CornerRadius = UDim.new(1, 0)
FOVCircleCorner.Parent = FOVCircle

FOVCircleStroke = Instance.new("UIStroke")
FOVCircleStroke.Color = Color3.fromRGB(255, 255, 255)
FOVCircleStroke.Thickness = 1
FOVCircleStroke.Parent = FOVCircle

local fovLastD, fovLastX, fovLastY
local function FOVStep()
    if not VW.SilentAim.ShowFOV then
        if FOVCircle.Visible then FOVCircle.Visible = false end
        return
    end
    local vis = not (Stream.On and Stream.HasDrawing())
    if FOVCircle.Visible ~= vis then FOVCircle.Visible = vis end
    if not vis then return end
    local Diameter = VW.SilentAim.FOVSize * 2
    local Center = GetFOVCenter()
    if Diameter ~= fovLastD then
        fovLastD = Diameter
        FOVCircle.Size = UDim2.fromOffset(Diameter, Diameter)
    end
    if Center.X ~= fovLastX or Center.Y ~= fovLastY then
        fovLastX, fovLastY = Center.X, Center.Y
        FOVCircle.Position = UDim2.fromOffset(Center.X, Center.Y)
    end
end
RunService.RenderStepped:Connect(function() pcall(FOVStep) end)

CachedTarget = nil
CachedPart = nil
ResolvedPosition = nil
TargetPlayer = nil

WalkspeedEnabled = false
WalkspeedValue = 250
WalkspeedConnection = nil
JumppowerEnabled = false
JumppowerValue = 130
JumppowerConnection = nil

Vector2_new = Vector2.new
Vector3_new = Vector3.new
math_deg = math.deg
math_acos = math.acos
math_clamp = math.clamp
math_sqrt = math.sqrt
math_sin = math.sin
math_abs = math.abs
math_random = math.random
math_min = math.min
math_max = math.max
math_huge = math.huge
tick_fn = tick
ipairs_fn = ipairs
pairs_fn = pairs
type_fn = type
next_fn = next
tonumber_fn = tonumber
tostring_fn = tostring
table_insert = table.insert
table_concat = table.concat
table_find = table.find
CFrame_new = CFrame.new
RaycastParams_new = RaycastParams.new
Enum_RaycastFilterType_Blacklist = Enum.RaycastFilterType.Blacklist
Enum_MouseBehavior_LockCenter = Enum.MouseBehavior.LockCenter
Enum_HumanoidStateType_Dead = Enum.HumanoidStateType.Dead
Enum_HumanoidStateType_Ragdoll = Enum.HumanoidStateType.Ragdoll
Enum_HumanoidStateType_Physics = Enum.HumanoidStateType.Physics
Enum_HumanoidStateType_FallingDown = Enum.HumanoidStateType.FallingDown
Enum_HumanoidStateType_PlatformStanding = Enum.HumanoidStateType.PlatformStanding
Enum_UserInputType_MouseButton1 = Enum.UserInputType.MouseButton1
Enum_UserInputType_Touch = Enum.UserInputType.Touch
Enum_KeyCode_End = Enum.KeyCode.End

AllPlayers = Players:GetPlayers()
Players.PlayerAdded:Connect(LPH_NO_VIRTUALIZE(function(p)
    AllPlayers[#AllPlayers + 1] = p
end))
Players.PlayerRemoving:Connect(LPH_NO_VIRTUALIZE(function(p)
    for i = #AllPlayers, 1, -1 do
        if AllPlayers[i] == p then
            table.remove(AllPlayers, i)
            break
        end
    end
end))

getgenv().hit = {
    detection = true,
    logs = true,
    notify_duration = 1,
    sound_enabled = false,
    sound_id = "Neverlose",
    sound_volume = 0.5
}

HitSoundId = {
    Bameware = "rbxassetid://3124331820",
    Neverlose = "rbxassetid://6534948092",
    Bell = "rbxassetid://6534947240",
    Bubble = "rbxassetid://6534947588",
    Pick = "rbxassetid://1347140027",
    Pop = "rbxassetid://198598793",
    Rust = "rbxassetid://1255040462",
    Sans = "rbxassetid://3188795283",
    Fart = "rbxassetid://130833677",
    Big = "rbxassetid://5332005053",
    Vine = "rbxassetid://5332680810",
    Bruh = "rbxassetid://4578740568",
    Skeet = "rbxassetid://5633695679",
    Fatality = "rbxassetid://6534947869",
    Bonk = "rbxassetid://5766898159",
    Minecraft = "rbxassetid://4018616850"
}

hitSoundsNames = {"Bameware", "Neverlose", "Bubble", "Pick", "Pop", "Rust", "Sans", "Fart", "Big", "Vine", "Bruh", "Skeet", "Fatality", "Bonk", "Minecraft"}

getgenv().vw_impact = {
    Enabled = false,
    Color = Color3.fromRGB(255, 58, 58),
    Style = "Nova",
    Duration = 2,
}

VWImpact = {
    Cache = {},
    FX = {},
}

local function Seq(points)
    local keys = {}
    local lastT = -1
    for _, p in ipairs(points) do
        local t = p[1]
        if t <= lastT then t = lastT + 0.001 end
        if t > 1 then t = 1 end
        lastT = t
        keys[#keys + 1] = NumberSequenceKeypoint.new(t, p[2], p[3] or 0)
    end
    return NumberSequence.new(keys)
end

function VWImpact.SetupFX()
    local fxFolder = Instance.new("Folder")
    fxFolder.Name = "VWFX"
    fxFolder.Parent = workspace

    local function makeAttachment(name)
        local att = Instance.new("Attachment")
        att.Name = name
        return att
    end

    local function makeEmitter(props)
        local em = Instance.new("ParticleEmitter")
        for k, v in pairs(props) do
            pcall(function() em[k] = v end)
        end
        return em
    end

    local blackRedBlack = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0,0,0)), ColorSequenceKeypoint.new(.495, Color3.fromRGB(255,58,58)), ColorSequenceKeypoint.new(1, Color3.new(0,0,0))})
    local novaSize = Seq({{0, 1}, {1, 10}, {1, 1}})
    local novaTransparency = Seq({{0, 0}, {0, .1}, {.534, .25}, {1, .5}, {1, 0}})

    local novaAtt = makeAttachment("Nova")
    makeEmitter({
        Name = "Burst",
        Acceleration = Vector3.new(0, 0, 1),
        Color = blackRedBlack,
        Lifetime = NumberRange.new(.5, .5),
        LightEmission = 1,
        LockedToPart = true,
        Rate = 1,
        Rotation = NumberRange.new(0, 360),
        Size = novaSize,
        Speed = NumberRange.new(0, 0),
        Texture = "rbxassetid://1084991215",
        Transparency = novaTransparency,
        ZOffset = 1,
    }).Parent = novaAtt
    makeEmitter({
        Name = "Burst2",
        Acceleration = Vector3.new(0, 0, 1),
        Color = blackRedBlack,
        Lifetime = NumberRange.new(.5, .5),
        LightEmission = 1,
        LockedToPart = true,
        Rate = 1,
        Rotation = NumberRange.new(0, 360),
        Size = novaSize,
        Speed = NumberRange.new(0, 0),
        Texture = "rbxassetid://1084991215",
        Transparency = novaTransparency,
        ZOffset = 1,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
    }).Parent = novaAtt
    VWImpact.FX["Nova"] = novaAtt

    local glowTransparency = Seq({{0, 1}, {.142, .618}, {1, 1}})

    local cresAtt = makeAttachment("Crescent")
    makeEmitter({
        Name = "Glow", Lifetime = NumberRange.new(.16, .16),
        Transparency = glowTransparency,
        Color = ColorSequence.new(Color3.fromRGB(91, 177, 252)),
        Speed = NumberRange.new(0, 0), Brightness = 5,
        Size = NumberSequence.new(9.19, 16.5),
        Enabled = false, ZOffset = -0.057, Rate = 50,
        Texture = "rbxassetid://8708637750",
    }).Parent = cresAtt
    makeEmitter({
        Name = "Gradient", Lifetime = NumberRange.new(.3, .3),
        Transparency = Seq({{0, 1}, {.15, .3}, {1, 1}}),
        Color = ColorSequence.new(Color3.fromRGB(115, 201, 255)),
        Speed = NumberRange.new(0, 0), Brightness = 6,
        Size = NumberSequence.new(0, 11.63),
        Enabled = false, ZOffset = .919, Rate = 50,
        Texture = "rbxassetid://8196169974",
    }).Parent = cresAtt
    makeEmitter({
        Name = "Shard", Lifetime = NumberRange.new(.19, .7),
        SpreadAngle = Vector2.new(-90, 90),
        Color = ColorSequence.new(Color3.fromRGB(108, 184, 255)),
        Drag = 10, VelocitySpread = -90,
        Squash = Seq({{0, 1}, {.571, .413}, {1, -.938}}),
        Speed = NumberRange.new(97.75, 147), Brightness = 4,
        Size = Seq({{0, 0}, {.285, 1.24, .153}, {1, 0}}),
        Enabled = false, Acceleration = Vector3.new(0, -56.96, 0),
        ZOffset = .571, Rate = 50, Texture = "rbxassetid://8030734851",
        Rotation = NumberRange.new(90, 90), Orientation = Enum.ParticleOrientation.VelocityParallel,
    }).Parent = cresAtt
    VWImpact.FX["Crescent Slash"] = cresAtt

    local coreTransparency = Seq({{0, 1}, {.107, .194}, {.776, .881}, {1, 1}})
    local function coreEmitter()
        return makeEmitter({
            Name = "Core", Lifetime = NumberRange.new(.4, .7),
            FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
            SpreadAngle = Vector2.new(360, -360), LockedToPart = true,
            Transparency = coreTransparency,
            LightEmission = 1, Color = ColorSequence.new(Color3.fromRGB(173, 82, 252)),
            Drag = 1, VelocitySpread = 360, Speed = NumberRange.new(.004, .004),
            Brightness = 2.1, Size = NumberSequence.new(6.97, 9.92),
            Enabled = false, ZOffset = .478, Rate = 50,
            Texture = "rbxassetid://9484012464", RotSpeed = NumberRange.new(-150, -150),
            FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
            Rotation = NumberRange.new(50, 50), Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        })
    end
    local function purpleGlow()
        return makeEmitter({
            Name = "Glow", Lifetime = NumberRange.new(.16, .16),
            Transparency = glowTransparency,
            Color = ColorSequence.new(Color3.fromRGB(173, 82, 252)),
            Speed = NumberRange.new(0, 0), Brightness = 5,
            Size = NumberSequence.new(9.19, 16.5),
            Enabled = false, ZOffset = -0.057, Rate = 50,
            Texture = "rbxassetid://8708637750",
        })
    end
    local bladeTransparency = Seq({{0, 1}, {.193, 0}, {.779, 0}, {1, 1}})
    local bladeSize = Seq({{0, 0}, {.399, 8.8, 2.28}, {1, 11.48, 1.86}})
    local function bladeEmitter(color)
        return makeEmitter({
            Name = "Blade", Lifetime = NumberRange.new(.19, .38),
            SpreadAngle = Vector2.new(-360, 360),
            Transparency = bladeTransparency,
            LightEmission = 10,
            Color = color,
            VelocitySpread = -360, Speed = NumberRange.new(.083, .083),
            Brightness = 4, Size = bladeSize,
            Enabled = false, ZOffset = .454, Rate = 50,
            Texture = "rbxassetid://12509373457", RotSpeed = NumberRange.new(800, 1000),
            Rotation = NumberRange.new(-360, 360), Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        })
    end

    local cosAtt = makeAttachment("Cosmic")
    purpleGlow().Parent = cosAtt
    coreEmitter().Parent = cosAtt
    VWImpact.FX["Cosmic Explosion"] = cosAtt

    local slashAtt = makeAttachment("Slash")
    bladeEmitter(ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(160, 96, 255)), ColorSequenceKeypoint.new(.316, Color3.fromRGB(160, 96, 255)), ColorSequenceKeypoint.new(.515, Color3.fromRGB(154, 82, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 96, 255))})).Parent = slashAtt
    VWImpact.FX["Slash"] = slashAtt

    local atomAtt = makeAttachment("Atomic")
    bladeEmitter(ColorSequence.new(Color3.fromRGB(160, 96, 255))).Parent = atomAtt
    purpleGlow().Parent = atomAtt
    coreEmitter().Parent = atomAtt
    VWImpact.FX["Atomic Slash"] = atomAtt

    local auraAtt = makeAttachment("Aura")
    local auraSize = Seq({{0, 0}, {.195, .819}, {1, 0}})
    makeEmitter({
        Name = "Wave1", Acceleration = Vector3.new(0, 10, 0),
        Brightness = 10, Color = ColorSequence.new(Color3.new(0, 1, .333), Color3.new(0, 0, 1)),
        Drag = 3, Enabled = false, Lifetime = NumberRange.new(.3, 10),
        LightEmission = 1, Rate = 50, RotSpeed = NumberRange.new(-150, 150),
        Rotation = NumberRange.new(-360, 360),
        Size = auraSize,
        Speed = NumberRange.new(4.5, 34.5), SpreadAngle = Vector2.new(360, 360),
        Texture = "rbxassetid://16171528032",
    }).Parent = auraAtt
    makeEmitter({
        Name = "Wave2", Acceleration = Vector3.new(0, 10, 0),
        Brightness = 10, Color = ColorSequence.new(Color3.new(0, 1, .404), Color3.new(.125, 0, 1)),
        Drag = 3, Enabled = false, Lifetime = NumberRange.new(.3, 10),
        LightEmission = 1, Rate = 50, RotSpeed = NumberRange.new(-150, 150),
        Rotation = NumberRange.new(-360, 360),
        Size = auraSize,
        Speed = NumberRange.new(4.5, 34.5), SpreadAngle = Vector2.new(360, 360),
        Texture = "rbxassetid://16171528032",
    }).Parent = auraAtt
    VWImpact.FX["AuraBurst"] = auraAtt

    local thunderAtt = makeAttachment("Thunder")
    makeEmitter({
        Name = "Bolt", Brightness = 3,
        Color = ColorSequence.new(Color3.new(0, .525, .78), Color3.new(1, 0, 1)),
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid8x8,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Lifetime = NumberRange.new(1, 3), LightEmission = 1,
        Orientation = Enum.ParticleOrientation.FacingCameraWorldUp,
        Rate = 5, Size = Seq({{0, 19}, {1, 0}}),
        Speed = NumberRange.new(0, 0), SpreadAngle = Vector2.new(-360, 360),
        Texture = "rbxassetid://10547286472",
        Transparency = Seq({{0, 0}, {.25, 1}, {1, 1}}),
    }).Parent = thunderAtt
    makeEmitter({
        Name = "Spark",
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 255)),
            ColorSequenceKeypoint.new(.34, Color3.fromRGB(0, 0, 255)),
            ColorSequenceKeypoint.new(.67, Color3.fromRGB(0, 0, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 139)),
        }),
        Drag = 5, Lifetime = NumberRange.new(.4, .4), LightEmission = .5,
        Rate = 5, RotSpeed = NumberRange.new(200, 250), Rotation = NumberRange.new(-360, 360),
        Size = Seq({{0, 7}, {1, 0}}),
        Speed = NumberRange.new(0, 0), Texture = "http://www.roblox.com/asset/?id=467188845",
        Transparency = Seq({{0, .431}, {.3, .044}, {.875, 0}, {1, 0}}),
        ZOffset = 1,
    }).Parent = thunderAtt
    VWImpact.FX["Thunder"] = thunderAtt

    local coomAtt = makeAttachment("Coom")
    makeEmitter({
        Name = "Foam", LightInfluence = .5, Lifetime = NumberRange.new(1, 1),
        SpreadAngle = Vector2.new(360, -360), VelocitySpread = 360,
        Squash = NumberSequence.new(1), Speed = NumberRange.new(20, 20),
        Brightness = 2.5, Size = Seq({{0, 0}, {.102, .651, .651}, {.649, 1.42, .413}, {1, 0}}),
        Enabled = false, Acceleration = Vector3.new(0, -66.04, 0),
        Rate = 100, Texture = "rbxassetid://8297030850",
        Rotation = NumberRange.new(-90, -90), Orientation = Enum.ParticleOrientation.VelocityParallel,
    }).Parent = coomAtt
    VWImpact.FX["Coom"] = coomAtt
end

function VWImpact.Render(char, color)
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local fxType = getgenv().vw_impact.Style
    local template = VWImpact.FX[fxType]
    if not template then return end

    local clone = template:Clone()
    clone.Parent = hrp

    for _, em in pairs(clone:GetChildren()) do
        if em:IsA("ParticleEmitter") then
            em.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(0,0,0)),
                ColorSequenceKeypoint.new(.495, color or getgenv().vw_impact.Color),
                ColorSequenceKeypoint.new(1, Color3.new(0,0,0))
            })
            em:Emit()
        end
    end

    task.delay(getgenv().vw_impact.Duration, function()
        if clone then clone:Destroy() end
    end)
end

local fxOk, fxErr = pcall(VWImpact.SetupFX)
if not fxOk then  end

last_health_hit = {}

last_shot_time = 0
damage_window = 0.3

HitUI = {}

VW.HitTracker = {
    LastHealth = nil,
    CurrentTarget = nil,
    DamageDetected = false,
}

VW.HitTracker.LastShot = 0
VW.HitTracker.Holding = false
VW.HitTracker.ShotTarget = nil
VW.HitTracker.Health = setmetatable({}, {__mode = "k"})
VW.HitTracker.Hooked = setmetatable({}, {__mode = "k"})

function VW.HitTracker.GetTarget()
    local target = nil
    if VW.SilentAim.TargetAim and TargetPlayer and TargetPlayer.Player then
        target = TargetPlayer.Player
    elseif VW.RageSilentAim.Enabled and VW.RageSilentAim.Locked and VW.RageSilentAim.TargetPlayer then
        target = VW.RageSilentAim.TargetPlayer
    elseif VW.Ragebot.Enabled and VW.Ragebot.Locked and VW.Ragebot.TargetPlayer then
        target = VW.Ragebot.TargetPlayer
    elseif VW.SilentAim.Enabled and VW.SilentAim.TargetPlayer then
        target = VW.SilentAim.TargetPlayer
    elseif VW.AimAssist.Enabled and VW.CamlockTarget then
        target = VW.CamlockTarget
    end
    return target
end

function VW.HitTracker.Snapshot()
    local HT = VW.HitTracker
    for _, player in ipairs_fn(AllPlayers) do
        if player ~= LocalPlayer then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then HT.Health[hum] = hum.Health end
        end
    end
end

function VW.HitTracker.MarkShot()
    local HT = VW.HitTracker
    if not HT.Active then HT.Snapshot() end
    HT.Active = true
    HT.LastShot = os.clock()
    local t = HT.GetTarget()
    if t then HT.ShotTarget = t end
end

local function HT_HookTool(tool)
    local HT = VW.HitTracker
    if not tool:IsA("Tool") or HT.Hooked[tool] then return end
    HT.Hooked[tool] = true
    tool.Activated:Connect(function() HT.Holding = true; HT.MarkShot() end)
    tool.Deactivated:Connect(function() HT.Holding = false; HT.LastShot = os.clock() end)
    tool.Unequipped:Connect(function() HT.Holding = false end)
end

local function HT_HookCharacter(char)
    for _, v in ipairs(char:GetChildren()) do HT_HookTool(v) end
    char.ChildAdded:Connect(HT_HookTool)
end
if LocalPlayer.Character then HT_HookCharacter(LocalPlayer.Character) end
local function HT_HookBackpack()
    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
    if not bp then return end
    for _, v in ipairs(bp:GetChildren()) do HT_HookTool(v) end
    bp.ChildAdded:Connect(HT_HookTool)
end
LocalPlayer.CharacterAdded:Connect(function(c)
    VW.HitTracker.Holding = false
    HT_HookCharacter(c)
    task.defer(HT_HookBackpack)
end)
HT_HookBackpack()

function VW.HitTracker.Update()
    local HT = VW.HitTracker
    local now = os.clock()
    if HT.Holding then
        HT.LastShot = now
        local t = HT.GetTarget()
        if t then HT.ShotTarget = t end
    end
    local window = 0.3 + (LocalPlayer:GetNetworkPing() * 2)
    local shotOk = (now - HT.LastShot) <= window
    HT.Active = shotOk
    if not shotOk then return end
    local target = HT.ShotTarget

    for _, player in ipairs_fn(AllPlayers) do
        if player ~= LocalPlayer then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                local old = HT.Health[hum]
                local cur = hum.Health
                HT.Health[hum] = cur
                if old and cur < old and shotOk and target and player == target then
                    if getgenv().hit.logs then

                    end
                    if getgenv().hit.sound_enabled and HitSoundId[getgenv().hit.sound_id] then
                        local sound = Instance.new("Sound")
                        sound.SoundId = HitSoundId[getgenv().hit.sound_id]
                        sound.Volume = getgenv().hit.sound_volume
                        sound.Parent = workspace
                        sound:Play()
                        game:GetService("Debris"):AddItem(sound, 2)
                    end
                    if getgenv().vw_impact.Enabled then
                        pcall(function() VWImpact.Render(char, getgenv().vw_impact.Color) end)
                    end
                    if getgenv().hit.logs then
                        Library:Notification("Hit: " .. player.Name .. " | HP: " .. math.floor(cur), getgenv().hit.notify_duration)
                    end
                    HT.LastShot = 0
                end
            end
        end
    end
end

RunService.PostSimulation:Connect(LPH_NO_VIRTUALIZE(function()
    if not getgenv().hit.detection then return end
    VW.HitTracker.Update()
end))

function IsShiftLockActive()
    return UserInputService.MouseBehavior == Enum_MouseBehavior_LockCenter
end

function IsPlayerDownedOrDead(player)
    local character = player.Character
    if not character then return true end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root then return true end
    if humanoid.Health <= 0 then return true end
    if character:FindFirstChild("Downed") or humanoid:FindFirstChild("Downed") then return true end
    local state = humanoid:GetState()
    if state == Enum_HumanoidStateType_Dead or state == Enum_HumanoidStateType_Ragdoll or state == Enum_HumanoidStateType_Physics or state == Enum_HumanoidStateType_FallingDown or state == Enum_HumanoidStateType_PlatformStanding then return true end
    if humanoid.PlatformStand then return true end
    if root.Position.Y < workspace.Terrain.MaxExtents.Min.Y + 12 or root.Position.Y < -5 then return true end
    if (character:FindFirstChild("BodyPosition") or character:FindFirstChild("BodyGyro")) and root.Velocity.Magnitude < 8 then return true end
    return false
end

local VisParams = RaycastParams.new()
VisParams.FilterType = Enum.RaycastFilterType.Blacklist
VisParams.IgnoreWater = true
local VisT = setmetatable({}, {__mode = "k"})
local VisR = setmetatable({}, {__mode = "k"})
function IsVisible(part)
    if not part then return false end
    local now = os.clock()
    local t = VisT[part]
    if t and now - t < 0.016 then return VisR[part] end
    local origin = Camera.CFrame.Position
    VisParams.FilterDescendantsInstances = {LocalPlayer.Character, part.Parent}
    local result = workspace:Raycast(origin, part.Position - origin, VisParams)
    local vis = not result
    VisT[part] = now
    VisR[part] = vis
    return vis
end

function IsOnSameTeam(player)
    if not player.Team or not LocalPlayer.Team then return false end
    return player.Team == LocalPlayer.Team
end

function GetDistanceToPlayer(player)
    if not player.Character then return math_huge end
    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local theirRoot = player.Character:FindFirstChild("HumanoidRootPart")
    if not myRoot or not theirRoot then return math_huge end
    return (myRoot.Position - theirRoot.Position).Magnitude
end

function IsValidTarget(player)
    if not player or player == LocalPlayer then return false end
    if not player.Character then return false end
    local character = player.Character
    local head = character:FindFirstChild("Head")
    local root = character:FindFirstChild("HumanoidRootPart")
    if not head or not root then return false end
    if VW.SilentAim.KOCheck and IsPlayerDownedOrDead(player) then return false end
    if VW.SilentAim.TeamCheck and IsOnSameTeam(player) then return false end
    if VW.SilentAim.WallCheck then
        if not IsVisible(head) then return false end
    end
    return true
end

function IsValidRageTarget(player)
    return IsValidTarget(player)
end

function GetClosestToCenter()
    local center = Vector2_new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    local effectiveRadius = VW.SilentAim.FOVSize
    if IsShiftLockActive() then
        effectiveRadius = effectiveRadius * VW.SilentAim.ShiftLockFOVBoost
    end
    local closestDist = effectiveRadius
    local targetPlayer = nil
    for _, player in ipairs_fn(AllPlayers) do
        if IsValidTarget(player) then
            local head = player.Character:FindFirstChild("Head")
            local headPos, onScreen = Camera:WorldToViewportPoint(head.Position)
            if onScreen then
                local dist = (Vector2_new(headPos.X, headPos.Y) - center).Magnitude
                if dist < closestDist then
                    closestDist = dist
                    targetPlayer = player
                end
            end
        end
    end
    return targetPlayer
end

function GetRagebotClosestToCenter()
    local center = Vector2_new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    local closestDist = VW.SilentAim.FOVSize
    local targetPlayer = nil
    for _, player in ipairs_fn(AllPlayers) do
        if IsValidRageTarget(player) then
            local head = player.Character:FindFirstChild("Head")
            local headPos, onScreen = Camera:WorldToViewportPoint(head.Position)
            if onScreen then
                local dist = (Vector2_new(headPos.X, headPos.Y) - center).Magnitude
                if dist < closestDist then
                    closestDist = dist
                    targetPlayer = player
                end
            end
        end
    end
    return targetPlayer
end

PredictionData = {
    lastPosition = nil,
    lastTick = 0,
    resolverVelocity = Vector3_new(0, 0, 0),
}

function ResolveVelocity(character, part)
    local mode = VW.SilentAim.ResolverMode
    local velocity = Vector3_new(0, 0, 0)
    if mode == "Standard" then
        if part then velocity = part.AssemblyLinearVelocity end
    elseif mode == "Recalculate" then
        local currentTick = tick_fn()
        local currentPos = character.HumanoidRootPart and character.HumanoidRootPart.Position
        if currentPos and PredictionData.lastPosition then
            local delta = currentTick - PredictionData.lastTick
            if delta > 0 then
                velocity = (currentPos - PredictionData.lastPosition) / delta
            end
        end
        PredictionData.lastPosition = currentPos
        PredictionData.lastTick = currentTick
    elseif mode == "MoveDirection" then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then velocity = humanoid.MoveDirection * humanoid.WalkSpeed end
    elseif mode == "LookVector" then
        local root = character:FindFirstChild("HumanoidRootPart")
        if root then velocity = root.CFrame.LookVector * VW.SilentAim.Prediction * 15 end
    end
    PredictionData.resolverVelocity = velocity
    return velocity
end

function DetectCurve(character)
    if not VW.SilentAim.AntiCurve then return false end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return false end
    local velocity = root.AssemblyLinearVelocity
    local speed = velocity.Magnitude
    local yChange = math_abs(velocity.Y)
    return yChange > VW.SilentAim.CurveThreshold and speed > 10
end

local function GetResolvedPosition(character, part, customPrediction)
    if not part then return nil end
    local velocity = ResolveVelocity(character, part)
    local pos = part.Position
    local pred = customPrediction or VW.SilentAim.Prediction

    if VW.SilentAim.Offsets.Enabled then
        local root = character:FindFirstChild("HumanoidRootPart")
        if root then
            local velY = root.AssemblyLinearVelocity.Y
            if velY > 5 then
                pos = pos + Vector3_new(0, VW.SilentAim.Offsets.Jump, 0)
            elseif velY < -5 then
                pos = pos + Vector3_new(0, VW.SilentAim.Offsets.Fall, 0)
            end
        end
    end

    if VW.SilentAim.UseVerticalPred then
        return Vector3_new(
            pos.X + (velocity.X * (customPrediction or VW.SilentAim.HorizontalPred)),
            pos.Y + (velocity.Y * (customPrediction or VW.SilentAim.VerticalPred)),
            pos.Z + (velocity.Z * (customPrediction or VW.SilentAim.HorizontalPred))
        )
    else
        return pos + (velocity * pred)
    end
end

local PartMap = {
    ["Head"] = "Head", ["Torso"] = "UpperTorso", ["Right Arm"] = "RightUpperArm",
    ["Left Arm"] = "LeftUpperArm", ["Right Leg"] = "RightUpperLeg", ["Left Leg"] = "LeftUpperLeg",
    ["Toes"] = "LeftFoot", ["Dick"] = "HumanoidRootPart", ["Closest Part"] = "Closest"
}

local function ClosestVisiblePart(character, referencePoint)
    local bestPart = nil
    local minDist = math_huge
    for _, part in ipairs_fn(character:GetChildren()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
            if onScreen and IsVisible(part) then
                local dist = (Vector2_new(screenPos.X, screenPos.Y) - referencePoint).Magnitude
                if dist < minDist then
                    minDist = dist
                    bestPart = part
                end
            end
        end
    end
    return bestPart or character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
end

function GetSilentAimPart(character)
    if not character then return nil end
    local targetPartName = PartMap[VW.SilentAim.AimPart] or VW.SilentAim.AimPart

    if targetPartName == "Closest" then
        return ClosestVisiblePart(character, Vector2_new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2))
    end

    if VW.SilentAim.BodyPartHumanization and VW.SilentAim.AimPart ~= "Closest Part" then
        local currentTime = tick_fn()
        if currentTime - VW.SilentAim.LastHumanization >= VW.SilentAim.HumanizationInterval then
            VW.SilentAim.LastHumanization = currentTime
            local humanizationParts = {"Head", "Torso", "Right Arm", "Left Arm", "Right Leg", "Left Leg"}
            VW.SilentAim.AimPart = humanizationParts[math_random(1, #humanizationParts)]
        end
    end

    local part = character:FindFirstChild(targetPartName)
    if part and part:IsA("BasePart") and IsVisible(part) then return part end
    for _, partName in ipairs_fn(VW.SilentAim.HitPartPriority) do
        local fallbackPart = character:FindFirstChild(partName)
        if fallbackPart and fallbackPart:IsA("BasePart") and IsVisible(fallbackPart) then return fallbackPart end
    end
    return character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
end

function GetRagebotPart(character)
    if not character then return nil end
    local targetPartName = PartMap[VW.Ragebot.AimPart] or VW.Ragebot.AimPart

    if targetPartName == "Closest" then
        return ClosestVisiblePart(character, GetMousePos())
    end

    local part = character:FindFirstChild(targetPartName)
    if part and part:IsA("BasePart") and IsVisible(part) then return part end
    for _, partName in ipairs_fn(VW.SilentAim.HitPartPriority) do
        local fallbackPart = character:FindFirstChild(partName)
        if fallbackPart and fallbackPart:IsA("BasePart") and IsVisible(fallbackPart) then return fallbackPart end
    end
    return character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
end

function GetAimAssistPart(character)
    if not character then return nil end
    local partMap = {
        ["Head"] = "Head", ["Torso"] = "UpperTorso", ["Right Arm"] = "RightUpperArm",
        ["Left Arm"] = "LeftUpperArm", ["Right Leg"] = "RightUpperLeg", ["Left Leg"] = "LeftUpperLeg",
        ["Toes"] = "LeftFoot", ["Dick"] = "HumanoidRootPart"
    }
    local targetPartName = partMap[VW.AimAssist.AimPart] or VW.AimAssist.AimPart
    local part = character:FindFirstChild(targetPartName)
    if part and part:IsA("BasePart") then return part end
    return character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
end

LockButtons = {}
LockButtonConnections = {}

function CleanupLockButton(name)
    local btn = LockButtons[name]
    if not btn then return end

    if btn.connections then
        for _, conn in ipairs(btn.connections) do
            if conn then
                pcall(function() conn:Disconnect() end)
            end
        end
    end

    if btn.gui and btn.gui.Parent then
        pcall(function() btn.gui:Destroy() end)
    end

    LockButtons[name] = nil
end

function CreateLockButton(name, position, onClick)
    CleanupLockButton(name)

    local gui = Instance.new("ScreenGui")
    gui.Name = name .. "_LB_" .. tostring(math.random(100000, 999999))
    Stream.Register(gui)
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 999999

    local frame = Instance.new("Frame")
    frame.Name = "Frame"
    frame.Parent = gui
    frame.Size = UDim2.new(0, 80, 0, 80)
    frame.Position = position
    frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    frame.BackgroundTransparency = 0.5
    frame.BorderSizePixel = 0
    frame.Active = false

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = frame

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Thickness = 2
    stroke.Parent = frame

    local image = Instance.new("ImageLabel")
    image.Name = "Icon"
    image.Parent = frame
    image.Size = UDim2.new(0, 60, 0, 60)
    image.Position = UDim2.new(0.5, -30, 0.5, -30)
    image.BackgroundTransparency = 1
    image.Image = "rbxassetid://112305316108408"
    image.ImageColor3 = Color3.fromRGB(255, 255, 255)

    local clickBtn = Instance.new("TextButton")
    clickBtn.Name = "Click"
    clickBtn.Parent = frame
    clickBtn.Size = UDim2.new(1, 0, 1, 0)
    clickBtn.BackgroundTransparency = 1
    clickBtn.Text = ""
    clickBtn.ZIndex = 10
    clickBtn.Selectable = false
    clickBtn.AutoButtonColor = false
    clickBtn.Modal = false
    image.Active = false

    local dragState = {}
    dragState.isDragging = false
    dragState.dragStartPos = nil
    dragState.frameStartPos = nil
    dragState.lastClick = 0

    local connections = {}

    local function lbInputBegan(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        dragState.isDragging = true
        dragState.dragStartPos = input.Position
        dragState.frameStartPos = frame.Position
    end

    local function lbInputChanged(input)
        if not dragState.isDragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end
        local delta = input.Position - dragState.dragStartPos
        frame.Position = UDim2.new(
            dragState.frameStartPos.X.Scale, dragState.frameStartPos.X.Offset + delta.X,
            dragState.frameStartPos.Y.Scale, dragState.frameStartPos.Y.Offset + delta.Y
        )
    end

    local function lbInputEnded(input)
        if input.UserInputType ~= Enum_UserInputType_MouseButton1 and input.UserInputType ~= Enum_UserInputType_Touch then
            return
        end

        local wasDragging = dragState.isDragging
        dragState.isDragging = false

        if not wasDragging then return end

        local dragDist = 0
        if dragState.dragStartPos then
            local d = input.Position - dragState.dragStartPos
            dragDist = math_sqrt(d.X * d.X + d.Y * d.Y)
        end

        if dragDist < 15 then
            local now = tick_fn()
            if now - dragState.lastClick >= 0.2 then
                dragState.lastClick = now

                local tw1 = TweenService:Create(frame, TweenInfo.new(0.05), {Size = UDim2.new(0, 75, 0, 75)})
                tw1:Play()
                tw1.Completed:Wait()
                TweenService:Create(frame, TweenInfo.new(0.05), {Size = UDim2.new(0, 80, 0, 80)}):Play()

                pcall(onClick)
                pcall(function() game:GetService("GuiService").SelectedObject = nil end)
            end
        end
    end

    local function lbMouseEnter()
        TweenService:Create(frame, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(30, 30, 30)}):Play()
    end

    local function lbMouseLeave()
        TweenService:Create(frame, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(0, 0, 0)}):Play()
    end

    table.insert(connections, clickBtn.InputBegan:Connect(lbInputBegan))
    table.insert(connections, clickBtn.InputChanged:Connect(lbInputChanged))
    table.insert(connections, clickBtn.InputEnded:Connect(lbInputEnded))
    table.insert(connections, frame.MouseEnter:Connect(lbMouseEnter))
    table.insert(connections, frame.MouseLeave:Connect(lbMouseLeave))

    LockButtons[name] = {
        gui = gui,
        frame = frame,
        image = image,
        connections = connections
    }

    return LockButtons[name]
end

function UpdateLockIcon(name, isLocked)
    local btn = LockButtons[name]
    if not btn or not btn.image then return end
    if name == "RageSilentAim" or name == "AimAssist" then
        if isLocked then
            btn.image.Image = "rbxassetid://74008192086426"
        else
            btn.image.Image = "rbxassetid://121985415800493"
        end
    else
        if isLocked then
            btn.image.Image = "rbxassetid://133008043001387"
        else
            btn.image.Image = "rbxassetid://112305316108408"
        end
    end
end

function CreateRagebotLock()
    CleanupLockButton("Ragebot")
    CreateLockButton("Ragebot", UDim2.new(0.5, -40, 0.5, -40), function()
        VW.Ragebot.Locked = not VW.Ragebot.Locked
        if VW.Ragebot.Locked then
            if VW.Ragebot.TargetPlayer then
                Library:Notification("Locked on: " .. VW.Ragebot.TargetPlayer.Name, 2)
            else
                Library:Notification("Ragebot: LOCKED", 2)
            end
        else
            if VW.Ragebot.TargetPlayer then
                Library:Notification("Unlocked: " .. VW.Ragebot.TargetPlayer.Name, 2)
            else
                Library:Notification("Ragebot: UNLOCKED", 2)
            end
            VW.Ragebot.TargetPlayer = nil
            VW.Ragebot.TargetPart = nil
            VW.Ragebot.ResolvedPosition = nil
        end
        UpdateLockIcon("Ragebot", VW.Ragebot.Locked)
    end)
    UpdateLockIcon("Ragebot", VW.Ragebot.Locked)
end

function DestroyRagebotLock()
    CleanupLockButton("Ragebot")
end

function ReleaseTargetAim(msg)
    TargetPlayer = nil
    if FrostTA then FrostTA.Release() end
    if msg then Library:Notification(msg, 2) end
end

function CreateRageSilentAimLock()
    CleanupLockButton("RageSilentAim")
    CreateLockButton("RageSilentAim", UDim2.new(0.5, 120, 0.5, -40), function()
        VW.RageSilentAim.Locked = not (VW.RageSilentAim.Locked or false)
        if VW.RageSilentAim.Locked then
            VW.RageSilentAim.NotifiedUnlocked = false
            Library:Notification("Locked | Silent Aim - Acquiring Target...", 2)

        else
            local unlockedTarget = VW.RageSilentAim.TargetPlayer
            VW.RageSilentAim.TargetPlayer = nil
            VW.RageSilentAim.AimPart = nil
            VW.RageSilentAim.AimPosition = nil
            VW.RageSilentAimHighlight.Enabled = false
            VW.RageSilentAimChams.Enabled = false
            VW.RageSilentAim.NotifiedLocked = false
            if unlockedTarget then
                Library:Notification("Unlocked: " .. unlockedTarget.Name .. " | Silent Aim", 2)

            else
                Library:Notification("Unlocked | Silent Aim", 2)

            end
        end
        UpdateLockIcon("RageSilentAim", VW.RageSilentAim.Locked)
    end)
    UpdateLockIcon("RageSilentAim", VW.RageSilentAim.Locked or false)
end

function DestroyRageSilentAimLock()
    CleanupLockButton("RageSilentAim")
end

function UpdateDesyncIndicator(dt)
    local D = VW.Desync
    local ind = D.Indicator
    local root = ind.Root
    if not root or not root.Parent then return end

    local pos = D.TargetPosition
    if not (D.Enabled and ind.Enabled and pos) then
        root.Visible = false
        return
    end

    local cam = Camera
    local vp = cam.ViewportSize
    local sp, onScreen = cam:WorldToViewportPoint(pos)
    if sp.X ~= sp.X or sp.Y ~= sp.Y then
        root.Visible = false
        return
    end

    local size = ind.Size
    local x = math_clamp(sp.X, -1e7, 1e7)
    local y = math_clamp(sp.Y, -1e7, 1e7)
    local pad = size / 2 + 8
    local pinned = false

    if not onScreen or x < pad or y < pad or x > vp.X - pad or y > vp.Y - pad then
        local cx, cy = vp.X / 2, vp.Y / 2
        local dx, dy = x - cx, y - cy
        if sp.Z < 0 then dx, dy = -dx, -dy end
        local mag = math_sqrt(dx * dx + dy * dy)
        if mag < 1 then dx, dy, mag = 0, -1, 1 end
        dx, dy = dx / mag, dy / mag
        local sx = (cx - pad) / math_max(math_abs(dx), 1e-4)
        local sy = (cy - pad) / math_max(math_abs(dy), 1e-4)
        local s = math_min(sx, sy)
        x, y = cx + dx * s, cy + dy * s
        pinned = true
    end

    root.Size = UDim2.fromOffset(size, size)
    root.Position = UDim2.fromOffset(x, y)
    root.Visible = true

    local img = ind.Image
    img.ImageColor3 = ind.Color
    img.ImageTransparency = pinned and 0.35 or 0
    if ind.Spin then
        ind.Rotation = (ind.Rotation + 360 * (dt or 0.016)) % 360
        img.Rotation = ind.Rotation
    else
        ind.Rotation = 0
        img.Rotation = 0
    end

    local lbl = ind.Label
    lbl.TextColor3 = ind.Color
    local dist = D.RealPosition and (pos - D.RealPosition).Magnitude or 0
    local distText
    if dist >= 100000 then
        distText = 'far'
    elseif dist >= 1000 then
        distText = string.format('%.1fk', dist / 1000)
    else
        distText = string.format('%d', math.floor(dist))
    end
    lbl.Text = tostring(D.ActiveMode) .. ' - ' .. distText
end

function SetupDesyncVisuals()
    if not desync_setback or not desync_setback.Parent then
        desync_setback = Instance.new('Part')
        desync_setback.Name = 'DesyncSetback'
        desync_setback.Size = Vector3_new(2, 2, 1)
        desync_setback.CanCollide = false
        desync_setback.Anchored = true
        desync_setback.Transparency = 1
        desync_setback.CFrame = CFrame_new(0, -2000, 0)
        desync_setback.Parent = workspace
    end

    local ind = VW.Desync.Indicator
    if ind.Gui and ind.Gui.Parent then return end

    local gui = Instance.new('ScreenGui')
    gui.Name = 'AurexaDesyncIndicator'
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 999997
    Stream.Register(gui)

    local root = Instance.new('Frame')
    root.Name = 'Root'
    root.AnchorPoint = Vector2_new(0.5, 0.5)
    root.BackgroundTransparency = 1
    root.Size = UDim2.fromOffset(ind.Size, ind.Size)
    root.Visible = false
    root.Parent = gui

    local img = Instance.new('ImageLabel')
    img.Name = 'Indicator'
    img.AnchorPoint = Vector2_new(0.5, 0.5)
    img.Position = UDim2.fromScale(0.5, 0.5)
    img.Size = UDim2.fromScale(1, 1)
    img.BackgroundTransparency = 1
    img.Image = 'rbxassetid://17446642923'
    img.ImageColor3 = ind.Color
    img.Parent = root

    local lbl = Instance.new('TextLabel')
    lbl.Name = 'Info'
    lbl.AnchorPoint = Vector2_new(0.5, 0)
    lbl.Position = UDim2.new(0.5, 0, 1, 2)
    lbl.Size = UDim2.fromOffset(140, 14)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextColor3 = ind.Color
    lbl.TextStrokeTransparency = 0.5
    lbl.Text = ''
    lbl.Parent = root

    ind.Gui, ind.Root, ind.Image, ind.Label = gui, root, img, lbl

    if ind.Connection then ind.Connection:Disconnect() end
    ind.Connection = RunService.RenderStepped:Connect(UpdateDesyncIndicator)
end

function ResetDesyncCamera()
    if LocalPlayer.Character then
        Camera.CameraSubject = LocalPlayer.Character:FindFirstChild('Humanoid')
    end
end

function DestroyDesyncVisuals()
    local ind = VW.Desync.Indicator
    if ind.Connection then
        ind.Connection:Disconnect()
        ind.Connection = nil
    end
    if ind.Gui then ind.Gui:Destroy() end
    ind.Gui, ind.Root, ind.Image, ind.Label = nil, nil, nil, nil
    if desync_setback then
        desync_setback:Destroy()
        desync_setback = nil
    end
    VW.Desync.TargetPosition = nil
end

function SetDesyncEnabled(state)
    VW.Desync.Enabled = state
    if state then
        SetupDesyncVisuals()
        Library:Notification('Desync: ON', 2)
    else
        VW.Desync.TargetPosition = nil
        ResetDesyncCamera()
        if desync_setback then desync_setback.CFrame = CFrame_new(0, -2000, 0) end
        Library:Notification('Desync: OFF', 2)
    end
end

function NewDesyncDecoy()
    local D = VW.Desync
    local st = D.State
    local amount = math_max(D.RandomAmount, 6)
    local ang = math_random() * math.pi * 2
    local radius = amount * (0.55 + math_random() * 0.45)
    st.Decoy = Vector3_new(math.cos(ang) * radius, (math_random() - 0.5) * amount * 0.6, math.sin(ang) * radius)
    local tangent = ang + math.pi / 2
    st.DecoyVel = Vector3_new(math.cos(tangent), 0, math.sin(tangent)) * (30 + math_random() * 50)
    st.Timer = 0.07 + math_random() * 0.15
end

function ComputeDesync(mode, oldCFrame, dt)
    local D = VW.Desync
    local st = D.State
    local pos = oldCFrame.Position
    local rot = oldCFrame.Rotation

    if mode == 'Smart Mix' then
        st.PhaseTimer = st.PhaseTimer - dt
        if st.PhaseTimer <= 0 then
            local roll = math_random(1, 10)
            st.Phase = roll <= 4 and 'Decoy' or (roll <= 6 and 'Void' or (roll <= 8 and 'Underground' or 'Random'))
            st.PhaseTimer = 0.12 + math_random() * 0.28
        end
        mode = st.Phase
    end
    D.ActiveMode = mode

    local amount = math_max(1, math.floor(D.RandomAmount))
    local half = math.floor(amount / 2)

    if mode == 'Decoy' then
        st.Timer = st.Timer - dt
        if st.Timer <= 0 then NewDesyncDecoy() end
        return CFrame_new(pos + st.Decoy) * rot, st.DecoyVel
    elseif mode == 'Destroy Cheaters' then
        return CFrame_new(9e9, 1, 1) * rot
    elseif mode == 'Underground' then
        return CFrame_new(pos.X + (math_random() - 0.5) * 6, pos.Y - 12 - math_random() * 10, pos.Z + (math_random() - 0.5) * 6) * rot
    elseif mode == 'Void Spam' then
        if math_random(1, 2) == 1 then return oldCFrame end
        return CFrame_new(math_random(10000, 50000), math_random(10000, 50000), math_random(10000, 50000)) * rot
    elseif mode == 'Void' then

        return CFrame_new(pos + Vector3_new(math_random(-444444, 444444), math_random(1000, 444444), math_random(-444444, 444444))) * rot
    elseif mode == 'Random' then
        return CFrame_new(pos + Vector3_new(math_random(-amount, amount), math_random(-half, half), math_random(-amount, amount))) * rot
    end
    return oldCFrame
end

function StrafeGetTarget()
    if VW.Ragebot.Enabled and VW.Ragebot.Locked and VW.Ragebot.TargetPlayer and VW.Ragebot.TargetPlayer.Character then
        local plr = VW.Ragebot.TargetPlayer
        return plr, VW.Ragebot.TargetPart or plr.Character:FindFirstChild("HumanoidRootPart")
    elseif VW.RageSilentAim.Enabled and VW.RageSilentAim.Locked and VW.RageSilentAim.TargetPlayer and VW.RageSilentAim.TargetPlayer.Character then
        local plr = VW.RageSilentAim.TargetPlayer
        return plr, VW.RageSilentAim.AimPart or plr.Character:FindFirstChild("HumanoidRootPart")
    elseif VW.AimAssist.Enabled and VW.CamlockTarget and VW.CamlockTarget.Character then
        local plr = VW.CamlockTarget
        return plr, VW.CamlockTargetPart or GetAimAssistPart(plr.Character) or plr.Character:FindFirstChild("HumanoidRootPart")
    end
    return nil, nil
end

function StrafeRayParams(myChar, tChar)
    local S = VW.TargetStrafe
    if not S.RayParams then
        S.RayParams = RaycastParams.new()
        S.RayParams.FilterType = Enum.RaycastFilterType.Exclude
        S.RayParams.IgnoreWater = true
        S.RayParams.RespectCanCollide = true
    end
    if S.RayChars ~= tChar or S.RayMine ~= myChar then
        S.RayParams.FilterDescendantsInstances = {myChar, tChar}
        S.RayChars = tChar
        S.RayMine = myChar
    end
    return S.RayParams
end

function StartTargetStrafe()
    local S = VW.TargetStrafe
    if S.Connection then
        S.Connection:Disconnect()
        S.Connection = nil
    end

    S.Connection = RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function(dt)
        if not S.Enabled then return end

        local targetPlayer, targetPart = StrafeGetTarget()
        if not targetPlayer or not targetPart then
            S.LastTarget = nil
            return
        end

        local tChar = targetPlayer.Character
        if not tChar then return end
        local tRoot = tChar:FindFirstChild("HumanoidRootPart") or targetPart
        local tHum = tChar:FindFirstChildOfClass("Humanoid")
        if tHum and tHum.Health <= 0 then return end

        local myChar = LocalPlayer.Character
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
        if not myRoot or not myHum or myHum.Health <= 0 then return end

        dt = math_min(dt, 0.1)
        local now = tick_fn()
        local raw = tRoot.Position

        if S.LastTarget ~= targetPlayer then
            S.LastTarget = targetPlayer
            S.LastGood = raw
            S.Smoothed = raw
            S.SpikeTime = 0
            local rel = myRoot.Position - raw
            S.Angle = math_deg(math.atan2(rel.Z, rel.X)) % 360
            S.ArcCenter = S.Angle
            S.Phase = 0
            S.Dir = 1
            S.NextRoll = 0
            S.RadiusMul = 1
            S.RadiusCur = 1
            S.SpeedMul = 1
        end

        if (raw - S.LastGood).Magnitude > 40 then
            S.SpikeTime = S.SpikeTime + dt
            if S.SpikeTime > 0.35 then
                S.LastGood = raw
                S.Smoothed = raw
                S.SpikeTime = 0
            end
        else
            S.SpikeTime = 0
            S.LastGood = raw
        end

        local vel = tRoot.AssemblyLinearVelocity
        local flat = Vector3_new(vel.X, 0, vel.Z)
        if flat.Magnitude > 80 then flat = flat.Unit * 80 end
        local ping = 0
        pcall(function() ping = LocalPlayer:GetNetworkPing() end)
        local lead = math_clamp(ping + 0.03, 0.03, 0.2)
        S.Smoothed = S.Smoothed:Lerp(S.LastGood + flat * lead, math_clamp(dt * 20, 0, 1))
        local center = S.Smoothed

        local speedDeg = math_clamp(S.Speed, 0.1, 200) * 60
        local dist = S.Distance
        local height = S.Height
        local mode = S.Type
        local angle

        if mode == "Pendulum" then
            S.Phase = S.Phase + math.rad(speedDeg) * dt * 0.5
            angle = (S.ArcCenter or S.Angle) + math.sin(S.Phase) * 110
            S.Angle = angle % 360
        elseif mode == "Random" then
            if now >= S.NextRoll then
                S.NextRoll = now + 0.18 + math_random() * 0.45
                if math_random() < 0.55 then S.Dir = -S.Dir end
                S.SpeedMul = 0.6 + math_random() * 0.9
                S.RadiusMul = 0.7 + math_random() * 0.5
            end
            S.RadiusCur = S.RadiusCur + (S.RadiusMul - S.RadiusCur) * math_clamp(dt * 8, 0, 1)
            S.Angle = (S.Angle + S.Dir * speedDeg * S.SpeedMul * dt) % 360
            angle = S.Angle
            dist = dist * S.RadiusCur
        elseif mode == "Pulse" then
            S.Phase = S.Phase + dt * 3.2
            S.Angle = (S.Angle + S.Dir * speedDeg * dt) % 360
            angle = S.Angle
            dist = dist * (0.65 + 0.35 * (0.5 + 0.5 * math.sin(S.Phase)))
            height = height + math.sin(S.Phase * 0.5) * 1.5
        else
            S.Angle = (S.Angle + S.Dir * speedDeg * dt) % 360
            angle = S.Angle
        end

        local rad = math.rad(angle)
        local dir = Vector3_new(math.cos(rad), 0, math.sin(rad))
        local desired = center + dir * dist + Vector3_new(0, height, 0)

        local params = StrafeRayParams(myChar, tChar)
        local from = center + Vector3_new(0, math_max(height, 0) * 0.5, 0)
        local toDesired = desired - from
        if toDesired.Magnitude > 0.5 then
            local hit = workspace:Raycast(from, toDesired, params)
            if hit then
                desired = from + toDesired.Unit * math_max(hit.Distance - 1.5, 2)
            end
        end

        if height >= 0 then
            local floorHit = workspace:Raycast(desired + Vector3_new(0, 4, 0), Vector3_new(0, -120, 0), params)
            if floorHit and desired.Y < floorHit.Position.Y + 3.2 then
                desired = Vector3_new(desired.X, floorHit.Position.Y + 3.2, desired.Z)
            end
        end

        local lookAt = Vector3_new(center.X, desired.Y, center.Z)
        if (lookAt - desired).Magnitude < 0.1 then lookAt = desired + Vector3_new(0, 0, -1) end
        myRoot.CFrame = CFrame_new(desired, lookAt)
        myRoot.AssemblyLinearVelocity = Vector3_new(0, 0, 0)
        myRoot.AssemblyAngularVelocity = Vector3_new(0, 0, 0)
        S.LastApply = os.clock()
    end))
end

function StopTargetStrafe()
    local S = VW.TargetStrafe
    if S.Connection then
        S.Connection:Disconnect()
        S.Connection = nil
    end
    S.Angle = 0
    S.Phase = 0
    S.Dir = 1
    S.LastTarget = nil
    S.LastGood = nil
    S.Smoothed = nil
    S.SpikeTime = 0
end

function GetAimAssistTarget()
    if not VW.AimAssist.Enabled then
        VW.CamlockTarget = nil; VW.CamlockTargetPart = nil; VW.IsLocked = false
        return nil, nil
    end
    if VW.IsLocked and VW.CamlockTarget then
        local stillValid = false
        if VW.CamlockTarget.Character then
            local aimPart = GetAimAssistPart(VW.CamlockTarget.Character)
            if aimPart then
                local humanoid = VW.CamlockTarget.Character:FindFirstChildOfClass("Humanoid")
                local root = VW.CamlockTarget.Character:FindFirstChild("HumanoidRootPart")
                if humanoid and humanoid.Health > 0 then
                    local isDowned = false
                    if VW.SilentAim.KOCheck then isDowned = IsPlayerDownedOrDead(VW.CamlockTarget) end
                    local sameTeam = false
                    if VW.SilentAim.TeamCheck then sameTeam = IsOnSameTeam(VW.CamlockTarget) end
                    local visible = true
                    if VW.SilentAim.WallCheck then visible = IsVisible(aimPart) end
                    local dist = GetDistanceToPlayer(VW.CamlockTarget)
                    local withinDistance = dist <= VW.AimAssistSettings.MaxLockDistance
                    local cameraLook = Camera.CFrame.LookVector
                    local dirToTarget = (aimPart.Position - Camera.CFrame.Position).Unit
                    local angle = math_deg(math_acos(math_clamp(cameraLook:Dot(dirToTarget), -1, 1)))
                    local withinMaintainFOV = angle <= VW.AimAssistSettings.MaintainFOV
                    if not isDowned and not sameTeam and visible and withinDistance and withinMaintainFOV then
                        stillValid = true; VW.CamlockTargetPart = aimPart; VW.LastValidLockTime = tick_fn()
                    end
                end
            end
        end
        if stillValid then return VW.CamlockTarget, VW.CamlockTargetPart end
        local timeSinceValid = tick_fn() - VW.LastValidLockTime
        if timeSinceValid < VW.AimAssistSettings.LockTimeout then return VW.CamlockTarget, VW.CamlockTargetPart end
        VW.CamlockTarget = nil; VW.CamlockTargetPart = nil; VW.IsLocked = false
    end
    local cameraLook = Camera.CFrame.LookVector
    local closestAngle = math_huge
    local targetPlayer = nil
    local targetPart = nil
    for _, player in ipairs_fn(AllPlayers) do
        if player ~= LocalPlayer and player.Character then
            local aimPart = GetAimAssistPart(player.Character)
            if aimPart then
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                local root = player.Character:FindFirstChild("HumanoidRootPart")
                if humanoid and root and humanoid.Health > 0 then
                    if not (VW.SilentAim.KOCheck and IsPlayerDownedOrDead(player)) then
                        if not (VW.SilentAim.TeamCheck and IsOnSameTeam(player)) then
                            if not (VW.SilentAim.WallCheck and not IsVisible(aimPart)) then
                                local dirToTarget = (aimPart.Position - Camera.CFrame.Position).Unit
                                local angle = math_deg(math_acos(math_clamp(cameraLook:Dot(dirToTarget), -1, 1)))
                                if angle <= VW.AimAssistSettings.AcquireFOV and angle < closestAngle then
                                    closestAngle = angle; targetPlayer = player; targetPart = aimPart
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if targetPlayer then
        VW.CamlockTarget = targetPlayer; VW.CamlockTargetPart = targetPart; VW.IsLocked = true
        VW.LockStartTime = tick_fn(); VW.LastValidLockTime = tick_fn()
    end
    return targetPlayer, targetPart
end

local function AimAssistSmooth()
    if not VW.CamlockTarget or not VW.CamlockTarget.Character then return end
    local aimPart = GetAimAssistPart(VW.CamlockTarget.Character)
    if not aimPart then return end
    VW.CamlockTargetPart = aimPart
    local smoothness = VW.AimAssistSettings.Smoothness
    if VW.AimAssistSettings.DynamicSmoothness then
        local dist = GetDistanceToPlayer(VW.CamlockTarget)
        local factor = math_clamp(dist / 100, 0, 1)
        smoothness = VW.AimAssistSettings.MinSmoothness + (factor * (VW.AimAssistSettings.MaxSmoothness - VW.AimAssistSettings.MinSmoothness))
    end
    local velocity = aimPart.AssemblyLinearVelocity
    local targetPos = aimPart.Position + (velocity * VW.AimAssistSettings.Prediction)

    if VW.SilentAim.Offsets.Enabled then
        local root = VW.CamlockTarget.Character:FindFirstChild("HumanoidRootPart")
        if root then
            local velY = root.AssemblyLinearVelocity.Y
            if velY > 5 then
                targetPos = targetPos + Vector3_new(0, VW.SilentAim.Offsets.Jump, 0)
            elseif velY < -5 then
                targetPos = targetPos + Vector3_new(0, VW.SilentAim.Offsets.Fall, 0)
            end
        end
    end

    targetPos = targetPos + Vector3_new(VW.AimAssist.OffsetX, VW.AimAssist.OffsetY, 0)
    local cameraCF = Camera.CFrame
    local direction = (targetPos - cameraCF.Position).Unit
    local targetCFrame = CFrame_new(cameraCF.Position, cameraCF.Position + direction)
    if VW.AimAssistSettings.UseEasing then
        local easedSmoothness = smoothness
        if VW.AimAssistSettings.EasingStyle == "Sine" then easedSmoothness = smoothness * (0.5 + 0.5 * math_sin(tick_fn() * 2)) end
        Camera.CFrame = cameraCF:Lerp(targetCFrame, math_clamp(easedSmoothness, 0.01, 0.99))
    else
        Camera.CFrame = cameraCF:Lerp(targetCFrame, smoothness)
    end
end

VW.RageSilentAim = {
    Enabled = false,
    Locked = false,
    Method = "Raycast",
    AimType = "Raycast",
    HitPart = "Head",
    HighlightTarget = false,
    TargetChams = false,
    TargetChamsColor = Color3.fromRGB(255, 0, 0),
    AntiAimViewer = false,
    AutoPrediction = false,
    Prediction = 0.132,
    TargetPlayer = nil,
    AimPosition = nil,
    AimPart = nil,
    NotifiedLocked = false,
    NotifiedUnlocked = false,
}

RageSilentAimPredictionTable = {
    {20, 0.08960952}, {30, 0.11252476}, {50, 0.13544}, {65, 0.1264236}, {70, 0.12533},
    {80, 0.139340}, {100, 0.141987}, {110, 0.144634}, {120, 0.147281}, {130, 0.149928},
    {140, 0.152575}, {150, 0.155222}, {160, 0.157869}, {170, 0.160516}, {180, 0.163163},
    {190, 0.165810}, {200, 0.168457}, {210, 0.171104}, {220, 0.173751}, {230, 0.176398},
    {240, 0.179045}, {250, 0.181692}, {260, 0.184339}, {270, 0.186986}, {280, 0.189633},
    {290, 0.192280}, {300, 0.194927}
}

RageSilentAimSigmaTable = {{0, 0.04070}, {30, 0.05078}}

TargetAimPredictionTable = RageSilentAimPredictionTable
TargetAimSigmaTable = RageSilentAimSigmaTable

function TargetAimCalculate(Ping)
    return (Ping / 1000) + 0.037
end

function TargetAimFindClosest(tableData, pingValue)
    local closestVal, closestDist = nil, math_huge
    for _, entry in ipairs(tableData) do
        local dist = math.abs(pingValue - entry[1])
        if dist < closestDist then
            closestDist = dist
            closestVal = entry[2]
        end
    end
    return closestVal
end

function GetTargetAimAutoPrediction()
    local pg = GetRagePing()
    if not pg then return VW.SilentAim.TargetAimPrediction end
    local mode = VW.SilentAim.TargetAimAPMODE or "Sets Based"
    local clVa = nil
    if mode == "Default" or mode == "Sets Based" then
        clVa = TargetAimFindClosest(mode == "Sets Based" and TargetAimPredictionTable or TargetAimSigmaTable, pg)
        if clVa then
            return mode == "Sets Based" and clVa * 0.910 or clVa
        end
    elseif mode == "Math Based" then
        local function gePr(fa, ad) return fa * math.log(pg + 1) + ad end
        return gePr(0.105, -0.342665)
    elseif mode == "Calculate" then
        return TargetAimCalculate(pg)
    end
    return VW.SilentAim.TargetAimPrediction
end

function RageSilentAimCalculate(Ping)
    return (Ping / 1000) + 0.037
end

function RageSilentAimFindClosest(tableData, pingValue)
    local closestVal, closestDist = nil, math_huge
    for _, entry in ipairs(tableData) do
        local dist = math.abs(pingValue - entry[1])
        if dist < closestDist then
            closestDist = dist
            closestVal = entry[2]
        end
    end
    return closestVal
end

local _pingAt, _pingVal = 0, 50
function GetRagePing()
    local now = os.clock()
    if now - _pingAt < 0.5 then return _pingVal end
    _pingAt = now
    local success, result = pcall(function()
        local pingStr = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString()
        return tonumber(string.split(pingStr, "(")[1])
    end)
    if success and result then
        _pingVal = result
    else
        local success2, result2 = pcall(function()
            return math.floor(LocalPlayer:GetNetworkPing() * 1000)
        end)
        if success2 and result2 then _pingVal = result2 end
    end
    return _pingVal
end

function GetRageAutoPrediction()
    local pg = GetRagePing()
    if not pg then return VW.RageSilentAim.Prediction end

    local mode = VW.RageSilentAim.APMODE or "Sets Based"
    local clVa = nil

    if mode == "Default" or mode == "Sets Based" then
        clVa = RageSilentAimFindClosest(mode == "Sets Based" and RageSilentAimPredictionTable or RageSilentAimSigmaTable, pg)
        if clVa then
            return mode == "Sets Based" and clVa * 0.910 or clVa
        end
    elseif mode == "Math Based" then
        local function gePr(fa, ad) return fa * math.log(pg + 1) + ad end
        return gePr(0.105, -0.342665)
    elseif mode == "Calculate" then
        return RageSilentAimCalculate(pg)
    end

    return VW.RageSilentAim.Prediction
end

function GetSilentAimAutoPrediction()
    local pg = GetRagePing()
    if not pg then
        return VW.SilentAim.Prediction
    end

    local mode = VW.SilentAim.APMODE or "Sets Based"
    local clVa = nil
    local result = VW.SilentAim.Prediction

    if mode == "Default" or mode == "Sets Based" then
        local tbl = mode == "Sets Based" and RageSilentAimPredictionTable or RageSilentAimSigmaTable
        clVa = RageSilentAimFindClosest(tbl, pg)
        if clVa then
            result = mode == "Sets Based" and clVa * 0.910 or clVa
        end
    elseif mode == "Math Based" then
        local function gePr(fa, ad) return fa * math.log(pg + 1) + ad end
        result = gePr(0.105, -0.342665)
    elseif mode == "Calculate" then
        result = RageSilentAimCalculate(pg)
    end

    return result
end

VW.RageSilentAimHighlight = Instance.new("Highlight")
VW.RageSilentAimHighlight.FillColor = Color3.fromRGB(255, 0, 0)
VW.RageSilentAimHighlight.OutlineColor = Color3.fromRGB(255, 0, 0)
VW.RageSilentAimHighlight.FillTransparency = 0.4
VW.RageSilentAimHighlight.OutlineTransparency = 0
VW.RageSilentAimHighlight.Parent = CoreGui
VW.RageSilentAimHighlight.Enabled = false

VW.RageSilentAimChams = Instance.new("Highlight")
VW.RageSilentAimChams.FillColor = Color3.fromRGB(255, 0, 0)
VW.RageSilentAimChams.OutlineColor = Color3.fromRGB(255, 255, 255)
VW.RageSilentAimChams.FillTransparency = 0.3
VW.RageSilentAimChams.OutlineTransparency = 0
VW.RageSilentAimChams.Parent = CoreGui
VW.RageSilentAimChams.Enabled = false

AntiAimViewerData = {
    LastRealPosition = nil,
    FakePosition = nil,
    NoiseSeed = tick(),
    UpdateInterval = 0.05,
    LastUpdate = 0,
    MaxOffset = 2.5,
    SmoothFactor = 0.15,
}

function GetAntiAimViewerPosition(realPosition)
    if not VW.RageSilentAim.AntiAimViewer then return realPosition end
    local currentTime = tick()
    if currentTime - AntiAimViewerData.LastUpdate < AntiAimViewerData.UpdateInterval then
        return AntiAimViewerData.FakePosition or realPosition
    end
    AntiAimViewerData.LastUpdate = currentTime
    if not AntiAimViewerData.LastRealPosition then
        AntiAimViewerData.LastRealPosition = realPosition
        AntiAimViewerData.FakePosition = realPosition
        return realPosition
    end
    local realDelta = realPosition - AntiAimViewerData.LastRealPosition
    local realSpeed = realDelta.Magnitude / AntiAimViewerData.UpdateInterval
    local jitterX = math.sin(currentTime * 7.3 + AntiAimViewerData.NoiseSeed) * 0.15
    local jitterY = math.sin(currentTime * 11.7 + AntiAimViewerData.NoiseSeed * 1.3) * 0.12
    local jitterZ = math.sin(currentTime * 5.1 + AntiAimViewerData.NoiseSeed * 2.1) * 0.15
    local overshoot = Vector3.new(0, 0, 0)
    if realSpeed > 5 then
        local overshootAmount = math.min(realSpeed * 0.08, AntiAimViewerData.MaxOffset)
        overshoot = Vector3.new(
            math.sin(currentTime * 3.2) * overshootAmount * 0.4,
            math.sin(currentTime * 4.8) * overshootAmount * 0.3,
            math.sin(currentTime * 2.9) * overshootAmount * 0.4
        )
    end
    local targetFake = realPosition + Vector3.new(jitterX, jitterY, jitterZ) + overshoot
    local smoothed = AntiAimViewerData.FakePosition:Lerp(targetFake, AntiAimViewerData.SmoothFactor)
    local deviation = (smoothed - realPosition).Magnitude
    if deviation > AntiAimViewerData.MaxOffset then
        local direction = (smoothed - realPosition).Unit
        smoothed = realPosition + (direction * AntiAimViewerData.MaxOffset)
    end
    AntiAimViewerData.LastRealPosition = realPosition
    AntiAimViewerData.FakePosition = smoothed
    return smoothed
end

RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function(hbDt)
    local D = VW.Desync
    local desyncDone = false

    if D.Enabled and desync_setback and LocalPlayer.Character then
        local char = LocalPlayer.Character
        local hrp = char:FindFirstChild('HumanoidRootPart')
        local hum = char:FindFirstChildOfClass('Humanoid')
        if hrp and hum and hum.Health > 0 then
            desyncDone = true
            local oldCFrame = hrp.CFrame
            local oldVel = hrp.AssemblyLinearVelocity
            local stamp = os.clock()
            local desyncCFrame, desyncVel = ComputeDesync(D.Mode, oldCFrame, hbDt)

            D.RealPosition = oldCFrame.Position
            D.TargetPosition = desyncCFrame.Position

            hrp.CFrame = desyncCFrame
            if desyncVel then hrp.AssemblyLinearVelocity = desyncVel end
            desync_setback.CFrame = oldCFrame * CFrame_new(0, hrp.Size.Y / 2 + 0.5, 0)
            Camera.CameraSubject = desync_setback

            RunService.RenderStepped:Wait()

            if hrp.Parent then

                local S = VW.TargetStrafe
                local strafed = S.Enabled and S.LastApply and S.LastApply > stamp
                if not strafed then
                    hrp.CFrame = oldCFrame
                    if desyncVel then hrp.AssemblyLinearVelocity = oldVel end
                end
                desync_setback.CFrame = hrp.CFrame * CFrame_new(0, hrp.Size.Y / 2 + 0.5, 0)
            end
        end
    end

    if not desyncDone then D.TargetPosition = nil end

end))

local function UpdateRagebotTarget()
    if VW.Ragebot.Enabled and VW.Ragebot.Locked then
        if VW.Ragebot.TargetPlayer and VW.Ragebot.TargetPlayer.Character then
            local aimPart = GetRagebotPart(VW.Ragebot.TargetPlayer.Character)
            if aimPart then
                local root = VW.Ragebot.TargetPlayer.Character:FindFirstChild("HumanoidRootPart")
                local currentPos
                if root and VW.SilentAim.Resolver then
                    local resolvedPos = GetResolvedPosition(VW.Ragebot.TargetPlayer.Character, root, VW.Ragebot.Prediction)
                    if resolvedPos then currentPos = resolvedPos
                    elseif root.Position.Y < VW.SilentAim.UndergroundThreshold then currentPos = VW.Ragebot.TargetPlayer.Character.Head.Position + (root.Velocity * VW.Ragebot.Prediction)
                    else currentPos = root.Position + (root.Velocity * VW.Ragebot.Prediction) end
                else
                    currentPos = aimPart.Position + (aimPart.AssemblyLinearVelocity * VW.Ragebot.Prediction)
                    if VW.SilentAim.Offsets.Enabled then
                        local velY = root and root.AssemblyLinearVelocity.Y or 0
                        if velY > 5 then
                            currentPos = currentPos + Vector3_new(0, VW.SilentAim.Offsets.Jump, 0)
                        elseif velY < -5 then
                            currentPos = currentPos + Vector3_new(0, VW.SilentAim.Offsets.Fall, 0)
                        end
                    end
                end
                local finalPos = GetAntiAimViewerPosition(currentPos)
                VW.Ragebot.TargetPart = aimPart
                VW.Ragebot.ResolvedPosition = finalPos
                return
            end
        else
            local newTarget = GetRagebotClosestToCenter()
            if newTarget then
                VW.Ragebot.TargetPlayer = newTarget
                local aimPart = GetRagebotPart(newTarget.Character)
                if aimPart then
                    local root = newTarget.Character:FindFirstChild("HumanoidRootPart")
                    local currentPos
                    if root and VW.SilentAim.Resolver then
                        local resolvedPos = GetResolvedPosition(newTarget.Character, root, VW.Ragebot.Prediction)
                        if resolvedPos then currentPos = resolvedPos
                        else currentPos = root.Position + (root.Velocity * VW.Ragebot.Prediction) end
                    else
                        currentPos = aimPart.Position + (aimPart.AssemblyLinearVelocity * VW.Ragebot.Prediction)
                        if VW.SilentAim.Offsets.Enabled then
                            local velY = root and root.AssemblyLinearVelocity.Y or 0
                            if velY > 5 then
                                currentPos = currentPos + Vector3_new(0, VW.SilentAim.Offsets.Jump, 0)
                            elseif velY < -5 then
                                currentPos = currentPos + Vector3_new(0, VW.SilentAim.Offsets.Fall, 0)
                            end
                        end
                    end
                    local finalPos = GetAntiAimViewerPosition(currentPos)
                    VW.Ragebot.TargetPart = aimPart
                    VW.Ragebot.ResolvedPosition = finalPos
                    return
                end
            else
                VW.Ragebot.TargetPlayer = nil; VW.Ragebot.TargetPart = nil; VW.Ragebot.ResolvedPosition = nil
            end
        end
    end
end
RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
    pcall(UpdateRagebotTarget)
end))

RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function()
    local SAH = VW.SilentAimHighlight
    if VW.SilentAim.HighlightTarget and VW.SilentAim.TargetPlayer and VW.SilentAim.TargetPlayer.Character then
        if SAH.Adornee ~= VW.SilentAim.TargetPlayer.Character then
            SAH.Adornee = nil
            SAH.Adornee = VW.SilentAim.TargetPlayer.Character
        end
        local hc = VW.SilentAim.HighlightColor
        if SAH.FillColor ~= hc then SAH.FillColor = hc end
        if SAH.OutlineColor ~= hc then SAH.OutlineColor = hc end
        if not SAH.Enabled then SAH.Enabled = true end
    else
        if SAH.Adornee ~= nil then SAH.Adornee = nil end
        if SAH.Enabled then SAH.Enabled = false end
    end
    if VW.AimAssist.Enabled and (VW.AimAssist.Locked or false) then
        GetAimAssistTarget()
        if VW.IsLocked and VW.CamlockTarget then
            AimAssistSmooth()
        end
    else
        VW.CamlockTarget = nil; VW.CamlockTargetPart = nil; VW.IsLocked = false
        VW.AimAssistSettings.IsJumping = false
    end

    if VW.AimAssistSettings.AutoAir and VW.IsLocked and VW.CamlockTarget and VW.CamlockTarget.Character then
        local targetRoot = VW.CamlockTarget.Character:FindFirstChild("HumanoidRootPart")
        local targetHumanoid = VW.CamlockTarget.Character:FindFirstChildOfClass("Humanoid")
        local myCharacter = LocalPlayer.Character
        local myTool = myCharacter and myCharacter:FindFirstChildOfClass("Tool")

        if targetRoot and targetHumanoid and myTool then
            local velocityY = targetRoot.AssemblyLinearVelocity.Y
            local state = targetHumanoid:GetState()
            local isTargetJumping = velocityY > 1.5 or state == Enum.HumanoidStateType.Jumping or state == Enum.HumanoidStateType.Freefall

            if isTargetJumping and not VW.AimAssistSettings.IsJumping then
                VW.AimAssistSettings.IsJumping = true
                local jumpTime = tick_fn()
                local currentTarget = VW.CamlockTarget

                task.delay(VW.AimAssistSettings.AirDelay, function()
                    if VW.AimAssistSettings.AutoAir and VW.IsLocked and VW.CamlockTarget == currentTarget and VW.CamlockTarget.Character then
                        local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
                        if tool and tool:FindFirstChild("Activate") then
                            pcall(function()
                                tool:Activate()
                            end)

                        elseif tool then
                            pcall(function()
                                myTool:Activate()
                            end)

                        end
                    end
                    if tick_fn() - jumpTime >= VW.AimAssistSettings.AirDelay then
                        VW.AimAssistSettings.IsJumping = false
                    end
                end)
            elseif not isTargetJumping and targetRoot.AssemblyLinearVelocity.Y < 0.5 then
                VW.AimAssistSettings.IsJumping = false
            end
        end
    elseif not VW.IsLocked then
        VW.AimAssistSettings.IsJumping = false
    end
end))

local deathCheckConnection = nil
local function SetupDeathCheck()
    if deathCheckConnection then
        pcall(function() deathCheckConnection:Disconnect() end)
    end
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    deathCheckConnection = humanoid.Died:Connect(function()
        if not VW.SilentAim.DeathCheck then return end
        VW.SilentAim.TargetPlayer = nil
        VW.SilentAim.AimPart = nil
        VW.SilentAim.AimPosition = nil
        if VW.SilentAimHighlight then
            VW.SilentAimHighlight.Enabled = false
            VW.SilentAimHighlight.Adornee = nil
        end
        VW.Ragebot.Locked = false
        VW.Ragebot.TargetPlayer = nil
        VW.Ragebot.TargetPart = nil
        VW.Ragebot.ResolvedPosition = nil
        DestroyRagebotLock()
        VW.RageSilentAim.Locked = false
        VW.RageSilentAim.TargetPlayer = nil
        VW.RageSilentAim.AimPart = nil
        VW.RageSilentAim.AimPosition = nil
        VW.RageSilentAim.NotifiedLocked = false
        VW.RageSilentAim.NotifiedUnlocked = false
        if VW.RageSilentAimHighlight then
            VW.RageSilentAimHighlight.Enabled = false
        end
        if VW.RageSilentAimChams then
            VW.RageSilentAimChams.Enabled = false
        end
        UpdateLockIcon("RageSilentAim", false)
        VW.CamlockTarget = nil
        VW.CamlockTargetPart = nil
        VW.IsLocked = false
        UpdateLockIcon("AimAssist", false)
        ReleaseTargetAim()

    end)
end

SetupDeathCheck()
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.1)
    SetupDeathCheck()
end)

AimCore = {Hold = 0.15}
local AC = AimCore

AC.PartOptions = {"Root", "Head", "Torso", "Right Arm", "Left Arm", "Right Leg", "Left Leg", "Toes", "Closest Part"}
local AC_NAMES = {
    ["Root"] = {"HumanoidRootPart"}, ["Dick"] = {"HumanoidRootPart"}, ["Head"] = {"Head"},
    ["Torso"] = {"UpperTorso", "Torso"}, ["Right Arm"] = {"RightUpperArm", "Right Arm"}, ["Left Arm"] = {"LeftUpperArm", "Left Arm"},
    ["Right Leg"] = {"RightUpperLeg", "Right Leg"}, ["Left Leg"] = {"LeftUpperLeg", "Left Leg"}, ["Toes"] = {"LeftFoot", "Left Leg"},
}
local AC_FALLBACK = {"HumanoidRootPart", "Head", "UpperTorso", "Torso"}

local function AC_Find(char, names)
    for i = 1, #names do
        local p = char:FindFirstChild(names[i])
        if p and p:IsA("BasePart") then return p end
    end
    return nil
end

local function AC_ScreenDist(part, center)
    if not part then return math_huge end
    local v = Camera:WorldToViewportPoint(part.Position)
    if v.Z <= 0 then return math_huge end
    return (Vector2_new(v.X, v.Y) - center).Magnitude
end

function AC.Center()
    if VW.SilentAim.FOVPosition == "Mouse" then return GetMousePos() end
    return Vector2_new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
end

function AC.GetPart(char, setting, center)
    if not char then return nil end
    if setting == "Closest Part" then
        local best, bestD = nil, math_huge
        for _, p in ipairs_fn(char:GetChildren()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                local d = AC_ScreenDist(p, center)
                if d < bestD then best, bestD = p, d end
            end
        end
        return best or AC_Find(char, AC_FALLBACK)
    end
    return AC_Find(char, AC_NAMES[setting] or AC_NAMES.Root) or AC_Find(char, AC_FALLBACK)
end

function AC.Alive(player)
    local char = player and player.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0 and char:FindFirstChild("HumanoidRootPart") ~= nil
end

function AC.Valid(player)
    if not player or player == LocalPlayer or not AC.Alive(player) then return false end
    local S = VW.SilentAim
    if S.KOCheck and IsPlayerDownedOrDead(player) then return false end
    if S.TeamCheck and IsOnSameTeam(player) then return false end
    return true
end

function AC.Dist(char, part, center)
    local d = AC_ScreenDist(part, center)
    if d ~= math_huge then return d end
    return math_min(
        AC_ScreenDist(char:FindFirstChild("Head"), center),
        AC_ScreenDist(char:FindFirstChild("HumanoidRootPart"), center)
    )
end

function AC.Pick(radius, center, setting, wall)
    local bestP, bestPart, bestD = nil, nil, radius
    for _, player in ipairs_fn(AllPlayers) do
        if AC.Valid(player) then
            local char = player.Character
            local part = AC.GetPart(char, setting, center)
            if part then
                local d = AC.Dist(char, part, center)
                if d < bestD then
                    local use = part
                    if wall and not IsVisible(part) then
                        local head, root = char:FindFirstChild("Head"), char:FindFirstChild("HumanoidRootPart")
                        if head and IsVisible(head) then use = head
                        elseif root and IsVisible(root) then use = root
                        else use = nil end
                    end
                    if use then bestP, bestPart, bestD = player, use, d end
                end
            end
        end
    end
    return bestP, bestPart
end

function AC.Keep(player, setting, center, radius)
    if not AC.Valid(player) then return false end
    local char = player.Character
    local part = AC.GetPart(char, setting, center)
    if not part then return false end
    if AC.Dist(char, part, center) > radius then return false end
    if VW.SilentAim.WallCheck and not (IsVisible(part) or IsVisible(char:FindFirstChild("HumanoidRootPart"))) then return false end
    return true
end

local AC_VEL = setmetatable({}, {__mode = "k"})
local AC_ZERO = Vector3_new(0, 0, 0)
local function AC_Measured(part)
    local now, pos = os.clock(), part.Position
    local e = AC_VEL[part]
    if not e then
        AC_VEL[part] = {pos = pos, t = now, v = AC_ZERO}
        return AC_ZERO
    end
    local dt = now - e.t
    if dt >= 0.004 then
        local raw = (pos - e.pos) / dt
        if raw.Magnitude < 120 then e.v = e.v:Lerp(raw, 0.4) end
        e.pos, e.t = pos, now
    end
    return e.v
end

function AC.Velocity(part, char)
    local v
    if VW.SilentAim.Resolver and char then v = ResolveVelocity(char, part) else v = part.AssemblyLinearVelocity end
    local m = AC_Measured(part)
    if v.Magnitude < 1 and m.Magnitude > 5 then v = m end
    if v.Magnitude > 160 then
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        v = hum and (hum.MoveDirection * hum.WalkSpeed) or Vector3_new(0, 0, 0)
    end
    return v
end

function AC.Clamp(part, pos)
    local cf = part.CFrame
    local lp = cf:PointToObjectSpace(pos)
    local h = part.Size * 0.45
    return cf:PointToWorldSpace(Vector3_new(math_clamp(lp.X, -h.X, h.X), math_clamp(lp.Y, -h.Y, h.Y), math_clamp(lp.Z, -h.Z, h.Z)))
end

function AC.AimPos(part, pred, char)
    local S = VW.SilentAim
    local v = AC.Velocity(part, char)
    local vp = pred * 0.5
    if S.UseVerticalPred then
        vp = S.VerticalPred or pred
    else
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum and hum.FloorMaterial ~= Enum.Material.Air then vp = 0 end
    end
    local pos = part.Position + Vector3_new(v.X * pred, v.Y * vp, v.Z * pred)
    if VW.SilentAim.HitboxClamp ~= false then pos = AC.Clamp(part, pos) end
    return pos
end

function AC.SilentPred()
    local S = VW.SilentAim
    if S.AutoPrediction then
        local ok, v = pcall(GetSilentAimAutoPrediction)
        if ok and v then return v end
    end
    return S.Prediction
end

function AC.TargetPred()
    local S = VW.SilentAim
    if S.TargetAimAutoPrediction then
        local ok, v = pcall(GetTargetAimAutoPrediction)
        if ok and v then return v end
    end
    return S.TargetAimPrediction
end

function AC.UpdateSilent()
    local S = VW.SilentAim
    if not S.Enabled then
        S.TargetPlayer, S.AimPart, S.AimPosition = nil, nil, nil
        AC.SilentSeen = nil
        return
    end
    local now = os.clock()
    local center = AC.Center()
    local setting = S.HitPart or "Root"
    local player, part = AC.Pick(S.FOVSize, center, setting, S.WallCheck)
    if player then
        AC.SilentSeen = now
    elseif S.TargetPlayer and AC.SilentSeen and now - AC.SilentSeen <= AC.Hold and AC.Valid(S.TargetPlayer) then
        player = S.TargetPlayer
        part = AC.GetPart(player.Character, setting, center)
    end
    if not (player and part) then
        S.TargetPlayer, S.AimPart, S.AimPosition = nil, nil, nil
        return
    end
    local pred = AC.SilentPred()
    S.TargetPlayer, S.AimPart, S.CurrentPred = player, part, pred
    S.AimPosition = AC.AimPos(part, pred, player.Character)
    CachedTarget, CachedPart = player, part
end

function AC.UpdateTarget()
    local S = VW.SilentAim

    local player, part = VW.CamlockTarget, VW.CamlockTargetPart
    if not (S.TargetAim and VW.AimAssist.Enabled and VW.IsLocked and player and player.Character
        and typeof(part) == "Instance" and part.Parent and part:IsDescendantOf(player.Character)) then
        TargetPlayer = nil
        FrostTA.Release()
        return
    end
    local pred = AC.TargetPred()
    local aim = FrostTA.Step(part, pred, S.TargetAimType)
    if not aim then
        TargetPlayer = nil
        return
    end
    TargetPlayer = {Player = player, AimPart = part, AimPosition = aim, Pred = pred}
    CachedTarget, CachedPart = player, part
end

function AC.FreshTarget()
    local T = TargetPlayer
    if not T or typeof(T.AimPart) ~= "Instance" or not T.AimPart.Parent then return nil end
    local now = os.clock()
    if now - (T.FreshAt or 0) > 0.002 then
        T.FreshAt = now
        T.AimPosition = AC.AimPos(T.AimPart, T.Pred, T.Player.Character)
    end
    return T
end

function AC.UpdateRage()
    local R = VW.RageSilentAim
    local function clear()
        R.TargetPlayer, R.AimPart, R.AimPosition = nil, nil, nil
        VW.RageSilentAimHighlight.Enabled = false
        VW.RageSilentAimChams.Enabled = false
    end
    if not (R.Enabled and R.Locked) then
        R.Seen = nil
        clear()
        return
    end
    local radius = VW.SilentAim.FOVSize
    local setting = R.HitPart or "Head"
    local now = os.clock()
    local center = AC.Center()
    local player, part = R.TargetPlayer, nil
    if player and AC.Keep(player, setting, center, radius) then
        part = AC.GetPart(player.Character, setting, center)
        R.Seen = now
    else
        local p, pt = AC.Pick(radius, center, setting, VW.SilentAim.WallCheck)
        if p then
            if p ~= player and (not R.NotifyT or now - R.NotifyT > 1) then
                R.NotifyT = now
                Library:Notification("Locked on: " .. p.Name .. " | Silent Aim", 2)
            end
            player, part = p, pt
            R.Seen = now
        elseif player and R.Seen and now - R.Seen <= AC.Hold and AC.Valid(player) then
            part = AC.GetPart(player.Character, setting, center)
        else
            player, part = nil, nil
        end
    end
    if not (player and part) then
        clear()
        return
    end
    local ok, pred = pcall(function() return R.AutoPrediction and GetRageAutoPrediction() or R.Prediction end)
    if not ok or not pred then pred = R.Prediction end
    R.TargetPlayer, R.AimPart = player, part
    local pos = AC.AimPos(part, pred, player.Character)
    if R.AntiAimViewer then
        pos = GetAntiAimViewerPosition(pos)
        if VW.SilentAim.HitboxClamp ~= false then pos = AC.Clamp(part, pos) end
    end
    R.AimPosition = pos
    if R.HighlightTarget then
        VW.RageSilentAimHighlight.Adornee = player.Character
        VW.RageSilentAimHighlight.Enabled = true
    else
        VW.RageSilentAimHighlight.Enabled = false
    end
    if R.TargetChams then
        VW.RageSilentAimChams.Adornee = player.Character
        VW.RageSilentAimChams.Enabled = true
    else
        VW.RageSilentAimChams.Enabled = false
    end
end

local function AC_Inner()
    AC.UpdateSilent()
    AC.UpdateTarget()
    AC.UpdateRage()
end

function AC.Step()
    if AC.Busy then return end
    AC.Busy = true
    local ok, err = pcall(AC_Inner)
    AC.Busy = false
    if not ok and not AC.Warned then
        AC.Warned = true

    end
end

pcall(function() RunService:UnbindFromRenderStep("AurexaAimCore") end)
local acBound = pcall(function() RunService:BindToRenderStep("AurexaAimCore", Enum.RenderPriority.Last.Value, AC.Step) end)
if not acBound then RunService.Heartbeat:Connect(AC.Step) end

FrostTA = {}
do
    local genv = (getgenv and getgenv()) or _G
    local bridge = genv.__aurexaTargetBridge
    if type(bridge) ~= "table" then
        bridge = {Hooked = false}
        genv.__aurexaTargetBridge = bridge
    end
    bridge.Active = false
    bridge.Part, bridge.AimPos, bridge.Prediction = nil, nil, 0
    bridge.UseMouse, bridge.UseRaycast, bridge.UseLegacy, bridge.UseCamera, bridge.UseRemote = false, false, false, false, false
    FrostTA.Bridge = bridge

    local MIN_RAY_LENGTH = 15
    local NEAR_ORIGIN = 35
    local MOUSE_REMOTE_ACTIONS = {
        UpdateMousePos = true, UpdateMousePosI = true, UpdateMousePosI2 = true, UpdateMousePosI3 = true,
        MousePos = true, MousePosUpdate = true, MOUSE = true,
    }
    FrostTA.Modes = {"FireServer", "Raycast", "Mouse", "Mouse n Raycast"}

    local function isFiniteVec(v)
        return math.abs(v.X) < 1e6 and math.abs(v.Y) < 1e6 and math.abs(v.Z) < 1e6
    end

    local motionTrack = setmetatable({}, {__mode = "k"})
    local function resolvedVelocity(part)
        local now = os.clock()
        local pos = part.Position
        local reported = part.AssemblyLinearVelocity
        if not isFiniteVec(reported) then reported = Vector3.zero end
        local implausible = reported.Magnitude > 150
        local seed = implausible and Vector3.zero or reported
        local st = motionTrack[part]
        if not st then
            st = {Pos = pos, Time = now, Observed = seed, SmoothVel = seed, Spoof = 0, Humanoid = nil}
            motionTrack[part] = st
        end
        local dt = now - st.Time
        if dt >= 1 / 240 then
            local delta = pos - st.Pos
            if dt > 0.25 or delta.Magnitude > 60 or not isFiniteVec(delta) then
                st.Observed, st.SmoothVel, st.Spoof = seed, seed, 0
            else
                local inst = delta / dt
                st.Observed = st.Observed:Lerp(inst, 1 - math.exp(-dt / 0.05))
                if not implausible then
                    st.SmoothVel = st.SmoothVel:Lerp(reported, 1 - math.exp(-dt / 0.016))
                else
                    st.SmoothVel = st.Observed
                end
                local observed = st.Observed
                local mismatch = (reported - observed).Magnitude
                local suspicious = implausible or mismatch > math.max(18, observed.Magnitude * 0.75)
                st.Spoof = math.clamp(st.Spoof + (suspicious and dt * 10 or -dt * 1.5), 0, 1)
            end
            st.Pos, st.Time = pos, now
        end
        local hum = st.Humanoid
        if not hum or hum.Parent ~= part.Parent then
            local model = part.Parent
            hum = model and model:FindFirstChildOfClass("Humanoid") or nil
            st.Humanoid = hum
        end
        local velocity
        if implausible then velocity = st.Observed
        elseif st.Spoof > 0 then velocity = st.SmoothVel:Lerp(st.Observed, st.Spoof)
        else velocity = st.SmoothVel end
        if not isFiniteVec(velocity) then velocity = Vector3.zero end
        local airborne = hum ~= nil and hum.FloorMaterial == Enum.Material.Air and math.abs(velocity.Y) > 1
        return velocity, airborne, hum
    end

    local fallParams, fallFilter = nil, {}
    function FrostTA.Predicted(part, t)
        local velocity, airborne, hum = resolvedVelocity(part)
        local lead = Vector3.new(velocity.X * t, 0, velocity.Z * t)
        if lead.Magnitude > 40 then lead = lead.Unit * 40 end
        local dy
        if airborne then
            dy = velocity.Y * t - 0.5 * Workspace.Gravity * t * t
            if dy < -0.5 and hum then
                local root, model = hum.RootPart, part.Parent
                if root and model then
                    if not fallParams then
                        fallParams = RaycastParams.new()
                        fallParams.FilterType = Enum.RaycastFilterType.Exclude
                        fallParams.IgnoreWater = true
                    end
                    fallFilter[1] = model
                    local localChar = LocalPlayer.Character
                    fallFilter[2] = (localChar and localChar ~= model) and localChar or nil
                    fallParams.FilterDescendantsInstances = fallFilter
                    local standH = math.max(1, hum.HipHeight + root.Size.Y * 0.5)
                    local rayLen = math.min(math.abs(dy) + standH + 2, 24)
                    local hit = Workspace:Raycast(root.Position, Vector3.new(0, -rayLen, 0), fallParams)
                    if hit then
                        local maxDrop = math.max(0, (root.Position.Y - hit.Position.Y) - standH)
                        if dy < -maxDrop then dy = -maxDrop end
                    end
                end
            end
        else
            dy = math.clamp(velocity.Y, -20, 20) * t
        end
        local result = part.Position + lead + Vector3.new(0, math.clamp(dy, -12, 12), 0)
        if not isFiniteVec(result) then return nil end
        return result
    end

    local function applyMode(mode)
        bridge.UseMouse = mode == "Mouse" or mode == "Mouse n Raycast"
        bridge.UseRaycast = mode == "Raycast" or mode == "Mouse n Raycast"
        bridge.UseLegacy = mode == "Raycast" or mode == "Mouse n Raycast"
        bridge.UseCamera = false
        bridge.UseRemote = mode == "FireServer"
    end

    local function updateContext(camera)
        bridge.Camera = camera
        bridge.CamPos = camera.CFrame.Position
        bridge.RootPos = nil
        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if root and root:IsA("BasePart") then bridge.RootPos = root.Position end
    end

    local function nearViewer(origin)
        local camPos, rootPos = bridge.CamPos, bridge.RootPos
        if camPos and (origin - camPos).Magnitude <= NEAR_ORIGIN then return true end
        if rootPos and (origin - rootPos).Magnitude <= NEAR_ORIGIN then return true end
        return false
    end

    local hookFailed = false
    local function installHooks()
        if bridge.Hooked then return true end
        if hookFailed then return false end
        local ok, err = pcall(function()
            local mouse = LocalPlayer:GetMouse()
            local wrap = newcclosure or function(f) return f end
            local oldIndex, oldNamecall
            oldIndex = hookmetamethod(game, "__index", wrap(function(self, key)
                if bridge.Active and bridge.UseMouse and self == mouse and not checkcaller() then
                    local aim = bridge.AimPos
                    if aim then
                        if key == "Hit" then
                            return CFrame.new(aim)
                        elseif key == "Target" then
                            return bridge.Part
                        elseif key == "UnitRay" then
                            local camPos = bridge.CamPos
                            if camPos and (aim - camPos).Magnitude > 1e-3 then
                                return Ray.new(camPos, (aim - camPos).Unit)
                            end
                        end
                    end
                end
                return oldIndex(self, key)
            end))
            oldNamecall = hookmetamethod(game, "__namecall", wrap(function(self, ...)
                if bridge.Active and not checkcaller() then
                    local aim = bridge.AimPos
                    if aim then
                        local method = getnamecallmethod()
                        if self == Workspace then
                            if method == "Raycast" and bridge.UseRaycast then
                                local args = table.pack(...)
                                local origin, direction = args[1], args[2]
                                if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" then
                                    local length = direction.Magnitude
                                    if length >= MIN_RAY_LENGTH and nearViewer(origin) then
                                        local toPoint = aim - origin
                                        if toPoint.Magnitude > 1e-3 then
                                            args[2] = toPoint.Unit * length
                                            return oldNamecall(self, table.unpack(args, 1, args.n))
                                        end
                                    end
                                end
                            elseif bridge.UseLegacy and (method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRayWithWhitelist") then
                                local args = table.pack(...)
                                local ray = args[1]
                                if typeof(ray) == "Ray" then
                                    local origin = ray.Origin
                                    local length = ray.Direction.Magnitude
                                    if length >= MIN_RAY_LENGTH and nearViewer(origin) then
                                        local toPoint = aim - origin
                                        if toPoint.Magnitude > 1e-3 then
                                            args[1] = Ray.new(origin, toPoint.Unit * length)
                                            return oldNamecall(self, table.unpack(args, 1, args.n))
                                        end
                                    end
                                end
                            end
                        elseif bridge.UseCamera and self == bridge.Camera and (method == "ViewportPointToRay" or method == "ScreenPointToRay") then
                            local ray = oldNamecall(self, ...)
                            if typeof(ray) == "Ray" then
                                local toAim = aim - ray.Origin
                                if toAim.Magnitude > 1e-3 then return Ray.new(ray.Origin, toAim.Unit) end
                            end
                            return ray
                        elseif method == "FireServer" and bridge.UseRemote then
                            local args = table.pack(...)
                            local action = args[1]
                            if action == "ShootGun" then
                                local hitPart, origin = bridge.Part, args[3]
                                if hitPart and typeof(origin) == "Vector3" then
                                    local toOrigin = origin - aim
                                    args[4] = aim
                                    args[5] = hitPart
                                    args[6] = toOrigin.Magnitude > 1e-3 and toOrigin.Unit or Vector3.yAxis
                                    return oldNamecall(self, table.unpack(args, 1, math.max(args.n, 6)))
                                end
                            elseif type(action) == "string" and MOUSE_REMOTE_ACTIONS[action] then
                                local changed = false
                                for i = 2, math.min(args.n, 3) do
                                    local v = args[i]
                                    if typeof(v) == "Vector3" then
                                        args[i] = aim; changed = true; break
                                    elseif typeof(v) == "CFrame" then
                                        args[i] = CFrame.new(aim); changed = true; break
                                    elseif type(v) == "table" then
                                        local copy
                                        if typeof(v.MousePos) == "Vector3" then copy = copy or table.clone(v); copy.MousePos = aim end
                                        if typeof(v[1]) == "Vector3" then copy = copy or table.clone(v); copy[1] = aim end
                                        if copy then args[i] = copy; changed = true; break end
                                    end
                                end
                                if changed then return oldNamecall(self, table.unpack(args, 1, args.n)) end
                            end
                        end
                    end
                end
                return oldNamecall(self, ...)
            end))
        end)
        if not ok then
            hookFailed = true

            return false
        end
        bridge.Hooked = true
        return true
    end

    function FrostTA.Release()
        bridge.Active = false
        bridge.Part, bridge.AimPos = nil, nil
    end

    function FrostTA.Step(part, pred, mode)
        local camera = Workspace.CurrentCamera
        if not camera then FrostTA.Release() return nil end
        local aim = FrostTA.Predicted(part, pred)
        if not aim then FrostTA.Release() return nil end
        if not installHooks() then FrostTA.Release() return nil end
        applyMode(mode or "FireServer")
        updateContext(camera)
        bridge.Part, bridge.AimPos, bridge.Prediction = part, aim, pred
        bridge.Active = true
        return aim
    end

    if genv.__aurexaTAHeartbeat then pcall(function() genv.__aurexaTAHeartbeat:Disconnect() end) end
    genv.__aurexaTAHeartbeat = RunService.Heartbeat:Connect(function()
        if not bridge.Active then return end
        local part = bridge.Part
        if not part or not part.Parent then FrostTA.Release() return end
        local camera = Workspace.CurrentCamera
        if camera then updateContext(camera) end
        local fresh = FrostTA.Predicted(part, bridge.Prediction or 0)
        if fresh then bridge.AimPos = fresh end
    end)
end

AimTypeList = {"FireServer", "Raycast", "Mouse", "Mouse n Raycast"}
RageAimTypeList = {"Raycast", "FireServer", "Namecall", "Mouse", "Mouse n Raycast"}
AimTypeLegacy = {["FireServer"] = true, ["Namecall"] = true}
local AT_MIN_RAY = 15
local AT_NEAR = 150
local AT_PELLET_WINDOW = 0.03
local AT_PELLET_CONE = math.tan(math.rad(4))
local AT_LastRayAt = nil

local AimTypeExtra = {["Mouse"] = true, ["Mouse n Raycast"] = true}

local AT_FLAGS = {}
local function AimTypeFlags(mode)
    local f = AT_FLAGS[mode]
    if not f then
        f = {
            Mouse = mode == "Mouse" or mode == "Mouse n Raycast",
            Raycast = mode == "Raycast" or mode == "Mouse n Raycast",
        }
        AT_FLAGS[mode] = f
    end
    return f
end

local function GetAimTypeState()
    local S = VW.SilentAim
    local sp = S.AimPart
    if S.Enabled and S.AimPosition and typeof(sp) == "Instance" and sp.Parent and not AimTypeLegacy[S.AimType] then
        return S.AimPosition, sp, S.AimType, false
    end
    local R = VW.RageSilentAim
    if R.Enabled and R.Locked and R.AimPosition and typeof(R.AimPart) == "Instance" and R.AimPart.Parent and not AimTypeLegacy[R.AimType or "Raycast"] then
        return R.AimPosition, R.AimPart, R.AimType or "Raycast", true
    end
    return nil
end

local function AT_NearViewer(origin)
    local camPos = Camera.CFrame.Position
    if (origin - camPos).Magnitude <= AT_NEAR then return true end
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root and (origin - root.Position).Magnitude <= AT_NEAR then return true end

    local D = VW.Desync
    if D and D.Enabled then
        if D.TargetPosition and (origin - D.TargetPosition).Magnitude <= AT_NEAR then return true end
        if D.RealPosition and (origin - D.RealPosition).Magnitude <= AT_NEAR then return true end
    end
    return false
end

local function AT_LoosenShot(dir)
    local now = os.clock()
    local last = AT_LastRayAt
    AT_LastRayAt = now
    if not last or now - last > AT_PELLET_WINDOW then return dir end
    local helperAxis = math.abs(dir.Y) < 0.99 and Vector3.yAxis or Vector3.xAxis
    local right = Vector3.new(
        dir.Y * helperAxis.Z - dir.Z * helperAxis.Y,
        dir.Z * helperAxis.X - dir.X * helperAxis.Z,
        dir.X * helperAxis.Y - dir.Y * helperAxis.X
    ).Unit
    local up = Vector3.new(
        right.Y * dir.Z - right.Z * dir.Y,
        right.Z * dir.X - right.X * dir.Z,
        right.X * dir.Y - right.Y * dir.X
    )
    local radius = AT_PELLET_CONE * math.sqrt(math.random())
    local theta = math.random() * 2 * math.pi
    return (dir + right * (radius * math.cos(theta)) + up * (radius * math.sin(theta))).Unit
end

local AimTypeMouseActions = {
    UpdateMousePos = true, UpdateMousePosI = true, UpdateMousePosI2 = true, UpdateMousePosI3 = true,
    MousePos = true, MousePosUpdate = true, MOUSE = true,
}

pcall(function()
    local oldIdx
    oldIdx = hookmetamethod(game, "__index", newcclosure(function(self, key)
        if self == Mouse and not checkcaller() then
            local aimPos, aimPart, mode = GetAimTypeState()
            if aimPos and AimTypeFlags(mode).Mouse then
                if key == "Hit" then
                    return CFrame.new(aimPos)
                elseif key == "Target" then
                    if typeof(aimPart) == "Instance" then return aimPart end
                elseif key == "UnitRay" then
                    local camPos = Camera.CFrame.Position
                    if (aimPos - camPos).Magnitude > 0.001 then
                        return Ray.new(camPos, (aimPos - camPos).Unit)
                    end
                end
            end
        end
        return oldIdx(self, key)
    end))
end)

local AC_NonAim = {Reload = true, Stomp = true, Block = true, Grab = true, Carry = true, Drop = true, Pickup = true, Equip = true, Unequip = true, Buy = true, Eat = true, Chat = true}
local AC_NonAimPat = {"reload", "ammo", "mag", "stomp", "block", "grab", "carry", "drop", "pickup", "equip", "unequip", "buy", "eat", "chat"}
local function AC_IsNonAim(remote, a1)
    local function bad(str)
        if type_fn(str) ~= "string" then return false end
        str = str:lower()
        for i = 1, #AC_NonAimPat do
            if str:find(AC_NonAimPat[i], 1, true) then return true end
        end
        return false
    end
    return bad(a1) or bad(remote.Name)
end
local AC_HookedMethods = {
    Raycast = true, Shapecast = true, Spherecast = true, Blockcast = true,
    FireServer = true,
}
local RageNamecallArgs = {"UpdateMousePos", "GetMousePos", "MousePos", "MOUSE", "MousePosUpdate", "UpdateMousePosI2", "UpdateMousePosI", "UpdateAim"}
local _originalNamecall
_originalNamecall = hookmetamethod(game, "__namecall", LPH_NO_VIRTUALIZE(function(Self, ...)
    if checkcaller() then return _originalNamecall(Self, ...) end
    local Method = getnamecallmethod()
    if not AC_HookedMethods[Method] then return _originalNamecall(Self, ...) end
    if Method ~= "FireServer" and Self ~= Workspace then return _originalNamecall(Self, ...) end
    do
        local SA, RS, RB = VW.SilentAim, VW.RageSilentAim, VW.Ragebot
        if not (SA.Enabled or (RS.Enabled and RS.Locked) or (RB.Enabled and RB.Locked)) then
            return _originalNamecall(Self, ...)
        end
    end
    local Arguments = {...}
    local ArgN = select("#", ...)

    if VW.Ragebot.Enabled and VW.Ragebot.Locked and VW.Ragebot.TargetPlayer and VW.Ragebot.ResolvedPosition and math_random(100) <= VW.Ragebot.Accuracy then
        if VW.Ragebot.Method == "FireServer" then
            if Method == "FireServer" and Self.ClassName == "RemoteEvent" then
                if type_fn(Arguments[1]) == "string" and not AC_NonAim[Arguments[1]] and not AC_IsNonAim(Self, Arguments[1]) then
                    if typeof(Arguments[2]) == "Vector3" then Arguments[2] = VW.Ragebot.ResolvedPosition
                    elseif typeof(Arguments[2]) == "table" then
                        local idx, val = next_fn(Arguments[2])
                        while idx do
                            if typeof(val) == "CFrame" then Arguments[2][idx] = CFrame_new(VW.Ragebot.ResolvedPosition)
                            elseif typeof(val) == "Vector3" then Arguments[2][idx] = VW.Ragebot.ResolvedPosition end
                            idx, val = next_fn(Arguments[2], idx)
                        end
                    end
                end
                return _originalNamecall(Self, unpack(Arguments, 1, ArgN))
            end
        elseif VW.Ragebot.Method == "Raycast" then
            if Self == workspace and Method:find("cast") then
                local targetPos = VW.Ragebot.TargetPart and VW.Ragebot.TargetPart.Position or VW.Ragebot.ResolvedPosition
                if Method == "Raycast" then
                    local origin = Arguments[1]
                    local dir = targetPos - origin
                    Arguments[2] = dir.Unit * 100000
                elseif Method == "Shapecast" then
                    local origin = Arguments[1].Position
                    local dir = targetPos - origin
                    Arguments[2] = dir.Unit * 100000
                elseif Method == "Spherecast" then
                    local origin = Arguments[1]
                    local dir = targetPos - origin
                    Arguments[3] = dir.Unit * 100000
                elseif Method == "Blockcast" then
                    local origin = Arguments[1].Position
                    local dir = targetPos - origin
                    Arguments[3] = dir.Unit * 100000
                end
                return _originalNamecall(Self, unpack(Arguments, 1, ArgN))
            end
        end
    end

    do
        local S, R = VW.SilentAim, VW.RageSilentAim
        if Method == "FireServer" and Self.ClassName == "RemoteEvent" then
            local pos
            if S.Enabled and S.AimType == "FireServer" and S.AimPosition and typeof(S.AimPart) == "Instance" and S.AimPart.Parent
                and math_random(100) <= S.Accuracy then
                pos = S.AimPosition
            elseif R.Enabled and R.Locked and R.AimPosition and R.AimType == "FireServer" then
                pos = R.AimPosition
            end
            if pos and type_fn(Arguments[1]) == "string" and not AC_NonAim[Arguments[1]] and not AC_IsNonAim(Self, Arguments[1]) then
                if typeof(Arguments[2]) == "Vector3" then
                    Arguments[2] = pos
                elseif typeof(Arguments[2]) == "table" then
                    for idx, val in pairs_fn(Arguments[2]) do
                        if typeof(val) == "CFrame" then Arguments[2][idx] = CFrame_new(pos)
                        elseif typeof(val) == "Vector3" then Arguments[2][idx] = pos end
                    end
                end
                return _originalNamecall(Self, unpack(Arguments, 1, ArgN))
            end
            if R.Enabled and R.Locked and R.AimPosition and R.AimType == "Namecall" then
                for _, argName in ipairs_fn(RageNamecallArgs) do
                    if Arguments[1] == argName then
                        Arguments[2] = R.AimPosition
                        return _originalNamecall(Self, unpack(Arguments, 1, ArgN))
                    end
                end
            end
        end
    end
    do
        local aimPos, aimPart, aimMode, isTarget = GetAimTypeState()
        if aimPos then
            local f = AimTypeFlags(aimMode)
            local roll = isTarget or math_random(100) <= VW.SilentAim.Accuracy
            local spread = (not isTarget) and VW.SilentAim.PelletSpread == true
            if Self == Workspace then
                if roll and Method == "Raycast" and f.Raycast then
                    local origin, dir = Arguments[1], Arguments[2]
                    if typeof(origin) == "Vector3" and typeof(dir) == "Vector3" then
                        local len = dir.Magnitude
                        local toAim = aimPos - origin
                        if len >= AT_MIN_RAY and toAim.Magnitude > 0.001 and AT_NearViewer(origin) then
                            local heading = spread and AT_LoosenShot(toAim.Unit) or toAim.Unit
                            Arguments[2] = heading * math_max(len, toAim.Magnitude + 3)
                            return _originalNamecall(Self, unpack(Arguments, 1, ArgN))
                        end
                    end
                elseif roll and f.Raycast and (Method == "Shapecast" or Method == "Spherecast" or Method == "Blockcast") then
                    local oi, di = 1, 2
                    local origin
                    if Method == "Shapecast" then origin = typeof(Arguments[1]) == "Instance" and Arguments[1].Position or nil
                    elseif Method == "Spherecast" then origin = Arguments[1]; di = 3
                    else origin = typeof(Arguments[1]) == "CFrame" and Arguments[1].Position or nil; di = 3 end
                    local dir = Arguments[di]
                    if typeof(origin) == "Vector3" and typeof(dir) == "Vector3" then
                        local len = dir.Magnitude
                        local toAim = aimPos - origin
                        if len >= AT_MIN_RAY and toAim.Magnitude > 0.001 and AT_NearViewer(origin) then
                            Arguments[di] = toAim.Unit * math_max(len, toAim.Magnitude + 3)
                            return _originalNamecall(Self, unpack(Arguments, 1, ArgN))
                        end
                    end
                end
            end
        end
    end
    return _originalNamecall(Self, ...)
end))

WalkSpeed = {
    Value = 100,
    Showbutton = false,
    Enabled = false
}

JumpPower = {
    Value = 130,
    Showbutton = false,
    Enabled = false
}

DesyncButton = {
    Enabled = false,
    Showbutton = false
}

VW.Buttons = {ws = {}, jp = {}, ds = {}}

function CleanupButton(entry)
    if not entry then return end
    if entry.Connections then
        for _, conn in ipairs(entry.Connections) do
            if conn then
                pcall(function() conn:Disconnect() end)
            end
        end
    end
    if entry.Gui and entry.Gui.Parent then
        pcall(function() entry.Gui:Destroy() end)
    end
    entry.Gui, entry.Frame, entry.Connections = nil, nil, nil
end

function CreateDraggableButton(name, title, position, onClick)
    local gui = Instance.new("ScreenGui")
    gui.Name = name .. "_" .. tostring(math.random(100000, 999999))
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 999998
    Stream.Register(gui)

    local button = Instance.new("TextButton")
    button.Name = title
    button.Size = UDim2.new(0, 120, 0, 50)
    button.Position = position
    button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    button.BackgroundTransparency = 0.3
    button.Text = title .. " OFF"
    button.TextColor3 = Color3.fromRGB(255, 0, 0)
    button.Font = Enum.Font.Code
    button.TextScaled = true
    button.TextWrapped = true
    button.AutoButtonColor = false
    button.Active = true
    button.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = button

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 0, 0)
    stroke.Thickness = 1
    stroke.Parent = button

    local connections = {}
    local drag = {active = false, moved = false, start = nil, origin = nil, lastClick = 0}

    table.insert(connections, button.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            drag.active = true
            drag.moved = false
            drag.start = input.Position
            drag.origin = button.Position
        end
    end))

    table.insert(connections, UserInputService.InputChanged:Connect(function(input)
        if not drag.active then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            local delta = input.Position - drag.start
            if delta.Magnitude > 5 then drag.moved = true end
            if drag.moved then
                button.Position = UDim2.new(
                    drag.origin.X.Scale, drag.origin.X.Offset + delta.X,
                    drag.origin.Y.Scale, drag.origin.Y.Offset + delta.Y
                )
            end
        end
    end))

    table.insert(connections, UserInputService.InputEnded:Connect(function(input)
        if not drag.active then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            drag.active = false
            if not drag.moved then
                local now = tick()
                if now - drag.lastClick > 0.1 then
                    drag.lastClick = now
                    onClick()
                end
            end
        end
    end))

    return gui, button, connections
end

function SetButtonState(button, title, enabled)
    if button then button.Text = title .. (enabled and " ON" or " OFF") end
end

function CreateWalkspeedButton()
    local B = VW.Buttons.ws
    CleanupButton(B)
    B.Gui, B.Frame, B.Connections = CreateDraggableButton("WS", "Speed", UDim2.new(0.02, 0, 0.3, 0), function()
        WalkSpeed.Enabled = not WalkSpeed.Enabled
        SetButtonState(B.Frame, "Speed", WalkSpeed.Enabled)
    end)
    SetButtonState(B.Frame, "Speed", WalkSpeed.Enabled)
end

function DestroyWalkspeedButton()
    CleanupButton(VW.Buttons.ws)
    WalkSpeed.Enabled = false
end

function CreateJumpPowerButton()
    local B = VW.Buttons.jp
    CleanupButton(B)
    B.Gui, B.Frame, B.Connections = CreateDraggableButton("JP", "Jump", UDim2.new(0.02, 0, 0.3, 60), function()
        JumpPower.Enabled = not JumpPower.Enabled
        SetButtonState(B.Frame, "Jump", JumpPower.Enabled)
    end)
    SetButtonState(B.Frame, "Jump", JumpPower.Enabled)
end

function DestroyJumpPowerButton()
    CleanupButton(VW.Buttons.jp)
    JumpPower.Enabled = false
end

function CreateDesyncButton()
    local B = VW.Buttons.ds
    CleanupButton(B)
    B.Gui, B.Frame, B.Connections = CreateDraggableButton("DS", "Desync", UDim2.new(0.02, 0, 0.3, 120), function()
        SetDesyncEnabled(not VW.Desync.Enabled)
        SetButtonState(B.Frame, "Desync", VW.Desync.Enabled)
    end)
    SetButtonState(B.Frame, "Desync", VW.Desync.Enabled)
end

function DestroyDesyncButton()
    CleanupButton(VW.Buttons.ds)
end

RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
    if not WalkSpeed.Enabled then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 or hum.Sit then return end

    local state = hum:GetState()
    if state == Enum_HumanoidStateType_Dead or state == Enum_HumanoidStateType_Ragdoll
        or state == Enum_HumanoidStateType_FallingDown or state == Enum_HumanoidStateType_PlatformStanding
        or state == Enum_HumanoidStateType_Physics then
        return
    end

    local vel = hrp.AssemblyLinearVelocity
    local moveDir = hum.MoveDirection
    local grounded = hum.FloorMaterial ~= Enum.Material.Air

    if moveDir.Magnitude > 0.01 then
        local want = Vector3_new(moveDir.X * WalkSpeed.Value, vel.Y, moveDir.Z * WalkSpeed.Value)
        local nv = vel:Lerp(want, grounded and 0.6 or 0.4)
        hrp.AssemblyLinearVelocity = Vector3_new(nv.X, vel.Y, nv.Z)
    elseif grounded then
        hrp.AssemblyLinearVelocity = Vector3_new(0, vel.Y, 0)
    end
end))

RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
    if not JumpPower.Enabled then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum or hum.Health <= 0 or hum.Sit then return end
    if hum:GetState() == Enum.HumanoidStateType.Jumping then
        local v = hrp.AssemblyLinearVelocity
        if v.Y < JumpPower.Value then
            hrp.AssemblyLinearVelocity = Vector3_new(v.X, JumpPower.Value, v.Z)
        end
    end
end))

local Page = ui.tabs["combat"]

SilentAimSection = track(Page:Section({Name = "Silent Aim", Side = "Left"}))

SilentAimToggleObj = SilentAimSection:Toggle({
    Name = "Enabled",
    Flag = "SilentAimEnabled",
    Default = false,
    Callback = function(a)
        if a and VW.SilentAim.TargetAim then
            VW.SilentAim.Enabled = false
            Library:Notification("Turn off Target Aim first", 2)
            task.defer(function() if SilentAimToggleObj then SilentAimToggleObj.Set(false) end end)
            return
        end
        VW.SilentAim.Enabled = a

    end
})

SilentAimSection:Textbox({
    Name = "Prediction",
    Flag = "SilentAimPrediction",
    Default = tostring_fn(VW.SilentAim.Prediction),
    Callback = function(a)
        local val = tonumber_fn(a)
        if val then VW.SilentAim.Prediction = val end
    end
})

SilentAimSection:Toggle({
    Name = "Spread",
    Flag = "SilentAimPelletSpread",
    Default = false,
    Callback = function(a) VW.SilentAim.PelletSpread = a end
})

SilentAimSection:List({
    Name = "Method",
    Flag = "SilentAimType",
    Options = AimTypeList,
    Default = "Raycast",
    Callback = function(a)
        VW.SilentAim.AimType = a
        VW.SilentAim.Method = a

    end
})

SilentAimSection:Textbox({
    Name = "Accuracy (%)",
    Flag = "SilentAimAccuracy",
    Default = "100",
    Callback = function(a)
        local val = tonumber_fn(a)
        if val then VW.SilentAim.Accuracy = math.clamp(val, 0, 100) end
    end
})

SilentAimSection:List({
    Name = "Aim Part",
    Flag = "SilentAimHitPart",
    Options = AimCore.PartOptions,
    Default = "Root",
    Callback = function(a) VW.SilentAim.HitPart = a end
})

SilentAimSection:Toggle({
    Name = "Target Bounds",
    Flag = "SilentAimHitboxClamp",
    Default = true,
    Callback = function(a) VW.SilentAim.HitboxClamp = a end
})

SilentAimSection:Toggle({
    Name = "Show FOV",
    Flag = "ShowFOV",
    Default = false,
    Callback = function(a)
        VW.SilentAim.ShowFOV = a
        FOVCircle.Visible = a

    end
})

SilentAimSection:Textbox({
    Name = "FOV Size",
    Flag = "FOVSize",
    Default = "150",
    Callback = function(a)
        local val = tonumber_fn(a)
        if val and val > 0 then
            VW.SilentAim.FOVSize = val

        end
    end
})

SilentAimSection:List({
    Name = "FOV Position",
    Flag = "FOVPosition",
    Options = {"Center", "Mouse"},
    Default = "Center",
    Callback = function(a)
        VW.SilentAim.FOVPosition = a

    end
})

HighlightSection = track(Page:Section({Name = "Highlight", Side = "Left"}))

HighlightSection:Toggle({
    Name = "Enabled",
    Flag = "SilentAimHighlightTarget",
    Default = false,
    Callback = function(a)
        VW.SilentAim.HighlightTarget = a
        if not a and VW.SilentAimHighlight then
            VW.SilentAimHighlight.Enabled = false
        end

    end
})

HighlightSection:Colorpicker({
    Name = "Color",
    Flag = "SilentAimHighlightColor",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(State)
        VW.SilentAim.HighlightColor = State
        if VW.SilentAimHighlight then
            VW.SilentAimHighlight.FillColor = State
            VW.SilentAimHighlight.OutlineColor = State
        end

    end
})

AutoPredSection = track(Page:Section({Name = "Auto Prediction", Side = "Left"}))

AutoPredSection:Toggle({
    Name = "Enabled",
    Flag = "SilentAimAutoPred",
    Default = false,
    Callback = function(a)
        VW.SilentAim.AutoPrediction = a

    end
})

AutoPredSection:List({
    Name = "Mode",
    Flag = "SilentAimAPMODE",
    Options = {"Sets Based", "Math Based", "Calculate"},
    Default = "Sets Based",
    Callback = function(a)
        VW.SilentAim.APMODE = a

    end
})

TargetAimSection = track(Page:Section({Name = "Target Aim", Side = "Left"}))

TargetAimToggleObj = TargetAimSection:Toggle({
    Name = "Enabled",
    Flag = "TargetAim",
    Default = false,
    Callback = function(a)
        if a and VW.SilentAim.Enabled then
            VW.SilentAim.TargetAim = false
            Library:Notification("Turn off Silent Aim first", 2)
            task.defer(function() if TargetAimToggleObj then TargetAimToggleObj.Set(false) end end)
            return
        end
        VW.SilentAim.TargetAim = a
        if a then
            Library:Notification("Target Aim: ON - uses Aim Assist's locked target", 2)
        else
            ReleaseTargetAim()
        end

    end
})

TargetAimSection:List({
    Name = "Method",
    Flag = "TargetAimType",
    Options = FrostTA.Modes,
    Default = "FireServer",
    Callback = function(a)
        VW.SilentAim.TargetAimType = a
        VW.SilentAim.TargetAimMethod = a

    end
})

TargetAimSection:Toggle({
    Name = "Auto Prediction",
    Flag = "TargetAimAutoPred",
    Default = false,
    Callback = function(a)
        VW.SilentAim.TargetAimAutoPrediction = a

    end
})

TargetAimSection:List({
    Name = "Auto Pred Mode",
    Flag = "TargetAimAPMODE",
    Options = {"Sets Based", "Math Based", "Calculate"},
    Default = "Sets Based",
    Callback = function(a)
        VW.SilentAim.TargetAimAPMODE = a

    end
})

TargetAimSection:Textbox({
    Name = "Manual Prediction",
    Flag = "TargetAimManualPred",
    Default = tostring(VW.SilentAim.TargetAimPrediction),
    Callback = function(a)
        local val = tonumber(a)
        if val then
            VW.SilentAim.TargetAimPrediction = val

        end
    end
})

AimAssistSection = track(Page:Section({Name = "Aim Assist", Side = "Right"}))

AimAssistSection:Toggle({
    Name = "Enabled",
    Flag = "AimAssistEnabled",
    Default = false,
    Callback = function(a)
        VW.AimAssist.Enabled = a
        if a then
            CreateLockButton("AimAssist", UDim2.new(0.5, -120, 0.5, -40), function()
                VW.AimAssist.Locked = not (VW.AimAssist.Locked or false)
                if VW.AimAssist.Locked then
                    Library:Notification("Aim Assist: LOCKED", 2)
                else
                    VW.CamlockTarget = nil
                    VW.CamlockTargetPart = nil
                    VW.IsLocked = false
                    Library:Notification("Aim Assist: UNLOCKED", 2)
                end
                UpdateLockIcon("AimAssist", VW.AimAssist.Locked)
            end)
            UpdateLockIcon("AimAssist", VW.AimAssist.Locked or false)
        else
            CleanupLockButton("AimAssist")
            VW.CamlockTarget = nil
            VW.CamlockTargetPart = nil
            VW.IsLocked = false
        end

    end
})

AimAssistSection:List({
    Name = "Target Part",
    Flag = "AimAssistPart",
    Options = PartOptions,
    Default = "Head",
    Callback = function(a)
        local partMap = {
            ["Head"] = "Head", ["Torso"] = "UpperTorso", ["Right Arm"] = "RightUpperArm",
            ["Left Arm"] = "LeftUpperArm", ["Right Leg"] = "RightUpperLeg", ["Left Leg"] = "LeftUpperLeg",
            ["Toes"] = "LeftFoot", ["Dick"] = "HumanoidRootPart"
        }
        VW.AimAssist.AimPart = partMap[a] or "Head"

    end
})

AimAssistSection:Textbox({
    Name = "Prediction",
    Flag = "AimAssistPrediction",
    Default = tostring_fn(VW.AimAssistSettings.Prediction),
    Callback = function(a)
        local val = tonumber_fn(a)
        if val then VW.AimAssistSettings.Prediction = val end
    end
})

AimAssistSection:Textbox({
    Name = "Smoothness",
    Flag = "AimAssistSmoothness",
    Default = tostring_fn(VW.AimAssistSettings.Smoothness),
    Callback = function(a)
        local val = tonumber_fn(a)
        if val and val >= 0 and val <= 1 then VW.AimAssistSettings.Smoothness = val end
    end
})

AimAssistSection:Toggle({
    Name = "Auto Air",
    Flag = "AimAssistAutoAir",
    Default = false,
    Callback = function(a)
        VW.AimAssistSettings.AutoAir = a

    end
})

AimAssistSection:Textbox({
    Name = "Air Delay",
    Flag = "AimAssistAirDelay",
    Default = "0.1",
    Callback = function(a)
        local val = tonumber_fn(a)
        if val and val >= 0.1 and val <= 1 then
            VW.AimAssistSettings.AirDelay = val

        end
    end
})

ChecksSection = track(Page:Section({Name = "Checks", Side = "Right"}))

ChecksSection:Toggle({
    Name = "Knocked Check",
    Flag = "KOCheck",
    Default = false,
    Callback = function(a) VW.SilentAim.KOCheck = a end
})

ChecksSection:Toggle({
    Name = "Wall Check",
    Flag = "ChecksWallCheck",
    Default = false,
    Callback = function(a) VW.SilentAim.WallCheck = a end
})

ChecksSection:Toggle({
    Name = "Team Check",
    Flag = "ChecksTeamCheck",
    Default = false,
    Callback = function(a) VW.SilentAim.TeamCheck = a end
})
ChecksSection:Toggle({
    Name = "Death Check",
    Flag = "DeathCheck",
    Default = false,
    Callback = function(a)
        VW.SilentAim.DeathCheck = a

    end
})

ResolverSection = track(Page:Section({Name = "Resolver", Side = "Right"}))

ResolverSection:Toggle({
    Name = "Enabled",
    Flag = "ResolverEnabled",
    Default = false,
    Callback = function(a) VW.SilentAim.Resolver = a end
})

ResolverSection:List({
    Name = "Mode",
    Flag = "ResolverMode",
    Options = {"Standard", "Recalculate", "MoveDirection", "LookVector"},
    Default = "Standard",
    Callback = function(a) VW.SilentAim.ResolverMode = a end
})

ResolverSection:Toggle({
    Name = "Anti Curve",
    Flag = "AntiCurve",
    Default = false,
    Callback = function(a) VW.SilentAim.AntiCurve = a end
})

ResolverSection:Toggle({
    Name = "Vertical Prediction",
    Flag = "UseVerticalPred",
    Default = false,
    Callback = function(a) VW.SilentAim.UseVerticalPred = a end
})

ResolverSection:Textbox({
    Name = "Horizontal",
    Flag = "HorizontalPred",
    Default = tostring_fn(VW.SilentAim.HorizontalPred),
    Callback = function(a)
        local val = tonumber_fn(a)
        if val then VW.SilentAim.HorizontalPred = val end
    end
})

ResolverSection:Textbox({
    Name = "Vertical",
    Flag = "VerticalPred",
    Default = tostring_fn(VW.SilentAim.VerticalPred),
    Callback = function(a)
        local val = tonumber_fn(a)
        if val then VW.SilentAim.VerticalPred = val end
    end
})

local RagebotPage = ui.tabs["rage"]

function RageColorFrom(State)
    if typeof(State) == "table" then State = State.c or State.Color or State[1] end
    return typeof(State) == "Color3" and State or nil
end

SilentSection = track(RagebotPage:Section({Name = "Silent Aim", Side = "Left"}))

SilentSection:Toggle({
    Name = "Enabled",
    Flag = "RageSilentAimEnabled",
    Default = false,
    Callback = function(a)
        VW.RageSilentAim.Enabled = a
        if not a then
            VW.RageSilentAim.Locked = false
            VW.RageSilentAim.TargetPlayer = nil
            VW.RageSilentAim.AimPart = nil
            VW.RageSilentAim.AimPosition = nil
            VW.RageSilentAimHighlight.Enabled = false
            VW.RageSilentAimChams.Enabled = false
            VW.RageSilentAim.NotifiedLocked = false
            VW.RageSilentAim.NotifiedUnlocked = false
            DestroyRageSilentAimLock()
            Library:Notification("Rage Silent Aim: OFF", 2)
        else
            VW.RageSilentAim.NotifiedLocked = false
            VW.RageSilentAim.NotifiedUnlocked = false
            CreateRageSilentAimLock()
            Library:Notification("Rage Silent Aim: ON - Click Lock Button to Lock Target", 2)
        end
    end
})

SilentSection:List({
    Name = "Method",
    Flag = "RageSilentAimType",
    Options = RageAimTypeList,
    Default = "Raycast",
    Callback = function(a)
        VW.RageSilentAim.AimType = a
        VW.RageSilentAim.Method = a
    end
})

SilentSection:List({
    Name = "Aim Part",
    Flag = "RageSilentAimHitPart",
    Options = AimCore.PartOptions,
    Default = "Head",
    Callback = function(a) VW.RageSilentAim.HitPart = a end
})

SilentSection:Toggle({
    Name = "Anti Aim Viewer",
    Flag = "RageAntiAimViewer",
    Default = false,
    Callback = function(a)
        VW.RageSilentAim.AntiAimViewer = a
    end
})

PredictionSection = track(RagebotPage:Section({Name = "Prediction", Side = "Left"}))

PredictionSection:List({
    Name = "Mode",
    Flag = "RageSilentAimPredMode",
    Options = {"Manual", "Sets Based", "Math Based", "Calculate"},
    Default = "Manual",
    Callback = function(a)
        local auto = a ~= "Manual"
        VW.RageSilentAim.AutoPrediction = auto
        if auto then VW.RageSilentAim.APMODE = a end
    end
})

PredictionSection:Textbox({
    Name = "Manual Value",
    Flag = "RageSilentAimManualPred",
    Default = tostring(VW.RageSilentAim.Prediction),
    Callback = function(a)
        local val = tonumber(a)
        if val then VW.RageSilentAim.Prediction = val end
    end
})

VisualsSection = track(RagebotPage:Section({Name = "Target Visuals", Side = "Left"}))

VisualsSection:Toggle({
    Name = "Highlight",
    Flag = "RageSilentAimHighlight",
    Default = false,
    Callback = function(a)
        VW.RageSilentAim.HighlightTarget = a
    end
})

VisualsSection:Toggle({
    Name = "Chams",
    Flag = "RageSilentAimChams",
    Default = false,
    Callback = function(a)
        VW.RageSilentAim.TargetChams = a
    end
})

VisualsSection:Colorpicker({
    Name = "Chams Colour",
    Flag = "RageSilentAimChamsColor",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(State)
        local c = RageColorFrom(State)
        if not c then return end
        VW.RageSilentAim.TargetChamsColor = c
        VW.RageSilentAimChams.FillColor = c
        VW.RageSilentAimChams.OutlineColor = c
    end
})

WalkSpeedSection = track(RagebotPage:Section({Name = "WalkSpeed", Side = "Left"}))

WalkSpeedSection:Toggle({
    Name = "Show Button",
    Flag = "WalkspeedToggle",
    Default = false,
    Callback = function(a)
        if a then CreateWalkspeedButton() else DestroyWalkspeedButton() end
    end
})

WalkSpeedSection:Textbox({
    Name = "Value",
    Flag = "WalkspeedValue",
    Default = "100",
    Callback = function(a)
        local val = tonumber(a)
        if val then
            WalkSpeed.Value = math_clamp(val, 0, 1000)
        end
    end
})

JumpPowerSection = track(RagebotPage:Section({Name = "JumpPower", Side = "Left"}))

JumpPowerSection:Toggle({
    Name = "Show Button",
    Flag = "JumppowerToggle",
    Default = false,
    Callback = function(a)
        if a then CreateJumpPowerButton() else DestroyJumpPowerButton() end
    end
})

JumpPowerSection:Textbox({
    Name = "Value",
    Flag = "JumppowerValue",
    Default = "130",
    Callback = function(a)
        local val = tonumber(a)
        if val then
            JumpPower.Value = math_clamp(val, 0, 500)
        end
    end
})

DesyncSection = track(RagebotPage:Section({Name = "Desync", Side = "Right"}))

DesyncSection:Toggle({
    Name = "Enabled",
    Flag = "DesyncEnabled",
    Default = false,
    Callback = function(a)
        SetDesyncEnabled(a)
    end
})

DesyncSection:List({
    Name = "Mode",
    Flag = "DesyncMode",
    Options = {"Smart Mix", "Decoy", "Void", "Void Spam", "Underground", "Destroy Cheaters", "Random"},
    Default = "Smart Mix",
    Callback = function(a)
        VW.Desync.Mode = a
    end
})

DesyncSection:Textbox({
    Name = "Amount",
    Flag = "DesyncAmount",
    Default = tostring(VW.Desync.RandomAmount),
    Callback = function(a)
        local val = tonumber(a)
        if val then VW.Desync.RandomAmount = math_clamp(val, 4, 200) end
    end
})

DesyncSection:Toggle({
    Name = "Show Button",
    Flag = "DesyncShowButton",
    Default = false,
    Callback = function(a)
        if a then CreateDesyncButton() else DestroyDesyncButton() end
    end
})

IndicatorSection = track(RagebotPage:Section({Name = "Desync Indicator", Side = "Right"}))

IndicatorSection:Toggle({
    Name = "Enabled",
    Flag = "DesyncIndicator",
    Default = false,
    Callback = function(a)
        VW.Desync.Indicator.Enabled = a
        if a then SetupDesyncVisuals() end
    end
})

IndicatorSection:Toggle({
    Name = "Spin",
    Flag = "DesyncIndicatorSpin",
    Default = false,
    Callback = function(a)
        VW.Desync.Indicator.Spin = a
    end
})

IndicatorSection:Textbox({
    Name = "Size",
    Flag = "DesyncIndicatorSize",
    Default = "55",
    Callback = function(a)
        local val = tonumber(a)
        if val then VW.Desync.Indicator.Size = math_clamp(val, 20, 150) end
    end
})

IndicatorSection:Colorpicker({
    Name = "Colour",
    Flag = "DesyncVizColor",
    Default = Color3.fromRGB(255, 255, 255),
    Callback = function(State)
        local c = RageColorFrom(State)
        if c then VW.Desync.Indicator.Color = c end
    end
})

StrafeSection = track(RagebotPage:Section({Name = "Target Strafe", Side = "Right"}))

StrafeSection:Toggle({
    Name = "Enabled",
    Flag = "TargetStrafeEnabled",
    Default = false,
    Callback = function(a)
        VW.TargetStrafe.Enabled = a
        if a then
            StartTargetStrafe()
            Library:Notification("Target Strafe: ON (needs a locked Ragebot, Rage Silent Aim or Aim Assist target)", 2)
        else
            StopTargetStrafe()
            Library:Notification("Target Strafe: OFF", 2)
        end
    end
})

StrafeSection:List({
    Name = "Type",
    Flag = "TargetStrafeType",
    Options = {"Orbit", "Pendulum", "Random", "Pulse"},
    Default = "Orbit",
    Callback = function(a)
        VW.TargetStrafe.Type = a
    end
})

StrafeSection:Textbox({
    Name = "Speed",
    Flag = "TargetStrafeSpeed",
    Default = tostring_fn(VW.TargetStrafe.Speed),
    Callback = function(a)
        local val = tonumber_fn(a)
        if val and val > 0 and val <= 200 then VW.TargetStrafe.Speed = val end
    end
})

StrafeSection:Textbox({
    Name = "Distance",
    Flag = "TargetStrafeDistance",
    Default = tostring_fn(VW.TargetStrafe.Distance),
    Callback = function(a)
        local val = tonumber_fn(a)
        if val and val > 0 and val <= 50 then VW.TargetStrafe.Distance = val end
    end
})

StrafeSection:Textbox({
    Name = "Height",
    Flag = "TargetStrafeHeight",
    Default = tostring_fn(VW.TargetStrafe.Height),
    Callback = function(a)
        local val = tonumber_fn(a)
        if val and val >= -20 and val <= 50 then VW.TargetStrafe.Height = val end
    end
})

local VisualPage = ui.tabs["visuals"]
local WorldPage = ui.tabs["world"]
VW.WorldVisuals = {NightMode = false, Fullbright = false, Streamproof = false, NightBrightness = 0.2}
PresetSection = track(WorldPage:Section({Name = "Presets", Side = "Right"}))

PresetSection:Toggle({
    Name = "Night Mode",
    Flag = "NightMode",
    Default = false,
    Callback = function(a)
        VW.WorldVisuals.NightMode = a
        local lighting = game:GetService("Lighting")
        if a then
            if not VW.WorldVisuals.OriginalAmbient then
                VW.WorldVisuals.OriginalAmbient = lighting.Ambient
                VW.WorldVisuals.OriginalBrightness = lighting.Brightness
                VW.WorldVisuals.OriginalShadows = lighting.GlobalShadows
            end
            lighting.Ambient = Color3.fromRGB(40, 40, 60)
            lighting.Brightness = VW.WorldVisuals.NightBrightness
            lighting.GlobalShadows = true
            if not lighting:FindFirstChild("AurexaHubNight") then
                local cc = Instance.new("ColorCorrectionEffect")
                cc.Name = "AurexaHubNight"
                cc.Brightness = -0.15
                cc.Contrast = 0.1
                cc.TintColor = Color3.fromRGB(140, 140, 200)
                cc.Parent = lighting
            end
        else
            if VW.WorldVisuals.OriginalAmbient then
                lighting.Ambient = VW.WorldVisuals.OriginalAmbient
                lighting.Brightness = VW.WorldVisuals.OriginalBrightness
                lighting.GlobalShadows = VW.WorldVisuals.OriginalShadows
            end
            local cc = lighting:FindFirstChild("AurexaHubNight")
            if cc then cc:Destroy() end
        end

    end
})

PresetSection:Textbox({
    Name = "Night Brightness",
    Flag = "NightBrightness",
    Default = "0.2",
    Callback = function(a)
        local val = tonumber_fn(a)
        if val then
            VW.WorldVisuals.NightBrightness = val
            if VW.WorldVisuals.NightMode then
                game:GetService("Lighting").Brightness = val
            end

        end
    end
})

PresetSection:Toggle({
    Name = "Fullbright",
    Flag = "Fullbright",
    Default = false,
    Callback = function(a)
        VW.WorldVisuals.Fullbright = a
        local lighting = game:GetService("Lighting")
        if a then
            if not VW.WorldVisuals.OriginalAmbient then
                VW.WorldVisuals.OriginalAmbient = lighting.Ambient
                VW.WorldVisuals.OriginalBrightness = lighting.Brightness
                VW.WorldVisuals.OriginalShadows = lighting.GlobalShadows
            end
            lighting.Ambient = Color3.fromRGB(255, 255, 255)
            lighting.Brightness = 10
            lighting.GlobalShadows = false
            for _, v in pairs(lighting:GetDescendants()) do
                if v:IsA("Atmosphere") then
                    v.Density = 0
                end
            end
        else
            if VW.WorldVisuals.OriginalAmbient then
                lighting.Ambient = VW.WorldVisuals.OriginalAmbient
                lighting.Brightness = VW.WorldVisuals.OriginalBrightness
                lighting.GlobalShadows = VW.WorldVisuals.OriginalShadows
            end
        end

    end
})

StreamSection = track(WorldPage:Section({Name = "Streamproof", Side = "Left"}))

StreamSection:Toggle({
    Name = "Streamproof",
    Flag = "Streamproof",
    Default = false,
    Callback = function(a)
        VW.WorldVisuals.Streamproof = a
        if a then pcall(function() Stream.Protect(library.Holder.Parent) end) end
        Stream.Apply(a)
        if a then
            Library:Notification(Stream.HasDrawing() and "Streamproof: ON - ESP + FOV drawn through Drawing, GUIs moved to the hidden container" or "Streamproof: ON - GUIs protected (no Drawing library, ESP stays on GUI)", 3)
        else
            Library:Notification("Streamproof: OFF", 2)
        end

    end
})

VW.Weather = {
    Rain = false,
    Snow = false,
    Fog = false,
    RainIntensity = 500,
    SnowIntensity = 300,
    FogDensity = 0.5,
    RainColor = Color3.fromRGB(180, 190, 200),
    SnowColor = Color3.fromRGB(255, 255, 255),
    FogColor = Color3.fromRGB(200, 200, 200),
    RainObj = nil,
    SnowObj = nil,
    FogObj = nil,
    RainConn = nil,
    SnowConn = nil,
}

local function makeWeatherPart(name)
    local p = Instance.new("Part")
    p.Name = name
    p.Anchored = true
    p.CanCollide = false
    p.Transparency = 1
    p.Size = Vector3.new(100, 1, 100)
    p.Position = Vector3.new(0, 100, 0)
    p.Parent = workspace
    return p
end

local function setupRain()
    if VW.Weather.RainObj then VW.Weather.RainObj:Destroy() end
    local part = makeWeatherPart("AurexaHubRain")
    part.CFrame = CFrame.Angles(math.pi, 0, 0)

    local att = Instance.new("Attachment")
    att.Name = "RainAtt"
    att.WorldPosition = part.Position
    att.Parent = part

    local em = Instance.new("ParticleEmitter")
    em.Name = "RainEmitter"
    em.Color = ColorSequence.new(VW.Weather.RainColor)
    em.Size = NumberSequence.new(0.25, 0.1)
    em.Transparency = NumberSequence.new(0.15, 0.5)
    em.Lifetime = NumberRange.new(1, 2.5)
    em.Rate = VW.Weather.RainIntensity
    em.Speed = NumberRange.new(15, 30)
    em.SpreadAngle = Vector2.new(15, 15)
    em.Acceleration = Vector3.new(0, -10, 0)
    em.LockedToPart = true
    em.Texture = "rbxassetid://258128463"
    em.Parent = att

    VW.Weather.RainObj = part

    if VW.Weather.RainConn then VW.Weather.RainConn:Disconnect() end
    VW.Weather.RainConn = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
        if not VW.Weather.Rain or not VW.Weather.RainObj then return end
        local cam = Camera
        if cam then
            local pos = cam.CFrame.Position + Vector3.new(0, 45, 0)
            VW.Weather.RainObj.CFrame = CFrame.new(pos) * CFrame.Angles(math.pi, 0, 0)
        end
    end))
end

local function setupSnow()
    if VW.Weather.SnowObj then VW.Weather.SnowObj:Destroy() end
    local part = makeWeatherPart("AurexaHubSnow")
    local att = Instance.new("Attachment")
    att.Name = "SnowAtt"
    att.Parent = part

    local em = Instance.new("ParticleEmitter")
    em.Name = "SnowEmitter"
    em.Color = ColorSequence.new(VW.Weather.SnowColor)
    em.Size = NumberSequence.new(0.3, 0.1)
    em.Transparency = NumberSequence.new(0.2, 0.6)
    em.Lifetime = NumberRange.new(2, 4)
    em.Rate = VW.Weather.SnowIntensity
    em.Speed = NumberRange.new(5, 15)
    em.SpreadAngle = Vector2.new(180, 180)
    em.Acceleration = Vector3.new(0, -5, 0)
    em.Rotation = NumberRange.new(0, 360)
    em.RotSpeed = NumberRange.new(-30, 30)
    em.Texture = "rbxassetid://258128463"
    em.Parent = att

    VW.Weather.SnowObj = part

    if VW.Weather.SnowConn then VW.Weather.SnowConn:Disconnect() end
    VW.Weather.SnowConn = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function()
        if not VW.Weather.Snow or not VW.Weather.SnowObj then return end
        local cam = Camera
        if cam then
            VW.Weather.SnowObj.CFrame = cam.CFrame * CFrame.new(0, 30, -20)
        end
    end))
end

local function setupFog()
    local lighting = game:GetService("Lighting")
    if not VW.Weather.FogObj then
        local atmo = Instance.new("Atmosphere")
        atmo.Name = "AurexaHubFog"
        atmo.Parent = lighting
        VW.Weather.FogObj = atmo
    end
    local atmo = VW.Weather.FogObj
    atmo.Density = VW.Weather.FogDensity
    atmo.Color = VW.Weather.FogColor
    atmo.Haze = 2
    atmo.Glare = 0.5
end

local function destroyRain()
    if VW.Weather.RainConn then VW.Weather.RainConn:Disconnect(); VW.Weather.RainConn = nil end
    if VW.Weather.RainObj then VW.Weather.RainObj:Destroy(); VW.Weather.RainObj = nil end
end

local function destroySnow()
    if VW.Weather.SnowConn then VW.Weather.SnowConn:Disconnect(); VW.Weather.SnowConn = nil end
    if VW.Weather.SnowObj then VW.Weather.SnowObj:Destroy(); VW.Weather.SnowObj = nil end
end

local function destroyFog()
    if VW.Weather.FogObj then VW.Weather.FogObj:Destroy(); VW.Weather.FogObj = nil end
end

WeatherSection = track(WorldPage:Section({Name = "Weather", Side = "Right"}))

WeatherSection:Toggle({
    Name = "Rain",
    Flag = "WeatherRain",
    Default = false,
    Callback = function(a)
        VW.Weather.Rain = a
        if a then setupRain() else destroyRain() end

    end
})

WeatherSection:Textbox({
    Name = "Rain Intensity",
    Flag = "RainIntensity",
    Default = "500",
    Callback = function(a)
        local val = tonumber_fn(a)
        if val and val >= 0 then
            VW.Weather.RainIntensity = val
            if VW.Weather.Rain and VW.Weather.RainObj then
                local att = VW.Weather.RainObj:FindFirstChild("RainAtt")
                if att then
                    local em = att:FindFirstChild("RainEmitter")
                    if em then em.Rate = val end
                end
            end

        end
    end
})

WeatherSection:Colorpicker({
    Name = "Rain Color",
    Flag = "RainColor",
    Default = Color3.fromRGB(180, 190, 200),
    Callback = function(State)
        VW.Weather.RainColor = State
        if VW.Weather.Rain and VW.Weather.RainObj then
            local att = VW.Weather.RainObj:FindFirstChild("RainAtt")
            if att then
                local em = att:FindFirstChild("RainEmitter")
                if em then em.Color = ColorSequence.new(State) end
            end
        end

    end
})

WeatherSection:Toggle({
    Name = "Snow",
    Flag = "WeatherSnow",
    Default = false,
    Callback = function(a)
        VW.Weather.Snow = a
        if a then setupSnow() else destroySnow() end

    end
})

WeatherSection:Textbox({
    Name = "Snow Intensity",
    Flag = "SnowIntensity",
    Default = "300",
    Callback = function(a)
        local val = tonumber_fn(a)
        if val and val >= 0 then
            VW.Weather.SnowIntensity = val
            if VW.Weather.Snow and VW.Weather.SnowObj then
                local att = VW.Weather.SnowObj:FindFirstChild("SnowAtt")
                if att then
                    local em = att:FindFirstChild("SnowEmitter")
                    if em then em.Rate = val end
                end
            end

        end
    end
})

WeatherSection:Colorpicker({
    Name = "Snow Color",
    Flag = "SnowColor",
    Default = Color3.fromRGB(255, 255, 255),
    Callback = function(State)
        VW.Weather.SnowColor = State
        if VW.Weather.Snow and VW.Weather.SnowObj then
            local att = VW.Weather.SnowObj:FindFirstChild("SnowAtt")
            if att then
                local em = att:FindFirstChild("SnowEmitter")
                if em then em.Color = ColorSequence.new(State) end
            end
        end

    end
})

WeatherSection:Toggle({
    Name = "Weather Fog",
    Flag = "WeatherFog",
    Default = false,
    Callback = function(a)
        VW.Weather.Fog = a
        if a then setupFog() else destroyFog() end

    end
})

WeatherSection:Textbox({
    Name = "Weather Fog Density",
    Flag = "FogDensity",
    Default = "0.5",
    Callback = function(a)
        local val = tonumber_fn(a)
        if val and val >= 0 and val <= 1 then
            VW.Weather.FogDensity = val
            if VW.Weather.Fog and VW.Weather.FogObj then
                VW.Weather.FogObj.Density = val
            end

        end
    end
})

WeatherSection:Colorpicker({
    Name = "Weather Fog Color",
    Flag = "FogColor",
    Default = Color3.fromRGB(200, 200, 200),
    Callback = function(State)
        VW.Weather.FogColor = State
        if VW.Weather.Fog and VW.Weather.FogObj then
            VW.Weather.FogObj.Color = State
        end

    end
})

do
    local Lighting = game:GetService("Lighting")
    local MainColor = Color3.fromHex("111184")
    local LightColor = Color3.fromHex("FFFFFF")

    local function Num(a, lo, hi)
        local v = tonumber(a)
        if not v then return nil end
        return math.clamp(v, lo, hi)
    end

    local Skybox = {}
    pcall(function()
        Skybox = loadstring(game:HttpGet("https://raw.githubusercontent.com/haalfiperth/Elisium/refs/heads/main/Deps/Skyboxes.lua"))()
    end)
    if type(Skybox) ~= "table" then Skybox = {} end
    local ExtraSkies = {
        ["GreenHaze"] = { SunAngularSize = 0, SkyboxUp = "rbxassetid://160193458", SkyboxDn = "rbxassetid://160193466", SkyboxFt = "rbxassetid://160193461", SkyboxBk = "rbxassetid://160193404", SkyboxLf = "rbxassetid://160193469", SkyboxRt = "rbxassetid://160193463" },
        ["Space2"] = { StarCount = 3000, SunAngularSize = 11, MoonAngularSize = 20, SkyboxUp = "rbxassetid://11844053742", SkyboxDn = "rbxassetid://11844069700", SkyboxFt = "rbxassetid://11844067209", SkyboxBk = "rbxassetid://11844076072", SkyboxLf = "rbxassetid://11844063543", SkyboxRt = "rbxassetid://11844058446", MoonTextureId = "rbxassetid://11844121592" },
        ["PinkMountains"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0, SkyboxUp = "rbxassetid://160188588", SkyboxDn = "rbxassetid://160188614", SkyboxFt = "rbxassetid://160188609", SkyboxBk = "rbxassetid://160188495", SkyboxLf = "rbxassetid://160188589", SkyboxRt = "rbxassetid://160188597" },
        ["Valentines"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0, SkyboxUp = "rbxassetid://11427771954", SkyboxDn = "rbxassetid://11427770685", SkyboxFt = "rbxassetid://11427769401", SkyboxBk = "rbxassetid://11427769401", SkyboxLf = "rbxassetid://11427769401", SkyboxRt = "rbxassetid://11427769401" },
        ["PinkArt"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0, SkyboxUp = "rbxassetid://79190209626172", SkyboxDn = "rbxassetid://78865378050055", SkyboxFt = "rbxassetid://104560113223878", SkyboxBk = "rbxassetid://71607054149497", SkyboxLf = "rbxassetid://80395333901607", SkyboxRt = "rbxassetid://87570388049514" },
        ["PurplePlanet"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0, SkyboxUp = "rbxassetid://16262366016", SkyboxDn = "rbxassetid://16262358026", SkyboxFt = "rbxassetid://16262360469", SkyboxBk = "rbxassetid://16262356578", SkyboxLf = "rbxassetid://16262362003", SkyboxRt = "rbxassetid://16262363873", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Blizzard"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0, SkyboxUp = "rbxassetid://16653228333", SkyboxDn = "rbxassetid://16653222701", SkyboxFt = "rbxassetid://16653224051", SkyboxBk = "rbxassetid://16653221738", SkyboxLf = "rbxassetid://16653225849", SkyboxRt = "rbxassetid://16653227200", SunTextureId = "rbxassetid://6196665106", MoonTextureId = "rbxassetid://6444320592" },
        ["Winter"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://155674931", SkyboxDn = "rbxassetid://155674246", SkyboxFt = "rbxassetid://155657609", SkyboxBk = "rbxassetid://155657655", SkyboxLf = "rbxassetid://155657671", SkyboxRt = "rbxassetid://155657619", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["FlamingSunset"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://415688354", SkyboxDn = "rbxassetid://415688193", SkyboxFt = "rbxassetid://415688242", SkyboxBk = "rbxassetid://415688378", SkyboxLf = "rbxassetid://415688310", SkyboxRt = "rbxassetid://415688274", SunTextureId = "rbxassetid://6196665106", MoonTextureId = "rbxassetid://6444320592" },
        ["Mountains"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0, SkyboxUp = "rbxassetid://15359412677", SkyboxDn = "rbxassetid://15359411132", SkyboxFt = "rbxassetid://15359412131", SkyboxBk = "rbxassetid://15359410490", SkyboxLf = "rbxassetid://15359411633", SkyboxRt = "rbxassetid://15359417656", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["FPSBoost"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://11457548274", SkyboxDn = "rbxassetid://11457548274", SkyboxFt = "rbxassetid://11457548274", SkyboxBk = "rbxassetid://11457548274", SkyboxLf = "rbxassetid://11457548274", SkyboxRt = "rbxassetid://11457548274", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["AestheticMountains"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://15470207755", SkyboxDn = "rbxassetid://15470151245", SkyboxFt = "rbxassetid://15470200128", SkyboxBk = "rbxassetid://15470198023", SkyboxLf = "rbxassetid://15470202648", SkyboxRt = "rbxassetid://15470204862", SunTextureId = "rbxassetid://6196665106", MoonTextureId = "rbxassetid://6444320592" },
        ["BetterNight3"] = { StarCount = 500, SunAngularSize = 21, MoonAngularSize = 1.5, SkyboxUp = "rbxassetid://2670644331", SkyboxDn = "rbxassetid://2670643365", SkyboxFt = "rbxassetid://2670643214", SkyboxBk = "rbxassetid://2670643994", SkyboxLf = "rbxassetid://2670643070", SkyboxRt = "rbxassetid://2670644173", SunTextureId = "rbxassetid://6196665106", MoonTextureId = "rbxassetid://1075087760" },
        ["Galaxy2"] = { StarCount = 500, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://14164405298", SkyboxDn = "rbxassetid://14164386126", SkyboxFt = "rbxassetid://14164389230", SkyboxBk = "rbxassetid://14164368678", SkyboxLf = "rbxassetid://14164398493", SkyboxRt = "rbxassetid://14164402782", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Aesthetic3"] = { StarCount = 500, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://151165227", SkyboxDn = "rbxassetid://151165197", SkyboxFt = "rbxassetid://151165224", SkyboxBk = "rbxassetid://151165214", SkyboxLf = "rbxassetid://151165191", SkyboxRt = "rbxassetid://151165206", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["PurpleSpace"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://15983964246", SkyboxDn = "rbxassetid://15983966825", SkyboxFt = "rbxassetid://5260817288", SkyboxBk = "rbxassetid://15983968922", SkyboxLf = "rbxassetid://15983967420", SkyboxRt = "rbxassetid://15983966246", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Pink"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://271077958", SkyboxDn = "rbxassetid://271077243", SkyboxFt = "rbxassetid://271042556", SkyboxBk = "rbxassetid://271042516", SkyboxLf = "rbxassetid://271042310", SkyboxRt = "rbxassetid://271042467", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["PurpleNight"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://5084576400", SkyboxDn = "rbxassetid://5260653793", SkyboxFt = "rbxassetid://5260817288", SkyboxBk = "rbxassetid://5260808177", SkyboxLf = "rbxassetid://5260800833", SkyboxRt = "rbxassetid://5260800833", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Flame"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0, SkyboxUp = "rbxassetid://6286790025", SkyboxDn = "rbxassetid://6286782353", SkyboxFt = "rbxassetid://6286784186", SkyboxBk = "rbxassetid://6286780109", SkyboxLf = "rbxassetid://6286785801", SkyboxRt = "rbxassetid://6286788245", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Galaxy3"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://14543371676", SkyboxDn = "rbxassetid://14543358958", SkyboxFt = "rbxassetid://14543257810", SkyboxBk = "rbxassetid://14543264135", SkyboxLf = "rbxassetid://14543275895", SkyboxRt = "rbxassetid://14543280890", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Storm"] = { SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://1618913654", SkyboxDn = "rbxassetid://1618913943", SkyboxFt = "rbxassetid://1618913244", SkyboxBk = "rbxassetid://1618912481", SkyboxLf = "rbxassetid://1618912849", SkyboxRt = "rbxassetid://1618911568", SunTextureId = "rbxassetid://1084351190", MoonTextureId = "rbxassetid://1075087760" },
        ["Milkyway"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://137817405681365", SkyboxDn = "rbxassetid://108406529909981", SkyboxFt = "rbxassetid://104400530594543", SkyboxBk = "rbxassetid://129876530632297", SkyboxLf = "rbxassetid://73372229972523", SkyboxRt = "rbxassetid://87408857415924", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["PurpleClouds"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0, SkyboxUp = "rbxassetid://570557727", SkyboxDn = "rbxassetid://570557775", SkyboxFt = "rbxassetid://570557559", SkyboxBk = "rbxassetid://570557514", SkyboxLf = "rbxassetid://570557620", SkyboxRt = "rbxassetid://570557672", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["BlueClouds"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://591059642", SkyboxDn = "rbxassetid://591059876", SkyboxFt = "rbxassetid://591058104", SkyboxBk = "rbxassetid://591058823", SkyboxLf = "rbxassetid://591057861", SkyboxRt = "rbxassetid://591057625", SunTextureId = "rbxassetid://6196665106", MoonTextureId = "rbxassetid://6444320592" },
        ["BetterNight"] = { StarCount = 3000, SkyboxUp = "rbxassetid://15470303050", SkyboxDn = "rbxassetid://15470291746", SkyboxFt = "rbxassetid://15470294431", SkyboxBk = "rbxassetid://15470289121", SkyboxLf = "rbxassetid://15470297162", SkyboxRt = "rbxassetid://15470299887" },
        ["Cloudy"] = { StarCount = 3000, SkyboxUp = "rbxassetid://4495867486", SkyboxDn = "rbxassetid://4495864887", SkyboxFt = "rbxassetid://4495865458", SkyboxBk = "rbxassetid://4495864450", SkyboxLf = "rbxassetid://4495866035", SkyboxRt = "rbxassetid://4495866584" },
        ["NetherWorld"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://14365019327", SkyboxDn = "rbxassetid://14365023350", SkyboxFt = "rbxassetid://14365018399", SkyboxBk = "rbxassetid://14365019002", SkyboxLf = "rbxassetid://14365018705", SkyboxRt = "rbxassetid://14365018143", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["NewYork"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://11333967970", SkyboxDn = "rbxassetid://11333969768", SkyboxFt = "rbxassetid://11333964303", SkyboxBk = "rbxassetid://11333973069", SkyboxLf = "rbxassetid://11333971332", SkyboxRt = "rbxassetid://11333982864", SunTextureId = "rbxassetid://6196665106", MoonTextureId = "rbxassetid://6444320592" },
        ["Purple2"] = { StarCount = 3000, SunAngularSize = 11, MoonAngularSize = 0, SkyboxUp = "rbxassetid://8107849791", SkyboxDn = "rbxassetid://6444884785", SkyboxFt = "rbxassetid://8107841671", SkyboxBk = "rbxassetid://8107841671", SkyboxLf = "rbxassetid://8107841671", SkyboxRt = "rbxassetid://8107841671", SunTextureId = "rbxassetid://6196665106", MoonTextureId = "rbxassetid://6444320592" },
        ["FunnyStorm"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0, SkyboxUp = "rbxassetid://6280942402", SkyboxDn = "rbxassetid://6280935347", SkyboxFt = "rbxassetid://6280936575", SkyboxBk = "rbxassetid://6280934001", SkyboxLf = "rbxassetid://6280938749", SkyboxRt = "rbxassetid://6280940989", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Galaxy"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://159454288", SkyboxDn = "rbxassetid://159454296", SkyboxFt = "rbxassetid://159454293", SkyboxBk = "rbxassetid://159454299", SkyboxLf = "rbxassetid://159454293", SkyboxRt = "rbxassetid://159454293", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["BlueSpace"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 0, SkyboxUp = "rbxassetid://16876552681", SkyboxDn = "rbxassetid://16876543880", SkyboxFt = "rbxassetid://16876546384", SkyboxBk = "rbxassetid://16876541778", SkyboxLf = "rbxassetid://16876548320", SkyboxRt = "rbxassetid://16876550345", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Purple3"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://433274285", SkyboxDn = "rbxassetid://433274194", SkyboxFt = "rbxassetid://433274131", SkyboxBk = "rbxassetid://433274085", SkyboxLf = "rbxassetid://433274370", SkyboxRt = "rbxassetid://433274429", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Nebula2"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://16932810138", SkyboxDn = "rbxassetid://16932797813", SkyboxFt = "rbxassetid://16932800523", SkyboxBk = "rbxassetid://16932794531", SkyboxLf = "rbxassetid://16932803722", SkyboxRt = "rbxassetid://16932806825", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Nebula"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://5260824661", SkyboxDn = "rbxassetid://5260653793", SkyboxFt = "rbxassetid://5260817288", SkyboxBk = "rbxassetid://5260808177", SkyboxLf = "rbxassetid://5260800833", SkyboxRt = "rbxassetid://5260811073", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["LunarNight"] = { StarCount = 0, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://187712111", SkyboxDn = "rbxassetid://187712428", SkyboxFt = "rbxassetid://187712836", SkyboxBk = "rbxassetid://187713366", SkyboxLf = "rbxassetid://187713755", SkyboxRt = "rbxassetid://187714525", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Purple"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://8539981085", SkyboxDn = "rbxassetid://8539981943", SkyboxFt = "rbxassetid://8539981721", SkyboxBk = "rbxassetid://8539982183", SkyboxLf = "rbxassetid://8539981424", SkyboxRt = "rbxassetid://8539980766", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Hell"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 11, SkyboxUp = "rbxassetid://11730857150", SkyboxDn = "rbxassetid://11730842997", SkyboxFt = "rbxassetid://11730849615", SkyboxBk = "rbxassetid://11730840088", SkyboxLf = "rbxassetid://11730852920", SkyboxRt = "rbxassetid://11730855491", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Nebula6"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://16694204069", SkyboxDn = "rbxassetid://16694190947", SkyboxFt = "rbxassetid://16694194795", SkyboxBk = "rbxassetid://16694187412", SkyboxLf = "rbxassetid://16694197080", SkyboxRt = "rbxassetid://16694200892", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["DarkishPink"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://570555929", SkyboxDn = "rbxassetid://570555964", SkyboxFt = "rbxassetid://570555800", SkyboxBk = "rbxassetid://570555736", SkyboxLf = "rbxassetid://570555840", SkyboxRt = "rbxassetid://570555882", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["RedNight"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://401664936", SkyboxDn = "rbxassetid://401664862", SkyboxFt = "rbxassetid://401664960", SkyboxBk = "rbxassetid://401664839", SkyboxLf = "rbxassetid://401664881", SkyboxRt = "rbxassetid://401664901", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Space"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://166510114", SkyboxDn = "rbxassetid://166510057", SkyboxFt = "rbxassetid://166510116", SkyboxBk = "rbxassetid://166509999", SkyboxLf = "rbxassetid://166510092", SkyboxRt = "rbxassetid://166510131", SunTextureId = "rbxassetid://8281961896", MoonTextureId = "rbxassetid://6444320592" },
        ["Afternoon"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://162001926", SkyboxDn = "rbxassetid://161998893", SkyboxFt = "rbxassetid://162001897", SkyboxBk = "rbxassetid://162001887", SkyboxLf = "rbxassetid://162001904", SkyboxRt = "rbxassetid://162001919" },
        ["Blue Space"] = { StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://367149078", SkyboxDn = "rbxassetid://367147970", SkyboxFt = "rbxassetid://366731193", SkyboxBk = "rbxassetid://366731024", SkyboxLf = "rbxassetid://366731613", SkyboxRt = "rbxassetid://366731514" },
        ["Classic Roblox"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://11138465883", SkyboxDn = "rbxassetid://11138453351", SkyboxFt = "rbxassetid://11138458027", SkyboxBk = "rbxassetid://11138450201", SkyboxLf = "rbxassetid://11138460736", SkyboxRt = "rbxassetid://11138463127", SunTextureId = "rbxassetid://11138537872" },
        ["Cloudy 2"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://246480504", SkyboxDn = "rbxassetid://246480523", SkyboxFt = "rbxassetid://246480105", SkyboxBk = "rbxassetid://246480323", SkyboxLf = "rbxassetid://246480549", SkyboxRt = "rbxassetid://246480565" },
        ["Dusk"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 11, SkyboxUp = "rbxassetid://9778106496", SkyboxDn = "rbxassetid://9778110864", SkyboxFt = "rbxassetid://9778101192", SkyboxBk = "rbxassetid://9778108979", SkyboxLf = "rbxassetid://9778103329", SkyboxRt = "rbxassetid://9778104889" },
        ["Dawn"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://323478865", SkyboxDn = "rbxassetid://323481190", SkyboxFt = "rbxassetid://323480314", SkyboxBk = "rbxassetid://323479840", SkyboxLf = "rbxassetid://323480786", SkyboxRt = "rbxassetid://323480131" },
        ["Dark Skies"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://149397702", SkyboxDn = "rbxassetid://149397686", SkyboxFt = "rbxassetid://149397697", SkyboxBk = "rbxassetid://149397692", SkyboxLf = "rbxassetid://149397684", SkyboxRt = "rbxassetid://149397688" },
        ["Earth"] = { StarCount = 3000, SunAngularSize = 0, MoonAngularSize = 0, SkyboxUp = "rbxassetid://15753304473", SkyboxDn = "rbxassetid://15753362674", SkyboxFt = "rbxassetid://15753305823", SkyboxBk = "rbxassetid://15753305495", SkyboxLf = "rbxassetid://15753310707", SkyboxRt = "rbxassetid://15753304774" },
        ["Ethereal"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://16823395515", SkyboxDn = "rbxassetid://16823388586", SkyboxFt = "rbxassetid://16823390254", SkyboxBk = "rbxassetid://16823386986", SkyboxLf = "rbxassetid://16823392344", SkyboxRt = "rbxassetid://16823394120" },
        ["Galaxy 2"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://2049518578", SkyboxDn = "rbxassetid://2049519279", SkyboxFt = "rbxassetid://2049519882", SkyboxBk = "rbxassetid://2049520382", SkyboxLf = "rbxassetid://2049522478", SkyboxRt = "rbxassetid://2049521207" },
        ["Heaven"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://7951703855", SkyboxDn = "rbxassetid://7951706908", SkyboxFt = "rbxassetid://7951694757", SkyboxBk = "rbxassetid://7951826533", SkyboxLf = "rbxassetid://7951697216", SkyboxRt = "rbxassetid://7951700251" },
        ["Horizontal Milky Way"] = { StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://714276621", SkyboxDn = "rbxassetid://714276541", SkyboxFt = "rbxassetid://714276657", SkyboxBk = "rbxassetid://714276643", SkyboxLf = "rbxassetid://714276648", SkyboxRt = "rbxassetid://714276638" },
        ["Jungle"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://525546479", SkyboxDn = "rbxassetid://525544628", SkyboxFt = "rbxassetid://525548536", SkyboxBk = "rbxassetid://525546178", SkyboxLf = "rbxassetid://525550171", SkyboxRt = "rbxassetid://525545319" },
        ["Mountains 2"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://48015387", SkyboxDn = "rbxassetid://48015300", SkyboxFt = "rbxassetid://368388290", SkyboxBk = "rbxassetid://368385273", SkyboxLf = "rbxassetid://368390615", SkyboxRt = "rbxassetid://368385190" },
        ["Nebula 2"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://171448889", SkyboxDn = "rbxassetid://171448902", SkyboxFt = "rbxassetid://171448848", SkyboxBk = "rbxassetid://171448875", SkyboxLf = "rbxassetid://171448933", SkyboxRt = "rbxassetid://171448925" },
        ["Night"] = { StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://12064131", SkyboxDn = "rbxassetid://12064152", SkyboxFt = "rbxassetid://12064121", SkyboxBk = "rbxassetid://12064107", SkyboxLf = "rbxassetid://12063984", SkyboxRt = "rbxassetid://12064115" },
        ["Night Light"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://171447068", SkyboxDn = "rbxassetid://171447094", SkyboxFt = "rbxassetid://171447041", SkyboxBk = "rbxassetid://171447054", SkyboxLf = "rbxassetid://171447128", SkyboxRt = "rbxassetid://171447111" },
        ["Ocean Sky"] = { StarCount = 3000, SunAngularSize = 1, MoonAngularSize = 0, SkyboxUp = "rbxassetid://11854708161", SkyboxDn = "rbxassetid://11854687121", SkyboxFt = "rbxassetid://11854693863", SkyboxBk = "rbxassetid://11854686548", SkyboxLf = "rbxassetid://11854696162", SkyboxRt = "rbxassetid://11854698541", SunTextureId = "rbxassetid://4774583925", MoonTextureId = "rbxassetid://4774580371" },
        ["Pink Clouds"] = { StarCount = 1334, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://271077958", SkyboxDn = "rbxassetid://271077243", SkyboxFt = "rbxassetid://271042556", SkyboxBk = "rbxassetid://271042516", SkyboxLf = "rbxassetid://271042310", SkyboxRt = "rbxassetid://271042467" },
        ["Red Dusk"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://136208328681929", SkyboxDn = "rbxassetid://123407860042117", SkyboxFt = "rbxassetid://132624761762466", SkyboxBk = "rbxassetid://85146619291315", SkyboxLf = "rbxassetid://102069641249982", SkyboxRt = "rbxassetid://136526747107728" },
        ["Redshift"] = { StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://401664936", SkyboxDn = "rbxassetid://401664862", SkyboxFt = "rbxassetid://401664960", SkyboxBk = "rbxassetid://401664839", SkyboxLf = "rbxassetid://401664881", SkyboxRt = "rbxassetid://401664901" },
        ["Saturn"] = { StarCount = 3000, SunAngularSize = 10, MoonAngularSize = 0, SkyboxUp = "rbxassetid://1898736761", SkyboxDn = "rbxassetid://1898727189", SkyboxFt = "rbxassetid://1898722814", SkyboxBk = "rbxassetid://1898724755", SkyboxLf = "rbxassetid://1898729298", SkyboxRt = "rbxassetid://1898741025", MoonTextureId = "rbxassetid://0" },
        ["SFOTH"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://1014449", SkyboxDn = "rbxassetid://1012891", SkyboxFt = "rbxassetid://1012887", SkyboxBk = "rbxassetid://1012890", SkyboxLf = "rbxassetid://1012889", SkyboxRt = "rbxassetid://1012888" },
        ["Smoke"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://171410742", SkyboxDn = "rbxassetid://171410748", SkyboxFt = "rbxassetid://171410730", SkyboxBk = "rbxassetid://171410736", SkyboxLf = "rbxassetid://171410766", SkyboxRt = "rbxassetid://171410755" },
        ["Solid Black"] = { StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://2013298", SkyboxDn = "rbxassetid://2013298", SkyboxFt = "rbxassetid://2013298", SkyboxBk = "rbxassetid://2013298", SkyboxLf = "rbxassetid://2013298", SkyboxRt = "rbxassetid://2013298" },
        ["Space 2"] = { StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://155441905", SkyboxDn = "rbxassetid://155441905", SkyboxFt = "rbxassetid://155441905", SkyboxBk = "rbxassetid://155441905", SkyboxLf = "rbxassetid://155441905", SkyboxRt = "rbxassetid://155441905" },
        ["Storm 2"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://171410789", SkyboxDn = "rbxassetid://171410792", SkyboxFt = "rbxassetid://171410775", SkyboxBk = "rbxassetid://171410784", SkyboxLf = "rbxassetid://171410807", SkyboxRt = "rbxassetid://171410798" },
        ["Sunset"] = { StarCount = 5000, SunAngularSize = 18, MoonAngularSize = 11, SkyboxUp = "rbxassetid://264907379", SkyboxDn = "rbxassetid://264907909", SkyboxFt = "rbxassetid://264909420", SkyboxBk = "rbxassetid://264908339", SkyboxLf = "rbxassetid://264909758", SkyboxRt = "rbxassetid://264908886" },
        ["Underworld"] = { StarCount = 3000, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://171561009", SkyboxDn = "rbxassetid://171561019", SkyboxFt = "rbxassetid://171560968", SkyboxBk = "rbxassetid://171560994", SkyboxLf = "rbxassetid://171561065", SkyboxRt = "rbxassetid://171561026" },
        ["Vertical Milky Way"] = { StarCount = 3000, SunAngularSize = 1.440000057220459, MoonAngularSize = 0.5699999928474426, SkyboxUp = "rbxassetid://5559302033", SkyboxDn = "rbxassetid://5559290893", SkyboxFt = "rbxassetid://5559300879", SkyboxBk = "rbxassetid://5559289158", SkyboxLf = "rbxassetid://5559292825", SkyboxRt = "rbxassetid://5559302989" },
        ["White"] = { StarCount = 0, SunAngularSize = 21, MoonAngularSize = 11, SkyboxUp = "rbxassetid://321136141", SkyboxDn = "rbxassetid://321136141", SkyboxFt = "rbxassetid://321136141", SkyboxBk = "rbxassetid://321136141", SkyboxLf = "rbxassetid://321136141", SkyboxRt = "rbxassetid://321136141" },
    }
    for Name, Data in pairs(ExtraSkies) do Skybox[Name] = Data end
    local SkyboxOptions = { "Default" }
    for Name in pairs(Skybox) do
        if Name ~= "Default" then table.insert(SkyboxOptions, Name) end
    end
    table.sort(SkyboxOptions, function(A, B)
        if A == "Default" then return true elseif B == "Default" then return false end
        return A < B
    end)

    local W = {
        Atmosphere = { Enabled = false, Color = LightColor, Decay = MainColor, Glare = 0, Haze = 0, Density = 0.3 },
        ColorCorrection = { Enabled = false, Color = MainColor, Saturation = 0, Contrast = 0, Brightness = 0 },
        SunRays = { Enabled = false, Intensity = 0.25, Spread = 1 },
        Fog = { Enabled = false, Color = MainColor, Start = 50, End = 50 },
        ClockTime = { Enabled = false, Value = 14 },
        Exposure = { Enabled = false, Value = 0 },
        CustomSkybox = { Enabled = false, Which = "Default", Color = MainColor },
        Ambient = { Enabled = false, Inside = MainColor, Outside = MainColor },
    }

    local function GetEffect(Class)
        return Lighting:FindFirstChildOfClass(Class) or Instance.new(Class, Lighting)
    end
    local ColorCorrectionFx = GetEffect("ColorCorrectionEffect")
    local SunRaysFx = GetEffect("SunRaysEffect")
    local SkyTintFx = Instance.new("ColorCorrectionEffect")
    SkyTintFx.Name = "SkyboxTint"
    SkyTintFx.Enabled = false
    SkyTintFx.Parent = Lighting
    local AtmosphereFx = Lighting:FindFirstChildOfClass("Atmosphere")
    local CreatedAtmosphere = false
    if not AtmosphereFx then
        AtmosphereFx = Instance.new("Atmosphere")
        CreatedAtmosphere = true
    end

    local Orig = {
        FogColor = Lighting.FogColor, FogStart = Lighting.FogStart, FogEnd = Lighting.FogEnd,
        Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, Brightness = Lighting.Brightness,
        ClockTime = Lighting.ClockTime, Exposure = Lighting.ExposureCompensation, GlobalShadows = Lighting.GlobalShadows,
        Technology = Lighting.Technology.Name,
        CC = { ColorCorrectionFx.Brightness, ColorCorrectionFx.Contrast, ColorCorrectionFx.Saturation, ColorCorrectionFx.TintColor },
        SR = { SunRaysFx.Intensity, SunRaysFx.Spread, SunRaysFx.Enabled },
    }

    local SkySection = track(WorldPage:Section({Name = "Sky & Time", Side = "Left"}))

    local DefaultSky = Lighting:FindFirstChildOfClass("Sky")
    local CustomSky

    local function ApplyTint()
        if W.CustomSkybox.Enabled and W.CustomSkybox.Which ~= "Default" then
            SkyTintFx.TintColor = Color3.new(1, 1, 1):Lerp(W.CustomSkybox.Color, 0.25)
            SkyTintFx.Enabled = true
        else
            SkyTintFx.Enabled = false
        end
    end

    local function RestoreSky()
        if CustomSky then CustomSky:Destroy() CustomSky = nil end
        if DefaultSky then DefaultSky.Parent = Lighting end
        ApplyTint()
    end

    local function ApplySky(Name)
        if CustomSky then CustomSky:Destroy() CustomSky = nil end
        local Selected = Skybox[Name]
        if Name == "Default" or not Selected then RestoreSky() return end
        if DefaultSky then DefaultSky.Parent = nil end
        CustomSky = Instance.new("Sky")
        CustomSky.Name = "CustomLockedSky"
        for _, Face in ipairs({ "SkyboxLf", "SkyboxBk", "SkyboxDn", "SkyboxFt", "SkyboxRt", "SkyboxUp" }) do
            if type(Selected[Face]) == "string" then CustomSky[Face] = Selected[Face] end
        end
        for _, Prop in ipairs({ "StarCount", "SunAngularSize", "MoonAngularSize" }) do
            if type(Selected[Prop]) == "number" then pcall(function() CustomSky[Prop] = Selected[Prop] end) end
        end
        for _, Prop in ipairs({ "SunTextureId", "MoonTextureId" }) do
            if type(Selected[Prop]) == "string" then pcall(function() CustomSky[Prop] = Selected[Prop] end) end
        end
        CustomSky.Parent = Lighting
        ApplyTint()
    end

    SkySection:Toggle({
        Name = "Custom Skybox", Flag = "WorldCustomSkybox", Default = false,
        Callback = function(v)
            W.CustomSkybox.Enabled = v
            if v then ApplySky(W.CustomSkybox.Which) else RestoreSky() end
        end
    })
    SkySection:List({
        Name = "Skybox", Flag = "WorldSkyboxType", Options = SkyboxOptions, Default = "Default",
        Callback = function(v)
            W.CustomSkybox.Which = v
            if W.CustomSkybox.Enabled then ApplySky(v) end
        end
    })
    SkySection:Colorpicker({
        Name = "Skybox Tint", Flag = "WorldSkyboxTint", Default = MainColor,
        Callback = function(c)
            W.CustomSkybox.Color = c
            ApplyTint()
        end
    })

    local ClockLock
    SkySection:Toggle({
        Name = "Clock Time", Flag = "WorldClockTime", Default = false,
        Callback = function(v)
            W.ClockTime.Enabled = v
            if ClockLock then ClockLock:Disconnect() ClockLock = nil end
            if v then
                ClockLock = RunService.RenderStepped:Connect(function() Lighting.ClockTime = W.ClockTime.Value end)
            else
                Lighting.ClockTime = Orig.ClockTime
            end
        end
    })
    SkySection:Textbox({
        Name = "Time (0-24)", Flag = "WorldClockTimeValue", Default = "14",
        Callback = function(a)
            local v = Num(a, 0, 24)
            if v then W.ClockTime.Value = v end
        end
    })

    local FogSection = track(WorldPage:Section({Name = "Fog", Side = "Left"}))
    FogSection:Toggle({
        Name = "Fog", Flag = "WorldFog", Default = false,
        Callback = function(v)
            W.Fog.Enabled = v
            if v then
                Lighting.FogColor, Lighting.FogStart, Lighting.FogEnd = W.Fog.Color, W.Fog.Start, W.Fog.End
            else
                Lighting.FogColor, Lighting.FogStart, Lighting.FogEnd = Orig.FogColor, Orig.FogStart, Orig.FogEnd
            end
        end
    })
    FogSection:Colorpicker({
        Name = "Fog Tint", Flag = "WorldFogColor", Default = MainColor,
        Callback = function(c)
            W.Fog.Color = c
            if W.Fog.Enabled then Lighting.FogColor = c end
        end
    })
    FogSection:Textbox({
        Name = "Fog Start (1-500)", Flag = "WorldFogStart", Default = "50",
        Callback = function(a)
            local v = Num(a, 1, 500)
            if v then
                W.Fog.Start = v
                if W.Fog.Enabled then Lighting.FogStart = v end
            end
        end
    })
    FogSection:Textbox({
        Name = "Fog End (1-500)", Flag = "WorldFogEnd", Default = "50",
        Callback = function(a)
            local v = Num(a, 1, 500)
            if v then
                W.Fog.End = v
                if W.Fog.Enabled then Lighting.FogEnd = v end
            end
        end
    })

    local AtmoSection = track(WorldPage:Section({Name = "Atmosphere", Side = "Left"}))
    AtmoSection:Toggle({
        Name = "Atmosphere", Flag = "WorldAtmosphere", Default = false,
        Callback = function(v)
            W.Atmosphere.Enabled = v
            if v then
                AtmosphereFx.Parent = Lighting
                AtmosphereFx.Color, AtmosphereFx.Decay = W.Atmosphere.Color, W.Atmosphere.Decay
                AtmosphereFx.Density, AtmosphereFx.Haze, AtmosphereFx.Glare = W.Atmosphere.Density, W.Atmosphere.Haze, W.Atmosphere.Glare
            elseif CreatedAtmosphere then
                AtmosphereFx.Parent = nil
            end
        end
    })
    AtmoSection:Colorpicker({
        Name = "Atmosphere Color", Flag = "WorldAtmosphereColor", Default = LightColor,
        Callback = function(c)
            W.Atmosphere.Color = c
            if W.Atmosphere.Enabled then AtmosphereFx.Color = c end
        end
    })
    AtmoSection:Colorpicker({
        Name = "Atmosphere Decay", Flag = "WorldAtmosphereDecay", Default = MainColor,
        Callback = function(c)
            W.Atmosphere.Decay = c
            if W.Atmosphere.Enabled then AtmosphereFx.Decay = c end
        end
    })
    for _, Info in ipairs({
        { "Glare", "WorldAtmosphereGlare", 10, "0" },
        { "Haze", "WorldAtmosphereHaze", 10, "0" },
        { "Density", "WorldAtmosphereDensity", 1, "0.3" },
    }) do
        AtmoSection:Textbox({
            Name = Info[1] .. " (0-" .. Info[3] .. ")", Flag = Info[2], Default = Info[4],
            Callback = function(a)
                local v = Num(a, 0, Info[3])
                if v then
                    W.Atmosphere[Info[1]] = v
                    if W.Atmosphere.Enabled then AtmosphereFx[Info[1]] = v end
                end
            end
        })
    end

    local LightSection = track(WorldPage:Section({Name = "Lighting", Side = "Right"}))
    LightSection:Toggle({
        Name = "Exposure", Flag = "WorldExposure", Default = false,
        Callback = function(v)
            W.Exposure.Enabled = v
            Lighting.ExposureCompensation = v and W.Exposure.Value or Orig.Exposure
        end
    })
    LightSection:Textbox({
        Name = "Compensation (-10-10)", Flag = "WorldExposureValue", Default = "0",
        Callback = function(a)
            local v = Num(a, -10, 10)
            if v then
                W.Exposure.Value = v
                if W.Exposure.Enabled then Lighting.ExposureCompensation = v end
            end
        end
    })
    LightSection:Textbox({
        Name = "Brightness (0-10)", Flag = "WorldBrightness", Default = tostring(Orig.Brightness),
        Callback = function(a)
            local v = Num(a, 0, 10)
            if v then Lighting.Brightness = v end
        end
    })
    LightSection:Toggle({
        Name = "Ambient", Flag = "WorldAmbient", Default = false,
        Callback = function(v)
            W.Ambient.Enabled = v
            if v then
                Lighting.Ambient, Lighting.OutdoorAmbient = W.Ambient.Inside, W.Ambient.Outside
            else
                Lighting.Ambient, Lighting.OutdoorAmbient = Orig.Ambient, Orig.OutdoorAmbient
            end
        end
    })
    LightSection:Colorpicker({
        Name = "Ambient Inside", Flag = "WorldAmbientInside", Default = MainColor,
        Callback = function(c)
            W.Ambient.Inside = c
            if W.Ambient.Enabled then Lighting.Ambient = c end
        end
    })
    LightSection:Colorpicker({
        Name = "Ambient Outside", Flag = "WorldAmbientOutside", Default = MainColor,
        Callback = function(c)
            W.Ambient.Outside = c
            if W.Ambient.Enabled then Lighting.OutdoorAmbient = c end
        end
    })
    LightSection:Toggle({
        Name = "Hardware", Flag = "WorldHardware", Default = false,
        Callback = function(v)
            pcall(function()
                Lighting.Technology = Enum.Technology[v and (W.Technology or Orig.Technology) or Orig.Technology]
            end)
        end
    })
    LightSection:List({
        Name = "Technology", Flag = "WorldHardwareType",
        Options = { "Voxel", "Compatibility", "ShadowMap", "Future" }, Default = Orig.Technology,
        Callback = function(v)
            W.Technology = v
            pcall(function() Lighting.Technology = Enum.Technology[v] end)
        end
    })
    LightSection:Toggle({
        Name = "Global Shadows", Flag = "WorldGlobalShadows", Default = Orig.GlobalShadows,
        Callback = function(v) Lighting.GlobalShadows = v end
    })

    local SunSection = track(WorldPage:Section({Name = "Sun Rays", Side = "Right"}))
    SunSection:Toggle({
        Name = "Sun Rays", Flag = "WorldSunRays", Default = false,
        Callback = function(v)
            W.SunRays.Enabled = v
            if v then
                SunRaysFx.Parent = Lighting
                SunRaysFx.Enabled = true
                SunRaysFx.Intensity, SunRaysFx.Spread = W.SunRays.Intensity, W.SunRays.Spread
            else
                SunRaysFx.Intensity, SunRaysFx.Spread, SunRaysFx.Enabled = Orig.SR[1], Orig.SR[2], Orig.SR[3]
            end
        end
    })
    SunSection:Textbox({
        Name = "Intensity (0-1)", Flag = "WorldSunRaysIntensity", Default = "0.25",
        Callback = function(a)
            local v = Num(a, 0, 1)
            if v then
                W.SunRays.Intensity = v
                if W.SunRays.Enabled then SunRaysFx.Intensity = v end
            end
        end
    })
    SunSection:Textbox({
        Name = "Spread (0-1)", Flag = "WorldSunRaysSpread", Default = "1",
        Callback = function(a)
            local v = Num(a, 0, 1)
            if v then
                W.SunRays.Spread = v
                if W.SunRays.Enabled then SunRaysFx.Spread = v end
            end
        end
    })

    local CCSection = track(WorldPage:Section({Name = "Color Correction", Side = "Right"}))
    CCSection:Toggle({
        Name = "Color Correction", Flag = "WorldColorCorrection", Default = false,
        Callback = function(v)
            W.ColorCorrection.Enabled = v
            if v then
                ColorCorrectionFx.Enabled = true
                ColorCorrectionFx.Brightness, ColorCorrectionFx.Contrast = W.ColorCorrection.Brightness, W.ColorCorrection.Contrast
                ColorCorrectionFx.Saturation, ColorCorrectionFx.TintColor = W.ColorCorrection.Saturation, W.ColorCorrection.Color
            else
                ColorCorrectionFx.Brightness, ColorCorrectionFx.Contrast = Orig.CC[1], Orig.CC[2]
                ColorCorrectionFx.Saturation, ColorCorrectionFx.TintColor = Orig.CC[3], Orig.CC[4]
            end
        end
    })
    CCSection:Colorpicker({
        Name = "Tint", Flag = "WorldCCColor", Default = MainColor,
        Callback = function(c)
            W.ColorCorrection.Color = c
            if W.ColorCorrection.Enabled then ColorCorrectionFx.TintColor = c end
        end
    })
    for _, Info in ipairs({
        { "Saturation", "WorldCCSaturation" },
        { "Contrast", "WorldCCContrast" },
        { "Brightness", "WorldCCBrightness" },
    }) do
        CCSection:Textbox({
            Name = Info[1] .. " (-1-1)", Flag = Info[2], Default = "0",
            Callback = function(a)
                local v = Num(a, -1, 1)
                if v then
                    W.ColorCorrection[Info[1]] = v
                    if W.ColorCorrection.Enabled then ColorCorrectionFx[Info[1]] = v end
                end
            end
        })
    end
end

VW.AuraFX = {
    Enabled = false,
    Style = "starlight",
    Color = Color3.fromRGB(133, 220, 255),
    ActiveParticles = {},
}

local auraCatalog = {
    { "starlight", "rbxassetid://134645216613107" },
    { "heavenly", "rbxassetid://139300897520961" },
    { "ribbon", "rbxassetid://132069507632161" },
    { "sakura", "rbxassetid://81755778619404" },
    { "angel", "rbxassetid://97658130917593" },
    { "wind", "rbxassetid://80694081850877" },
    { "flow", "rbxassetid://119913533725648" },
    { "star", "rbxassetid://73754563740680" },
}

local auraNames = {}
local auraIdMap = {}
for _, row in ipairs(auraCatalog) do
    table_insert(auraNames, row[1])
    auraIdMap[row[1]] = row[2]
end

local auraCache = {}

local function getAuraTemplate(name)
    if auraCache[name] then return auraCache[name] end
    local id = auraIdMap[name]
    if not id then return nil end
    local ok, result = pcall(function() return game:GetObjects(id)[1] end)
    if ok and result then auraCache[name] = result; return result end
    return nil
end

local function tintAuraObject(root, color)
    if not color or not root then return end
    local seq = ColorSequence.new(color)
    local function tintOne(obj)
        if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") then
            obj.Color = seq
        elseif obj:IsA("PointLight") then
            obj.Color = color
        end
    end
    tintOne(root)
    for _, d in ipairs(root:GetDescendants()) do tintOne(d) end
end

local function setAuraEmitters(root, enabled)
    if not root then return end
    if root:IsA("ParticleEmitter") then root.Enabled = enabled end
    for _, d in ipairs(root:GetDescendants()) do
        if d:IsA("ParticleEmitter") then d.Enabled = enabled end
    end
end

local function mapCharParts(character)
    local parts = {}
    for _, c in ipairs(character:GetChildren()) do
        if c:IsA("BasePart") then parts[c.Name] = c end
    end
    return parts
end

local function applyAuraToChar(character, style, color, persist)
    local template = getAuraTemplate(style)
    if not template then

        Library:Notification("Aura failed: " .. style .. " not found", 2)
        return {}
    end
    local parts = mapCharParts(character)
    local cloned = template:Clone()
    local created = {}
    for _, part in ipairs(cloned:GetChildren()) do
        local target = parts[part.Name]
        if target then
            for _, child in ipairs(part:GetChildren()) do
                local inst = child:Clone()
                inst.Name = "AurexaHubAuraFX"
                inst.Parent = target
                if color then tintAuraObject(inst, color) end
                table_insert(created, inst)
            end
        end
    end
    cloned:Destroy()
    for _, p in ipairs(created) do setAuraEmitters(p, true) end
    if not persist then
        task.delay(1.6, function()
            for _, p in ipairs(created) do if p and p.Parent then setAuraEmitters(p, false) end end
        end)
        task.delay(2.5, function()
            for _, p in ipairs(created) do if p then p:Destroy() end end
        end)
    end
    return created
end

function ClearAuraFX()
    for _, p in ipairs(VW.AuraFX.ActiveParticles) do
        if p then p:Destroy() end
    end
    VW.AuraFX.ActiveParticles = {}
end

function RefreshAuraFX()
    ClearAuraFX()
    if not VW.AuraFX.Enabled then return end
    local char = LocalPlayer.Character
    if not char then return end
    if not auraIdMap[VW.AuraFX.Style] then
        Library:Notification("Aura style invalid: " .. tostring(VW.AuraFX.Style), 2)
        return
    end
    local particles = applyAuraToChar(char, VW.AuraFX.Style, VW.AuraFX.Color, true)
    if #particles == 0 then
        Library:Notification("Aura failed to load: " .. VW.AuraFX.Style, 2)
    else
        VW.AuraFX.ActiveParticles = particles
    end
end

LocalPlayer.CharacterAdded:Connect(LPH_NO_VIRTUALIZE(function()
    if VW.AuraFX.Enabled then task.delay(0.75, RefreshAuraFX) end
end))

AuraSection = track(VisualPage:Section({Name = "Aura FX", Side = "Left"}))

AuraSection:Toggle({
    Name = "Enabled",
    Flag = "AuraFXEnabled",
    Default = false,
    Callback = function(a)
        VW.AuraFX.Enabled = a
        if a then RefreshAuraFX() else ClearAuraFX() end

    end
})

AuraSection:List({
    Name = "Style",
    Flag = "AuraFXStyle",
    Options = auraNames,
    Default = "starlight",
    Callback = function(a)
        VW.AuraFX.Style = a
        if VW.AuraFX.Enabled then RefreshAuraFX() end

    end
})

AuraSection:Colorpicker({
    Name = "Color",
    Flag = "AuraFXColor",
    Default = Color3.fromRGB(133, 220, 255),
    Callback = function(State)
        VW.AuraFX.Color = State
        if VW.AuraFX.Enabled then RefreshAuraFX() end

    end
})
local SettingsPage = ui.tabs["config"]
local ConfigFolder = "AurexaHub/configs"

local fsReady = type(writefile) == "function" and type(readfile) == "function" and type(isfolder) == "function" and type(makefolder) == "function" and type(listfiles) == "function"

local function EnsureConfigFolder()
    if not isfolder("AurexaHub") then makefolder("AurexaHub") end
    if not isfolder(ConfigFolder) then makefolder(ConfigFolder) end
end

local function SerializeValue(v)
    if typeof(v) == "Color3" then
        return {__t = "Color3", r = v.R, g = v.G, b = v.B}
    end
    return v
end

local function DeserializeValue(v)
    if type(v) == "table" and v.__t == "Color3" then
        return Color3.new(v.r, v.g, v.b)
    end
    return v
end

local function CleanConfigName(name)
    local cleaned = tostring(name or ""):gsub("[^%w%-_ ]", "")
    cleaned = cleaned:gsub("^%s+", ""):gsub("%s+$", "")
    return cleaned
end

local function ListConfigs()
    local names = {}
    if not fsReady then return names end
    pcall(function()
        EnsureConfigFolder()
        for _, path in ipairs(listfiles(ConfigFolder)) do
            local name = tostring(path):match("([^/\\]+)%.json$")
            if name then table.insert(names, name) end
        end
    end)
    table.sort(names)
    return names
end

local function SaveConfig(name)
    local data = {}
    for flag, value in pairs(ConfigValues) do
        if value ~= nil then data[flag] = SerializeValue(value) end
    end
    EnsureConfigFolder()
    writefile(ConfigFolder .. "/" .. name .. ".json", HttpService:JSONEncode(data))
end

local function LoadConfig(name)
    local path = ConfigFolder .. "/" .. name .. ".json"
    if not isfile(path) then return false, "not found" end
    local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
    if not ok or type(data) ~= "table" then return false, "corrupt file" end
    local applied = 0
    for flag, raw in pairs(data) do
        local entry = ConfigRegistry[flag]
        if entry then
            local value = DeserializeValue(raw)
            ConfigValues[flag] = value
            pcall(function() if flags then flags[flag] = value end end)
            pcall(function()
                if entry.element and entry.element.Set then entry.element:Set(value) end
            end)
            pcall(entry.callback, value)
            applied = applied + 1
        end
    end
    return true, applied
end

local SelectedConfig = ""
local TypedConfigName = ""

local ConfigSection = SettingsPage:Section({Name = "Config", Side = "Left"})

local ConfigList = ConfigSection:List({
    Name = "Configs",
    Flag = "SettingsConfigList",
    Options = ListConfigs(),
    Default = "",
    Callback = function(a)
        SelectedConfig = a or ""
    end
})

ConfigSection:Textbox({
    Name = "Config Name",
    Flag = "SettingsConfigName",
    Default = "",
    Callback = function(a)
        TypedConfigName = a or ""
    end
})

local function RefreshConfigList()
    pcall(function() ConfigList:Refresh(ListConfigs()) end)
end

local function ConfigAction(name, fn)
    local made = pcall(function()
        ConfigSection:Button({Name = name, Callback = fn})
    end)
    if not made then
        ConfigSection:Toggle({
            Name = name,
            Flag = "SettingsAction_" .. name:gsub("%s", ""),
            Default = false,
            Callback = function(a)
                if a then fn() end
            end
        })
    end
end

ConfigAction("Save Config", function()
    if not fsReady then Library:Notification("Config: file functions unavailable", 3) return end
    local name = CleanConfigName(TypedConfigName)
    if name == "" then name = CleanConfigName(SelectedConfig) end
    if name == "" then Library:Notification("Config: enter a name first", 3) return end
    local ok, err = pcall(SaveConfig, name)
    if ok then
        Library:Notification("Config saved: " .. name, 2)
        RefreshConfigList()
    else
        Library:Notification("Config save failed: " .. tostring(err), 3)
    end
end)

ConfigAction("Load Config", function()
    if not fsReady then Library:Notification("Config: file functions unavailable", 3) return end
    local name = CleanConfigName(SelectedConfig)
    if name == "" then name = CleanConfigName(TypedConfigName) end
    if name == "" then Library:Notification("Config: select a config first", 3) return end
    local ok, result = LoadConfig(name)
    if ok then
        Library:Notification("Config loaded: " .. name .. " (" .. tostring(result) .. " settings)", 2)
    else
        Library:Notification("Config load failed: " .. tostring(result), 3)
    end
end)

ConfigAction("Delete Config", function()
    if not fsReady or type(delfile) ~= "function" then Library:Notification("Config: delete unavailable", 3) return end
    local name = CleanConfigName(SelectedConfig)
    if name == "" then Library:Notification("Config: select a config first", 3) return end
    local path = ConfigFolder .. "/" .. name .. ".json"
    if isfile(path) then
        pcall(delfile, path)
        Library:Notification("Config deleted: " .. name, 2)
        SelectedConfig = ""
        RefreshConfigList()
    end
end)

ConfigAction("Refresh List", function()
    RefreshConfigList()
    Library:Notification("Config list refreshed", 1)
end)

task.spawn(function()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SerialUIToggle"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = game:GetService("CoreGui")
    local OuterBox = Instance.new("Frame")
    OuterBox.Size = UDim2.new(0, 38, 0, 38)
    OuterBox.Position = UDim2.new(0.05, 0, 0.18, 0)
    OuterBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    OuterBox.BorderSizePixel = 0
    OuterBox.Active = true
    OuterBox.Draggable = false
    OuterBox.Parent = ScreenGui
    local InnerKey = Instance.new("Frame")
    InnerKey.Size = UDim2.new(0, 18, 0, 6)
    InnerKey.AnchorPoint = Vector2.new(0.5, 0.5)
    InnerKey.Position = UDim2.new(0.5, 0, 0.5, 0)
    InnerKey.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    InnerKey.BorderColor3 = Color3.fromRGB(50, 50, 50)
    InnerKey.Parent = OuterBox
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = OuterBox
    local Clicker
    if IsMobile then
        Clicker = Instance.new("ImageButton")
        Clicker.BackgroundTransparency = 1
        Clicker.Size = UDim2.new(1, 0, 1, 0)
        Clicker.Image = "rbxassetid://87751981012813"
        Clicker.ScaleType = Enum.ScaleType.Fit
    else
        Clicker = Instance.new("TextButton")
        Clicker.BackgroundTransparency = 1
        Clicker.Size = UDim2.new(1, 0, 1, 0)
        Clicker.Text = ">_<"
        Clicker.TextColor3 = Color3.fromRGB(255, 255, 255)
        Clicker.Font = Enum.Font.SourceSansBold
        Clicker.TextSize = 20
    end
    Clicker.Parent = OuterBox
    Clicker.MouseButton1Click:Connect(function()
        if library and library.Holder then
            library.Holder.Visible = not library.Holder.Visible
        end
    end)
end)

function ToList(Value)
    local List = {}
    if type(Value) == "table" then
        for Key, Item in pairs(Value) do
            if type(Key) == "number" then
                if type(Item) == "string" then table.insert(List, Item) end
            elseif Item == true then
                table.insert(List, Key)
            end
        end
    elseif type(Value) == "string" then
        List = { Value }
    end
    return List
end

function Number(Value, Callback)
    local Parsed = tonumber(Value)
    if Parsed then Callback(Parsed) end
end

function HexToColor(Value)
    local Ok, Color = pcall(Color3.fromHex, (tostring(Value):gsub("%s", "")))
    return Ok and Color or nil
end

function Notify(Message, Title, Force)
    pcall(function() Library:Notification((Title and (Title .. ": ") or "") .. tostring(Message), 2) end)
end

local EErrorShown = {}
function EGuard(name, fn)
    if not fn then return function() end end
    return function(...)
        local ok, err = pcall(fn, ...)
        if not ok and not EErrorShown[name] then
            EErrorShown[name] = true

        end
    end
end

function GToggle(Section, Cfg, _Label)
    return Section:Toggle({
        Name = Cfg.name,
        Flag = Cfg.flag,
        Default = Cfg.value or false,
        Callback = EGuard(Cfg.name or Cfg.flag, Cfg.callback)
    })
end

function GSlider(Section, Cfg)
    local Suffix = Cfg.suffix and (" " .. tostring(Cfg.suffix):gsub("%%s", "")) or ""
    return Section:Textbox({
        Name = string.format("%s (%s-%s)%s", Cfg.name, tostring(Cfg.min), tostring(Cfg.max), Suffix),
        Flag = Cfg.flag,
        Default = tostring(Cfg.value),
        Callback = function(v)
            local n = tonumber(v)
            if n then
                n = math_clamp(n, Cfg.min, Cfg.max)
                EGuard(Cfg.name or Cfg.flag, Cfg.callback)(n)
            end
        end
    })
end

function GDropdown(Section, Cfg)
    if Cfg.multi then
        local State = {}
        if type(Cfg.value) == "table" then
            for _, v in ipairs(Cfg.value) do State[v] = true end
        end
        local function Fire()
            local List = {}
            for _, Name in ipairs(Cfg.values) do
                if State[Name] then table.insert(List, Name) end
            end
            EGuard(Cfg.name or Cfg.flag, Cfg.callback)(List)
        end
        for _, OptName in ipairs(Cfg.values) do
            Section:Toggle({
                Name = Cfg.name .. ": " .. OptName,
                Flag = Cfg.flag .. "_" .. tostring(OptName):gsub("%s", ""),
                Default = State[OptName] or false,
                Callback = function(v)
                    State[OptName] = v
                    Fire()
                end
            })
        end
        return nil
    else
        return Section:List({
            Name = Cfg.name,
            Flag = Cfg.flag,
            Options = Cfg.values,
            Default = Cfg.value,
            Callback = EGuard(Cfg.name or Cfg.flag, Cfg.callback)
        })
    end
end

function GTextbox(Section, Cfg)
    return Section:Textbox({
        Name = Cfg.name,
        Flag = Cfg.flag,
        Default = tostring(Cfg.value or ""),
        Callback = EGuard(Cfg.name or Cfg.flag, Cfg.callback)
    })
end

function AddColor(Section, Name, Flag, Default, Callback)
    local Inner = EGuard(Name .. " color", Callback)
    Section:Colorpicker({
        Name = Name,
        Flag = Flag,
        Default = Default,
        Callback = function(State)
            if typeof(State) == "table" then State = State.c or State.Color or State[1] end
            if typeof(State) == "Color3" then Inner(State) end
        end
    })
end

Core = Core or {}
Core.Toggle = function(Section, Cfg, Label) return GToggle(Section, Cfg, Label) end

function EMakeToggle(Section, Name, Flag, Callback, Colors, _PopupSize)
    local Toggle = GToggle(Section, { name = Name, flag = Flag, value = false, callback = Callback }, Name)
    for Index, Info in ipairs(Colors or {}) do
        AddColor(Section, Info[1], Flag .. "Color" .. Index, Info[2], Info[3])
    end
    return Toggle, Section
end

function EMakeToggleP(Section, Name, Flag, Callback, Colors, PopupSize)
    local _, Popup = EMakeToggle(Section, Name, Flag, Callback, Colors, PopupSize)
    return Popup
end

MaterialNames = {
    "ForceField", "Neon", "Plastic", "SmoothPlastic", "Wood", "WoodPlanks", "Marble", "Slate", "Concrete", "Granite",
    "Brick", "Pebble", "Cobblestone", "Rock", "DiamondPlate", "Metal", "CorrodedMetal", "Foil", "Grass", "Sand",
    "Fabric", "Ice", "Glass", "Asphalt", "LeafyGrass", "Salt", "Snow", "Mud", "Ground", "Basalt", "CrackedLava"
}
CasingValues = { "Normal", "UPPERCASE", "lowercase" }

do
    local Env = (getgenv and getgenv()) or _G

    local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local Lookup = {}
    for Index = 1, #B64 do Lookup[B64:sub(Index, Index)] = Index - 1 end

    local function B64Decode(Data)
        Data = tostring(Data):gsub("[^%w%+/=]", "")
        local Out, Buffer, Bits = {}, 0, 0
        for Index = 1, #Data do
            local Char = Data:sub(Index, Index)
            if Char == "=" then break end
            Buffer = Buffer * 64 + Lookup[Char]
            Bits = Bits + 6
            if Bits >= 8 then
                Bits = Bits - 8
                local Power = 2 ^ Bits
                table.insert(Out, string.char(math.floor(Buffer / Power) % 256))
                Buffer = Buffer % Power
            end
        end
        return table.concat(Out)
    end

    pcall(function()
        if not Env.setfpscap then Env.setfpscap = function() end end
        if not Env.isfile then Env.isfile = function() return false end end
        if not Env.writefile then Env.writefile = function() end end
        if not Env.delfile then Env.delfile = function() end end
        if not Env.getcustomasset then
            Env.getcustomasset = function() return "rbxasset://fonts/families/SourceSansPro.json" end
        end

        Env.__EspBind = function(Callback)
            local Name = "VWEsp" .. tostring(math.random(1, 1e6))
            RunService:BindToRenderStep(Name, 1000, function(...)
                local Ok, Err = pcall(Callback, ...)
                if not Ok then  end
            end)
            return { Disconnect = function() pcall(function() RunService:UnbindFromRenderStep(Name) end) end }
        end

        Env.__EspSelfOn = function() return Env.__EspSelf == true end

        Env.__EspArmor = function(Character, Player)
            local Effects = Character:FindFirstChild("BodyEffects")
            local Value = Effects and Effects:FindFirstChild("Armor")
            if Value then return Value end

            for _, Name in ipairs({ "Armor", "Armour", "Shield", "ArmorValue" }) do
                local Found = Character:FindFirstChild(Name)
                if Found and Found:IsA("ValueBase") then return Found end
            end

            local Humanoid = Character:FindFirstChildOfClass("Humanoid")
            for _, Source in ipairs({ Character, Humanoid, Player }) do
                if Source then
                    for _, Name in ipairs({ "Armor", "Armour", "Shield" }) do
                        local Attribute = Source:GetAttribute(Name)
                        if type(Attribute) == "number" then return { Value = Attribute } end
                    end
                end
            end
            return nil
        end

        if type(Env.crypt) ~= "table" then Env.crypt = {} end
        if type(Env.crypt.base64) ~= "table" then Env.crypt.base64 = {} end
        if not Env.crypt.base64.decode then
            Env.crypt.base64.decode = Env.crypt.base64decode or Env.crypt.base64_decode or Env.base64_decode
                or (type(Env.base64) == "table" and (Env.base64.decode or Env.base64.Decode)) or B64Decode
        end
    end)
end

Esp = nil
do

    local Env = (getgenv and getgenv()) or _G
    local WHITE = Color3.fromRGB(255, 255, 255)
    local RED = Color3.fromRGB(255, 40, 40)
    local BLACK = Color3.new(0, 0, 0)

    local FontMap = {
        ["Smallest Pixel"] = Enum.Font.Arcade, ["Windows XP"] = Enum.Font.SourceSans, ["Proggy Tiny"] = Enum.Font.Code,
        ["Proggy Clean"] = Enum.Font.RobotoMono, ["Tahoma"] = Enum.Font.SourceSans, ["Tahoma Bold"] = Enum.Font.SourceSansBold,
        ["Verdana"] = Enum.Font.Gotham, ["Stratum 2"] = Enum.Font.GothamBold,
    }
    local DrawFontMap = {
        ["Smallest Pixel"] = 2, ["Windows XP"] = 1, ["Proggy Tiny"] = 3, ["Proggy Clean"] = 3,
        ["Tahoma"] = 0, ["Tahoma Bold"] = 0, ["Verdana"] = 1, ["Stratum 2"] = 2,
    }

    local Cfg = {
        Box = {Enabled = false, Color = WHITE, Glow = false, Filled = {Enabled = false, Gradient = {
            Color1 = WHITE, Color2 = WHITE, Color3 = WHITE, Rotation = {Amount = 90, Moving = {Enabled = false, Speed = 60}}}}},
        Material = {Enabled = false, Color = WHITE, Material = Enum.Material.ForceField},
        Highlight = {Enabled = false, Color = WHITE, Outline = WHITE, BehindWalls = false},
        Chams = {Enabled = false, Color = RED, BehindWalls = false},
        Text = {
            Font = "Tahoma",
            Name = {Enabled = false, Color = WHITE, Glow = false, Type = "DisplayName", Casing = "Normal"},
            Weapon = {Enabled = false, Color = WHITE, Glow = false, Casing = "Normal"},
            Distance = {Enabled = false, Color = WHITE, Glow = false, Casing = "Normal"},
        },
        Bars = {
            Type = "Gradient", Width = 2, Lerp = 0.08, Resize = false,
            Health = {Enabled = false, Color1 = Color3.fromRGB(0, 255, 0), Color2 = Color3.fromRGB(255, 255, 0), Color3 = Color3.fromRGB(255, 0, 0)},
            Armor = {Enabled = false, Armored = false, Color1 = WHITE, Color2 = Color3.fromRGB(255, 150, 150), Color3 = RED},
        },
    }

    local Gui = Instance.new("ScreenGui")
    Gui.Name = "VWESP"
    Gui.ResetOnSpawn = false
    Gui.IgnoreGuiInset = true
    Gui.DisplayOrder = 5
    Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    Stream.Register(Gui, HiddenParent())

    local function NewFrame(parent, z)
        local f = Instance.new("Frame")
        f.BackgroundTransparency = 1
        f.BorderSizePixel = 0
        f.Visible = false
        f.ZIndex = z
        f.Parent = parent
        return f
    end
    local function NewStroke(frame, thickness)
        local s = Instance.new("UIStroke")
        s.Thickness = thickness
        s.Color = BLACK
        s.Parent = frame
        return s
    end
    local function NewLabel(z)
        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.AnchorPoint = Vector2.new(0.5, 0)
        l.Size = UDim2.fromOffset(240, 13)
        l.TextSize = 12
        l.ZIndex = z
        l.Visible = false
        l.Parent = Gui
        return l
    end
    local function NewBar()
        local bg = NewFrame(Gui, 5)
        bg.BackgroundColor3 = BLACK
        bg.BackgroundTransparency = 0
        local track = NewFrame(bg, 6)
        track.Position = UDim2.fromOffset(1, 1)
        track.Size = UDim2.new(1, -2, 1, -2)
        track.ClipsDescendants = true
        track.Visible = true
        local fill = NewFrame(track, 7)
        fill.AnchorPoint = Vector2.new(0, 1)
        fill.Position = UDim2.new(0, 0, 1, 0)
        fill.ClipsDescendants = true
        fill.Visible = true
        local inner = NewFrame(fill, 8)
        inner.AnchorPoint = Vector2.new(0, 1)
        inner.Position = UDim2.new(0, 0, 1, 0)
        inner.BackgroundTransparency = 0
        inner.BackgroundColor3 = WHITE
        inner.Visible = true
        local grad = Instance.new("UIGradient")
        grad.Rotation = 90
        grad.Parent = inner
        return {Bg = bg, Fill = fill, Inner = inner, Grad = grad, Cur = 1}
    end

    local Objects = {}
    local function MakeObject(player)
        local o = {Saved = {}, MatT = 0, Shown = false}
        o.Glow = NewFrame(Gui, 1)
        o.GlowStroke = NewStroke(o.Glow, 5)
        o.GlowStroke.Transparency = 0.6
        o.Outline = NewFrame(Gui, 2)
        NewStroke(o.Outline, 3)
        o.Fill = NewFrame(Gui, 3)
        o.Fill.BackgroundTransparency = 0.65
        o.Fill.BackgroundColor3 = WHITE
        o.FillGrad = Instance.new("UIGradient")
        o.FillGrad.Parent = o.Fill
        o.Box = NewFrame(Gui, 4)
        o.BoxStroke = NewStroke(o.Box, 1)
        o.Health = NewBar()
        o.Armor = NewBar()
        o.Name = NewLabel(9)
        o.Weapon = NewLabel(9)
        o.Dist = NewLabel(9)
        o.HL = Instance.new("Highlight")
        o.HL.Enabled = false
        o.HL.FillTransparency = 0.5
        o.HL.OutlineTransparency = 0
        o.HL.Parent = CoreGui
        o.Cham = Instance.new("Highlight")
        o.Cham.Enabled = false
        o.Cham.FillTransparency = 0.25
        o.Cham.OutlineTransparency = 1
        o.Cham.Parent = CoreGui
        Objects[player] = o
        return o
    end

    local function HideObject(o)
        if not o.Shown then return end
        o.Shown = false
        o.Glow.Visible = false
        o.Outline.Visible = false
        o.Fill.Visible = false
        o.Box.Visible = false
        o.Health.Bg.Visible = false
        o.Armor.Bg.Visible = false
        o.Name.Visible = false
        o.Weapon.Visible = false
        o.Dist.Visible = false
    end

    local function RestoreMaterial(o)
        for part, saved in pairs_fn(o.Saved) do
            if part.Parent then
                pcall(function()
                    part.Material = saved[1]
                    part.Color = saved[2]
                end)
            end
            o.Saved[part] = nil
        end
    end

    local function ApplyMaterial(o, char, now)
        if now - o.MatT < 3 then return end
        o.MatT = now
        for _, p in ipairs_fn(char:GetDescendants()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                if not o.Saved[p] then o.Saved[p] = {p.Material, p.Color} end
                p.Material = Cfg.Material.Material
                p.Color = Cfg.Material.Color
            end
        end
    end

    local function DestroyObject(player)
        local o = Objects[player]
        if not o then return end
        Objects[player] = nil
        RestoreMaterial(o)
        local list = {o.Glow, o.Outline, o.Fill, o.Box, o.Health.Bg, o.Armor.Bg, o.Name, o.Weapon, o.Dist, o.HL, o.Cham}
        for i = 1, #list do pcall(function() list[i]:Destroy() end) end
    end
    Players.PlayerRemoving:Connect(DestroyObject)

    local function Casing(text, mode)
        if mode == "UPPERCASE" then return text:upper() elseif mode == "lowercase" then return text:lower() end
        return text
    end

    local function ApplyText(label, node, text, cx, y, font)
        if not node.Enabled then label.Visible = false return end
        label.Visible = true
        if label.Font ~= font then label.Font = font end
        local shown = Casing(text, node.Casing)
        if label.Text ~= shown then label.Text = shown end
        label.TextColor3 = node.Color
        if node.Glow then
            label.TextStrokeColor3 = node.Color
            label.TextStrokeTransparency = 0.3
        else
            label.TextStrokeColor3 = BLACK
            label.TextStrokeTransparency = 0
        end
        label.Position = UDim2.fromOffset(cx, y)
    end

    local function ApplyBar(bar, cfg, enabled, ratio, right, x, y, w, h, dt)
        if not enabled then
            if bar.Bg.Visible then bar.Bg.Visible = false end
            return
        end
        local bw = math_clamp(math.floor(Cfg.Bars.Width), 1, 5)
        local la = Cfg.Bars.Lerp
        local alpha = la <= 0 and 1 or (1 - (1 - math_clamp(la, 0, 0.99)) ^ (dt * 60))
        bar.Cur = bar.Cur + (ratio - bar.Cur) * math_clamp(alpha, 0, 1)
        local r = math_clamp(bar.Cur, 0, 1)
        local bgH, by = h, y
        if Cfg.Bars.Resize then
            bgH = math_max(3, math.floor(h * r) + 2)
            by = y + h - bgH
        end
        local bx = right and (x + w + 3) or (x - 3 - (bw + 2))
        local innerH = (Cfg.Bars.Resize and bgH or h) - 2

        if not bar.Bg.Visible then bar.Bg.Visible = true end
        if bar._bw ~= bw or bar._bgH ~= bgH then
            bar._bw, bar._bgH = bw, bgH
            bar.Bg.Size = UDim2.fromOffset(bw + 2, bgH)
        end
        if bar._bx ~= bx or bar._by ~= by then
            bar._bx, bar._by = bx, by
            bar.Bg.Position = UDim2.fromOffset(bx, by)
        end
        local fr = Cfg.Bars.Resize and 1 or math.floor(r * 100 + 0.5) / 100
        if bar._fr ~= fr then
            bar._fr = fr
            bar.Fill.Size = UDim2.new(1, 0, fr, 0)
        end
        if bar._ih ~= innerH then
            bar._ih = innerH
            bar.Inner.Size = UDim2.new(1, 0, 0, innerH)
        end

        local solid = Cfg.Bars.Type == "Solid Color"
        local c1, c2, c3 = cfg.Color1, cfg.Color2, cfg.Color3
        if bar._solid ~= solid or bar._c1 ~= c1 or bar._c2 ~= c2 or bar._c3 ~= c3 then
            bar._solid, bar._c1, bar._c2, bar._c3 = solid, c1, c2, c3
            if solid then
                bar.Grad.Enabled = false
                bar.Inner.BackgroundColor3 = c1
            else
                bar.Grad.Enabled = true
                bar.Inner.BackgroundColor3 = WHITE
                bar.Grad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, c1),
                    ColorSequenceKeypoint.new(0.5, c2),
                    ColorSequenceKeypoint.new(1, c3),
                })
            end
        end
    end

    local DrawObjs = {}
    local function DNew(kind, props)
        local d = Drawing.new(kind)
        for k, v in pairs_fn(props) do d[k] = v end
        return d
    end
    local function MakeDraw(player)
        local function text(z) return DNew("Text", {Size = 13, Center = true, Outline = true, Font = 2, Visible = false, Color = WHITE, Transparency = 1, ZIndex = z}) end
        local function sq(filled, thick, color, z, tr) return DNew("Square", {Filled = filled, Thickness = thick, Color = color, Transparency = tr or 1, Visible = false, ZIndex = z}) end
        local d = {
            Outline = sq(false, 3, BLACK, 1), Fill = sq(true, 1, WHITE, 2, 0.35), Box = sq(false, 1, WHITE, 3),
            HBg = sq(true, 1, BLACK, 4), HFill = sq(true, 1, WHITE, 5), ABg = sq(true, 1, BLACK, 4), AFill = sq(true, 1, WHITE, 5),
            Name = text(6), Weapon = text(6), Dist = text(6),
        }
        DrawObjs[player] = d
        return d
    end
    local function HideDraw(d)
        for _, obj in pairs_fn(d) do obj.Visible = false end
    end
    local function DestroyDraw(player)
        local d = DrawObjs[player]
        if not d then return end
        DrawObjs[player] = nil
        for _, obj in pairs_fn(d) do pcall(function() obj:Remove() end) end
    end
    Players.PlayerRemoving:Connect(DestroyDraw)

    local function BarColor(cfg, r)
        if Cfg.Bars.Type == "Solid Color" then return cfg.Color1 end
        if r > 0.5 then return cfg.Color2:Lerp(cfg.Color1, (r - 0.5) * 2) end
        return cfg.Color3:Lerp(cfg.Color2, r * 2)
    end

    local function DrawPlayer(d, o, x, y, w, h, ratioH, ratioA, armorOn, nameText, weaponText, distText)
        local B, T = Cfg.Box, Cfg.Text
        d.Outline.Position = Vector2_new(x, y); d.Outline.Size = Vector2_new(w, h); d.Outline.Visible = B.Enabled
        d.Box.Position = Vector2_new(x, y); d.Box.Size = Vector2_new(w, h); d.Box.Color = B.Color; d.Box.Visible = B.Enabled
        d.Fill.Position = Vector2_new(x, y); d.Fill.Size = Vector2_new(w, h); d.Fill.Color = B.Filled.Gradient.Color2; d.Fill.Visible = B.Filled.Enabled
        local bw = math_clamp(math.floor(Cfg.Bars.Width), 1, 5)
        local hOn = Cfg.Bars.Health.Enabled
        d.HBg.Visible = hOn; d.HFill.Visible = hOn
        if hOn then
            d.HBg.Position = Vector2_new(x - 3 - (bw + 2), y); d.HBg.Size = Vector2_new(bw + 2, h)
            local fh = math.floor((h - 2) * ratioH)
            d.HFill.Position = Vector2_new(x - 3 - (bw + 2) + 1, y + 1 + (h - 2 - fh)); d.HFill.Size = Vector2_new(bw, fh)
            d.HFill.Color = BarColor(Cfg.Bars.Health, ratioH)
        end
        d.ABg.Visible = armorOn; d.AFill.Visible = armorOn
        if armorOn then
            d.ABg.Position = Vector2_new(x + w + 3, y); d.ABg.Size = Vector2_new(bw + 2, h)
            local fh = math.floor((h - 2) * ratioA)
            d.AFill.Position = Vector2_new(x + w + 3 + 1, y + 1 + (h - 2 - fh)); d.AFill.Size = Vector2_new(bw, fh)
            d.AFill.Color = BarColor(Cfg.Bars.Armor, ratioA)
        end
        local cx = x + w * 0.5
        local df = DrawFontMap[T.Font] or 2
        local function txt(obj, node, text, ty)
            obj.Visible = node.Enabled
            if node.Enabled then
                obj.Font = df; obj.Text = Casing(text, node.Casing); obj.Color = node.Color
                obj.Position = Vector2_new(cx, ty)
            end
        end
        txt(d.Name, T.Name, nameText, y - 15)
        txt(d.Weapon, T.Weapon, weaponText, y + h + 2)
        txt(d.Dist, T.Distance, distText, y + h + 2 + (T.Weapon.Enabled and 13 or 0))
    end

    local lastClock = os.clock()
    local wasOn = false

    local function Step()
        local now = os.clock()
        local dt = now - lastClock
        lastClock = now
        local cam = Camera
        if not cam then return end
        local B, H, C, T = Cfg.Box, Cfg.Highlight, Cfg.Chams, Cfg.Text
        local anyOn = B.Enabled or B.Filled.Enabled or H.Enabled or C.Enabled or Cfg.Material.Enabled
            or Cfg.Bars.Health.Enabled or Cfg.Bars.Armor.Enabled or T.Name.Enabled or T.Weapon.Enabled or T.Distance.Enabled
        if not anyOn and not wasOn then return end
        wasOn = anyOn

        local selfOn = Env.__EspSelf == true
        local font = FontMap[T.Font] or Enum.Font.SourceSans
        local camPos = cam.CFrame.Position
        local useDraw = Stream.On and Stream.HasDrawing()

        for _, player in ipairs_fn(AllPlayers) do
            local o = Objects[player]
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local isSelf = player == LocalPlayer
            local show = anyOn and hum ~= nil and root ~= nil and hum.Health > 0 and (not isSelf or selfOn)
            local pos, dist
            if show then
                pos = root.Position
                if isSelf then
                    local D = VW.Desync
                    if D.Enabled and D.RealPosition then pos = D.RealPosition end
                end
                dist = (pos - camPos).Magnitude
                if isSelf and dist < 4 then show = false end
            end

            if not show then
                if o then
                    HideObject(o)
                    o.HL.Enabled = false
                    o.Cham.Enabled = false
                    if next_fn(o.Saved) ~= nil then RestoreMaterial(o) end
                end
                local d0 = DrawObjs[player]
                if d0 then HideDraw(d0) end
            else
                o = o or MakeObject(player)

                if H.Enabled then
                    o.HL.Adornee = char
                    o.HL.FillColor = H.Color
                    o.HL.OutlineColor = H.Outline
                    o.HL.DepthMode = H.BehindWalls and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
                    o.HL.Enabled = true
                else
                    o.HL.Enabled = false
                end
                if C.Enabled then
                    o.Cham.Adornee = char
                    o.Cham.FillColor = C.Color
                    o.Cham.DepthMode = C.BehindWalls and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
                    o.Cham.Enabled = true
                else
                    o.Cham.Enabled = false
                end
                if Cfg.Material.Enabled then
                    ApplyMaterial(o, char, now)
                elseif next_fn(o.Saved) ~= nil then
                    RestoreMaterial(o)
                end

                local top = cam:WorldToViewportPoint(pos + Vector3_new(0, 2.7, 0))
                local bot = cam:WorldToViewportPoint(pos - Vector3_new(0, 3.1, 0))
                local h = bot.Y - top.Y
                if top.Z > 0.1 and bot.Z > 0.1 and h > 4 and h < 6000 then
                    local w = h * 0.58
                    local x = math.floor((top.X + bot.X) * 0.5 - w * 0.5 + 0.5)
                    local y = math.floor(top.Y + 0.5)
                    w = math.floor(w + 0.5)
                    h = math.floor(h + 0.5)

                    local ratioH = math_clamp(hum.Health / math_max(hum.MaxHealth, 1), 0, 1)
                    local armorVal = 0
                    local armorOn = false
                    if Cfg.Bars.Armor.Enabled then
                        local fn = Env.__EspArmor
                        local av = fn and fn(char, player)
                        armorVal = (av and tonumber_fn(av.Value)) or 0
                        armorOn = not (Cfg.Bars.Armor.Armored and armorVal <= 0)
                    end
                    local ratioA = math_clamp(armorVal / math_max(100, armorVal), 0, 1)

                    local nameText = (T.Name.Type == "Username") and player.Name or player.DisplayName
                    local tool = T.Weapon.Enabled and char:FindFirstChildOfClass("Tool")
                    local weaponText = tool and tool.Name or "None"
                    local distText = math.floor(dist) .. "m"

                    if useDraw then
                        HideObject(o)
                        o.Shown = false
                        pcall(DrawPlayer, DrawObjs[player] or MakeDraw(player), o, x, y, w, h, ratioH, ratioA, armorOn, nameText, weaponText, distText)
                    else
                        local dd = DrawObjs[player]
                        if dd then HideDraw(dd) end
                        o.Shown = true
                        local p2, s2 = UDim2.fromOffset(x, y), UDim2.fromOffset(w, h)
                        o.Outline.Visible = B.Enabled
                        o.Outline.Position = p2
                        o.Outline.Size = s2
                        o.Box.Visible = B.Enabled
                        o.Box.Position = p2
                        o.Box.Size = s2
                        o.BoxStroke.Color = B.Color
                        o.Glow.Visible = B.Enabled and B.Glow
                        o.Glow.Position = p2
                        o.Glow.Size = s2
                        o.GlowStroke.Color = B.Color
                        local fillOn = B.Filled.Enabled
                        o.Fill.Visible = fillOn
                        if fillOn then
                            local g = B.Filled.Gradient
                            o.Fill.Position = p2
                            o.Fill.Size = s2
                            if o._c1 ~= g.Color1 or o._c2 ~= g.Color2 or o._c3 ~= g.Color3 then
                                o._c1, o._c2, o._c3 = g.Color1, g.Color2, g.Color3
                                o.FillGrad.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, g.Color1),
                                    ColorSequenceKeypoint.new(0.5, g.Color2),
                                    ColorSequenceKeypoint.new(1, g.Color3),
                                })
                            end
                            local rot = g.Rotation.Amount
                            if g.Rotation.Moving.Enabled then rot = rot + (now * g.Rotation.Moving.Speed) % 360 end
                            o.FillGrad.Rotation = rot
                        end
                        ApplyBar(o.Health, Cfg.Bars.Health, Cfg.Bars.Health.Enabled, ratioH, false, x, y, w, h, dt)
                        ApplyBar(o.Armor, Cfg.Bars.Armor, armorOn, ratioA, true, x, y, w, h, dt)
                        local cx = x + w * 0.5
                        ApplyText(o.Name, T.Name, nameText, cx, y - 14, font)
                        local by = y + h + 2
                        ApplyText(o.Weapon, T.Weapon, weaponText, cx, by, font)
                        ApplyText(o.Dist, T.Distance, distText, cx, by + (T.Weapon.Enabled and 12 or 0), font)
                    end
                else
                    HideObject(o)
                    local dd = DrawObjs[player]
                    if dd then HideDraw(dd) end
                end
            end
        end
    end

    local FovDraw = nil
    RunService.RenderStepped:Connect(function()
        pcall(function()
            if Stream.On and Stream.HasDrawing() then
                if not FovDraw then
                    FovDraw = Drawing.new("Circle")
                    FovDraw.NumSides = 64
                    FovDraw.Thickness = 1
                    FovDraw.Filled = false
                    FovDraw.Color = WHITE
                    FovDraw.Transparency = 1
                end
                FovDraw.Radius = VW.SilentAim.FOVSize
                FovDraw.Position = AimCore and AimCore.Center() or Vector2_new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                FovDraw.Visible = VW.SilentAim.ShowFOV
            elseif FovDraw then
                FovDraw.Visible = false
            end
        end)
    end)

    pcall(function() RunService:UnbindFromRenderStep("AurexaESP") end)
    local bound = pcall(function()
        RunService:BindToRenderStep("AurexaESP", 2000, function()
            local ok, err = pcall(Step)
            if not ok and not Cfg._warned then
                Cfg._warned = true

            end
        end)
    end)
    if not bound then
        RunService.RenderStepped:Connect(function() pcall(Step) end)
    end

    Cfg.Gui = Gui
    Esp = Cfg
end

local PlayerESPSection = VisualPage:Section({Name = "Player ESP", Side = "Left"})

local ShowEspPreview = true
GToggle(PlayerESPSection, {
    name = "Show ESP Preview", flag = "ShowEspPreview", value = true,
    callback = function(v) ShowEspPreview = v end
}, "Show ESP Preview")

if Esp then
    local function Try(Fn) pcall(Fn) end
    local VWhite = Color3.fromRGB(255, 255, 255)
    local VRed = Color3.fromRGB(255, 40, 40)

    Try(function() Esp.Box.Color = VWhite end)
    Try(function() Esp.Box.Filled.Gradient.Color1 = VWhite end)
    Try(function() Esp.Box.Filled.Gradient.Color2 = VWhite end)
    Try(function() Esp.Box.Filled.Gradient.Color3 = VWhite end)
    Try(function() Esp.Material.Color = VWhite end)
    Try(function() Esp.Highlight.Color = VWhite end)
    Try(function() Esp.Highlight.Outline = VWhite end)
    Try(function() Esp.Chams.Color = VRed end)
    Try(function() Esp.Text.Name.Color = VWhite end)
    Try(function() Esp.Text.Weapon.Color = VWhite end)
    Try(function() Esp.Text.Distance.Color = VWhite end)
    Try(function() Esp.Bars.Armor.Color1 = VWhite end)
    Try(function() Esp.Bars.Armor.Color2 = VRed:Lerp(VWhite, 0.5) end)
    Try(function() Esp.Bars.Armor.Color3 = VRed end)

    GToggle(PlayerESPSection, {
        name = "Self ESP", flag = "EspSelf", value = false,
        callback = function(v)
            local Env = (getgenv and getgenv()) or _G
            Env.__EspSelf = v
        end
    }, "Self ESP")

    EMakeToggle(PlayerESPSection, "Name", "EspName",
        function(v) Esp.Text.Name.Enabled = v end,
        { { "Color", VWhite, function(c) Esp.Text.Name.Color = c end } })
    GToggle(PlayerESPSection, {
        name = "Name Glowing", flag = "EspNameGlow", value = false,
        callback = function(v) Esp.Text.Name.Glow = v end
    }, "Name Glowing")
    GDropdown(PlayerESPSection, {
        name = "Name Type", flag = "EspNameType", values = { "DisplayName", "Username" },
        value = Esp.Text.Name.Type, multi = false,
        callback = function(v) Esp.Text.Name.Type = v end
    })
    GDropdown(PlayerESPSection, {
        name = "Name Casing", flag = "EspNameCasing", values = CasingValues,
        value = Esp.Text.Name.Casing, multi = false,
        callback = function(v) Esp.Text.Name.Casing = v end
    })

    EMakeToggle(PlayerESPSection, "Box", "EspBox",
        function(v) Esp.Box.Enabled = v end,
        { { "Color", VWhite, function(c) Esp.Box.Color = c end } })
    GToggle(PlayerESPSection, {
        name = "Box Glowing", flag = "EspBoxGlow", value = false,
        callback = function(v) Esp.Box.Glow = v end
    }, "Box Glowing")

    EMakeToggle(PlayerESPSection, "Box Filled", "EspBoxFilled",
        function(v) Esp.Box.Filled.Enabled = v end,
        {
            { "Filled Start", VWhite, function(c) Esp.Box.Filled.Gradient.Color1 = c end },
            { "Filled Middle", VWhite, function(c) Esp.Box.Filled.Gradient.Color2 = c end },
            { "Filled End", VWhite, function(c) Esp.Box.Filled.Gradient.Color3 = c end }
        })
    GToggle(PlayerESPSection, {
        name = "Box Filled Moving Rotation", flag = "EspBoxFilledMovingRotation",
        value = Esp.Box.Filled.Gradient.Rotation.Moving.Enabled,
        callback = function(v) Esp.Box.Filled.Gradient.Rotation.Moving.Enabled = v end
    }, "Moving Rotation")
    GSlider(PlayerESPSection, {
        name = "Box Filled Rotation", flag = "EspBoxFilledRotation",
        value = Esp.Box.Filled.Gradient.Rotation.Amount, min = 1, max = 90, suffix = "%s",
        callback = function(v) Esp.Box.Filled.Gradient.Rotation.Amount = v end
    })
    GSlider(PlayerESPSection, {
        name = "Box Filled Speed", flag = "EspBoxFilledSpeed",
        value = Esp.Box.Filled.Gradient.Rotation.Moving.Speed, min = 1, max = 300, suffix = "%s",
        callback = function(v) Esp.Box.Filled.Gradient.Rotation.Moving.Speed = v end
    })

    EMakeToggle(PlayerESPSection, "Chams", "EspChams",
        function(v) Esp.Chams.Enabled = v end,
        { { "Chams Color", VRed, function(c) Esp.Chams.Color = c end } })
    GToggle(PlayerESPSection, {
        name = "Chams Behind Walls", flag = "EspChamsBehindWalls", value = false,
        callback = function(v) Esp.Chams.BehindWalls = v end
    }, "Chams Behind Walls")

    EMakeToggle(PlayerESPSection, "Highlight", "EspHighlight",
        function(v) Esp.Highlight.Enabled = v end,
        {
            { "Highlight Color", VWhite, function(c) Esp.Highlight.Color = c end },
            { "Highlight Outline", VWhite, function(c) Esp.Highlight.Outline = c end }
        })
    GToggle(PlayerESPSection, {
        name = "Highlight Behind Walls", flag = "EspHighlightBehindWalls", value = false,
        callback = function(v) Esp.Highlight.BehindWalls = v end
    }, "Highlight Behind Walls")

    EMakeToggle(PlayerESPSection, "Weapon", "EspWeapon",
        function(v) Esp.Text.Weapon.Enabled = v end,
        { { "Weapon Color", VWhite, function(c) Esp.Text.Weapon.Color = c end } })
    GToggle(PlayerESPSection, {
        name = "Weapon Glowing", flag = "EspWeaponGlow", value = false,
        callback = function(v) Esp.Text.Weapon.Glow = v end
    }, "Weapon Glowing")
    GDropdown(PlayerESPSection, {
        name = "Weapon Casing", flag = "EspWeaponCasing", values = CasingValues,
        value = Esp.Text.Weapon.Casing, multi = false,
        callback = function(v) Esp.Text.Weapon.Casing = v end
    })

    EMakeToggle(PlayerESPSection, "Distance", "EspDistance",
        function(v) Esp.Text.Distance.Enabled = v end,
        { { "Distance Color", VWhite, function(c) Esp.Text.Distance.Color = c end } })
    GToggle(PlayerESPSection, {
        name = "Distance Glowing", flag = "EspDistanceGlow", value = false,
        callback = function(v) Esp.Text.Distance.Glow = v end
    }, "Distance Glowing")
    GDropdown(PlayerESPSection, {
        name = "Distance Casing", flag = "EspDistanceCasing", values = CasingValues,
        value = Esp.Text.Distance.Casing, multi = false,
        callback = function(v) Esp.Text.Distance.Casing = v end
    })

    EMakeToggle(PlayerESPSection, "Material", "EspMaterial",
        function(v) Esp.Material.Enabled = v end,
        { { "Material Color", VWhite, function(c) Esp.Material.Color = c end } })
    GDropdown(PlayerESPSection, {
        name = "Material Type", flag = "EspMaterialType", values = MaterialNames,
        value = "ForceField", multi = false,
        callback = function(v) Esp.Material.Material = Enum.Material[v] end
    })

    EMakeToggle(PlayerESPSection, "Healthbar", "EspHealthbar",
        function(v) Esp.Bars.Health.Enabled = v end,
        {
            { "Health High", Esp.Bars.Health.Color1, function(c) Esp.Bars.Health.Color1 = c end },
            { "Health Medium", Esp.Bars.Health.Color2, function(c) Esp.Bars.Health.Color2 = c end },
            { "Health Low", Esp.Bars.Health.Color3, function(c) Esp.Bars.Health.Color3 = c end }
        })
    GDropdown(PlayerESPSection, {
        name = "Bars Type", flag = "EspBarsType", values = { "Gradient", "Solid Color" },
        value = Esp.Bars.Type, multi = false,
        callback = function(v) Esp.Bars.Type = v end
    })
    GSlider(PlayerESPSection, {
        name = "Bars Width", flag = "EspBarsWidth",
        value = Esp.Bars.Width, min = 1, max = 5, suffix = "%s",
        callback = function(v) Esp.Bars.Width = v end
    })
    GSlider(PlayerESPSection, {
        name = "Bars Lerp x100", flag = "EspBarsLerp",
        value = math.floor(Esp.Bars.Lerp * 100), min = 0, max = 20, suffix = "%s",
        callback = function(v) Esp.Bars.Lerp = v / 100 end
    })

    EMakeToggle(PlayerESPSection, "Armor", "EspArmor",
        function(v) Esp.Bars.Armor.Enabled = v end,
        {
            { "Armor High", Esp.Bars.Armor.Color1, function(c) Esp.Bars.Armor.Color1 = c end },
            { "Armor Medium", Esp.Bars.Armor.Color2, function(c) Esp.Bars.Armor.Color2 = c end },
            { "Armor Low", Esp.Bars.Armor.Color3, function(c) Esp.Bars.Armor.Color3 = c end }
        })
    GToggle(PlayerESPSection, {
        name = "Armored Only", flag = "EspArmorArmoredOnly", value = Esp.Bars.Armor.Armored,
        callback = function(v) Esp.Bars.Armor.Armored = v end
    }, "Armored Only")

    GToggle(PlayerESPSection, {
        name = "Resize Outline", flag = "EspResizeOutline", value = false,
        callback = function(v) Esp.Bars.Resize = v end
    }, "Resize Outline")

    GDropdown(PlayerESPSection, {
        name = "Text Font", flag = "EspTextFont",
        values = { "Smallest Pixel", "Windows XP", "Proggy Tiny", "Proggy Clean", "Tahoma", "Tahoma Bold", "Verdana", "Stratum 2" },
        value = Esp.Text.Font, multi = false,
        callback = function(v) Esp.Text.Font = v end
    })
end

do
    local NAME_OVERRIDE = nil
    local PANEL_W = 230
    local STAGE_H = 290
    local GAP = 8
    local BOX_X, BOX_Y, BOX_W, BOX_H = 40, 62, 150, 170

    local function R(fn, default)
        local ok, v = pcall(fn)
        if ok and v ~= nil then return v end
        return default
    end
    local function B(fn) return R(fn, false) == true end
    local function C(fn, default)
        local v = R(fn, default)
        if typeof(v) == "Color3" then return v end
        return default
    end
    local function N(fn, default)
        local v = R(fn, default)
        if type(v) == "number" then return v end
        return default
    end

    local Panel = Instance.new("Frame")
    Panel.Name = "VWEspPreview"
    Panel.BackgroundColor3 = Color3.fromRGB(13, 13, 13)
    Panel.BorderSizePixel = 0
    Panel.Size = UDim2.fromOffset(PANEL_W, STAGE_H)
    Panel.ClipsDescendants = true
    Panel.Visible = false
    Panel.ZIndex = 60
    Panel.Parent = Library.ScreenGUI
    Instance.new("UICorner", Panel).CornerRadius = UDim.new(0, 8)
    local PanelStroke = Instance.new("UIStroke", Panel)
    PanelStroke.Color = Color3.fromRGB(45, 45, 45)
    PanelStroke.Thickness = 1

    local Header = Instance.new("TextLabel")
    Header.BackgroundTransparency = 1
    Header.Position = UDim2.fromOffset(12, 0)
    Header.Size = UDim2.new(1, -24, 0, 32)
    Header.Text = "ESP Preview"
    Header.TextColor3 = Color3.fromRGB(200, 200, 200)
    Header.Font = Enum.Font.GothamBold
    Header.TextSize = 12
    Header.TextXAlignment = Enum.TextXAlignment.Left
    Header.ZIndex = 62
    Header.Parent = Panel

    local Divider = Instance.new("Frame")
    Divider.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Divider.BorderSizePixel = 0
    Divider.Position = UDim2.fromOffset(10, 33)
    Divider.Size = UDim2.new(1, -20, 0, 1)
    Divider.ZIndex = 62
    Divider.Parent = Panel

    local Msg = Instance.new("TextLabel")
    Msg.BackgroundTransparency = 1
    Msg.Size = UDim2.new(1, 0, 1, 0)
    Msg.Text = "ESP library not loaded"
    Msg.TextColor3 = Color3.fromRGB(235, 235, 235)
    Msg.TextStrokeColor3 = Color3.new(0, 0, 0)
    Msg.TextStrokeTransparency = 0.3
    Msg.Font = Enum.Font.GothamBold
    Msg.TextSize = 12
    Msg.Visible = Esp == nil
    Msg.ZIndex = 62
    Msg.Parent = Panel

    local Stage = Instance.new("Frame")
    Stage.BackgroundTransparency = 1
    Stage.AnchorPoint = Vector2.new(0, 0)
    Stage.Position = UDim2.new(0, 0, 0, 0)
    Stage.Size = UDim2.fromOffset(PANEL_W, STAGE_H)
    Stage.Visible = Esp ~= nil
    Stage.ZIndex = 62
    Stage.Parent = Panel
    local StageScale = Instance.new("UIScale", Stage)

    local PreviewBox = Instance.new("Frame")
    PreviewBox.Name = "PreviewBox"
    PreviewBox.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
    PreviewBox.BorderSizePixel = 0
    PreviewBox.Position = UDim2.fromOffset(8, 40)
    PreviewBox.Size = UDim2.fromOffset(PANEL_W - 16, STAGE_H - 48)
    PreviewBox.ZIndex = 61
    PreviewBox.Parent = Stage
    Instance.new("UICorner", PreviewBox).CornerRadius = UDim.new(0, 6)
    local PreviewBoxStroke = Instance.new("UIStroke", PreviewBox)
    PreviewBoxStroke.Color = Color3.fromRGB(38, 38, 38)

    local GlowFrame = Instance.new("Frame")
    GlowFrame.BackgroundTransparency = 1
    GlowFrame.Position = UDim2.fromOffset(BOX_X - 4, BOX_Y - 4)
    GlowFrame.Size = UDim2.fromOffset(BOX_W + 8, BOX_H + 8)
    GlowFrame.ZIndex = 62
    GlowFrame.Parent = Stage
    local GlowStroke = Instance.new("UIStroke", GlowFrame)
    GlowStroke.Thickness = 4
    GlowStroke.Transparency = 0.65

    local FillFrame = Instance.new("Frame")
    FillFrame.BackgroundColor3 = Color3.new(1, 1, 1)
    FillFrame.BackgroundTransparency = 0.65
    FillFrame.BorderSizePixel = 0
    FillFrame.Position = UDim2.fromOffset(BOX_X, BOX_Y)
    FillFrame.Size = UDim2.fromOffset(BOX_W, BOX_H)
    FillFrame.ZIndex = 63
    FillFrame.Parent = Stage
    local FillGrad = Instance.new("UIGradient", FillFrame)

    local Figure = Instance.new("ImageLabel")
    Figure.Name = "PlayerAvatar"
    Figure.BackgroundTransparency = 1
    Figure.BorderSizePixel = 0
    Figure.Image = ""
    Figure.ScaleType = Enum.ScaleType.Crop
    Figure.Position = UDim2.fromOffset(BOX_X, BOX_Y)
    Figure.Size = UDim2.fromOffset(BOX_W, BOX_H)
    Figure.ZIndex = 64
    Figure.Parent = Stage

    local function LoadAvatar()
        for _ = 1, 5 do
            local ok, content, ready = pcall(function()
                return Players:GetUserThumbnailAsync(
                    LocalPlayer.UserId,
                    Enum.ThumbnailType.AvatarThumbnail,
                    Enum.ThumbnailSize.Size420x420
                )
            end)
            if ok and content and content ~= "" then
                Figure.Image = content
                if ready then return end
            end
            task.wait(1)
        end
    end
    local ThumbUrl = "rbxthumb://type=Avatar&id=" .. tostring(LocalPlayer.UserId) .. "&w=420&h=420"
    Figure.Image = ThumbUrl
    LocalPlayer.CharacterAppearanceLoaded:Connect(function()
        Figure.Image = ""
        Figure.Image = ThumbUrl
    end)

    local BoxFrame = Instance.new("Frame")
    BoxFrame.BackgroundTransparency = 1
    BoxFrame.Position = UDim2.fromOffset(BOX_X, BOX_Y)
    BoxFrame.Size = UDim2.fromOffset(BOX_W, BOX_H)
    BoxFrame.ZIndex = 65
    BoxFrame.Parent = Stage
    local BoxStroke = Instance.new("UIStroke", BoxFrame)
    BoxStroke.Thickness = 1

    local function MakeBar()
        local bg = Instance.new("Frame")
        bg.BackgroundColor3 = Color3.new(0, 0, 0)
        bg.BorderSizePixel = 0
        bg.Position = UDim2.fromOffset(0, BOX_Y)
        bg.Size = UDim2.fromOffset(3, BOX_H)
        bg.ZIndex = 64
        bg.Parent = Stage
        local track = Instance.new("Frame")
        track.BackgroundTransparency = 1
        track.Position = UDim2.fromOffset(1, 1)
        track.Size = UDim2.new(1, -2, 1, -2)
        track.ClipsDescendants = true
        track.ZIndex = 65
        track.Parent = bg
        local fill = Instance.new("Frame")
        fill.BackgroundTransparency = 1
        fill.BorderSizePixel = 0
        fill.AnchorPoint = Vector2.new(0, 1)
        fill.Position = UDim2.new(0, 0, 1, 0)
        fill.ClipsDescendants = true
        fill.ZIndex = 66
        fill.Parent = track
        local inner = Instance.new("Frame")
        inner.BackgroundColor3 = Color3.new(1, 1, 1)
        inner.BorderSizePixel = 0
        inner.AnchorPoint = Vector2.new(0, 1)
        inner.Position = UDim2.new(0, 0, 1, 0)
        inner.Size = UDim2.new(1, 0, 0, BOX_H - 2)
        inner.ZIndex = 67
        inner.Parent = fill
        local grad = Instance.new("UIGradient", inner)
        grad.Rotation = 90
        return {bg = bg, fill = fill, inner = inner, grad = grad}
    end
    local HealthBar = MakeBar()
    local ArmorBar = MakeBar()

    local function ApplyBar(bar, cfgFn, enabled, ratio, rightSide)
        bar.bg.Visible = enabled
        if not enabled then return end
        local w = math.clamp(N(function() return Esp.Bars.Width end, 2), 1, 5)
        bar.bg.Size = UDim2.fromOffset(w + 2, BOX_H)
        bar.bg.Position = rightSide
            and UDim2.fromOffset(BOX_X + BOX_W + 3, BOX_Y)
            or UDim2.fromOffset(BOX_X - 3 - (w + 2), BOX_Y)
        bar.fill.Size = UDim2.new(1, 0, ratio, 0)
        local c1 = C(function() return cfgFn().Color1 end, Color3.fromRGB(0, 255, 0))
        local c2 = C(function() return cfgFn().Color2 end, Color3.fromRGB(255, 255, 0))
        local c3 = C(function() return cfgFn().Color3 end, Color3.fromRGB(255, 0, 0))
        local barType = R(function() return Esp.Bars.Type end, "Gradient")
        if barType == "Solid Color" then
            bar.grad.Enabled = false
            bar.inner.BackgroundColor3 = c1
        else
            bar.grad.Enabled = true
            bar.inner.BackgroundColor3 = Color3.new(1, 1, 1)
            bar.grad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, c1),
                ColorSequenceKeypoint.new(0.5, c2),
                ColorSequenceKeypoint.new(1, c3),
            })
        end
    end

    local function MakeLabel(y)
        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.Position = UDim2.fromOffset(0, y)
        l.Size = UDim2.fromOffset(PANEL_W, 13)
        l.Font = Enum.Font.GothamBold
        l.TextSize = 11
        l.TextStrokeTransparency = 0
        l.TextStrokeColor3 = Color3.new(0, 0, 0)
        l.ZIndex = 68
        l.Parent = Stage
        return l
    end
    local NameLabel = MakeLabel(BOX_Y - 16)
    local WeaponLabel = MakeLabel(BOX_Y + BOX_H + 3)
    local DistLabel = MakeLabel(BOX_Y + BOX_H + 16)

    local function ApplyText(label, node, sample)
        local on = B(function() return node().Enabled end)
        label.Visible = on
        if not on then return end
        local color = C(function() return node().Color end, Color3.new(1, 1, 1))
        label.TextColor3 = color
        if B(function() return node().Glow end) then
            label.TextStrokeColor3 = color
            label.TextStrokeTransparency = 0.3
        else
            label.TextStrokeColor3 = Color3.new(0, 0, 0)
            label.TextStrokeTransparency = 0
        end
        local casing = R(function() return node().Casing end, "Normal")
        if casing == "UPPERCASE" then sample = sample:upper()
        elseif casing == "lowercase" then sample = sample:lower() end
        label.Text = sample
    end

    local function Update()
        if not Esp then return end

        local hlOn = B(function() return Esp.Highlight.Enabled end)
        local chOn = B(function() return Esp.Chams.Enabled end)
        if hlOn then
            Figure.ImageColor3 = C(function() return Esp.Highlight.Color end, Color3.new(1, 1, 1))
        elseif chOn then
            Figure.ImageColor3 = C(function() return Esp.Chams.Color end, Color3.fromRGB(255, 40, 40))
        else
            Figure.ImageColor3 = Color3.new(1, 1, 1)
        end

        local boxOn = B(function() return Esp.Box.Enabled end)
        local boxColor = C(function() return Esp.Box.Color end, Color3.new(1, 1, 1))
        BoxFrame.Visible = boxOn
        BoxStroke.Color = boxColor
        GlowFrame.Visible = boxOn and B(function() return Esp.Box.Glow end)
        GlowStroke.Color = boxColor

        local fillOn = B(function() return Esp.Box.Filled.Enabled end)
        FillFrame.Visible = fillOn
        if fillOn then
            local g1 = C(function() return Esp.Box.Filled.Gradient.Color1 end, Color3.new(1, 1, 1))
            local g2 = C(function() return Esp.Box.Filled.Gradient.Color2 end, Color3.new(1, 1, 1))
            local g3 = C(function() return Esp.Box.Filled.Gradient.Color3 end, Color3.new(1, 1, 1))
            FillGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, g1),
                ColorSequenceKeypoint.new(0.5, g2),
                ColorSequenceKeypoint.new(1, g3),
            })
            local rot = N(function() return Esp.Box.Filled.Gradient.Rotation.Amount end, 90)
            if B(function() return Esp.Box.Filled.Gradient.Rotation.Moving.Enabled end) then
                local speed = N(function() return Esp.Box.Filled.Gradient.Rotation.Moving.Speed end, 60)
                rot = rot + (os.clock() * speed) % 360
            end
            FillGrad.Rotation = rot
        end

        ApplyBar(HealthBar, function() return Esp.Bars.Health end,
            B(function() return Esp.Bars.Health.Enabled end), 0.75, false)
        ApplyBar(ArmorBar, function() return Esp.Bars.Armor end,
            B(function() return Esp.Bars.Armor.Enabled end), 0.6, true)

        local nameType = R(function() return Esp.Text.Name.Type end, "DisplayName")
        local shownName = NAME_OVERRIDE or ((nameType == "Username") and LocalPlayer.Name or LocalPlayer.DisplayName)
        ApplyText(NameLabel, function() return Esp.Text.Name end, shownName)
        ApplyText(WeaponLabel, function() return Esp.Text.Weapon end, "Weapon")
        ApplyText(DistLabel, function() return Esp.Text.Distance end, "42m")
    end

    local DockCache = {}
    local function Dock()
        local holder = Library.Holder
        local show = ShowEspPreview and holder ~= nil and holder.Parent ~= nil and holder.Visible
            and VisualPage.Open and holder.AbsoluteSize.X > 200
        if not show then
            Panel.Visible = false
            return
        end
        local pos, size = holder.AbsolutePosition, holder.AbsoluteSize
        local edge = pos.X + size.X + GAP
        local vpX = Camera and Camera.ViewportSize.X or (edge + PANEL_W)
        local w = math.clamp(vpX - edge, 130, PANEL_W)
        local x = edge
        if x + w > vpX then x = vpX - w end
        local s = w / PANEL_W
        local dc = DockCache
        if dc.x ~= x or dc.y ~= pos.Y or dc.w ~= w then
            dc.x, dc.y, dc.w = x, pos.Y, w
            StageScale.Scale = s
            Panel.Position = UDim2.fromOffset(x, pos.Y)
            Panel.Size = UDim2.fromOffset(w, math.floor(STAGE_H * s))
        end
        if not Panel.Visible then Panel.Visible = true end
    end

    local Accum = 0
    RunService.Heartbeat:Connect(function(dt)
        pcall(Dock)
        Accum = Accum + dt
        if Accum < 1 / 30 then return end
        Accum = 0
        if Panel.Visible then pcall(Update) end
    end)
end
