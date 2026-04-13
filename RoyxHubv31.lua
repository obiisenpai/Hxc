-- ══════════════════════════════════════════════════════════════
--   ROYX HUB | PREMIUM | BLOX FRUITS | FLUENT UI | v3.0
--   Tabs: Farm | Fruit | Teleport | Settings
--   Tác giả: Royx Hub Premium  |  Fluent UI by dawid-scripts
-- ══════════════════════════════════════════════════════════════

Settings = Settings or {}

-- ╔══════════════════════════╗
-- ║       SERVICES           ║
-- ╚══════════════════════════╝
local Players            = game:GetService("Players")
local ReplicatedStorage  = game:GetService("ReplicatedStorage")
local HttpService        = game:GetService("HttpService")
local TweenService       = game:GetService("TweenService")
local TeleportService    = game:GetService("TeleportService")
local VirtualUser        = game:GetService("VirtualUser")
local VirtualInput       = game:GetService("VirtualInputManager")
local RunService         = game:GetService("RunService")
local Lighting           = game:GetService("Lighting")
local CoreGui            = game:GetService("CoreGui")

local Plr         = Players.LocalPlayer
local LocalPlayer = Plr
local Camera      = workspace.CurrentCamera

-- ╔══════════════════════════╗
-- ║    WORLD DETECTION       ║
-- ╚══════════════════════════╝
local World1, World2, World3 = false, false, false
local pid = game.PlaceId
if pid == 2753915549 or pid == 85211729168715 then
    World1 = true
elseif pid == 4442272183 or pid == 79091703265657 then
    World2 = true
elseif pid == 7449423635 or pid == 100117331123089 then
    World3 = true
end

-- ╔══════════════════════════╗
-- ║      GLOBAL FLAGS        ║
-- ╚══════════════════════════╝
_G.SelectWeapon          = "Melee"
_G.SelectWeaponGun       = ""
_G.SelectMaterial        = ""
_G.SelectIsland          = ""
_G.AutoHaki              = false
_G.AutoAttack            = true
_G.BringMonster          = true
_G.AutoNear              = false
_G.SafeMode              = false
_G.FarmBone              = false
_G.FarmCake              = false
_G.FarmDaiBan            = false
_G.Farm8Binhs            = false
_G.AutoFarmMaterial      = false
_G.AutoRaidPirate        = false
_G.AutoPiratesSea        = false
_G.AutoFactory           = false
_G.Hallow                = false
_G.Rdbone                = false
_G.Pray                  = false
_G.Trylux                = false
_G.WalkWater             = true
_G.AutoRejoin30m         = false
_G.TeleportIsland        = false
_G.AutoTeleportFruits    = false
_G.FruitSpawnTP          = false
_G.FruitInterrupt        = false
_G.BypassTP              = false
_G.Fast_Delay            = 0.1
_G.AutoEnchColor         = false
_G.AutoAdminHop          = true
_G.AutoCheckRipIndra     = false
_G.AutoRaceV3            = false
_G.AutoRaceV4            = false
_G.AutoStoreFruit        = false
_G.AutoCollect           = false
_G.AntiPK                = false
_G.AntiPKRadius          = 50
_G.NoClipOn              = false
_G.HideOtherPlayers      = false

-- ╔══════════════════════════╗
-- ║      LOCAL STATE         ║
-- ╚══════════════════════════╝
local BypassTP      = false
local MonFarm       = ""
local Mon           = ""
local PosMon        = CFrame.new()
local FarmPos       = CFrame.new()
local StartBring    = false
local NeedAttacking = false
local DamageAura    = false
local CurrentTween  = nil
local GlobalStop    = false
local FruitSpawnPos = nil
local PlaceId       = game.PlaceId
local JobId         = game.JobId

-- ╔══════════════════════════╗
-- ║     FLUENT UI LOAD       ║
-- ╚══════════════════════════╝
local Fluent = loadstring(game:HttpGet(
    "https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

-- ╔══════════════════════════╗
-- ║       MAIN WINDOW        ║
-- ╚══════════════════════════╝
local Window = Fluent:CreateWindow({
    Title       = "Royx Hub | Premium",
    SubTitle    = "Blox Fruits  •  v3.0",
    TabWidth    = 160,
    Theme       = "Darker",
    Acrylic     = true,
    Size        = UDim2.fromOffset(620, 440),
    MinimizeKey = Enum.KeyCode.LeftControl,
})

-- ╔══════════════════════════╗
-- ║          TABS            ║
-- ╚══════════════════════════╝
local TabFarm     = Window:AddTab({ Title = "Farm",      Icon = "swords"             })
local TabRaid     = Window:AddTab({ Title = "Fruit",     Icon = "cherry"             })
local TabTP       = Window:AddTab({ Title = "Teleport",  Icon = "map-pin"            })
local TabSettings = Window:AddTab({ Title = "Settings",  Icon = "sliders-horizontal" })

-- ╔══════════════════════════════════════════════════════╗
-- ║          TOGGLE BUTTON  (Bottom-Left)                ║
-- ╚══════════════════════════════════════════════════════╝
pcall(function()
    if CoreGui:FindFirstChild("Royx_GUI") then
        CoreGui.Royx_GUI:Destroy()
    end
end)

local RoyxGui = Instance.new("ScreenGui")
RoyxGui.Name           = "Royx_GUI"
RoyxGui.ResetOnSpawn   = false
RoyxGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() RoyxGui.Parent = CoreGui end)

local ToggleBtn = Instance.new("ImageButton", RoyxGui)
ToggleBtn.Name             = "ToggleBtn"
ToggleBtn.Size             = UDim2.new(0, 58, 0, 58)
ToggleBtn.Position         = UDim2.new(0, 14, 1, -148)
ToggleBtn.Image            = "rbxassetid://16060333448"
ToggleBtn.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
ToggleBtn.Draggable        = true
ToggleBtn.Active           = true
ToggleBtn.ZIndex           = 10
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)
local TStroke = Instance.new("UIStroke", ToggleBtn)
TStroke.Thickness        = 2.5
TStroke.Color            = Color3.fromRGB(130, 80, 255)
TStroke.ApplyStrokeMode  = Enum.ApplyStrokeMode.Border

local TGlow = Instance.new("ImageLabel", ToggleBtn)
TGlow.Size                  = UDim2.new(1.7, 0, 1.7, 0)
TGlow.Position              = UDim2.new(-0.35, 0, -0.35, 0)
TGlow.BackgroundTransparency = 1
TGlow.Image                 = "rbxassetid://5028857084"
TGlow.ImageColor3           = Color3.fromRGB(130, 80, 255)
TGlow.ImageTransparency     = 0.7
TGlow.ZIndex                = 9

ToggleBtn.MouseButton1Click:Connect(function()
    VirtualInput:SendKeyEvent(true,  Enum.KeyCode.LeftControl, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
end)

local glowDir = 1
RunService.Heartbeat:Connect(function(dt)
    TGlow.ImageTransparency = TGlow.ImageTransparency + dt * 0.45 * glowDir
    if TGlow.ImageTransparency >= 0.85 then glowDir = -1 end
    if TGlow.ImageTransparency <= 0.50 then glowDir =  1 end
end)

-- ╔══════════════════════════════════════════════════════╗
-- ║    STOP TWEEN BUTTON  (Round Red)                    ║
-- ╚══════════════════════════════════════════════════════╝
local StopBtn = Instance.new("ImageButton", RoyxGui)
StopBtn.Name             = "StopBtn"
StopBtn.Size             = UDim2.new(0, 58, 0, 58)
StopBtn.Position         = UDim2.new(0, 14, 1, -80)
StopBtn.Image            = "rbxassetid://16060333448"
StopBtn.BackgroundColor3 = Color3.fromRGB(22, 5, 5)
StopBtn.Draggable        = true
StopBtn.Active           = true
StopBtn.ZIndex           = 10
Instance.new("UICorner", StopBtn).CornerRadius = UDim.new(1, 0)
local SStroke = Instance.new("UIStroke", StopBtn)
SStroke.Thickness       = 2.5
SStroke.Color           = Color3.fromRGB(255, 50, 50)
SStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local SLabel = Instance.new("TextLabel", StopBtn)
SLabel.Size                  = UDim2.new(1, 0, 0.38, 0)
SLabel.Position              = UDim2.new(0, 0, 0.62, 0)
SLabel.BackgroundTransparency = 1
SLabel.Text                  = "STOP"
SLabel.TextColor3            = Color3.fromRGB(255, 70, 70)
SLabel.TextScaled            = true
SLabel.Font                  = Enum.Font.GothamBold
SLabel.ZIndex                = 11

local SGlow = Instance.new("ImageLabel", StopBtn)
SGlow.Size                  = UDim2.new(1.7, 0, 1.7, 0)
SGlow.Position              = UDim2.new(-0.35, 0, -0.35, 0)
SGlow.BackgroundTransparency = 1
SGlow.Image                 = "rbxassetid://5028857084"
SGlow.ImageColor3           = Color3.fromRGB(255, 50, 50)
SGlow.ImageTransparency     = 0.75
SGlow.ZIndex                = 9

StopBtn.MouseButton1Click:Connect(function()
    for i = 1, 4 do
        SStroke.Color = Color3.fromRGB(255, 255, 50)
        task.wait(0.07)
        SStroke.Color = Color3.fromRGB(255, 50, 50)
        task.wait(0.07)
    end
    GlobalStop = true
    if CurrentTween then
        pcall(function() CurrentTween:Cancel() end)
        CurrentTween = nil
    end
    local flags = {
        "AutoNear","FarmBone","FarmCake","FarmDaiBan","Farm8Binhs",
        "AutoFarmMaterial","Hallow","Rdbone","Pray","Trylux",
        "AutoRaidPirate","AutoPiratesSea","AutoFactory",
        "SafeMode","FruitInterrupt","AutoEnchColor","TeleportIsland",
        "AutoTeleportFruits","AutoStoreFruit","AutoCollect",
    }
    for _, f in ipairs(flags) do _G[f] = false end
    NeedAttacking = false
    StartBring    = false
    task.wait(0.1)
    GlobalStop = false
    Fluent:Notify({ Title = "⛔ Stop Tween", Content = "Đã dừng tất cả chức năng!", Duration = 3 })
end)

-- ╔══════════════════════════════════════════════════════╗
-- ║                HELPER FUNCTIONS                      ║
-- ╚══════════════════════════════════════════════════════╝
local function GetHRP()
    local c = LocalPlayer.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end
local function GetHum()
    local c = LocalPlayer.Character
    return c and c:FindFirstChild("Humanoid")
end
local function topos(cf)
    pcall(function()
        local h = GetHRP()
        if h then h.CFrame = cf end
    end)
end
local TP1 = topos

local function BTP(cf)
    pcall(function()
        local h = GetHRP()
        if not h then return end
        local dist  = (h.Position - cf.Position).Magnitude
        local steps = math.max(1, math.ceil(dist / 450))
        for i = 1, steps do
            h.CFrame = h.CFrame:Lerp(cf, i / steps)
            task.wait(0.04)
        end
    end)
end

local function StopTween(flag)
    if not flag and CurrentTween then
        pcall(function() CurrentTween:Cancel() end)
        CurrentTween = nil
    end
end

local function TweenTo(cf, checkFn, speed)
    local h = GetHRP()
    if not h then return end
    if CurrentTween then pcall(function() CurrentTween:Cancel() end) end
    local dist = (h.Position - cf.Position).Magnitude
    CurrentTween = TweenService:Create(
        h, TweenInfo.new(dist / (speed or 350), Enum.EasingStyle.Linear), {CFrame = cf})
    CurrentTween:Play()
    while CurrentTween and CurrentTween.PlaybackState == Enum.PlaybackState.Playing do
        if checkFn and not checkFn() then break end
        task.wait()
    end
end

local function TweenToPosition(cf)
    local h = GetHRP()
    if not h then return end
    local dist = (h.Position - cf.Position).Magnitude
    local tw = TweenService:Create(h, TweenInfo.new(dist/350, Enum.EasingStyle.Linear), {CFrame=cf})
    tw:Play(); tw.Completed:Wait()
end

local function EquipWeapon(name)
    if not name or name == "" then return end
    pcall(function()
        local bp  = LocalPlayer:WaitForChild("Backpack"):FindFirstChild(name)
        local hum = GetHum()
        if bp and hum then hum:EquipTool(bp) end
    end)
end

local function UnEquipWeapon()
    pcall(function()
        local hum = GetHum()
        if hum then hum:UnequipTools() end
    end)
end

local function FindWeapon(wtype)
    for _, v in ipairs(LocalPlayer.Backpack:GetChildren()) do
        if v:IsA("Tool") then
            if wtype=="Melee" and (v.ToolTip=="Melee" or v.Name=="Combat") then return v.Name end
            if wtype=="Sword" and v.ToolTip=="Sword"      then return v.Name end
            if wtype=="Gun"   and v.ToolTip=="Gun"        then return v.Name end
            if wtype=="Fruit" and v.ToolTip=="Blox Fruit" then return v.Name end
        end
    end
    return nil
end

local function GetWeaponInventory(name)
    for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
        if v.Name == name then return true end
    end
    if LocalPlayer.Character then
        for _, v in pairs(LocalPlayer.Character:GetChildren()) do
            if v.Name == name then return true end
        end
    end
    return false
end

local function AutoHaki()
    pcall(function()
        if _G.AutoHaki then
            VirtualInput:SendKeyEvent(true,  Enum.KeyCode.J, false, game)
            task.wait(0.05)
            VirtualInput:SendKeyEvent(false, Enum.KeyCode.J, false, game)
        end
    end)
end

local function Skill(key)
    VirtualInput:SendKeyEvent(true,  Enum.KeyCode[key], false, game)
    task.wait(0.05)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode[key], false, game)
end

local function Click()
    VirtualInput:SendMouseButtonEvent(0,0,0,true, game,1)
    task.wait(0.05)
    VirtualInput:SendMouseButtonEvent(0,0,0,false,game,1)
end

local function AttackAllSkills()
    local m  = FindWeapon("Melee")
    local sw = FindWeapon("Sword")
    local fr = FindWeapon("Fruit")
    local gn = FindWeapon("Gun")
    if m  then EquipWeapon(m);  Skill("Z"); Skill("X"); Skill("C"); Skill("V"); Click() end
    if sw then EquipWeapon(sw); Skill("Z"); Skill("X"); Click() end
    if fr then EquipWeapon(fr); Skill("Z"); Skill("X"); Skill("C"); Skill("F"); Click() end
    if gn then EquipWeapon(gn); Skill("Z"); Skill("X"); Click() end
end

local function Bring(monName, pos)
    pcall(function()
        for _, v in pairs(workspace.Enemies:GetChildren()) do
            if v.Name==monName and v:FindFirstChild("HumanoidRootPart") then
                v.HumanoidRootPart.CFrame = pos
            end
        end
    end)
end

local function CheckQuest() pcall(function() end) end

local function GetNewServer()
    local ok, req = pcall(function()
        return game:HttpGet("https://games.roblox.com/v1/games/"..PlaceId.."/servers/Public?sortOrder=Asc&limit=100")
    end)
    if not ok then return nil end
    local ok2, data = pcall(function() return HttpService:JSONDecode(req) end)
    if not ok2 then return nil end
    local list = {}
    for _, s in pairs(data.data) do
        if s.playing < s.maxPlayers and s.id ~= JobId then
            table.insert(list, s.id)
        end
    end
    if #list > 0 then return list[math.random(1, #list)] end
    return nil
end

local function Hop()
    local ns = GetNewServer()
    if ns then TeleportService:TeleportToPlaceInstance(PlaceId, ns, Plr)
    else TeleportService:Teleport(PlaceId, Plr) end
end

function CheckColorRipIndra()
    local mmb={}
    pcall(function()
        for _,v in next,game:GetService("Workspace").Map["Boat Castle"].Summoner.Circle:GetChildren() do
            if v:IsA("Part") and v:FindFirstChild("Part") and v.Part.BrickColor.Name=="Dark stone grey" then
                mmb[v.BrickColor.Name]=v
            end
        end
    end)
    return mmb
end

-- ╔══════════════════════════════════════════════════════╗
-- ║          BACKGROUND UTILITY LOOPS                    ║
-- ╚══════════════════════════════════════════════════════╝

-- Fruit spawn position detector
spawn(function()
    while wait(1) do
        pcall(function()
            for _,v in pairs(workspace:GetDescendants()) do
                if v:IsA("Model") and not v:FindFirstChild("Humanoid") and v.Name:find("Fruit") then
                    local bp = v:FindFirstChildOfClass("BasePart")
                    if bp then FruitSpawnPos = bp.CFrame end
                end
            end
        end)
    end
end)

-- Fruit interrupt when farming Bone/Kata
spawn(function()
    while wait(2) do
        pcall(function()
            if (_G.FarmBone or _G.FarmCake) and not _G.FruitInterrupt then
                if _G.FruitSpawnTP and FruitSpawnPos then
                    _G.FruitInterrupt = true
                    Fluent:Notify({Title="🍎 Fruit Spawn!",Content="Tạm dừng farm → Bay nhặt fruit!",Duration=3})
                    TP1(FruitSpawnPos)
                    task.wait(5)
                    FruitSpawnPos    = nil
                    _G.FruitInterrupt = false
                    Fluent:Notify({Title="✅ Done",Content="Quay lại farm tiếp!",Duration=2})
                end
            end
        end)
    end
end)

-- Admin hop
local Admins = {
    red_game43=true,rip_indra=true,Axiore=true,Polkster=true,
    wenlocktoad=true,Daigrock=true,toilamvidamme=true,oofficialnoobie=true,
    Uzoth=true,Azarth=true,arlthmetic=true,Death_King=true,
    Lunoven=true,TheGreateAced=true,rip_fud=true,drip_mama=true,
    layandikit12=true,Hingoi=true,
}
task.spawn(function()
    while task.wait(2) do
        if _G.AutoAdminHop then
            for _, p in pairs(Players:GetPlayers()) do
                if Admins[p.Name] then
                    Fluent:Notify({Title="⚠️ Admin!",Content=p.Name.." detected! Hopping...",Duration=3})
                    task.wait(1); Hop(); break
                end
            end
        end
    end
end)

-- Anti-reset 30min
spawn(function()
    while task.wait(1800) do
        if _G.AutoRejoin30m then
            local ns = GetNewServer()
            if ns then TeleportService:TeleportToPlaceInstance(PlaceId,ns,Plr)
            else TeleportService:Teleport(PlaceId,Plr) end
        end
    end
end)

-- Race V3
spawn(function()
    while wait() do
        pcall(function()
            if _G.AutoRaceV3 then
                ReplicatedStorage.Remotes.CommE:FireServer("ActivateAbility")
            end
        end)
    end
end)

-- Race V4
spawn(function()
    while task.wait(0.5) do
        if _G.AutoRaceV4 then
            pcall(function()
                local char = Plr.Character
                if not char then return end
                local energy = char:FindFirstChild("RaceEnergy")
                local transformed = char:FindFirstChild("RaceTransformed")
                if energy and transformed and energy.Value>=1 and not transformed.Value then
                    VirtualInput:SendKeyEvent(true, Enum.KeyCode.Y,false,game)
                    task.wait(0.1)
                    VirtualInput:SendKeyEvent(false,Enum.KeyCode.Y,false,game)
                    task.wait(5)
                end
            end)
        end
    end
end)

-- Walk on water
spawn(function()
    while task.wait() do
        pcall(function()
            local wp = workspace.Map:FindFirstChild("WaterBase-Plane")
            if wp then
                wp.Size = _G.WalkWater
                    and Vector3.new(1000,112,1000)
                    or  Vector3.new(1000,80,1000)
            end
        end)
    end
end)

-- AntiPK system
spawn(function()
    while task.wait(0.5) do
        if _G.AntiPK then
            pcall(function()
                local myHRP = GetHRP()
                if not myHRP then return end
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        local dist = (myHRP.Position - p.Character.HumanoidRootPart.Position).Magnitude
                        if dist <= _G.AntiPKRadius then
                            myHRP.CFrame = myHRP.CFrame * CFrame.new(0, 500, 0)
                            Fluent:Notify({Title="⚠️ Anti-PK",Content=p.Name.." đến gần! Đã bay lên!",Duration=2})
                            break
                        end
                    end
                end
            end)
        end
    end
end)

-- Simulation radius bypass
spawn(function()
    while task.wait(5) do
        pcall(function()
            if _G.FarmBone or _G.FarmCake or _G.FarmDaiBan or _G.AutoNear then
                sethiddenproperty(LocalPlayer,"SimulationRadius",math.huge)
            end
        end)
    end
end)

-- Auto Collect nearby items
spawn(function()
    while task.wait(0.5) do
        if _G.AutoCollect then
            pcall(function()
                local hrp=GetHRP()
                if not hrp then return end
                for _,v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Part") and v.Name=="Fruit" then
                        if (v.Position-hrp.Position).Magnitude<=10 then
                            topos(CFrame.new(v.Position))
                        end
                    end
                end
            end)
        end
    end
end)

-- Speed hack detection bypass
spawn(function()
    while task.wait(1) do
        pcall(function()
            if LocalPlayer.Character then
                local hum = GetHum()
                if hum then
                    if hum.WalkSpeed ~= getgenv().WalkSpeedValue then
                        hum.WalkSpeed = getgenv().WalkSpeedValue
                    end
                    if hum.JumpPower ~= getgenv().JumpValue then
                        hum.JumpPower = getgenv().JumpValue
                    end
                end
            end
        end)
    end
end)

-- Hide other players (connection for new players)
spawn(function()
    Players.PlayerAdded:Connect(function(p)
        p.CharacterAdded:Connect(function(char)
            if _G.HideOtherPlayers then
                for _,part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") or part:IsA("Decal") then
                        part.LocalTransparencyModifier=1
                    end
                end
            end
        end)
    end)
end)

-- NoClip loop
spawn(function()
    RunService.Stepped:Connect(function()
        if _G.NoClipOn then
            pcall(function()
                local char=LocalPlayer.Character
                if char then
                    for _,part in pairs(char:GetDescendants()) do
                        if part:IsA("BasePart") and part.CanCollide then
                            part.CanCollide=false
                        end
                    end
                end
            end)
        end
    end)
end)

-- Check Rip Indra Colors (W3)
if World3 then
    spawn(function()
        while wait() do
            pcall(function()
                if _G.AutoCheckRipIndra then
                    local colors = CheckColorRipIndra()
                    if colors and next(colors) then
                        Fluent:Notify({Title="🔮 Rip Indra Colors",Content="Colors detected on circle!",Duration=3})
                    end
                end
            end)
        end
    end)
end

-- ╔══════════════════════════════════════════════════════╗
-- ║        FAST ATTACK  (100% gốc redz, không đổi)      ║
-- ╚══════════════════════════════════════════════════════╝
local _v1 = next
local _v2 = {
    game.ReplicatedStorage.Util,
    game.ReplicatedStorage.Common,
    game.ReplicatedStorage.Remotes,
    game.ReplicatedStorage.Assets,
    game.ReplicatedStorage.FX,
}
local _v3,_u4,_u5 = nil,nil,nil
pcall(function()
    while true do
        local _v6
        _v3,_v6 = _v1(_v2,_v3)
        if _v3==nil then break end
        local _v7=next
        local _v8,_v9=_v6:GetChildren()
        while true do
            local _v10
            _v9,_v10=_v7(_v8,_v9)
            if _v9==nil then break end
            if _v10:IsA('RemoteEvent') and _v10:GetAttribute('Id') then
                _u5=_v10:GetAttribute('Id'); _u4=_v10
            end
        end
        _v6.ChildAdded:Connect(function(p11)
            if p11:IsA('RemoteEvent') and p11:GetAttribute('Id') then
                _u5=p11:GetAttribute('Id'); _u4=p11
            end
        end)
    end
end)

task.spawn(function()
    while task.wait(0.0001) do
        if _G.AutoAttack then
            local _Character=game.Players.LocalPlayer.Character
            local _v13
            if _Character then _v13=_Character:FindFirstChild('HumanoidRootPart')
            else _v13=_Character end
            if not _v13 then continue end

            local _v14,_v15,_v16=ipairs({workspace.Enemies,workspace.Characters})
            local _u17={}
            while true do
                local _v18
                _v16,_v18=_v14(_v15,_v16)
                if _v16==nil then break end
                local _v19,_v20,_v21=ipairs(_v18 and _v18:GetChildren() or {})
                while true do
                    local _v22
                    _v21,_v22=_v19(_v20,_v21)
                    if _v21==nil then break end
                    local _HRP=_v22:FindFirstChild('HumanoidRootPart')
                    local _Hum=_v22:FindFirstChild('Humanoid')
                    if _v22~=_Character and(_HRP and(_Hum and(_Hum.Health>0 and(_HRP.Position-_v13.Position).Magnitude<=60))) then
                        local _v25,_v26,_v27=ipairs(_v22:GetChildren())
                        while true do
                            local _v28
                            _v27,_v28=_v25(_v26,_v27)
                            if _v27==nil then break end
                            if _v28:IsA('BasePart') and(_HRP.Position-_v13.Position).Magnitude<=60 then
                                _u17[#_u17+1]={_v22,_v28}
                            end
                        end
                    end
                end
            end
            local _Tool=_Character:FindFirstChildOfClass('Tool')
            if #_u17>0 and(_Tool and(_Tool:GetAttribute('WeaponType')=='Melee' or _Tool:GetAttribute('WeaponType')=='Sword')) then
                pcall(function()
                    require(game.ReplicatedStorage.Modules.Net):RemoteEvent('RegisterHit',true)
                    game.ReplicatedStorage.Modules.Net['RE/RegisterAttack']:FireServer()
                    local _Head=_u17[1][1]:FindFirstChild('Head')
                    if _Head then
                        game.ReplicatedStorage.Modules.Net['RE/RegisterHit']:FireServer(
                            _Head,_u17,{},
                            tostring(game.Players.LocalPlayer.UserId):sub(2,4)..
                            tostring(coroutine.running()):sub(11,15))
                        cloneref(_u4):FireServer(
                            string.gsub('RE/RegisterHit','.',function(p31)
                                return string.char(bit32.bxor(string.byte(p31),
                                    math.floor(workspace:GetServerTimeNow()/10%10)+1))
                            end),
                            bit32.bxor(_u5+909090,
                                game.ReplicatedStorage.Modules.Net.seed:InvokeServer()*2),
                            _Head,_u17)
                    end
                end)
            end
        end
    end
end)

-- ╔══════════════════════════════════════════════════════╗
-- ║         BRING MOB LOOP  (100% gốc redz)              ║
-- ╚══════════════════════════════════════════════════════╝
spawn(function()
    while task.wait() do
        pcall(function()
            CheckQuest()
            for _,v1167 in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                if _G.BringMonster and(
                    StartBring and v1167.Name==MonFarm
                    or v1167.Name==Mon
                    and v1167:FindFirstChild("Humanoid")
                    and v1167:FindFirstChild("HumanoidRootPart")
                    and v1167.Humanoid.Health>0
                    and(v1167.HumanoidRootPart.Position-game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=320
                ) then
                    if v1167.Name=="Factory Staff" then
                        if(v1167.HumanoidRootPart.Position-PosMon.Position).Magnitude<=250 then
                            v1167.Head.CanCollide=false
                            v1167.HumanoidRootPart.CanCollide=false
                            v1167.HumanoidRootPart.Size=Vector3.new(60,60,60)
                            v1167.HumanoidRootPart.CFrame=PosMon
                            if v1167.Humanoid:FindFirstChild("Animator") then
                                v1167.Humanoid.Animator:Destroy()
                            end
                            sethiddenproperty(game:GetService("Players").LocalPlayer,"SimulationRadius",math.huge)
                        end
                    elseif(v1167.Name==MonFarm or v1167.Name==Mon) and(v1167.HumanoidRootPart.Position-PosMon.Position).Magnitude<=320 then
                        v1167.HumanoidRootPart.Size=Vector3.new(60,60,60)
                        v1167.HumanoidRootPart.CFrame=PosMon
                        v1167.HumanoidRootPart.CanCollide=false
                        v1167.Head.CanCollide=false
                        if v1167.Humanoid:FindFirstChild("Animator") then
                            v1167.Humanoid.Animator:Destroy()
                        end
                        sethiddenproperty(game.Players.LocalPlayer,"SimulationRadius",math.huge)
                    end
                end
            end
        end)
    end
end)

function InMyNetWork(v1168)
    if not isnetworkowner then
        return(v1168.Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=320
    else return isnetworkowner(v1168) end
end

-- ╔══════════════════════════════════════════════════════╗
-- ║     WALK SPEED / JUMP / FULLBRIGHT SAVE              ║
-- ╚══════════════════════════════════════════════════════╝
local SPEED_FILE      = "royx_walkspeed.txt"
local JUMP_FILE       = "royx_jump.txt"
local FULLBRIGHT_FILE = "royx_fullbright.txt"

if isfile(SPEED_FILE) then
    getgenv().WalkSpeedValue = tonumber(readfile(SPEED_FILE)) or 58
else getgenv().WalkSpeedValue = 58 end
if isfile(JUMP_FILE) then
    getgenv().JumpValue = tonumber(readfile(JUMP_FILE)) or 58
else getgenv().JumpValue = 58 end

local function ApplyCharStats(char)
    local hum = char:WaitForChild("Humanoid",5)
    if hum then
        hum.WalkSpeed = getgenv().WalkSpeedValue
        hum.JumpPower = getgenv().JumpValue
        hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
            hum.WalkSpeed=getgenv().WalkSpeedValue end)
        hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
            hum.JumpPower=getgenv().JumpValue end)
    end
end
Plr.CharacterAdded:Connect(ApplyCharStats)
if Plr.Character then ApplyCharStats(Plr.Character) end

local OrigLight = {
    Ambient=Lighting.Ambient, ColorShift_Bottom=Lighting.ColorShift_Bottom,
    ColorShift_Top=Lighting.ColorShift_Top, Brightness=Lighting.Brightness,
    GlobalShadows=Lighting.GlobalShadows,
}
local FullBrightOn = isfile(FULLBRIGHT_FILE) and readfile(FULLBRIGHT_FILE)=="true" or false
if not isfile(FULLBRIGHT_FILE) then writefile(FULLBRIGHT_FILE,"false") end

local function ApplyFullBright(state)
    if state then
        Lighting.Ambient=Color3.new(1,1,1); Lighting.ColorShift_Bottom=Color3.new(1,1,1)
        Lighting.ColorShift_Top=Color3.new(1,1,1); Lighting.Brightness=3; Lighting.GlobalShadows=false
    else
        Lighting.Ambient=OrigLight.Ambient; Lighting.ColorShift_Bottom=OrigLight.ColorShift_Bottom
        Lighting.ColorShift_Top=OrigLight.ColorShift_Top; Lighting.Brightness=OrigLight.Brightness
        Lighting.GlobalShadows=OrigLight.GlobalShadows
    end
end
ApplyFullBright(FullBrightOn)

-- ══════════════════════════════════════════════════════
--                     TAB: FARM
-- ══════════════════════════════════════════════════════
TabFarm:AddSection("⚔️ Weapon Select")
TabFarm:AddDropdown("WeaponType",{
    Title="Select Weapon",Description="Chọn vũ khí farm",
    Values={"Melee","Sword","Gun","Blox Fruit"},Default="Melee",
    Callback=function(v) _G.SelectWeapon=v end,
})

TabFarm:AddSection("⚔️ Combat")
TabFarm:AddToggle("M_FastAttack",{
    Title="Fast Attack",Description="Tấn công nhanh qua exploit (logic gốc redz)",
    Default=true,Callback=function(v) _G.AutoAttack=v end,
})
TabFarm:AddToggle("M_BringMob",{
    Title="Bring Mob",Description="Kéo mob về điểm đứng khi farm",
    Default=true,Callback=function(v) _G.BringMonster=v; StopTween(_G.BringMonster) end,
})
TabFarm:AddToggle("M_AutoHaki",{
    Title="Auto Haki (J key)",Description="Tự bật Ken Haki khi farm",
    Default=false,Callback=function(v) _G.AutoHaki=v end,
})
TabFarm:AddButton({
    Title="Attack All Skills (Manual)",
    Description="Dùng tất cả skill một lần ngay lập tức",
    Callback=function() AttackAllSkills() end,
})
TabFarm:AddButton({
    Title="Equip Best Weapon",
    Description="Tự trang bị vũ khí tốt nhất trong backpack",
    Callback=function()
        local order={"Blox Fruit","Sword","Gun","Melee"}
        for _,wtype in ipairs(order) do
            local name=FindWeapon(wtype)
            if name then
                EquipWeapon(name)
                Fluent:Notify({Title="⚔️",Content="Đã trang bị: "..name,Duration=2})
                return
            end
        end
    end,
})

TabFarm:AddSection("🌿 Farm Chung")
TabFarm:AddToggle("AutoNear",{
    Title="Auto Farm Nearest",Description="Farm mob gần nhất trong 5000 units",
    Default=false,Callback=function(v) _G.AutoNear=v; StopTween(_G.AutoNear) end,
})
spawn(function()
    while wait() do
        if _G.AutoNear then
            pcall(function()
                for _,v in pairs(workspace.Enemies:GetChildren()) do
                    if _G.AutoNear and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart")
                        and v.Humanoid.Health>0
                        and(LocalPlayer.Character.HumanoidRootPart.Position-v.HumanoidRootPart.Position).Magnitude<=5000 then
                        repeat
                            task.wait(_G.Fast_Delay)
                            StartBring=true; AutoHaki(); EquipWeapon(_G.SelectWeapon)
                            topos(v.HumanoidRootPart.CFrame*CFrame.new(0,30,0))
                            v.HumanoidRootPart.Size=Vector3.new(60,60,60)
                            v.HumanoidRootPart.Transparency=1
                            v.Humanoid.JumpPower=0; v.Humanoid.WalkSpeed=0
                            v.HumanoidRootPart.CanCollide=false
                            FarmPos=v.HumanoidRootPart.CFrame; MonFarm=v.Name
                        until not _G.AutoNear or not v.Parent or v.Humanoid.Health<=0
                        StartBring=false
                    end
                end
            end)
        end
    end
end)

TabFarm:AddToggle("SafeMode",{
    Title="Auto Safe Mode",Description="Bay lên cao 200 units tránh PK",
    Default=false,Callback=function(v) _G.SafeMode=v; StopTween(_G.SafeMode) end,
})
spawn(function()
    pcall(function()
        while wait(0.3) do
            if _G.SafeMode then
                local h=GetHRP()
                if h then h.CFrame=h.CFrame*CFrame.new(0,200,0) end
            end
        end
    end)
end)

TabFarm:AddSlider("FarmDelay",{
    Title="Farm Delay (s)",Description="Độ trễ giữa mỗi frame farm",
    Min=0,Max=1,Default=0.1,Rounding=2,
    Callback=function(v) _G.Fast_Delay=v end,
})

-- BONES
TabFarm:AddSection("🦴 Farm Bones")
local BonePara=TabFarm:AddParagraph({Title="Bones Counter",Content="Đang tải..."})
task.spawn(function()
    while task.wait(2) do
        pcall(function()
            local b=ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones","Check")
            BonePara:SetContent("💀 Bạn có: "..tostring(b).." Bones")
        end)
    end
end)

TabFarm:AddToggle("FruitSpawnTP",{
    Title="Teleport To Fruit Spawn",
    Description="Khi farm Bone/Kata → tự bay nhặt fruit rồi quay lại (cần bật trước)",
    Default=false,Callback=function(v) _G.FruitSpawnTP=v end,
})

if World3 then
    TabFarm:AddToggle("AutoPiratesSea",{
        Title="Auto Pirates Sea",
        Description="Farm Pirates Sea W3 kết hợp với farm Bone/Kata",
        Default=false,Callback=function(v)
            _G.AutoRaidPirate=v; _G.AutoPiratesSea=v; StopTween(_G.AutoRaidPirate)
        end,
    })
    spawn(function()
        while wait() do
            if _G.AutoRaidPirate and not _G.FruitInterrupt then
                pcall(function()
                    local dest=CFrame.new(-5496.17432,313.768921,-2841.53027,0.924894512,7.37058015E-9,0.380223751,3.5881019E-8,1,-1.06665446E-7,-0.380223751,1.12297109E-7,0.924894512)
                    if(dest.Position-LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=500 then
                        for _,v in pairs(workspace.Enemies:GetChildren()) do
                            if _G.AutoRaidPirate and v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid")
                                and v.Humanoid.Health>0
                                and(v.HumanoidRootPart.Position-LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<2000 then
                                repeat
                                    wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                    NeedAttacking=true; StartBring=true
                                    v.HumanoidRootPart.CanCollide=false
                                    v.HumanoidRootPart.Size=Vector3.new(60,60,60)
                                    topos(v.HumanoidRootPart.CFrame*CFrame.new(0,30,0))
                                until v.Humanoid.Health<=0 or not v.Parent or not _G.AutoRaidPirate
                                NeedAttacking=false; StartBring=false
                            end
                        end
                    else TP1(dest) end
                end)
            end
        end
    end)
end

TabFarm:AddToggle("FarmBone",{
    Title="Auto Farm Bones",Description="Farm Reborn Skeleton/Living Zombie/Demonic Soul (W3)",
    Default=false,Callback=function(v) _G.FarmBone=v; StopTween(_G.FarmBone) end,
})
spawn(function()
    while wait() do
        if _G.FarmBone and World3 and not _G.FruitInterrupt then
            pcall(function()
                local bPos=CFrame.new(-9508.5673828125,142.1398468017578,5737.3603515625)
                local bNames={"Reborn Skeleton","Living Zombie","Demonic Soul","Posessed Mummy"}
                local h=GetHRP(); if not h then return end
                if not BypassTP then TP1(bPos)
                elseif(h.Position-bPos.Position).Magnitude>2000 then
                    TP1(bPos); wait(0.1)
                    for _=1,8 do h.CFrame=bPos
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint"); wait(0.1) end
                else TP1(bPos) end
                local hasEnemy=false
                for _,n in pairs(bNames) do if workspace.Enemies:FindFirstChild(n) then hasEnemy=true; break end end
                if not hasEnemy then
                    StartBring=false
                    topos(CFrame.new(-9506.234375,172.130615234375,6117.0771484375))
                    for _,v in pairs(ReplicatedStorage:GetChildren()) do
                        for _,n in pairs(bNames) do
                            if v.Name==n and v:FindFirstChild("HumanoidRootPart") then
                                topos(v.HumanoidRootPart.CFrame*CFrame.new(2,20,2))
                            end
                        end
                    end
                else
                    for _,v in pairs(workspace.Enemies:GetChildren()) do
                        local isBone=false
                        for _,n in pairs(bNames) do if v.Name==n then isBone=true; break end end
                        if isBone and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health>0 then
                            repeat
                                task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                NeedAttacking=true
                                v.HumanoidRootPart.CanCollide=false; v.Humanoid.WalkSpeed=0
                                v.Head.CanCollide=false; StartBring=true
                                MonFarm=v.Name; PosMon=v.HumanoidRootPart.CFrame
                                topos(v.HumanoidRootPart.CFrame*CFrame.new(0,30,0))
                                sethiddenproperty(LocalPlayer,"SimulationRadius",math.huge)
                            until not _G.FarmBone or not v.Parent or v.Humanoid.Health<=0 or _G.FruitInterrupt
                        end
                    end
                end
            end)
        end
    end
end)

TabFarm:AddToggle("SoulReaper",{
    Title="Auto Kill Soul Reaper",Description="Triệu hồi và kill Soul Reaper bằng Hallow Essence",
    Default=false,Callback=function(v) _G.Hallow=v; StopTween(_G.Hallow) end,
})
spawn(function()
    while wait() do
        if _G.Hallow then
            pcall(function()
                if not workspace.Enemies:FindFirstChild("Soul Reaper") then
                    if LocalPlayer.Backpack:FindFirstChild("Hallow Essence") or LocalPlayer.Character:FindFirstChild("Hallow Essence") then
                        local dest=CFrame.new(-8932.322265625,146.83154296875,6062.55078125)
                        repeat TP1(dest); wait()
                        until(dest.Position-LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=8
                        EquipWeapon("Hallow Essence")
                    elseif ReplicatedStorage:FindFirstChild("Soul Reaper") then
                        TP1(ReplicatedStorage:FindFirstChild("Soul Reaper").HumanoidRootPart.CFrame*CFrame.new(2,20,2))
                    end
                else
                    for _,v in pairs(workspace.Enemies:GetChildren()) do
                        if string.find(v.Name,"Soul Reaper") then
                            repeat
                                task.wait(); EquipWeapon(_G.SelectWeapon); AutoHaki()
                                v.HumanoidRootPart.Size=Vector3.new(50,50,50)
                                v.HumanoidRootPart.Transparency=1
                                topos(v.HumanoidRootPart.CFrame*CFrame.new(0,30,0))
                                VirtualUser:CaptureController()
                                VirtualUser:Button1Down(Vector2.new(1280,670))
                            until v.Humanoid.Health<=0 or not _G.Hallow
                        end
                    end
                end
            end)
        end
    end
end)

TabFarm:AddToggle("AutoTradeBones",{
    Title="Auto Trade Bones",Description="Tự đổi xương lấy phần thưởng",
    Default=false,Callback=function(v) _G.Rdbone=v; StopTween(_G.Rdbone) end,
})
spawn(function()
    while wait(0.1) do
        if _G.Rdbone then
            pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones","Buy",1,1) end)
        end
    end
end)

TabFarm:AddToggle("AutoPray",{
    Title="Auto Pray",Description="Cầu nguyện tại Gravestone tự động",
    Default=false,Callback=function(v) _G.Pray=v; StopTween(_G.Pray) end,
})
spawn(function()
    pcall(function()
        while wait(0.1) do
            if _G.Pray then
                TP1(CFrame.new(-8652.99707,143.450119,6170.50879,-0.983064115,-2.48005533E-10,0.18326205,-1.78910387E-9,1,-8.24392288E-9,-0.18326205,-8.43218029E-9,-0.983064115))
                wait()
                ReplicatedStorage.Remotes.CommF_:InvokeServer("gravestoneEvent",1)
            end
        end
    end)
end)

TabFarm:AddToggle("AutoTryLuck",{
    Title="Auto Try Luck",Description="Thử vận may tại Gravestone tự động",
    Default=false,Callback=function(v) _G.Trylux=v; StopTween(_G.Trylux) end,
})
spawn(function()
    pcall(function()
        while wait(0.1) do
            if _G.Trylux then
                TP1(CFrame.new(-8652.99707,143.450119,6170.50879,-0.983064115,-2.48005533E-10,0.18326205,-1.78910387E-9,1,-8.24392288E-9,-0.18326205,-8.43218029E-9,-0.983064115))
                wait()
                ReplicatedStorage.Remotes.CommF_:InvokeServer("gravestoneEvent",2)
            end
        end
    end)
end)

-- KATAKURI
TabFarm:AddSection("🍰 Katakuri (Cake Island)")
local KataPara=TabFarm:AddParagraph({Title="Cake Prince Status",Content="Đang tải..."})
task.spawn(function()
    while task.wait(2) do
        pcall(function()
            local v=ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner")
            local len=string.len(tostring(v))
            if len==88 then      KataPara:SetContent("🗡️ Killed: "..string.sub(v,39,41).." / 500")
            elseif len==87 then  KataPara:SetContent("🗡️ Killed: "..string.sub(v,39,40).." / 500")
            elseif len==86 then  KataPara:SetContent("🗡️ Killed: "..string.sub(v,39,39).." / 500")
            else                 KataPara:SetContent("👑 Prince King Spawned!") end
        end)
    end
end)

TabFarm:AddToggle("FarmKatakuri",{
    Title="Farm Katakuri",Description="Auto farm Cookie Crafter → Cake Guard → Cake Prince",
    Default=false,Callback=function(v) _G.FarmCake=v; StopTween(_G.FarmCake) end,
})
local kataMainPos=CFrame.new(-2130.80712890625,69.95634460449219,-12327.83984375)
task.spawn(function()
    while task.wait() do
        if _G.FarmCake and not _G.FruitInterrupt then
            pcall(function()
                if not workspace.Enemies:FindFirstChild("Cake Prince") then
                    local minionNames={"Cookie Crafter","Cake Guard","Baking Staff","Head Baker"}
                    local hasMinion=false
                    for _,n in pairs(minionNames) do
                        if workspace.Enemies:FindFirstChild(n) then hasMinion=true; break end
                    end
                    if hasMinion then
                        for _,v in pairs(workspace.Enemies:GetChildren()) do
                            local isM=false
                            for _,n in pairs(minionNames) do if v.Name==n then isM=true; break end end
                            if isM and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health>0 then
                                repeat
                                    task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                    v.HumanoidRootPart.CanCollide=false; v.Humanoid.WalkSpeed=0
                                    StartBring=true; v.HumanoidRootPart.Size=Vector3.new(50,50,50)
                                    PosMon=v.HumanoidRootPart.CFrame; MonFarm=v.Name
                                    v.Head.CanCollide=false
                                    topos(v.HumanoidRootPart.CFrame*CFrame.new(0,30,0))
                                    NeedAttacking=true
                                    if v.Name=="Cookie Crafter" then
                                        Bring(v.Name,CFrame.new(-2212.88965,37.0051041,-11969.2568,0.458114207,0,-0.888893366,0,1,0,0.888893366,0,0.458114207))
                                    elseif v.Name=="Cake Guard" then
                                        Bring(v.Name,CFrame.new(-1693.98047,35.2188225,-12436.8438,-0.716115236,0,-0.697982132,0,1,0,0.697982132,0,-0.716115236))
                                    elseif v.Name=="Baking Staff" then
                                        Bring(v.Name,CFrame.new(-1980.4375,34.6653099,-12983.8408,-0.254338264,0,-0.967115223,0,1,0,0.967115223,0,-0.254338264))
                                    elseif v.Name=="Head Baker" then
                                        Bring(v.Name,CFrame.new(-2151.37793,51.0095749,-13033.3975,-0.996587753,0,0.0825396702,0,1,0,-0.0825396702,0,-0.996587753))
                                    end
                                until not _G.FarmCake or not v.Parent or v.Humanoid.Health<=0
                                    or workspace.Map.CakeLoaf.BigMirror.Other.Transparency==0
                                    or ReplicatedStorage:FindFirstChild("Cake Prince [Lv. 2300] [Raid Boss]")
                                    or workspace.Enemies:FindFirstChild("Cake Prince [Lv. 2300] [Raid Boss]")
                                    or _G.FruitInterrupt
                                DamageAura=false
                            end
                        end
                    else
                        local r=math.random(1,3)
                        if r==1 then topos(CFrame.new(-1436.86011,167.753616,-12296.9512))
                        elseif r==2 then topos(CFrame.new(-2383.78979,150.450592,-12126.4961))
                        else topos(CFrame.new(-2231.2793,168.256653,-12845.7559)) end
                    end
                    topos(kataMainPos)
                else
                    for _,v in pairs(workspace.Enemies:GetChildren()) do
                        if v.Name=="Cake Prince" and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health>0 then
                            repeat
                                task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                v.HumanoidRootPart.CanCollide=false; v.Humanoid.WalkSpeed=0
                                v.HumanoidRootPart.Size=Vector3.new(50,50,50)
                                if workspace._WorldOrigin:FindFirstChild("Ring") or workspace._WorldOrigin:FindFirstChild("Fist") or workspace._WorldOrigin:FindFirstChild("MochiSwirl") then
                                    topos(v.HumanoidRootPart.CFrame*CFrame.new(0,-40,0))
                                else topos(v.HumanoidRootPart.CFrame*CFrame.new(4,10,10)) end
                                NeedAttacking=true
                            until not _G.FarmCake or not v.Parent or v.Humanoid.Health<=0 or _G.FruitInterrupt
                        end
                    end
                end
            end)
        end
    end
end)

-- TYRANT (W3)
if World3 then
    TabFarm:AddSection("👁️ Tyrant of the Skies")
    local tEyePara=TabFarm:AddParagraph({Title="Eyes Status",Content="Đang tải..."})
    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local cnt=0
                for _,id in ipairs({"Eye1","Eye2","Eye3","Eye4"}) do
                    local e=workspace.Map.TikiOutpost.IslandModel:FindFirstChild(id)
                    if e and e:IsA("BasePart") and e.Transparency==0 then cnt=cnt+1 end
                end
                tEyePara:SetContent("Eyes: "..cnt.." / 4 "..(cnt==4 and "✅" or "⏳"))
            end)
        end
    end)
    TabFarm:AddToggle("FarmTyrant",{
        Title="Auto Farm Tyrant",Description="Farm Isle Outlaw/Island Boy → Tyrant of the Skies",
        Default=false,Callback=function(v) _G.FarmDaiBan=v; StopTween(_G.FarmDaiBan) end,
    })
    task.spawn(function()
        while task.wait() do
            if _G.FarmDaiBan then
                pcall(function()
                    local twPos=CFrame.new(-16194.0048828125,155.21844482421875,1420.719970703125)
                    if not workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                        local mNames={"Isle Outlaw","Island Boy","Isle Champion","Serpent Hunter","Skull Slayer"}
                        local hasM=false
                        for _,n in pairs(mNames) do if workspace.Enemies:FindFirstChild(n) then hasM=true; break end end
                        if hasM then
                            for _,v in pairs(workspace.Enemies:GetChildren()) do
                                local isM=false
                                for _,n in pairs(mNames) do if v.Name==n then isM=true; break end end
                                if isM and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health>0 then
                                    repeat
                                        task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                        v.HumanoidRootPart.CanCollide=false; v.Humanoid.WalkSpeed=0
                                        StartBring=true; v.HumanoidRootPart.Size=Vector3.new(50,50,50)
                                        PosMon=v.HumanoidRootPart.CFrame; MonFarm=v.Name
                                        v.Head.CanCollide=false
                                        topos(v.HumanoidRootPart.CFrame*CFrame.new(0,30,0))
                                        NeedAttacking=true
                                        if v.Name=="Isle Outlaw" then
                                            Bring(v.Name,CFrame.new(-16442.814453125,116.13899993896484,-264.4637756347656))
                                        elseif v.Name=="Island Boy" then
                                            Bring(v.Name,CFrame.new(-16901.26171875,84.06756591796875,-192.88906860351562))
                                        elseif v.Name=="Isle Champion" then
                                            Bring(v.Name,CFrame.new(-16641.6796875,235.7825469970703,1031.282958984375))
                                        elseif v.Name=="Serpent Hunter" then
                                            Bring(v.Name,CFrame.new(-16521.0625,106.09285,1488.78467,0.469467044,0,0.882950008,0,1,0,-0.882950008,0,0.469467044))
                                        elseif v.Name=="Skull Slayer" then
                                            Bring(v.Name,CFrame.new(-16855.043,122.457253,1478.15308,-0.999392271,0,-0.0348687991,0,1,0,0.0348687991,0,-0.999392271))
                                        end
                                    until not _G.FarmDaiBan or not v.Parent or v.Humanoid.Health<=0
                                    DamageAura=false
                                end
                            end
                        end
                        topos(twPos)
                    else
                        for _,v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name=="Tyrant of the Skies" and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health>0 then
                                repeat
                                    task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                    v.HumanoidRootPart.CanCollide=false; v.Humanoid.WalkSpeed=0
                                    v.HumanoidRootPart.Size=Vector3.new(50,50,50)
                                    topos(v.HumanoidRootPart.CFrame*CFrame.new(0,40,0))
                                    NeedAttacking=true
                                until not _G.FarmDaiBan or not v.Parent or v.Humanoid.Health<=0
                                wait(1)
                            end
                        end
                    end
                end)
            end
        end
    end)
    TabFarm:AddToggle("SummonTyrant",{
        Title="Summon Tyrant of the Skies",Description="Đến 8 tháp kích hoạt triệu hồi Tyrant",
        Default=false,Callback=function(v) _G.Farm8Binhs=v; StopTween(_G.Farm8Binhs) end,
    })
    local _8Pos={
        CFrame.new(-16250.2354,158.167007,1313.01904,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
        CFrame.new(-16250.2354,158.167007,1313.01904,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
        CFrame.new(-16297.0596,159.322998,1317.224,-0.463313937,0,0.886194229,0,1,0,-0.886194229,0,-0.463313937),
        CFrame.new(-16335.0967,159.334,1324.88599,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
        CFrame.new(-16288.6094,158.167007,1470.36804,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
        CFrame.new(-16258.001,156.761002,1461.40405,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
        CFrame.new(-16245.4121,158.436996,1463.36597,-0.993159413,0,0.116766132,0,1,0,-0.116766132,0,-0.993159413),
        CFrame.new(-16212.4688,158.167007,1466.34399,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
    }
    task.spawn(function()
        while task.wait(1) do
            if _G.Farm8Binhs then
                for _,cf in ipairs(_8Pos) do
                    if not _G.Farm8Binhs then break end
                    TweenToPosition(cf*CFrame.new(0,5,0)); task.wait(0.5)
                    AttackAllSkills(); task.wait(3)
                end
            end
        end
    end)
end

-- MATERIAL
TabFarm:AddSection("💎 Auto Farm Material")
local matList={}
if World1 then matList={"Magma Ore","Angel Wings","Leather","Scrap Metal"}
elseif World2 then matList={"Radioactive","Mystic Droplet","Magma Ore","Leather","Ectoplasm","Scrap Metal"}
elseif World3 then matList={"Leather","Scrap Metal","Conjured Cocoa","Dragon Scale","Gunpowder","Fish Tail","Mini Tusk","Vampire Fang","Mystic Droplet"} end

local MatMon,MatPos={},CFrame.new()
local function getConfigMaterial(sel)
    if sel=="Magma Ore" and World1 then MatMon={"Military Spy"}; MatPos=CFrame.new(-5850.28,77.28,8848.67)
    elseif sel=="Angel Wings" then MatMon={"Royal Soldier"}; MatPos=CFrame.new(-7827.15,5606.91,-1705.58)
    elseif sel=="Leather" and World1 then MatMon={"Pirate"}; MatPos=CFrame.new(-1211.87,4.78,3916.83)
    elseif sel=="Leather" and World2 then MatMon={"Marine Captain"}; MatPos=CFrame.new(-2010.5,73,-3326.62)
    elseif sel=="Leather" and World3 then MatMon={"Jungle Pirate"}; MatPos=CFrame.new(-11975.78,331.77,-10620.03)
    elseif sel=="Scrap Metal" and World1 then MatMon={"Brute"}; MatPos=CFrame.new(-1132.42,14.84,4293.3)
    elseif sel=="Scrap Metal" and World2 then MatMon={"Mercenary"}; MatPos=CFrame.new(-972.3,73.04,1419.29)
    elseif sel=="Scrap Metal" and World3 then MatMon={"Pirate Millionaire"}; MatPos=CFrame.new(-289.63,43.82,5583.66)
    elseif sel=="Radioactive" then MatMon={"Factory Staff"}; MatPos=CFrame.new(-507.78,73,-126.45)
    elseif sel=="Mystic Droplet" then MatMon={"Water Fighter"}; MatPos=CFrame.new(-3352.9,285.01,-10534.84)
    elseif sel=="Magma Ore" and World2 then MatMon={"Lava Pirate"}; MatPos=CFrame.new(-5234.6,51.95,-4732.27)
    elseif sel=="Ectoplasm" then MatMon={"Ship Deckhand","Ship Engineer","Ship Steward","Ship Officer"}; MatPos=CFrame.new(911.35,125.95,33159.53)
    elseif sel=="Conjured Cocoa" then MatMon={"Chocolate Bar Battler"}; MatPos=CFrame.new(744.79,24.76,-12637.72)
    elseif sel=="Dragon Scale" then MatMon={"Dragon Crew Warrior"}; MatPos=CFrame.new(5824.06,51.38,-1106.69)
    elseif sel=="Gunpowder" then MatMon={"Pistol Billionaire"}; MatPos=CFrame.new(-379.61,73.84,5928.52)
    elseif sel=="Fish Tail" then MatMon={"Fishman Captain"}; MatPos=CFrame.new(-10961.01,331.79,-8914.29)
    elseif sel=="Mini Tusk" then MatMon={"Mythological Pirate"}; MatPos=CFrame.new(-13516.04,469.81,-6899.16)
    elseif sel=="Vampire Fang" then MatMon={"Vampire"}; MatPos=CFrame.new(-6132.39453,9.00769424,-1466.16919) end
end

if #matList>0 then
    TabFarm:AddDropdown("MaterialSelect",{
        Title="Material List",Values=matList,Default=matList[1],
        Callback=function(v) _G.SelectMaterial=v end,
    })
    TabFarm:AddToggle("AutoFarmMaterial",{
        Title="Auto Farm Material",Description="Tự farm material đã chọn",
        Default=false,Callback=function(v) _G.AutoFarmMaterial=v; StopTween(_G.AutoFarmMaterial) end,
    })
    task.spawn(function()
        while task.wait(0.2) do
            if _G.AutoFarmMaterial and _G.SelectMaterial then
                pcall(function()
                    getConfigMaterial(_G.SelectMaterial)
                    for _,monName in pairs(MatMon) do
                        if workspace.Enemies:FindFirstChild(monName) then
                            for _,v in pairs(workspace.Enemies:GetChildren()) do
                                if v.Name==monName and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health>0 then
                                    repeat
                                        task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                        PosMon=v.HumanoidRootPart.CFrame; MonFarm=v.Name
                                        topos(v.HumanoidRootPart.CFrame*CFrame.new(0,30,0))
                                    until not _G.AutoFarmMaterial or not v.Parent or v.Humanoid.Health<=0
                                end
                            end
                        else
                            UnEquipWeapon()
                            if _G.SelectMaterial=="Ectoplasm" and (MatPos.Position-LocalPlayer.Character.HumanoidRootPart.Position).Magnitude>18000 then
                                ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance",Vector3.new(923.21,126.97,32852.83))
                            end
                            topos(MatPos)
                        end
                    end
                end)
            end
        end
    end)
end

-- FACTORY (W2)
if World2 then
    TabFarm:AddSection("🏭 Auto Factory")
    TabFarm:AddToggle("AutoFactory",{
        Title="Auto Factory",Description="Farm Core trong Factory (spawn mỗi 1h30)",
        Default=false,Callback=function(v) _G.AutoFactory=v; StopTween(_G.AutoFactory) end,
    })
    spawn(function()
        while wait() do spawn(function()
            if _G.AutoFactory then
                if workspace.Enemies:FindFirstChild("Core") then
                    for _,v in pairs(workspace.Enemies:GetChildren()) do
                        if v.Name=="Core" and v.Humanoid.Health>0 then
                            repeat
                                task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                topos(CFrame.new(448.46756,199.356781,-441.389252))
                                VirtualUser:CaptureController()
                                VirtualUser:Button1Down(Vector2.new(1280,672))
                            until v.Humanoid.Health<=0 or not _G.AutoFactory
                        end
                    end
                else topos(CFrame.new(448.46756,199.356781,-441.389252)) end
            end
        end) end
    end)
end

-- AUTO COLLECT
TabFarm:AddSection("🧲 Auto Collect")
TabFarm:AddToggle("AutoCollect",{
    Title="Auto Collect Nearby Items",
    Description="Tự thu thập items gần nhân vật (Fruit, drops...)",
    Default=false,Callback=function(v) _G.AutoCollect=v end,
})

-- QUICK ACTIONS
TabFarm:AddSection("🎯 Quick Actions")
TabFarm:AddButton({
    Title="Stop All Farm NOW",
    Description="Dừng tất cả farm ngay lập tức",
    Callback=function()
        if CurrentTween then
            pcall(function() CurrentTween:Cancel() end)
            CurrentTween=nil
        end
        local flags={"AutoNear","FarmBone","FarmCake","FarmDaiBan","Farm8Binhs",
            "AutoFarmMaterial","Hallow","Rdbone","Pray","Trylux",
            "AutoRaidPirate","AutoPiratesSea","AutoFactory","SafeMode"}
        for _,f in ipairs(flags) do _G[f]=false end
        NeedAttacking=false; StartBring=false
        Fluent:Notify({Title="⛔ Stopped",Content="Đã dừng tất cả farm!",Duration=2})
    end
})
TabFarm:AddButton({
    Title="Auto Respawn Farm Spot",
    Description="Bay về vị trí farm sau khi chết",
    Callback=function()
        if FarmPos ~= CFrame.new() then
            topos(FarmPos)
            Fluent:Notify({Title="🔄",Content="Đã bay về vị trí farm!",Duration=2})
        else
            Fluent:Notify({Title="❌",Content="Chưa có vị trí farm!",Duration=2})
        end
    end
})

-- AUTO ATTACK HELPERS
TabFarm:AddSection("⚡ Auto Attack Helpers")
TabFarm:AddToggle("AutoUseSkills",{
    Title="Auto Use Skills While Farm",
    Description="Tự dùng Z/X/C/V/F khi farm",
    Default=false,Callback=function(v)
        _G.AutoUseSkills=v
        if v then
            spawn(function()
                while _G.AutoUseSkills do
                    pcall(function()
                        if MonFarm~="" then AttackAllSkills() end
                    end)
                    task.wait(2)
                end
            end)
        end
    end,
})
TabFarm:AddToggle("AutoClickFarm",{
    Title="Auto Click (Mouse1) While Farm",
    Description="Tự click chuột trái liên tục khi farm",
    Default=false,Callback=function(v)
        _G.AutoClickFarm=v
        if v then
            spawn(function()
                while _G.AutoClickFarm do
                    pcall(function()
                        if MonFarm~="" then
                            VirtualUser:CaptureController()
                            VirtualUser:Button1Down(Vector2.new(1280,672))
                            task.wait(0.1)
                            VirtualUser:Button1Up(Vector2.new(1280,672))
                        end
                    end)
                    task.wait(0.1)
                end
            end)
        end
    end,
})

-- FARM PROTECTION
TabFarm:AddSection("🛡️ Farm Protection")
TabFarm:AddToggle("AutoRespawnTP",{
    Title="Auto Re-teleport After Death",
    Description="Sau khi chết, tự bay về vị trí farm cũ",
    Default=false,Callback=function(v)
        _G.AutoRespawnTP=v
        if v then
            Plr.CharacterAdded:Connect(function()
                if _G.AutoRespawnTP and FarmPos ~= CFrame.new() then
                    task.wait(3)
                    topos(FarmPos)
                    Fluent:Notify({Title="🔄",Content="Đã respawn về vị trí farm!",Duration=2})
                end
            end)
        end
    end,
})

-- W1 SPECIALS
if World1 then
    TabFarm:AddSection("🌊 World 1 Specials")
    TabFarm:AddToggle("AutoQuestW1",{
        Title="Auto Accept Quest (W1)",
        Description="Tự nhận quest phù hợp theo level (W1)",
        Default=false,Callback=function(v) _G.AutoQuestW1=v end,
    })
    spawn(function()
        while wait(2) do
            if _G.AutoQuestW1 then
                pcall(function()
                    local lvl=LocalPlayer.Data.Level.Value
                    local questNPC,questPos
                    if lvl>=1 and lvl<15 then questNPC="Pirate Dispatcher"; questPos=CFrame.new(-960.14,15.46,4025.09)
                    elseif lvl>=15 and lvl<30 then questNPC="Bandit Dispatcher"; questPos=CFrame.new(-1239.3,40.74,73.94)
                    elseif lvl>=30 and lvl<60 then questNPC="Desert Dispatcher"; questPos=CFrame.new(1113.9,20.9,4432.1)
                    elseif lvl>=60 and lvl<90 then questNPC="Snow Mountain Dispatcher"; questPos=CFrame.new(1536.0,105.6,-1383.6)
                    elseif lvl>=90 and lvl<120 then questNPC="Impel Down Dispatcher"; questPos=CFrame.new(4878.7,5.53,815.6)
                    elseif lvl>=120 and lvl<200 then questNPC="Magma Dispatcher"; questPos=CFrame.new(-4926.6,50.9,4316.4) end
                    if questNPC and questPos then
                        TP1(questPos); wait(0.5)
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("QuestStart",questNPC)
                    end
                end)
            end
        end
    end)

    TabFarm:AddToggle("AutoFarmLevelW1",{
        Title="Auto Farm by Level (W1)",
        Description="Tự farm mob phù hợp theo level hiện tại",
        Default=false,Callback=function(v) _G.AutoFarmLevelW1=v; StopTween(_G.AutoFarmLevelW1) end,
    })
    spawn(function()
        while wait() do
            if _G.AutoFarmLevelW1 then
                pcall(function()
                    local lvl=LocalPlayer.Data.Level.Value
                    local targetMon,targetPos
                    if lvl>=1 and lvl<15 then targetMon="Pirate"; targetPos=CFrame.new(-1181.309,4.751,3803.546)
                    elseif lvl>=15 and lvl<30 then targetMon="Jungle Pirate"; targetPos=CFrame.new(-1612.796,36.852,149.128)
                    elseif lvl>=30 and lvl<60 then targetMon="Desert Bandit"; targetPos=CFrame.new(944.158,20.92,4373.3)
                    elseif lvl>=60 and lvl<90 then targetMon="Snow Bandit"; targetPos=CFrame.new(1347.807,104.668,-1319.737)
                    elseif lvl>=90 and lvl<120 then targetMon="Prison Inmate"; targetPos=CFrame.new(4875.33,5.652,734.85)
                    elseif lvl>=120 and lvl<200 then targetMon="Lava Pirate"; targetPos=CFrame.new(-5247.716,12.884,8504.969) end
                    if targetMon and targetPos then
                        for _,v in pairs(workspace.Enemies:GetChildren()) do
                            if v.Name==targetMon and v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health>0 then
                                repeat
                                    task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                    PosMon=v.HumanoidRootPart.CFrame; MonFarm=v.Name
                                    topos(v.HumanoidRootPart.CFrame*CFrame.new(0,30,0))
                                until not _G.AutoFarmLevelW1 or not v.Parent or v.Humanoid.Health<=0
                            end
                        end
                        if not workspace.Enemies:FindFirstChild(targetMon) then
                            topos(targetPos)
                        end
                    end
                end)
            end
        end
    end)
end

-- W3 QUEST HELPERS
if World3 then
    TabFarm:AddSection("📋 W3 Quest Helpers")
    TabFarm:AddToggle("AutoQuestW3",{
        Title="Auto Accept Quest (W3)",
        Description="Tự nhận quest theo level hiện tại (W3)",
        Default=false,Callback=function(v) _G.AutoQuestW3=v end,
    })
    spawn(function()
        while wait(3) do
            if _G.AutoQuestW3 then
                pcall(function()
                    local lvl=LocalPlayer.Data.Level.Value
                    if lvl>=1500 then
                        TP1(CFrame.new(-226.751,20.603,5538.34)); wait(0.5)
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("QuestStart","Questgiver")
                    elseif lvl>=1350 then
                        TP1(CFrame.new(-9515.372,164.006,5786.061)); wait(0.5)
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("QuestStart","Questgiver")
                    elseif lvl>=1200 then
                        TP1(CFrame.new(-13274.528,531.821,-7579.223)); wait(0.5)
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("QuestStart","Questgiver")
                    end
                end)
            end
        end
    end)

    TabFarm:AddToggle("AutoPullLever",{
        Title="Auto Pull Temple Lever",
        Description="Tự pull lever trong temple khi chưa pull",
        Default=false,Callback=function(v) _G.AutoPullLever=v end,
    })
    spawn(function()
        while wait(5) do
            if _G.AutoPullLever then
                pcall(function()
                    local pulled=ReplicatedStorage.Remotes.CommF_:InvokeServer("CheckTempleDoor")
                    if not pulled then
                        TP1(CFrame.new(-9508.567,142.139,5737.360)); wait(1)
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("PullLever")
                        Fluent:Notify({Title="🔱",Content="Đã pull lever!",Duration=2})
                    end
                end)
            end
        end
    end)

    TabFarm:AddSection("🔄 Smart Farm Combo")
    TabFarm:AddParagraph({
        Title="Smart Combo Info",
        Content="Bật Bone + Pirates Sea + Fruit Spawn cùng lúc:\n• Farm Bone bình thường\n• Khi Fruit spawn → bay nhặt → về farm\n• Khi Pirates Sea active → farm luân phiên"
    })
    TabFarm:AddToggle("SmartFarmCombo",{
        Title="Smart Farm Combo (All-in-One)",
        Description="Bật tất cả: FarmBone + Pirates Sea + Fruit Detect cùng lúc",
        Default=false,Callback=function(v)
            _G.FarmBone=v; _G.AutoRaidPirate=v; _G.AutoPiratesSea=v; _G.FruitSpawnTP=v
            if v then
                Fluent:Notify({Title="✅ Smart Combo",Content="Đã bật Farm Bone + Pirates + Fruit Detect!",Duration=3})
            else
                StopTween(false)
                Fluent:Notify({Title="⛔ Smart Combo",Content="Đã tắt Smart Combo!",Duration=2})
            end
        end,
    })
end

-- ══════════════════════════════════════════════════════
--                  TAB: FRUIT (TabRaid)
-- ══════════════════════════════════════════════════════
TabRaid:AddSection("🍎 Auto Fruit Detection")
TabRaid:AddToggle("AutoTeleportFruits",{
    Title="Auto Teleport Fruits",Description="Tự bay đến fruit khi spawn",
    Default=false,Callback=function(v) _G.AutoTeleportFruits=v; StopTween(_G.AutoTeleportFruits) end,
})
spawn(function()
    while wait(2) do
        if _G.AutoTeleportFruits then
            pcall(function()
                for _,obj in pairs(workspace:GetDescendants()) do
                    if obj:IsA("Model") and not obj:FindFirstChild("Humanoid") and obj.Name:find("Fruit") then
                        local part=obj:FindFirstChildOfClass("BasePart")
                        if part then
                            Fluent:Notify({Title="🍎 Fruit!",Content="Phát hiện: "..obj.Name,Duration=3})
                            TP1(part.CFrame*CFrame.new(0,3,0)); wait(3)
                        end
                    end
                end
            end)
        end
    end
end)

TabRaid:AddButton({
    Title="Scan All Fruits in Server",Description="Quét và thông báo tất cả fruit đang có",
    Callback=function()
        local found={}
        for _,v in pairs(workspace:GetDescendants()) do
            if v:IsA("Model") and not v:FindFirstChild("Humanoid") and v.Name:find("Fruit") then
                local bp=v:FindFirstChildOfClass("BasePart")
                if bp then table.insert(found,v.Name) end
            end
        end
        if #found>0 then
            Fluent:Notify({Title="🍎 Fruits Found!",Content=table.concat(found,", "),Duration=5})
            print("Fruits:", table.concat(found,", "))
        else
            Fluent:Notify({Title="❌",Content="Không tìm thấy fruit nào!",Duration=2})
        end
    end
})
TabRaid:AddButton({
    Title="Go to Fruit Spawn Location",
    Description="Bay đến vị trí fruit đã phát hiện",
    Callback=function()
        if FruitSpawnPos then
            TP1(FruitSpawnPos*CFrame.new(0,3,0))
            Fluent:Notify({Title="🍎",Content="Bay đến vị trí fruit!",Duration=2})
        else
            Fluent:Notify({Title="❌",Content="Chưa phát hiện fruit spawn!",Duration=2})
        end
    end
})

-- STORE FRUITS
TabRaid:AddSection("🗄️ Store Fruits")
TabRaid:AddToggle("AutoStoreFruits",{
    Title="Auto Store Fruits",
    Description="Tự động cất fruit vào kho khi có trong backpack",
    Value=false,
    Callback=function(v1075)
        getgenv().AutoStoreFruit = v1075
    end
})
spawn(function()
    while task.wait(0.2) do
        if getgenv().AutoStoreFruit then
            pcall(function()
                local l_LocalPlayer_16 = game:GetService("Players").LocalPlayer
                local v1077 = l_LocalPlayer_16.Character or l_LocalPlayer_16.CharacterAdded:Wait()
                local l_Backpack_3 = l_LocalPlayer_16:WaitForChild("Backpack")
                for _, v1080 in ipairs({
                    {"Rocket Fruit", "Rocket-Rocket"},
                    {"Spin Fruit", "Spin-Spin"},
                    {"Blade Fruit", "Blade-Blade"},
                    {"Spring Fruit", "Spring-Spring"},
                    {"Bomb Fruit", "Bomb-Bomb"},
                    {"Smoke Fruit", "Smoke-Smoke"},
                    {"Spike Fruit", "Spike-Spike"},
                    {"Flame Fruit", "Flame-Flame"},
                    {"Eagle Fruit", "Eagle-Eagle"},
                    {"Ice Fruit", "Ice-Ice"},
                    {"Sand Fruit", "Sand-Sand"},
                    {"Dark Fruit", "Dark-Dark"},
                    {"Diamond Fruit", "Diamond-Diamond"},
                    {"Light Fruit", "Light-Light"},
                    {"Rubber Fruit", "Rubber-Rubber"},
                    {"Creation Fruit", "Creation-Creation"},
                    {"Ghost Fruit", "Ghost-Ghost"},
                    {"Magma Fruit", "Magma-Magma"},
                    {"Quake Fruit", "Quake-Quake"},
                    {"Buddha Fruit", "Buddha-Buddha"},
                    {"Love Fruit", "Love-Love"},
                    {"Spider Fruit", "Spider-Spider"},
                    {"Sound Fruit", "Sound-Sound"},
                    {"Phoenix Fruit", "Phoenix-Phoenix"},
                    {"Portal Fruit", "Portal-Portal"},
                    {"Lightning Fruit", "Lightning-Lightning"},
                    {"Pain Fruit", "Pain-Pain"},
                    {"Blizzard Fruit", "Blizzard-Blizzard"},
                    {"Gravity Fruit", "Gravity-Gravity"},
                    {"Mammoth Fruit", "Mammoth-Mammoth"},
                    {"T-Rex Fruit", "T-Rex-T-Rex"},
                    {"Dough Fruit", "Dough-Dough"},
                    {"Shadow Fruit", "Shadow-Shadow"},
                    {"Venom Fruit", "Venom-Venom"},
                    {"Gas Fruit", "Gas-Gas"},
                    {"Control Fruit", "Control-Control"},
                    {"Spirit Fruit", "Spirit-Spirit"},
                    {"Leopard Fruit", "Leopard-Leopard"},
                    {"Yeti Fruit", "Yeti-Yeti"},
                    {"Kitsune Fruit", "Kitsune-Kitsune"},
                    {"Dragon Fruit", "Dragon-Dragon"}
                }) do
                    local v1081 = v1080[1]
                    local v1082 = v1080[2]
                    local v1083 = l_Backpack_3:FindFirstChild(v1081) or v1077:FindFirstChild(v1081)
                    if v1083 then
                        game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("StoreFruit", v1082, v1083)
                        break
                    end
                end
            end)
        end
    end
end)

TabRaid:AddSection("⚡ Haki Manager")
TabRaid:AddToggle("AutoKenHaki",{
    Title="Auto Ken Haki (J)",Description="Tự bật Ken Haki liên tục",
    Default=false,Callback=function(v)
        _G.AutoKenHakiRaid=v
        if v then
            spawn(function()
                while _G.AutoKenHakiRaid do
                    pcall(function()
                        VirtualInput:SendKeyEvent(true,Enum.KeyCode.J,false,game)
                        task.wait(0.05)
                        VirtualInput:SendKeyEvent(false,Enum.KeyCode.J,false,game)
                    end)
                    task.wait(10)
                end
            end)
        else
            _G.AutoKenHakiRaid = false
        end
    end,
})
TabRaid:AddToggle("AutoBusoHaki",{
    Title="Auto Buso Haki (K)",Description="Tự bật Armament Haki liên tục",
    Default=false,Callback=function(v)
        _G.AutoBusoHakiRaid=v
        if v then
            spawn(function()
                while _G.AutoBusoHakiRaid do
                    pcall(function()
                        VirtualInput:SendKeyEvent(true,Enum.KeyCode.K,false,game)
                        task.wait(0.05)
                        VirtualInput:SendKeyEvent(false,Enum.KeyCode.K,false,game)
                    end)
                    task.wait(8)
                end
            end)
        else
            _G.AutoBusoHakiRaid = false
        end
    end,
})

if World3 then
    TabRaid:AddSection("🔮 Haki Colors")
    TabRaid:AddToggle("AutoHakiColors",{
        Title="Auto Buy Haki Colors",Description="Tự mua màu Haki liên tục (W3)",
        Default=false,Callback=function(v) _G.AutoEnchColor=v end,
    })
    spawn(function()
        while wait() do
            if _G.AutoEnchColor then
                pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("ColorsDealer","2") end)
            end
        end
    end)
end

TabRaid:AddSection("🌊 World Travel")
TabRaid:AddButton({Title="Sea 1 (First Sea)",Description="",Callback=function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelMain") end})
TabRaid:AddButton({Title="Sea 2 (Second Sea)",Description="",Callback=function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelDressrosa") end})
TabRaid:AddButton({Title="Sea 3 (Third Sea)",Description="",Callback=function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou") end})

TabRaid:AddSection("🌊 Sea Events")
TabRaid:AddButton({
    Title="Check Sea Events",Description="Kiểm tra event đang xảy ra trong server",
    Callback=function()
        local events={}
        pcall(function()
            for _,v in pairs(workspace:GetChildren()) do
                if v.Name:find("Event") or v.Name:find("Raid") then
                    table.insert(events,v.Name)
                end
            end
        end)
        if #events>0 then
            Fluent:Notify({Title="🌊 Events",Content=table.concat(events,"\n"),Duration=4})
        else
            Fluent:Notify({Title="🌊",Content="Không có event nào đang hoạt động!",Duration=2})
        end
    end
})

TabRaid:AddSection("🎖️ Titles")
TabRaid:AddButton({Title="Open Title Menu",Callback=function()
    ReplicatedStorage.Remotes.CommF_:InvokeServer("getTitles")
    LocalPlayer.PlayerGui.Main.Titles.Visible=true
end})

-- ══════════════════════════════════════════════════════
--                  TAB: TELEPORT
-- ══════════════════════════════════════════════════════
TabTP:AddSection("🌊 Teleport Sea")
TabTP:AddButton({Title="Sea 1",Callback=function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelMain") end})
TabTP:AddButton({Title="Sea 2",Callback=function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelDressrosa") end})
TabTP:AddButton({Title="Sea 3",Callback=function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou") end})

TabTP:AddSection("🗺️ Island Teleport")
local Islands={
    ["WindMill"]          =CFrame.new(979.799,16.516,1429.047),
    ["Marine Fortress"]   =CFrame.new(-2566.43,6.856,2045.256),
    ["Middle Town"]       =CFrame.new(-690.331,15.094,1582.238),
    ["Jungle"]            =CFrame.new(-1612.796,36.852,149.128),
    ["Pirate Village"]    =CFrame.new(-1181.309,4.751,3803.546),
    ["Desert"]            =CFrame.new(944.158,20.92,4373.3),
    ["Snow Island"]       =CFrame.new(1347.807,104.668,-1319.737),
    ["Marine Ford"]       =CFrame.new(-4914.821,50.964,4281.028),
    ["Magma Village"]     =CFrame.new(-5247.716,12.884,8504.969),
    ["Fountain City"]     =CFrame.new(5127.128,59.501,4105.446),
    ["Sky Island 1"]      =CFrame.new(-483.734,332.038,595.327),
    ["Sky Island 2"]      =CFrame.new(2284.414,15.152,875.725),
    ["Sky Island 3"]      =CFrame.new(-2448.53,73.016,-3210.631),
    ["Prison"]            =CFrame.new(4875.33,5.652,734.85),
    ["Colosseum"]         =CFrame.new(-11.311,29.277,2771.522),
    ["Under Water Island"]=CFrame.new(-2850.201,7.392,5354.993),
    ["Shank Room"]        =CFrame.new(-1442.166,29.879,-28.355),
    ["The Cafe"]          =CFrame.new(-380.479,77.22,255.826),
    ["Dark Area"]         =CFrame.new(3780.03,22.652,-3498.586),
    ["Factory"]           =CFrame.new(424.127,211.162,-427.54),
    ["Colossuim"]         =CFrame.new(-1503.622,219.796,1369.31),
    ["Two Snow Mountain"] =CFrame.new(753.143,408.236,-5274.615),
    ["Punk Hazard"]       =CFrame.new(-6127.654,15.952,-5040.286),
    ["Ussop Island"]      =CFrame.new(4816.862,8.46,2863.82),
    ["Mini Sky Island"]   =CFrame.new(-288.741,49326.316,-35248.594),
    ["Great Tree"]        =CFrame.new(2681.274,1682.809,-7190.985),
    ["Port Town"]         =CFrame.new(-226.751,20.603,5538.34),
    ["Hydra Island"]      =CFrame.new(5291.249,1005.443,393.762),
    ["Floating Turtle"]   =CFrame.new(-13274.528,531.821,-7579.223),
    ["Mansion"]           =CFrame.new(-12471.17,374.94,-7551.678),
    ["Haunted Castle"]    =CFrame.new(-9515.372,164.006,5786.061),
    ["Ice Cream Island"]  =CFrame.new(-902.568,79.932,-10988.848),
    ["Peanut Island"]     =CFrame.new(-2062.748,50.474,-10232.568),
    ["Cake Island"]       =CFrame.new(-1884.775,19.328,-11666.897),
    ["Cocoa Island"]      =CFrame.new(87.943,73.555,-12319.465),
    ["Candy Island"]      =CFrame.new(-1014.424,149.111,-14555.963),
    ["Tiki Outpost"]      =CFrame.new(-16218.683,9.086,445.618),
    ["Dragon Dojo"]       =CFrame.new(5743.319,1206.91,936.011),
    ["Bone Island"]       =CFrame.new(-9508.567,142.139,5737.360),
    ["Castle On The Sea"] =CFrame.new(-5083.26,314.606,-3175.673),
}

local islandKeys={}
for k in pairs(Islands) do table.insert(islandKeys,k) end
table.sort(islandKeys)

TabTP:AddDropdown("IslandSelect",{
    Title="Select Island",Values=islandKeys,Default=islandKeys[1],
    Callback=function(v) _G.SelectIsland=v end,
})
TabTP:AddButton({
    Title="🚀 Tween to Island!",Description="Tween bay đến island đã chọn (speed 350)",
    Callback=function()
        if _G.SelectIsland and Islands[_G.SelectIsland] then
            local cf = Islands[_G.SelectIsland]
            if _G.SelectIsland=="Mansion" or _G.SelectIsland=="Castle On The Sea" then
                pcall(function()
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", cf.Position)
                end)
            end
            Fluent:Notify({Title="✈️ Tween",Content="Bay đến ".._G.SelectIsland,Duration=2})
            task.spawn(function() TweenTo(cf, nil, 350) end)
        end
    end
})
TabTP:AddToggle("AutoTweenIsland",{
    Title="Auto Tween Island",Description="Tự tween đến island mỗi 2s",
    Default=false,Callback=function(v)
        _G.TeleportIsland=v
        StopTween(_G.TeleportIsland)
    end,
})
task.spawn(function()
    while task.wait(2) do
        if _G.TeleportIsland and _G.SelectIsland and Islands[_G.SelectIsland] then
            TweenTo(Islands[_G.SelectIsland], function() return _G.TeleportIsland end, 350)
        end
    end
end)

TabTP:AddSection("📍 Quick Teleport")
local quickTPs={
    {n="🏴‍☠️ Pirate Village", cf=CFrame.new(-1181.309,4.751,3803.546)},
    {n="❄️ Snow Island",      cf=CFrame.new(1347.807,104.668,-1319.737)},
    {n="🌋 Magma Village",    cf=CFrame.new(-5247.716,12.884,8504.969)},
    {n="🦴 Bone Island",      cf=CFrame.new(-9508.567,142.139,5737.360)},
    {n="🍰 Cake Island",      cf=CFrame.new(-1884.775,19.328,-11666.897)},
    {n="🏯 Tiki Outpost",     cf=CFrame.new(-16218.683,9.086,445.618)},
    {n="🏰 Haunted Castle",   cf=CFrame.new(-9515.372,164.006,5786.061)},
    {n="🐉 Dragon Dojo",      cf=CFrame.new(5743.319,1206.91,936.011)},
    {n="🌊 Port Town",        cf=CFrame.new(-226.751,20.603,5538.34)},
    {n="🏝️ Floating Turtle",  cf=CFrame.new(-13274.528,531.821,-7579.223)},
}
for _,tp in ipairs(quickTPs) do
    TabTP:AddButton({
        Title=tp.n,Callback=function()
            Fluent:Notify({Title="✈️",Content="Đến "..tp.n,Duration=1})
            task.spawn(function() TweenTo(tp.cf, nil, 350) end)
        end
    })
end

TabTP:AddSection("🌊 Sea 1 Locations")
local sea1Locations={
    {n="WindMill",          cf=CFrame.new(979.799,16.516,1429.047)},
    {n="Marine Fortress",   cf=CFrame.new(-2566.43,6.856,2045.256)},
    {n="Middle Town",       cf=CFrame.new(-690.331,15.094,1582.238)},
    {n="Jungle",            cf=CFrame.new(-1612.796,36.852,149.128)},
    {n="Desert",            cf=CFrame.new(944.158,20.92,4373.3)},
    {n="Snow Island",       cf=CFrame.new(1347.807,104.668,-1319.737)},
    {n="Marine Ford",       cf=CFrame.new(-4914.821,50.964,4281.028)},
    {n="Magma Village",     cf=CFrame.new(-5247.716,12.884,8504.969)},
    {n="Sky Island 1",      cf=CFrame.new(-483.734,332.038,595.327)},
    {n="Sky Island 2",      cf=CFrame.new(2284.414,15.152,875.725)},
    {n="Sky Island 3",      cf=CFrame.new(-2448.53,73.016,-3210.631)},
    {n="Underwater City",   cf=CFrame.new(-2850.201,7.392,5354.993)},
}
for _,tp in ipairs(sea1Locations) do
    TabTP:AddButton({Title=tp.n,Callback=function()
        Fluent:Notify({Title="✈️",Content=tp.n,Duration=1})
        task.spawn(function() TweenTo(tp.cf, nil, 350) end)
    end})
end

TabTP:AddSection("🌊 Sea 2 Locations")
local sea2Locations={
    {n="Port Town",        cf=CFrame.new(-226.751,20.603,5538.34)},
    {n="Hydra Island",     cf=CFrame.new(5291.249,1005.443,393.762)},
    {n="Floating Turtle",  cf=CFrame.new(-13274.528,531.821,-7579.223)},
    {n="Mansion",          cf=CFrame.new(-12471.17,374.94,-7551.678)},
    {n="Great Tree",       cf=CFrame.new(2681.274,1682.809,-7190.985)},
    {n="Punk Hazard",      cf=CFrame.new(-6127.654,15.952,-5040.286)},
    {n="Factory (Sea 2)",  cf=CFrame.new(424.127,211.162,-427.54)},
    {n="Ussop Island",     cf=CFrame.new(4816.862,8.46,2863.82)},
    {n="Dragon Dojo",      cf=CFrame.new(5743.319,1206.91,936.011)},
}
for _,tp in ipairs(sea2Locations) do
    TabTP:AddButton({Title=tp.n,Callback=function()
        Fluent:Notify({Title="✈️",Content=tp.n,Duration=1})
        task.spawn(function() TweenTo(tp.cf, nil, 350) end)
    end})
end

TabTP:AddSection("🍰 Sea 3 Locations")
local sea3Locations={
    {n="Haunted Castle",   cf=CFrame.new(-9515.372,164.006,5786.061)},
    {n="Bone Island",      cf=CFrame.new(-9508.567,142.139,5737.360)},
    {n="Ice Cream Island", cf=CFrame.new(-902.568,79.932,-10988.848)},
    {n="Peanut Island",    cf=CFrame.new(-2062.748,50.474,-10232.568)},
    {n="Cake Island",      cf=CFrame.new(-1884.775,19.328,-11666.897)},
    {n="Cocoa Island",     cf=CFrame.new(87.943,73.555,-12319.465)},
    {n="Candy Island",     cf=CFrame.new(-1014.424,149.111,-14555.963)},
    {n="Tiki Outpost",     cf=CFrame.new(-16218.683,9.086,445.618)},
    {n="Castle On Sea",    cf=CFrame.new(-5083.26,314.606,-3175.673)},
}
for _,tp in ipairs(sea3Locations) do
    TabTP:AddButton({Title=tp.n,Callback=function()
        if tp.n=="Castle On Sea" then
            pcall(function()
                ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance",CFrame.new(-5083.26,314.606,-3175.673).Position)
            end)
        end
        Fluent:Notify({Title="✈️",Content=tp.n,Duration=1})
        task.spawn(function() TweenTo(tp.cf, nil, 350) end)
    end})
end

if World2 then
    TabTP:AddSection("⚓ Sea 2 Farm Spots")
    local sea2FarmSpots={
        {n="🏭 Factory Spot",    cf=CFrame.new(448.46756,199.356781,-441.389252)},
        {n="🗡️ Diamond Spawn",  cf=CFrame.new(-3247.15,31.89,-2590.49)},
        {n="🧊 Ice Spawn Area",  cf=CFrame.new(620.73,15.26,-6553.32)},
        {n="🎩 Don Swan Area",   cf=CFrame.new(-1949.57,73.17,-4019.27)},
        {n="🌲 Great Tree Top",  cf=CFrame.new(2681.274,1682.809,-7190.985)},
        {n="🐢 Floating Turtle", cf=CFrame.new(-13274.528,531.821,-7579.223)},
    }
    for _,tp in ipairs(sea2FarmSpots) do
        TabTP:AddButton({Title=tp.n,Callback=function()
            Fluent:Notify({Title="✈️",Content=tp.n,Duration=1})
            task.spawn(function() TweenTo(tp.cf, nil, 350) end)
        end})
    end
end

if World3 then
    TabTP:AddSection("🍰 Sea 3 Farm Spots")
    local sea3FarmSpots={
        {n="💀 Bone Spawn",      cf=CFrame.new(-9508.567,142.139,5737.360)},
        {n="🎸 Guitar Quest",    cf=CFrame.new(-10160.787,138.662,5955.031)},
        {n="⚔️ Rip Indra Spot", cf=CFrame.new(-5344.822,423.985,-2725.093)},
        {n="🍰 Katakuri Island", cf=CFrame.new(-2130.807,69.956,-12327.839)},
        {n="👁️ Tyrant Spot",    cf=CFrame.new(-16194.004,155.218,1420.719)},
        {n="🕵️ Elite Diablo",   cf=CFrame.new(-7982.32,333.03,-3789.12)},
        {n="🔱 Pirates Sea",     cf=CFrame.new(-5496.174,313.768,-2841.530)},
    }
    for _,tp in ipairs(sea3FarmSpots) do
        TabTP:AddButton({Title=tp.n,Callback=function()
            Fluent:Notify({Title="✈️",Content=tp.n,Duration=1})
            task.spawn(function() TweenTo(tp.cf, nil, 350) end)
        end})
    end
end

TabTP:AddSection("🎯 Coordinate Teleport")
local tpX, tpY, tpZ = 0, 0, 0
TabTP:AddInput("TPInputX",{Title="X Position",Default="0",Numeric=true,Callback=function(v) tpX=tonumber(v) or 0 end})
TabTP:AddInput("TPInputY",{Title="Y Position",Default="0",Numeric=true,Callback=function(v) tpY=tonumber(v) or 0 end})
TabTP:AddInput("TPInputZ",{Title="Z Position",Default="0",Numeric=true,Callback=function(v) tpZ=tonumber(v) or 0 end})
TabTP:AddButton({
    Title="Tween to XYZ",Description="Bay đến tọa độ đã nhập (Tween 350)",
    Callback=function()
        local cf=CFrame.new(tpX,tpY,tpZ)
        Fluent:Notify({Title="✈️",Content="Bay đến "..tpX..","..tpY..","..tpZ,Duration=2})
        task.spawn(function() TweenTo(cf, nil, 350) end)
    end
})
TabTP:AddButton({
    Title="Copy Current Position",Description="In tọa độ hiện tại ra console",
    Callback=function()
        local h=GetHRP()
        if h then
            print("Position: CFrame.new("..h.Position.X..","..h.Position.Y..","..h.Position.Z..")")
            Fluent:Notify({Title="📍",Content=math.floor(h.Position.X)..","..math.floor(h.Position.Y)..","..math.floor(h.Position.Z),Duration=3})
        end
    end
})

TabTP:AddSection("👥 Player Teleport")
TabTP:AddButton({
    Title="Teleport to Random Player",Description="Bay đến ngẫu nhiên 1 player trong server",
    Callback=function()
        local targets={}
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                table.insert(targets,p)
            end
        end
        if #targets>0 then
            local target=targets[math.random(1,#targets)]
            local cf=target.Character.HumanoidRootPart.CFrame*CFrame.new(5,3,5)
            Fluent:Notify({Title="✈️",Content="Bay đến "..target.Name,Duration=2})
            task.spawn(function() TweenTo(cf, nil, 350) end)
        else
            Fluent:Notify({Title="❌",Content="Không có player nào!",Duration=2})
        end
    end
})

-- ══════════════════════════════════════════════════════
--                  TAB: SETTINGS
-- ══════════════════════════════════════════════════════
TabSettings:AddSection("⚔️ Combat Settings")
TabSettings:AddToggle("S_FastAttack",{
    Title="Fast Attack",Description="Tấn công nhanh (exploit hit gốc redz)",
    Default=true,Callback=function(v) _G.AutoAttack=v end,
})
TabSettings:AddToggle("S_BringMob",{
    Title="Bring Mob",Description="Kéo mob về điểm đứng khi farm",
    Default=true,Callback=function(v) _G.BringMonster=v end,
})
TabSettings:AddToggle("S_AutoHaki",{
    Title="Auto Haki (J)",Default=false,
    Callback=function(v) _G.AutoHaki=v end,
})
TabSettings:AddToggle("S_SafeMode",{
    Title="Auto Safe Mode",Description="Bay lên cao 200 units tránh PK",
    Default=false,Callback=function(v) _G.SafeMode=v; StopTween(_G.SafeMode) end,
})

TabSettings:AddSection("🛡️ Anti-PK System")
TabSettings:AddToggle("S_AntiPK",{
    Title="Anti-PK",Description="Tự bay lên khi có player lại gần",
    Default=false,Callback=function(v) _G.AntiPK=v end,
})
TabSettings:AddSlider("S_AntiPKRadius",{
    Title="Anti-PK Radius (units)",Min=10,Max=200,Default=50,Rounding=1,
    Callback=function(v) _G.AntiPKRadius=v end,
})

TabSettings:AddSection("🏃 Character")
TabSettings:AddSlider("S_WalkSpeed",{
    Title="Walk Speed",Description="Tốc độ di chuyển (mặc định 58, lưu file)",
    Min=16,Max=500,Default=getgenv().WalkSpeedValue or 58,Rounding=1,
    Callback=function(v)
        getgenv().WalkSpeedValue=v
        pcall(function() LocalPlayer.Character.Humanoid.WalkSpeed=v end)
        writefile(SPEED_FILE,tostring(v))
    end,
})
TabSettings:AddSlider("S_JumpPower",{
    Title="Jump Power",Description="Sức bật nhảy (mặc định 58, lưu file)",
    Min=0,Max=500,Default=getgenv().JumpValue or 58,Rounding=1,
    Callback=function(v)
        getgenv().JumpValue=v
        pcall(function() LocalPlayer.Character.Humanoid.JumpPower=v end)
        writefile(JUMP_FILE,tostring(v))
    end,
})
TabSettings:AddSlider("S_FarmDelay",{
    Title="Farm Delay (s)",Description="Độ trễ mỗi frame farm",
    Min=0,Max=1,Default=0.1,Rounding=2,
    Callback=function(v) _G.Fast_Delay=v end,
})
TabSettings:AddToggle("S_WalkWater",{
    Title="Walk on Water",Default=true,
    Callback=function(v) _G.WalkWater=v end,
})
TabSettings:AddToggle("S_BypassTP",{
    Title="Bypass Teleport",Description="Dùng BTP thay TP trực tiếp (tránh kick)",
    Default=false,Callback=function(v) BypassTP=v; _G.BypassTP=v end,
})

TabSettings:AddButton({
    Title="Max Stats Temp",Description="WalkSpeed=500 và JumpPower=500 tạm thời",
    Callback=function()
        pcall(function()
            local hum=GetHum()
            if hum then hum.WalkSpeed=500; hum.JumpPower=500 end
        end)
        Fluent:Notify({Title="⚡",Content="WalkSpeed=500, JumpPower=500",Duration=2})
    end
})
TabSettings:AddButton({
    Title="Reset Stats",Description="Về lại WalkSpeed và JumpPower đã lưu",
    Callback=function()
        pcall(function()
            local hum=GetHum()
            if hum then hum.WalkSpeed=getgenv().WalkSpeedValue or 58; hum.JumpPower=getgenv().JumpValue or 58 end
        end)
        Fluent:Notify({Title="✅",Content="Đã về stats đã lưu",Duration=2})
    end
})

TabSettings:AddSection("🎌 Race")
TabSettings:AddToggle("S_RaceV3",{
    Title="Auto Active Race V3",Default=false,
    Callback=function(v) _G.AutoRaceV3=v end,
})
TabSettings:AddToggle("S_RaceV4",{
    Title="Auto Active Race V4 (Y key)",Default=false,
    Callback=function(v) _G.AutoRaceV4=v end,
})

TabSettings:AddSection("🖥️ Visual")
TabSettings:AddToggle("S_FullBright",{
    Title="Full Bright",Description="Sáng toàn bộ màn hình (lưu file tự động)",
    Default=FullBrightOn,
    Callback=function(v)
        FullBrightOn=v; ApplyFullBright(v)
        writefile(FULLBRIGHT_FILE,tostring(v))
    end,
})
TabSettings:AddButton({
    Title="Remove Sky Fog",Description="Xóa fog, sky effects, lighting layers",
    Callback=function()
        if Lighting:FindFirstChild("LightingLayers") then Lighting.LightingLayers:Destroy() end
        if Lighting:FindFirstChild("SeaTerrorCC")    then Lighting.SeaTerrorCC:Destroy()    end
        if Lighting:FindFirstChild("FantasySky")     then Lighting.FantasySky:Destroy()     end
        for _,v in ipairs(Lighting:GetChildren()) do
            if v:IsA("Sky") or v:IsA("Atmosphere") then v:Destroy() end
        end
        Fluent:Notify({Title="✅",Content="Đã xóa fog & sky!",Duration=2})
    end
})
TabSettings:AddButton({
    Title="FPS Boost",Description="Xóa texture/particle, set 60fps cap",
    Callback=function()
        for _,v in ipairs(game:GetDescendants()) do
            if v:IsA("BasePart") then v.Material=Enum.Material.SmoothPlastic; v.Reflectance=0
            elseif v:IsA("Decal") or v:IsA("Texture") then pcall(function() v:Destroy() end)
            elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled=false
            elseif v:IsA("Lighting") then v.GlobalShadows=false; v.FogEnd=1e10; v.Brightness=0 end
        end
        pcall(function() setfpscap(60) end)
        Fluent:Notify({Title="✅ FPS Boost",Content="Đã tối ưu FPS!",Duration=2})
    end
})

TabSettings:AddSection("🎨 Player Visual")
TabSettings:AddToggle("S_HideOthers",{
    Title="Hide Other Players",Description="Ẩn nhân vật player khác (giảm lag)",
    Default=false,Callback=function(v)
        _G.HideOtherPlayers=v
        for _,p in pairs(Players:GetPlayers()) do
            if p~=LocalPlayer and p.Character then
                for _,part in pairs(p.Character:GetDescendants()) do
                    if part:IsA("BasePart") or part:IsA("Decal") then
                        part.LocalTransparencyModifier=v and 1 or 0
                    end
                end
            end
        end
    end,
})
TabSettings:AddToggle("S_MuteSounds",{
    Title="Mute All Sounds",Description="Tắt tất cả âm thanh trong game",
    Default=false,Callback=function(v)
        if v then
            for _,sound in pairs(workspace:GetDescendants()) do
                if sound:IsA("Sound") then sound.Volume=0 end
            end
            for _,sound in pairs(game.SoundService:GetDescendants()) do
                if sound:IsA("Sound") then sound.Volume=0 end
            end
        else
            for _,sound in pairs(workspace:GetDescendants()) do
                if sound:IsA("Sound") then sound.Volume=0.5 end
            end
        end
    end,
})
TabSettings:AddToggle("S_NoClip",{
    Title="No Clip",Description="Xuyên qua tất cả vật thể",
    Default=false,Callback=function(v) _G.NoClipOn=v end,
})
TabSettings:AddButton({
    Title="Clear Character Effects",Description="Xóa tất cả hiệu ứng trên nhân vật",
    Callback=function()
        pcall(function()
            local char=LocalPlayer.Character
            if char then
                for _,v in pairs(char:GetDescendants()) do
                    if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Sparkles") then
                        v.Enabled=false
                    end
                end
            end
        end)
        Fluent:Notify({Title="✨",Content="Đã xóa hiệu ứng!",Duration=2})
    end
})
TabSettings:AddButton({
    Title="Fly Up 1000 Units",Description="Bay thẳng lên 1000 units",
    Callback=function()
        local h=GetHRP()
        if h then h.CFrame=h.CFrame*CFrame.new(0,1000,0) end
    end
})

TabSettings:AddSection("🌐 Server")
TabSettings:AddButton({Title="Rejoin",Callback=function() TeleportService:Teleport(game.PlaceId,Plr) end})
TabSettings:AddButton({Title="Server Hop",Callback=function() Hop() end})
TabSettings:AddButton({Title="Teleport to Spawn",Callback=function()
    pcall(function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
        local spawnLoc=workspace:FindFirstChild("SpawnLocation")
        if spawnLoc then topos(spawnLoc.CFrame*CFrame.new(0,5,0)) end
    end)
end})

TabSettings:AddSection("🏃 Team")
TabSettings:AddButton({Title="Join Pirates 🏴‍☠️",Callback=function()
    ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam","Pirates")
    Fluent:Notify({Title="Team",Content="Pirates ✅",Duration=2})
end})
TabSettings:AddButton({Title="Join Marines ⚓",Callback=function()
    ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam","Marines")
    Fluent:Notify({Title="Team",Content="Marines ✅",Duration=2})
end})

TabSettings:AddSection("🎌 AFK & Misc")
TabSettings:AddToggle("S_AntiAFK",{
    Title="Anti AFK",Description="Ngăn bị kick vì AFK",
    Default=true,Callback=function(v)
        if v then
            Plr.Idled:Connect(function()
                VirtualUser:Button2Down(Vector2.new(0,0),Camera.CFrame)
                task.wait(1)
                VirtualUser:Button2Up(Vector2.new(0,0),Camera.CFrame)
            end)
        end
    end,
})
TabSettings:AddToggle("S_AntiReset",{
    Title="Anti-Reset (Hop 30 min)",Description="Tự hop server mỗi 30 phút",
    Default=false,Callback=function(v) _G.AutoRejoin30m=v end,
})
TabSettings:AddToggle("S_AdminHop",{
    Title="Auto Admin Hop",Description="Tự hop khi phát hiện game admin",
    Default=true,Callback=function(v) _G.AutoAdminHop=v end,
})
TabSettings:AddToggle("S_AutoCollectSettings",{
    Title="Auto Collect Items",Default=false,
    Callback=function(v) _G.AutoCollect=v end,
})

TabSettings:AddSection("🔧 Advanced Options")
TabSettings:AddToggle("S_SimRadius",{
    Title="Max Simulation Radius",
    Description="Đặt SimulationRadius = math.huge (tăng range farm)",
    Default=false,Callback=function(v)
        if v then
            spawn(function()
                while _G.S_SimRadius do
                    pcall(function() sethiddenproperty(LocalPlayer,"SimulationRadius",math.huge) end)
                    task.wait(3)
                end
            end)
        end
        _G.S_SimRadius=v
    end,
})
TabSettings:AddToggle("S_EmergencyKey",{
    Title="Emergency Key (RightAlt)",
    Description="RightAlt = Dừng khẩn cấp + Bay lên 300 units",
    Default=true,Callback=function(v) end,
})

if World3 then
    TabSettings:AddToggle("S_AutoCheckRipIndra",{
        Title="Check Rip Indra Colors (W3)",Description="Kiểm tra màu vòng tròn Rip Indra",
        Default=false,Callback=function(v) _G.AutoCheckRipIndra=v end,
    })
end

TabSettings:AddSection("⚙️ Performance Tuning")
TabSettings:AddSlider("S_CheckInterval",{
    Title="Status Check Interval (s)",
    Description="Tần suất kiểm tra trạng thái (giây)",
    Min=1,Max=10,Default=2,Rounding=1,
    Callback=function(v) getgenv().StatusCheckInterval=v end,
})
TabSettings:AddToggle("S_LowMemMode",{
    Title="Low Memory Mode",
    Description="Tắt các tính năng nặng để giảm RAM",
    Default=false,Callback=function(v)
        getgenv().LowMemMode=v
        if v then Fluent:Notify({Title="⚡",Content="Low Memory Mode ON",Duration=2}) end
    end,
})
TabSettings:AddToggle("S_DebugMode",{
    Title="Debug Mode",
    Description="In thông tin debug ra console",
    Default=false,Callback=function(v)
        getgenv().DebugMode=v
        if v then print("[Royx Hub Debug] Debug mode enabled") end
    end,
})

TabSettings:AddSection("🔄 Kill Switch")
TabSettings:AddToggle("S_AllFarmOff",{
    Title="Kill Switch (Tắt mọi farm)",
    Description="Tắt TẤT CẢ chức năng farm cùng lúc",
    Default=false,
    Callback=function(v)
        if v then
            local flags = {
                "AutoNear","FarmBone","FarmCake","FarmDaiBan","Farm8Binhs",
                "AutoFarmMaterial","Hallow","Rdbone","Pray","Trylux",
                "AutoRaidPirate","AutoPiratesSea","AutoFactory",
                "SafeMode","AutoEnchColor","TeleportIsland",
                "AutoTeleportFruits","AutoStoreFruit","AutoCollect",
            }
            for _, f in ipairs(flags) do _G[f] = false end
            if CurrentTween then
                pcall(function() CurrentTween:Cancel() end)
                CurrentTween = nil
            end
            NeedAttacking = false
            StartBring    = false
            Fluent:Notify({Title="⛔ Kill Switch",Content="Đã tắt toàn bộ chức năng farm!",Duration=3})
        end
    end,
})

TabSettings:AddSection("⌨️ Keybinds")
TabSettings:AddParagraph({
    Title="Default Keybinds",
    Content="LeftCtrl = Toggle UI\nRightAlt = Emergency Stop + Bay lên\nJ = Haki Toggle\nK = Buso Haki\nY = Race V4 Activate"
})

TabSettings:AddSection("📋 Script Info")
TabSettings:AddParagraph({
    Title="Royx Hub v3.0",
    Content="Script: Royx Hub Premium\nUI: Fluent UI (dawid-scripts)\nGame: Blox Fruits\nToggle: LeftCtrl\nSTOP: Nút đỏ góc trái"
})

TabSettings:AddSection("💾 Save / Interface")
SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})
InterfaceManager:SetFolder("RoyxHub")
SaveManager:SetFolder("RoyxHub/configs")
InterfaceManager:BuildInterfaceSection(TabSettings)
SaveManager:BuildConfigSection(TabSettings)

-- ══════════════════════════════════════════════════════
--                   FINAL INIT
-- ══════════════════════════════════════════════════════

-- Emergency hotkey: RightAlt
UserInputService = game:GetService("UserInputService")
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightAlt then
        if CurrentTween then pcall(function() CurrentTween:Cancel() end); CurrentTween=nil end
        local flags={"AutoNear","FarmBone","FarmCake","FarmDaiBan","Farm8Binhs",
            "AutoFarmMaterial","Hallow","Rdbone","AutoRaidPirate","SafeMode",
            "AutoStoreFruit","TeleportIsland"}
        for _,f in ipairs(flags) do _G[f]=false end
        NeedAttacking=false; StartBring=false
        local h=GetHRP()
        if h then h.CFrame=h.CFrame*CFrame.new(0,300,0) end
        Fluent:Notify({Title="🚨 Emergency!",Content="Dừng khẩn cấp + Bay lên! (RightAlt)",Duration=3})
    end
end)

-- Cleanup on character respawn
Plr.CharacterAdded:Connect(function(char)
    task.wait(1)
    pcall(function() sethiddenproperty(LocalPlayer,"SimulationRadius",math.huge) end)
    if FullBrightOn then ApplyFullBright(true) end
    pcall(function()
        char:WaitForChild("Humanoid",5).WalkSpeed=getgenv().WalkSpeedValue
        char:WaitForChild("Humanoid",5).JumpPower=getgenv().JumpValue
    end)
end)

Window:SelectTab(1)
SaveManager:LoadAutoloadConfig()

Fluent:Notify({
    Title   = "✅ Royx Hub | Premium",
    Content = "Script kích hoạt thành công!\nFluent UI v3.0 • Blox Fruits",
    Duration = 5,
})

print("╔══════════════════════════════════════════════╗")
print("║          ROYX HUB | PREMIUM  v3.0           ║")
print("║          Fluent UI | Blox Fruits             ║")
print("╠══════════════════════════════════════════════╣")
print("║  TABS: Farm | Fruit | Teleport | Settings   ║")
print("╠══════════════════════════════════════════════╣")
print("║  TAB FARM:                                   ║")
print("║   Fast Attack | Bring Mob | Auto Haki        ║")
print("║   Auto Farm Nearest | Safe Mode              ║")
print("║   Farm Bones | Soul Reaper | Pray/Luck       ║")
print("║   Farm Katakuri | Tyrant | Summon Tyrant     ║")
print("║   Auto Material | Auto Factory (W2)          ║")
print("║   Auto Collect | Smart Farm Combo (W3)       ║")
print("╠══════════════════════════════════════════════╣")
print("║  TAB FRUIT:                                  ║")
print("║   Auto Teleport Fruits | Fruit Scanner       ║")
print("║   Auto Store Fruits | Haki Manager           ║")
print("║   Haki Colors (W3) | World Travel            ║")
print("╠══════════════════════════════════════════════╣")
print("║  TAB TELEPORT:                               ║")
print("║   40+ Island Tween TPs (speed 350)           ║")
print("║   Sea 1/2/3 Locations | Farm Spots           ║")
print("║   XYZ Input | Player Teleport                ║")
print("╠══════════════════════════════════════════════╣")
print("║  TAB SETTINGS:                               ║")
print("║   Speed/Jump (save) | FullBright (save)      ║")
print("║   Race V3/V4 | AntiPK | No Clip              ║")
print("║   Anti AFK | Hide Players | Mute Sounds      ║")
print("║   Admin Hop | Anti-Reset 30min               ║")
print("║   Kill Switch | Save/Load Config             ║")
print("╠══════════════════════════════════════════════╣")
print("║  BUTTONS:                                    ║")
print("║   🟣 Toggle UI = LeftCtrl                   ║")
print("║   🔴 STOP TWEEN = Nút đỏ góc trái           ║")
print("║   🚨 Emergency = RightAlt                   ║")
print("╚══════════════════════════════════════════════╝")
print("[Royx Hub] All systems initialized!")
