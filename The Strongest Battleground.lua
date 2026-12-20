local Aurexa = loadstring(game:HttpGet("https://raw.githubusercontent.com/BlueShirt000029282/Librarys/refs/heads/main/Zolar%20Mod/Source.lua"))()

local Window = Aurexa:Window({
    Name = "Aurexa",
    Icon = "137458290007992",
    Accent = Color3.fromRGB(179, 165, 255),
    Background = "87751981012813",
    SectionTransparency = 0.5
})

local Main = Window:Tab({
    Name = "Main",
    Icon = "house"
})

local Combat = Main:SubTab({
    Name = "Combat",
    Icon = "sword"
})

local CombatMain = Combat:Section({
    Name = "Auto Block",
    Side = 1
})

local PvP = Main:SubTab({
    Name = "PvP",
    Icon = "swords"
})

local AutokillSection = PvP:Section({
    Name = "Autokill",
    Side = 1
})

local AutoCounterSection = PvP:Section({
    Name = "Auto Counter",
    Side = 1
})

local PlayerTpBelowSection = PvP:Section({
    Name = "Player Tp Below",
    Side = 1
})

local AimbotSection = PvP:Section({
    Name = "Aimbot",
    Side = 2
})

local AntiDeathSection = PvP:Section({
    Name = "Anti Death",
    Side = 2
})

local Settings = Window:Tab({
    Name = "Settings",
    Icon = "settings"
})

local Config = Settings:SubTab({
    Name = "Config",
    Icon = "save"
})

Config:ThemeConfig({ })

Window:Watermark({
    Name = "Aurexa"
})

Aurexa:Notification({
    Name = "Aurexa loaded",
    Description = "join discord.gg/Sv84UA2gQ9.",
    Icon = "check",
    Duration = 6
})

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- 4. Stop duplicate toggle buttons on re-execute
local oldToggle = PlayerGui:FindFirstChild("MobileToggle")
if oldToggle then oldToggle:Destroy() end

-- Mobile Toggle UI Setup
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MobileToggle"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 2000
ScreenGui.Parent = PlayerGui

local Button = Instance.new("TextButton")
Button.Name = "ToggleButton"
Button.Size = UDim2.fromOffset(100, 35)
Button.Position = UDim2.new(1, -120, 1, -120)
Button.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.Text = Window.IsOpen and "close" or "open"
Button.Font = Enum.Font.Gotham
Button.TextSize = 14
Button.BorderSizePixel = 0
Button.AutoButtonColor = false
Button.Active = true
Button.Parent = ScreenGui

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = Button

local dragging = false
local drag_input
local drag_start
local start_pos
local move_distance = 0
local DRAG_THRESHOLD = 5

local function update_drag(input)
    local delta = input.Position - drag_start
    move_distance = delta.Magnitude
    Button.Position = UDim2.new(
        start_pos.X.Scale, start_pos.X.Offset + delta.X,
        start_pos.Y.Scale, start_pos.Y.Offset + delta.Y
    )
end

Button.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        move_distance = 0
        drag_start = input.Position
        start_pos = Button.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Button.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        drag_input = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == drag_input and dragging then
        update_drag(input)
    end
end)

Button.MouseButton1Click:Connect(function()
    if move_distance < DRAG_THRESHOLD then
        Window:SetOpen(not Window.IsOpen)
    end
end)

RunService.Heartbeat:Connect(function()
    local label = Window.IsOpen and "close" or "open"
    if Button.Text ~= label then
        Button.Text = label
    end
end)

-- Auto Block Configuration & Logic
local config = {
    MeleeRange = 9,
    DashRange = 24,
    PowerRange = 26,
    PowerFacing = 0.2,
    Facing = 0.2,
    MeleeHold = 0.7,
    DashHold = 0.9,
    PowerHold = 1.2,
    releaseDelay = 0.15,
    minHold = 0.15,
    gap = 0.06,
}

local Cosmetic = {
    Camshake = true, Cooldown = true, Light = true, Tween = true,
    Afterimage = true, ReplicateEmoteVfx = true, Notification = true,
    Music = true, Aura = true, Debris = true, Crater = true,
    Highlight = true, Winner = true, Vote = true, System = true,
    Brightness = true, Camera = true, Transp = true,
    Sphere = true, Tilt = true, Update = true,
}

for _, key in ipairs({ "_TSB_AutoBlock", "_TSB_ReactiveBlock", "_TSB_AttackBlock", "_TSB_AttackBlockV23" }) do
    local prev = getgenv()[key]
    if prev then
        prev.Running = false
        if prev.stop then pcall(prev.stop) end
        if prev.release then pcall(prev.release) end
        if prev.Heartbeat then pcall(function() prev.Heartbeat:Disconnect() end) end
        if prev.InputConn then pcall(function() prev.InputConn:Disconnect() end) end
    end
end

local ctrl = { 
    Running = true, 
    autoHeld = false, 
    manual = false, 
    stop = nil,
    MeleeEnabled = true,
    DashEnabled = true,
    SkillEnabled = true,
}
getgenv()._TSB_AttackBlockV23 = ctrl

-- 1. Moved the UI Toggles up right here so they build immediately and don't get skipped
CombatMain:Toggle({
    Name = "Auto Block",
    Default = true,
    Flag = "auto_block_enabled",
    Callback = function(state)
        ctrl.Running = state
        if not state then
            globalUntil = 0
            table.clear(threats)
            if ctrl.autoHeld and serverBlocking() then pcall(send, "KeyRelease") end
            ctrl.autoHeld = false
        end
    end
})

CombatMain:Toggle({
    Name = "Melee Detection",
    Default = true,
    Flag = "melee_detection",
    Callback = function(state)
        ctrl.MeleeEnabled = state
    end
})

CombatMain:Toggle({
    Name = "Dash Detection",
    Default = true,
    Flag = "dash_detection",
    Callback = function(state)
        ctrl.DashEnabled = state
    end
})

CombatMain:Toggle({
    Name = "Skill Detection",
    Default = true,
    Flag = "skill_detection",
    Callback = function(state)
        ctrl.SkillEnabled = state
    end
})

-- ============================================================
-- NEW SECTIONS: "No" (other side) + "Extras" (under Auto Block)
-- ============================================================
local NoSection = Combat:Section({
    Name = "No",
    Side = 2
})

local ExtrasSection = Combat:Section({
    Name = "Extras",
    Side = 1
})

-- shared helper: current character, fresh every call (no stale caching)
local function liveChar()
    return LocalPlayer.Character
end

-- generic "destroy this instance on heartbeat while toggle is on" factory
local function makeDestroyLoop(instanceName)
    local conn = nil
    return function(state)
        if state then
            if conn then conn:Disconnect() end
            conn = RunService.Heartbeat:Connect(function()
                local c = liveChar()
                local inst = c and c:FindFirstChild(instanceName)
                if inst then inst:Destroy() end
            end)
        elseif conn then
            conn:Disconnect()
            conn = nil
        end
    end
end

-- ---------------- "No" section ----------------

NoSection:Toggle({
    Name = "No Dash Cooldown",
    Default = Workspace:GetAttribute("NoDashCooldown") or false,
    Flag = "no_dash_cooldown",
    Callback = function(state)
        Workspace:SetAttribute("NoDashCooldown", state)
    end
})

NoSection:Toggle({
    Name = "No Fatigue",
    Default = Workspace:GetAttribute("NoFatigue") or false,
    Flag = "no_fatigue",
    Callback = function(state)
        Workspace:SetAttribute("NoFatigue", state)
    end
})

NoSection:Toggle({
    Name = "No Ragdoll",
    Default = false,
    Flag = "no_ragdoll",
    Callback = (function()
        local conn = nil
        return function(state)
            if state then
                if conn then conn:Disconnect() end
                conn = RunService.Heartbeat:Connect(function()
                    local c = liveChar()
                    if not c then return end
                    local r = c:FindFirstChild("Ragdoll")
                    local rs = c:FindFirstChild("RagdollSim")
                    if r then r:Destroy() end
                    if rs then rs:Destroy() end
                end)
            elseif conn then
                conn:Disconnect()
                conn = nil
            end
        end
    end)()
})

NoSection:Toggle({
    Name = "No Freeze",
    Default = false,
    Flag = "no_freeze",
    Callback = makeDestroyLoop("Freeze")
})

NoSection:Toggle({
    Name = "No Rotate Bypass",
    Default = false,
    Flag = "no_rotate_bypass",
    Callback = makeDestroyLoop("NoRotate")
})

NoSection:Toggle({
    Name = "No Slow",
    Default = false,
    Flag = "no_slow",
    Callback = makeDestroyLoop("Slowed")
})

NoSection:Toggle({
    Name = "No Stop Running",
    Default = false,
    Flag = "no_stop_running",
    Callback = makeDestroyLoop("StopRunning")
})

NoSection:Toggle({
    Name = "No Jump Bypass",
    Default = false,
    Flag = "no_jump_bypass",
    Callback = makeDestroyLoop("NoJump")
})

NoSection:Toggle({
    Name = "No Block SlowDown",
    Default = false,
    Flag = "no_block_slowdown",
    Callback = (function()
        local conn = nil
        return function(state)
            if state then
                if conn then conn:Disconnect() end
                conn = RunService.Heartbeat:Connect(function()
                    local c = liveChar()
                    if c and c:GetAttribute("Blocking") == true then
                        c:SetAttribute("Blocking", false)
                    end
                end)
            elseif conn then
                conn:Disconnect()
                conn = nil
            end
        end
    end)()
})

NoSection:Toggle({
    Name = "No Block Animation",
    Default = false,
    Flag = "no_block_animation",
    Callback = (function()
        local conn = nil
        local BLOCK_ANIM_ID = 10470389827
        local function hasAnim(char, id)
            local humanoid = char and char:FindFirstChildOfClass("Humanoid")
            local animator = humanoid and humanoid:FindFirstChildWhichIsA("Animator")
            if not animator then return false end
            for _, trk in ipairs(animator:GetPlayingAnimationTracks()) do
                if trk.Animation and trk.Animation.AnimationId == "rbxassetid://" .. tostring(id) then
                    return true, trk
                end
            end
            return false
        end
        return function(state)
            if state then
                if conn then conn:Disconnect() end
                conn = RunService.Heartbeat:Connect(function()
                    local c = liveChar()
                    local found, trk = hasAnim(c, BLOCK_ANIM_ID)
                    if found then trk:Stop() end
                end)
            elseif conn then
                conn:Disconnect()
                conn = nil
            end
        end
    end)()
})

-- ---------------- "Extras" section ----------------

ExtrasSection:Toggle({
    Name = "Extra Slots",
    Default = LocalPlayer:GetAttribute("ExtraSlots") or false,
    Flag = "extra_slots",
    Callback = function(state)
        LocalPlayer:SetAttribute("ExtraSlots", state)
    end
})

ExtrasSection:Toggle({
    Name = "Emote Search Bar",
    Default = LocalPlayer:GetAttribute("EmoteSearchBar") or false,
    Flag = "emote_search_bar",
    Callback = function(state)
        LocalPlayer:SetAttribute("EmoteSearchBar", state)
    end
})

-- "no dash endlag" — cancels dodge recovery on Q (not W/S held, not already dodging)
local dashEndlagEnabled = false
local DODGE_ANIM_A, DODGE_ANIM_B, DODGE_CHECK_ANIM = 10480793962, 10480796021, 10491993682

local function stopAnimById(char, id)
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    local animator = humanoid and humanoid:FindFirstChildWhichIsA("Animator")
    if not animator then return end
    for _, trk in ipairs(animator:GetPlayingAnimationTracks()) do
        if trk.Animation and trk.Animation.AnimationId == "rbxassetid://" .. tostring(id) then
            trk:Stop()
        end
    end
end

local function isPlayingAnimId(char, id)
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    local animator = humanoid and humanoid:FindFirstChildWhichIsA("Animator")
    if not animator then return false end
    for _, trk in ipairs(animator:GetPlayingAnimationTracks()) do
        if trk.Animation and trk.Animation.AnimationId == "rbxassetid://" .. tostring(id) then
            return true
        end
    end
    return false
end

ExtrasSection:Toggle({
    Name = "No Dash Endlag",
    Default = false,
    Flag = "no_dash_endlag",
    Callback = function(state)
        dashEndlagEnabled = state
    end
})

local conns = {}
local threats = {}
local globalUntil = 0
local builder = nil
local lastSend = 0
local pressedAt = 0

local function track(conn)
    if conn then table.insert(conns, conn) end
    return conn
end

-- ============================================================
-- PvP / Autokill (The Strongest Battlegrounds): glue behind the nearest
-- enemy, go translucent, auto-click on them. VirtualInputManager fires a
-- real mouse click so no attack remote needs to be reverse engineered —
-- if this executor sandboxes VIM, swap fireM1's body for your dumped
-- attack remote call instead.
-- ============================================================
local VirtualInputManager = game:GetService("VirtualInputManager")

local autokill = {
    enabled = false,
    behind = 4, -- studs behind target's back; clamped to melee range below
    attackInterval = 1 / 8,
}

local function autokillTarget()
    local mine = LocalPlayer.Character
    local myRoot = mine and mine:FindFirstChild("HumanoidRootPart")
    if not myRoot then return nil end
    local best, bestDist
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local c = plr.Character
            local h = c and c:FindFirstChildOfClass("Humanoid")
            local r = c and c:FindFirstChild("HumanoidRootPart")
            if c and h and r and h.Health > 0 then
                local d = (r.Position - myRoot.Position).Magnitude
                if not bestDist or d < bestDist then
                    best, bestDist = plr, d
                end
            end
        end
    end
    return best
end

-- translucency, not the root-teleport-away trick: that one moved your real
-- position off the map every other frame, which is what made "everything
-- go away" — this just sets Transparency on your own parts, a real
-- replicated property, so you read as a ghost to everyone while your
-- position (and therefore your hitbox) stays exactly where Autokill put it
local invisParts = {}
local function refreshInvisParts()
    invisParts = {}
    local c = LocalPlayer.Character
    if not c then return end
    for _, d in ipairs(c:GetDescendants()) do
        if d:IsA("BasePart") and d.Transparency == 0 then
            table.insert(invisParts, d)
        end
    end
end
refreshInvisParts()

local function setInvisible(state)
    for _, p in ipairs(invisParts) do
        if p.Parent then p.Transparency = state and 0.6 or 0 end
    end
end

track(LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    refreshInvisParts()
    if autokill.enabled then setInvisible(true) end
end))

local lastM1 = 0
local function fireM1()
    local now = tick()
    if now - lastM1 < autokill.attackInterval then return end
    lastM1 = now
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
    task.delay(0.05, function()
        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    end)
end

track(RunService.Heartbeat:Connect(function()
    if not autokill.enabled then return end
    local mine = LocalPlayer.Character
    local myHum = mine and mine:FindFirstChildOfClass("Humanoid")
    local myRoot = mine and mine:FindFirstChild("HumanoidRootPart")
    if not mine or not myHum or not myRoot or myHum.Health <= 0 then return end

    local plr = autokillTarget()
    if not plr then return end
    local char = plr.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    -- glue to a point behind the target's back, facing them
    local behindCFrame = root.CFrame * CFrame.new(0, 0, autokill.behind)
    myRoot.CFrame = CFrame.new(behindCFrame.Position, root.Position)

    -- no cooldown-attribute gate: TSB's M1 doesn't reliably expose one, so
    -- this just clicks as fast as Attack Speed allows and lets the game's
    -- own swing animation ignore clicks it can't act on yet
    fireM1()
end))

AutokillSection:Toggle({
    Name = "Autokill",
    Default = false,
    Flag = "autokill_enabled",
    Callback = function(state)
        autokill.enabled = state
        setInvisible(state)
    end
})

AutokillSection:Slider({
    Name = "Behind Distance",
    Min = 2,
    Max = 9, -- TSB's own melee range (see Combat's config.MeleeRange) — further than this and you whiff
    Default = 4,
    Flag = "autokill_distance",
    Callback = function(value)
        autokill.behind = value
    end
})

AutokillSection:Slider({
    Name = "Attack Speed",
    Min = 1,
    Max = 20,
    Default = 8,
    Flag = "autokill_attackspeed",
    Callback = function(value)
        autokill.attackInterval = 1 / value
    end
})

-- ============================================================
-- Aimbot: FOV-based camera lock. Mobile support = no cursor to
-- anchor the FOV check to, so it anchors to screen center on touch
-- instead of UserInputService:GetMouseLocation().
-- ============================================================
local aimbot = {
    enabled = false,
    fov = 150,
    smoothness = 6,
    part = "Head",
    teamCheck = true,
}

local function aimbotFovOrigin()
    if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
        local vp = Workspace.CurrentCamera.ViewportSize
        return vp / 2
    end
    return UserInputService:GetMouseLocation()
end

local function aimbotAcquire()
    local camera = Workspace.CurrentCamera
    local origin = aimbotFovOrigin()
    local best, bestDist
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and (not aimbot.teamCheck or plr.Team ~= LocalPlayer.Team) then
            local c = plr.Character
            local h = c and c:FindFirstChildOfClass("Humanoid")
            local part = c and c:FindFirstChild(aimbot.part)
            if h and part and h.Health > 0 then
                local screenPos, onScreen = camera:WorldToViewportPoint(part.Position)
                if onScreen then
                    local d = (Vector2.new(screenPos.X, screenPos.Y) - origin).Magnitude
                    if d <= aimbot.fov and (not bestDist or d < bestDist) then
                        best, bestDist = part, d
                    end
                end
            end
        end
    end
    return best
end

track(RunService.RenderStepped:Connect(function(dt)
    if not aimbot.enabled then return end
    local part = aimbotAcquire()
    if not part then return end
    local camera = Workspace.CurrentCamera
    local alpha = math.clamp(dt * aimbot.smoothness, 0, 1)
    camera.CFrame = camera.CFrame:Lerp(CFrame.lookAt(camera.CFrame.Position, part.Position), alpha)
end))

AimbotSection:Toggle({
    Name = "Aimbot",
    Default = false,
    Flag = "aimbot_enabled",
    Callback = function(state)
        aimbot.enabled = state
    end
})

AimbotSection:Dropdown({
    Name = "Target Part",
    Options = { "Head", "HumanoidRootPart", "Torso" },
    Default = "Head",
    Flag = "aimbot_part",
    Callback = function(value)
        aimbot.part = value
    end
})

AimbotSection:Slider({
    Name = "FOV",
    Min = 20,
    Max = 500,
    Default = 150,
    Flag = "aimbot_fov",
    Callback = function(value)
        aimbot.fov = value
    end
})

AimbotSection:Slider({
    Name = "Smoothness",
    Min = 1,
    Max = 30,
    Default = 6,
    Flag = "aimbot_smoothness",
    Callback = function(value)
        aimbot.smoothness = value
    end
})

AimbotSection:Toggle({
    Name = "Team Check",
    Default = true,
    Flag = "aimbot_teamcheck",
    Callback = function(state)
        aimbot.teamCheck = state
    end
})

-- ============================================================
-- Combat feature-text recolor: match each section's label color to
-- its own title color. FILL: SECTION_DEPTH assumes title is nested
-- 2 frames under the section root (Aurexa's exact DOM isn't in our
-- source) — if recolor misses or overshoots, in-game run
-- print(titleLabel:GetFullName()) to see the real nesting and adjust.
-- ============================================================
local SECTION_DEPTH = 2

local function matchSectionTextColor(titleText)
    task.spawn(function()
        local deadline = tick() + 10
        while tick() < deadline do
            for _, gui in ipairs(PlayerGui:GetChildren()) do
                if gui:IsA("ScreenGui") then
                    for _, d in ipairs(gui:GetDescendants()) do
                        if d:IsA("TextLabel") and d.Text == titleText then
                            local container = d
                            for _ = 1, SECTION_DEPTH do
                                if container.Parent then container = container.Parent end
                            end
                            local color = d.TextColor3
                            for _, desc in ipairs(container:GetDescendants()) do
                                if desc ~= d and (desc:IsA("TextLabel") or desc:IsA("TextButton")) then
                                    desc.TextColor3 = color
                                end
                            end
                            return
                        end
                    end
                end
            end
            task.wait(0.5)
        end
    end)
end

matchSectionTextColor("Auto Block")
matchSectionTextColor("No")
matchSectionTextColor("Extras")
matchSectionTextColor("Autokill")
matchSectionTextColor("Aimbot")
matchSectionTextColor("Auto Counter")
matchSectionTextColor("Player Tp Below")
matchSectionTextColor("Anti Death")

-- dash-endlag input hook, tracked for cleanup alongside everything else
track(UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed or not dashEndlagEnabled then return end
    if input.KeyCode ~= Enum.KeyCode.Q then return end
    -- forward (W) and back (S) dash endlag now both get cancelled; the old
    -- guard skipped the cancel while W was held, which is why forward dash
    -- never got the no-endlag treatment

    local c = liveChar()
    if not c or isPlayingAnimId(c, DODGE_CHECK_ANIM) then return end

    local root = c:FindFirstChild("HumanoidRootPart")
    local dodgevelocity = root and root:FindFirstChild("dodgevelocity")
    if not dodgevelocity then return end

    dodgevelocity:Destroy()
    stopAnimById(c, DODGE_ANIM_A)
    stopAnimById(c, DODGE_ANIM_B)
end))

local function resolveBuilder()
    -- 3. Guard `filtergc`
    if not filtergc then builder = nil return end
    local c = LocalPlayer.Character
    local remote = c and c:FindFirstChild("Communicate")
    if not remote then
        builder = nil
        return
    end
    builder = filtergc("function", {
        Constants = { "KeyPress", "KeyRelease" },
        Upvalues = { remote },
    }, true)
end

local function send(goal)
    if not builder then resolveBuilder() end
    if not builder then return false end
    local ok = pcall(builder, { Goal = goal, Key = Enum.KeyCode.F })
    if ok and goal == "KeyPress" then pressedAt = tick() end
    return ok
end

local function serverBlocking()
    local c = LocalPlayer.Character
    return c ~= nil and c:GetAttribute("Blocking") == true
end

-- ============================================================
-- Auto Counter: while you're actually blocking (serverBlocking) and the
-- Combat watcher above still has a live threat entry on someone, click
-- back at them. The entry expires itself the instant they stop attacking
-- (same `threats` table Combat already maintains), so this needs no
-- separate "did they stop" tracking of its own.
-- ============================================================
local autoCounter = {
    enabled = false,
    speed = 8,
}

local lastCounterM1 = 0
local function fireCounterM1()
    local now = tick()
    if now - lastCounterM1 < (1 / autoCounter.speed) then return end
    lastCounterM1 = now
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
    task.delay(0.05, function()
        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    end)
end

track(RunService.Heartbeat:Connect(function()
    if not autoCounter.enabled or not serverBlocking() then return end
    local now = tick()
    local underAttack = now < globalUntil
    if not underAttack then
        for _, entry in pairs(threats) do
            if entry.expiry > now then
                underAttack = true
                break
            end
        end
    end
    if underAttack then
        fireCounterM1()
    end
end))

AutoCounterSection:Toggle({
    Name = "Auto Counter",
    Default = false,
    Flag = "auto_counter_enabled",
    Callback = function(state)
        autoCounter.enabled = state
    end
})

AutoCounterSection:Slider({
    Name = "Counter Speed",
    Min = 1,
    Max = 20,
    Default = 8,
    Flag = "auto_counter_speed",
    Callback = function(value)
        autoCounter.speed = value
    end
})

-- ============================================================
-- Player Tp Below: per-player toggle list, teleports you just under the
-- target's feet (looking up) with velocity zeroed each tick so the
-- game's fling/collision response can't throw you off them.
-- NOTE: only one target loop actually runs at a time — flipping a second
-- player's toggle on takes over without flipping the first one's switch
-- back off in the UI; no Section API here to reach into another toggle
-- and force it, so that's a cosmetic-only desync.
-- ============================================================
local tpBelowTarget = nil
local tpBelowConn = nil

local function stopTpBelow()
    if tpBelowConn then
        tpBelowConn:Disconnect()
        tpBelowConn = nil
    end
    tpBelowTarget = nil
end

local function startTpBelow(plr)
    stopTpBelow()
    tpBelowTarget = plr
    tpBelowConn = RunService.Heartbeat:Connect(function()
        local mine = LocalPlayer.Character
        local myRoot = mine and mine:FindFirstChild("HumanoidRootPart")
        local char = tpBelowTarget and tpBelowTarget.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not myRoot or not root then return end
        myRoot.Velocity = Vector3.zero
        myRoot.RotVelocity = Vector3.zero
        for _, part in ipairs(mine:GetChildren()) do
            if part:IsA("BasePart") then
                part.Velocity = Vector3.zero
                part.RotVelocity = Vector3.zero
            end
        end
        myRoot.CFrame = (root.CFrame * CFrame.new(0, -4.5, 0)) * CFrame.Angles(math.rad(90), 0, 0)
    end)
end

local function addTpBelowToggle(plr)
    if plr == LocalPlayer then return end
    PlayerTpBelowSection:Toggle({
        Name = plr.DisplayName or plr.Name,
        Default = false,
        Flag = "tp_below_" .. tostring(plr.UserId),
        Callback = function(state)
            if state then
                startTpBelow(plr)
            elseif tpBelowTarget == plr then
                stopTpBelow()
            end
        end
    })
end

for _, plr in ipairs(Players:GetPlayers()) do
    addTpBelowToggle(plr)
end
track(Players.PlayerAdded:Connect(addTpBelowToggle))
track(Players.PlayerRemoving:Connect(function(plr)
    if tpBelowTarget == plr then stopTpBelow() end
end))

-- ============================================================
-- Anti Death: parks you on an anchored platform at a known-safe
-- coordinate every frame so you can't drop into a kill-void; restores
-- your real position when turned off.
-- ============================================================
local ANTI_DEATH_POSITION = Vector3.new(240.31468200683594, -491.9150390625, -183.96755981445312)
local ANTI_DEATH_PLATFORM_SIZE = Vector3.new(10, 1, 10)

local antiDeath = {
    enabled = false,
    savedCFrame = nil,
    platform = nil,
}

local function antiDeathStart()
    local c = LocalPlayer.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    antiDeath.savedCFrame = root.CFrame

    if antiDeath.platform then antiDeath.platform:Destroy() end
    local platform = Instance.new("Part")
    platform.Name = "AntiDeathPlatform"
    platform.Size = ANTI_DEATH_PLATFORM_SIZE
    platform.Position = ANTI_DEATH_POSITION - Vector3.new(0, 3.5, 0)
    platform.Anchored = true
    platform.CanCollide = true
    platform.Parent = Workspace
    antiDeath.platform = platform

    root.CFrame = CFrame.new(ANTI_DEATH_POSITION)
end

local function antiDeathStop()
    if antiDeath.platform then
        antiDeath.platform:Destroy()
        antiDeath.platform = nil
    end
    local c = LocalPlayer.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if root and antiDeath.savedCFrame then
        root.CFrame = antiDeath.savedCFrame
    end
end

track(RunService.Heartbeat:Connect(function()
    if not antiDeath.enabled then return end
    local c = LocalPlayer.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if root then
        root.CFrame = CFrame.new(ANTI_DEATH_POSITION)
    end
end))

AntiDeathSection:Toggle({
    Name = "Enabled",
    Default = false,
    Flag = "anti_death_enabled",
    Callback = function(state)
        antiDeath.enabled = state
        if state then antiDeathStart() else antiDeathStop() end
    end
})

local function canAct()
    local c = LocalPlayer.Character
    if not c then return false end
    local h = c:FindFirstChildOfClass("Humanoid")
    if not h or h.Health <= 0 then return false end
    if c:FindFirstChild("NoBlock") or c:FindFirstChild("Ragdoll") or c:FindFirstChild("DoingEmote") then return false end
    return true
end

local function ourParts()
    local c = LocalPlayer.Character
    if not c then return {} end
    local out = {}
    for _, name in ipairs({ "HumanoidRootPart", "Head", "Torso", "Hitbox_RightArm", "Hitbox_LeftArm", "Hitbox_LeftLeg", "Hitbox_RightLeg" }) do
        local p = c:FindFirstChild(name)
        if p and p:IsA("BasePart") then out[#out+1] = p end
    end
    return out
end

local function enemyParts(char)
    local out = {}
    for _, o in ipairs(char:GetChildren()) do
        if o:IsA("BasePart") and o.Name:find("Hitbox_") then out[#out+1] = o end
    end
    if #out == 0 then
        local r = char:FindFirstChild("HumanoidRootPart")
        if r then out[1] = r end
    end
    return out
end

local function minDist(a, b)
    local best = math.huge
    for _, p in ipairs(a) do
        for _, q in ipairs(b) do
            local d = (p.Position - q.Position).Magnitude
            if d < best then best = d end
        end
    end
    return best
end

local function facingUs(char, dot)
    local mine = LocalPlayer.Character
    local r1 = mine and mine:FindFirstChild("HumanoidRootPart")
    local r2 = char:FindFirstChild("HumanoidRootPart")
    if not r1 or not r2 then return false end
    local delta = r1.Position - r2.Position
    if delta.Magnitude < 0.001 then return true end
    return r2.CFrame.lookVector:Dot(delta.Unit) > (dot or config.Facing)
end

local function canHit(plr, char)
    if not ctrl.MeleeEnabled then return false end
    if not plr or plr == LocalPlayer or not char then return false end
    local mine = ourParts()
    local theirs = enemyParts(char)
    if #mine == 0 or #theirs == 0 then return false end
    if minDist(theirs, mine) > config.MeleeRange then return false end
    return facingUs(char)
end

local function rangedThreat(plr, char, reach, dot)
    if not plr or plr == LocalPlayer or not char then return false end
    local mine = LocalPlayer.Character
    local r1 = mine and mine:FindFirstChild("HumanoidRootPart")
    local r2 = char:FindFirstChild("HumanoidRootPart")
    if not r1 or not r2 then return false end
    if (r1.Position - r2.Position).Magnitude > reach then return false end
    return facingUs(char, dot)
end

local function noteAttack(plr, seconds, kind)
    if kind == "dash" and not ctrl.DashEnabled then return end
    if kind == "skill" and not ctrl.SkillEnabled then return end
    if kind == "melee" and not ctrl.MeleeEnabled then return end

    if not plr then
        local t = tick() + seconds
        if t > globalUntil then globalUntil = t end
        return
    end
    local t = tick() + seconds
    local entry = threats[plr]
    if not entry then
        entry = { expiry = 0, kind = "melee" }
        threats[plr] = entry
    end
    if t > entry.expiry then entry.expiry = t end
    if kind then entry.kind = kind end
end

local function endAttack(plr, grace)
    if not plr then
        globalUntil = math.min(globalUntil, tick() + grace)
        return
    end
    local entry = threats[plr]
    if not entry or entry.kind ~= "melee" then return end
    entry.expiry = math.min(entry.expiry, tick() + grace)
end

local function findOwner(inst)
    if typeof(inst) ~= "Instance" then return nil end
    if inst:IsA("Model") then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr.Character == inst then return plr end
        end
    end
    local node = inst
    for _ = 1, 8 do
        if not node then break end
        if node:IsA("Model") then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr.Character == node then return plr end
            end
        end
        node = node.Parent
    end
    return nil
end

local function isAttackEffect(eff)
    for word in pairs(Cosmetic) do
        if eff:find(word) then return false end
    end
    return true
end

local function isDashEffect(eff)
    return eff:find("Velocity Forward") or eff:find("Forward Dash")
        or eff:find("Dash Attack") or eff:find("Dive")
        or eff:find("Head First") or eff:find("Photon Dive")
end

local WATCHED = {
    "HoldingM1", "LastM1Fire", "LastStab",
    "LastSkill", "DragonUppercut",
    "HoldingBulletBarrage", "HoldingEarthSplittingStrike", "HoldingGrandFissure",
    "HoldingHeadFirst", "HoldingLastBreath", "HoldingTwinFangs",
    "HoldingVanishingKick", "HoldingWhirlwindDrop", "HoldingPreysPeril",
    "HoldingLethalWhirlwindStream",
    "LastDashSwing", "JustForwardDashed", "JustBackDashed",
    "JustLeftDashed", "JustRightDashed", "_LastDash",
}

local DASH_ATTRS = {
    LastDashSwing = true, JustForwardDashed = true, JustBackDashed = true,
    JustLeftDashed = true, JustRightDashed = true, _LastDash = true,
}

local SKILL_ATTRS = {
    LastSkill = true, DragonUppercut = true, HoldingBulletBarrage = true,
    HoldingEarthSplittingStrike = true, HoldingGrandFissure = true,
    HoldingHeadFirst = true, HoldingLastBreath = true, HoldingTwinFangs = true,
    HoldingVanishingKick = true, HoldingWhirlwindDrop = true,
    HoldingPreysPeril = true, HoldingLethalWhirlwindStream = true,
}

local Benign = {
    Spawned = true, LastCleanup = true, LastJump = true, LastSkill = true,
    LastM1Fire = true, LastDashSwing = true, LastStab = true, LastReact = true,
    GotDamage = true, DidDamage = true, LastDamage = true, LastDamageDone = true,
    ComboTimer = true, M1Ready = true, SetUp = true, LoadedCharacter = true,
    Character = true, Blocking = true, BlockTime = true, StoppedBlocking = true,
    CurrentStreak = true, KillsUpdated = true, EmoteCD = true, HoldingSpace = true,
    HoldingM1 = true, JustForwardDashed = true, JustBackDashed = true,
    JustLeftDashed = true, JustRightDashed = true, _LastDash = true,
    UltimateName = true, UltimateTime = true, mobile = true, console = true,
}
local snapshots = {}

local function hookCharacter(plr, char)
    for _, name in ipairs(WATCHED) do
        pcall(function()
            track(char:GetAttributeChangedSignal(name):Connect(function()
                if not ctrl.Running then return end
                if name == "HoldingM1" then
                    if char:GetAttribute("HoldingM1") ~= true then endAttack(plr, config.releaseDelay) end
                    return
                end
                local value = char:GetAttribute(name)
                if DASH_ATTRS[name] and ctrl.DashEnabled then
                    if value and rangedThreat(plr, char, config.DashRange) then noteAttack(plr, config.DashHold, "dash") end
                elseif SKILL_ATTRS[name] and ctrl.SkillEnabled then
                    if value and rangedThreat(plr, char, config.PowerRange, config.PowerFacing) then noteAttack(plr, config.PowerHold, "skill") end
                elseif ctrl.MeleeEnabled and canHit(plr, char) then
                    noteAttack(plr, config.MeleeHold, "melee")
                end
            end))
        end)
    end
end

for _, plr in ipairs(Players:GetPlayers()) do
    if plr ~= LocalPlayer and plr.Character then
        local snap = {}
        for k, v in pairs(plr.Character:GetAttributes()) do snap[k] = v end
        snapshots[plr] = snap
    end
end

local function hookAll()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then hookCharacter(plr, plr.Character) end
    end
end

track(Players.PlayerAdded:Connect(function(plr)
    track(plr.CharacterAdded:Connect(function(char)
        if ctrl.Running then
            local snap = {}
            for k, v in pairs(char:GetAttributes()) do snap[k] = v end
            snapshots[plr] = snap
            hookCharacter(plr, char)
        end
    end))
end))

track(LocalPlayer.CharacterAdded:Connect(function()
    builder = nil
    globalUntil = 0
    table.clear(threats)
    pressedAt = 0
    ctrl.autoHeld = false
end))

-- 2. Guard the remote connection
local Replication = ReplicatedStorage:WaitForChild("Replication", 10)
if Replication then track(Replication.OnClientEvent:Connect(function(pkt)
    if not ctrl.Running or type(pkt) ~= "table" then return end
    local mine = ourParts()
    local mineChar = LocalPlayer.Character
    if #mine == 0 or not mineChar then return end

    local victim = pkt.char or pkt.Hit or pkt.Victim
    if victim == mineChar or (typeof(victim) == "Instance" and victim.Name == mineChar.Name) then
        if ctrl.MeleeEnabled then
            noteAttack(findOwner(pkt.Character or pkt.caller or pkt.root), config.MeleeHold, "melee")
        end
        return
    end

    local eff = tostring(pkt.Effect or pkt.Type or "")
    if not isAttackEffect(eff) then return end
    local plr = findOwner(pkt.Char or pkt.Character or pkt.caller or pkt.root or pkt.From)
    if not plr then return end

    if isDashEffect(eff) and ctrl.DashEnabled then
        if rangedThreat(plr, plr.Character, config.DashRange) then noteAttack(plr, config.DashHold, "dash") end
        return
    end

    if ctrl.SkillEnabled and rangedThreat(plr, plr.Character, config.PowerRange, config.PowerFacing) then
        noteAttack(plr, config.PowerHold, "skill")
    end
end)) end

local function stopEverything()
    ctrl.Running = false
    if ctrl.autoHeld and serverBlocking() then pcall(send, "KeyRelease") end
    ctrl.autoHeld = false
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    table.clear(threats)
end
ctrl.stop = stopEverything

track(UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.F then
        ctrl.manual = true
        ctrl.autoHeld = false
        lastSend = tick()
    end
end))

track(UserInputService.InputEnded:Connect(function(input, processed)
    if processed then return end
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.F then
        ctrl.manual = false
        lastSend = tick()
    end
end))

track(RunService.Heartbeat:Connect(function()
    if not ctrl.Running or ctrl.manual then return end
    local now = tick()
    local want = false

    if ctrl.SkillEnabled then
        for plr, snap in pairs(snapshots) do
            local c = plr.Character
            if c then
                for k, v in pairs(c:GetAttributes()) do
                    if snap[k] ~= v and not Benign[k] and rangedThreat(plr, c, config.PowerRange, config.PowerFacing) then
                        noteAttack(plr, config.PowerHold, "skill")
                        break
                    end
                end
                table.clear(snap)
                for k, v in pairs(c:GetAttributes()) do snap[k] = v end
            end
        end
    end

    if canAct() then
        for plr, entry in pairs(threats) do
            if entry.expiry <= now then
                threats[plr] = nil
            else
                local reach, dot = config.MeleeRange, config.Facing
                if entry.kind == "dash" then reach = config.DashRange
                elseif entry.kind == "skill" then
                    reach = config.PowerRange
                    dot = config.PowerFacing
                end
                if rangedThreat(plr, plr.Character, reach, dot) then
                    want = true
                    break
                end
            end
        end
        if not want and now < globalUntil then want = true end
    else
        want = false
    end

    local current = serverBlocking()
    if want == current then return end
    if now - lastSend < config.gap then return end
    if not want and now - pressedAt < config.minHold then return end
    lastSend = now

    if want then
        if send("KeyPress") then ctrl.autoHeld = true end
    elseif ctrl.autoHeld then
        if send("KeyRelease") then ctrl.autoHeld = false end
    end
end))

hookAll()
resolveBuilder()
