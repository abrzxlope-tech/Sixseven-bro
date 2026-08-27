--[[
╔══════════════════════════════════════════════════════════════════════════════╗
║                         NOVA LEGENDS PREMIUM                                 ║
║                  Muscle Legends • Advanced Edition                           ║
║               Autor: said y el Kevin bro                                     ║
║               Objetivo: Sistemas avanzados + Estética 10/10                  ║
╚══════════════════════════════════════════════════════════════════════════════╝
]]

local Players           = game:GetService("Players")
local TweenService      = game:GetService("TweenService")
local RunService        = game:GetService("RunService")
local Stats             = game:GetService("Stats")
local CoreGui           = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService  = game:GetService("UserInputService")
local GuiService        = game:GetService("GuiService")

local LocalPlayer = Players.LocalPlayer

pcall(function()
    if CoreGui:FindFirstChild("NovaLegends") then
        CoreGui.NovaLegends:Destroy()
    end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NovaLegends"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = CoreGui

--==================== THEME & CONFIG ====================--
local Theme = {
    Bg          = Color3.fromRGB(10, 10, 12),
    Card        = Color3.fromRGB(16, 16, 19),
    CardHover   = Color3.fromRGB(22, 22, 26),
    Accent      = Color3.fromRGB(255, 255, 255),
    Text1       = Color3.fromRGB(250, 250, 255),
    Text2       = Color3.fromRGB(175, 175, 185),
    Text3       = Color3.fromRGB(130, 130, 140),
    Success     = Color3.fromRGB(130, 255, 165),
    Stroke      = Color3.fromRGB(48, 48, 58),
    ToggleOff   = Color3.fromRGB(40, 40, 46),
    ToggleOn    = Color3.fromRGB(250, 250, 255),
}

local Anim = {
    Fast   = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    Normal = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    Slow   = TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
}

local State = {
    Strength = false,
    Agility = false,
    Durability = false,
    Rebirth = false,
    AntiLag = false,
    Particles = true,
    Speed = 2,
    Reps = 0,
    TargetRebirth = 0,
    Minimized = false,
    Page = "Farm",
}

local SpeedInfo = {
    Names = {"Controlled", "Balanced", "Maximum"},
    Wait  = {0.032, 0.011, 0.0028},
    Threads = {9, 15, 22},
}

--==================== NOTIFICATIONS ====================--
local NotifHolder = Instance.new("Frame")
NotifHolder.Size = UDim2.new(0, 270, 1, 0)
NotifHolder.Position = UDim2.new(1, -290, 0, 18)
NotifHolder.BackgroundTransparency = 1
NotifHolder.Parent = ScreenGui

local NotifLayout = Instance.new("UIListLayout")
NotifLayout.Padding = UDim.new(0, 7)
NotifLayout.Parent = NotifHolder

local function Notify(title, msg, time)
    time = time or 2.8
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, 56)
    f.BackgroundColor3 = Theme.Card
    f.BorderSizePixel = 0
    f.Parent = NotifHolder
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 10)
    local s = Instance.new("UIStroke", f)
    s.Color = Theme.Stroke
    s.Thickness = 1

    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -18, 0, 20)
    t.Position = UDim2.new(0, 10, 0, 7)
    t.BackgroundTransparency = 1
    t.Text = title
    t.Font = Enum.Font.GothamMedium
    t.TextSize = 13
    t.TextColor3 = Theme.Text1
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = f

    local m = Instance.new("TextLabel")
    m.Size = UDim2.new(1, -18, 0, 18)
    m.Position = UDim2.new(0, 10, 0, 28)
    m.BackgroundTransparency = 1
    m.Text = msg
    m.Font = Enum.Font.Gotham
    m.TextSize = 11
    m.TextColor3 = Theme.Text2
    m.TextXAlignment = Enum.TextXAlignment.Left
    m.Parent = f

    f.Position = UDim2.new(1, 30, 0, 0)
    TweenService:Create(f, Anim.Normal, {Position = UDim2.new(0, 0, 0, 0)}):Play()
    task.delay(time, function()
        local tw = TweenService:Create(f, Anim.Normal, {Position = UDim2.new(1, 30, 0, 0)})
        tw:Play()
        tw.Completed:Connect(function() f:Destroy() end)
    end)
end

--==================== ELEGANT PARTICLES (no soccer balls) ====================--
local ParticleFolder = Instance.new("Folder", ScreenGui)
ParticleFolder.Name = "Particles"

local function SpawnParticle()
    if not State.Particles then return end
    local sz = math.random(2, 4)
    local p = Instance.new("Frame")
    p.Size = UDim2.new(0, sz, 0, sz)
    p.Position = UDim2.new(0, math.random(0, 350), 0, -8)
    p.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    p.BackgroundTransparency = math.random(45, 78) / 100
    p.BorderSizePixel = 0
    p.ZIndex = 0
    p.Parent = ParticleFolder
    Instance.new("UICorner", p).CornerRadius = UDim.new(1, 0)

    local tw = TweenService:Create(p, TweenInfo.new(math.random(7, 11), Enum.EasingStyle.Linear), {
        Position = UDim2.new(0, p.Position.X.Offset + math.random(-50, 50), 0, 530),
        BackgroundTransparency = 1
    })
    tw:Play()
    tw.Completed:Connect(function() if p then p:Destroy() end end)
end

task.spawn(function()
    while ScreenGui.Parent do
        if State.Particles and math.random(1, 100) > 62 then
            pcall(SpawnParticle)
        end
        task.wait(0.38)
    end
end)

--==================== MAIN FRAME ====================--
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 350, 0, 520)
Main.Position = UDim2.new(0.5, -175, 0.5, -260)
Main.BackgroundColor3 = Theme.Bg
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Theme.Stroke
MainStroke.Thickness = 1.4
MainStroke.Transparency = 0.18

--==================== TITLE BAR ====================--
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 44)
TitleBar.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
TitleBar.BorderSizePixel = 0
TitleBar.ZIndex = 50
TitleBar.Parent = Main
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 14)

local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0, 16)
TitleFix.Position = UDim2.new(0, 0, 1, -16)
TitleFix.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
TitleFix.BorderSizePixel = 0
TitleFix.ZIndex = 50
TitleFix.Parent = TitleBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 16, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Nova Legends"
Title.Font = Enum.Font.GothamMedium
Title.TextSize = 16
Title.TextColor3 = Theme.Text1
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 51
Title.Parent = TitleBar

-- Soft title glow
task.spawn(function()
    while Title and Title.Parent do
        TweenService:Create(Title, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {TextTransparency = 0.12}):Play()
        task.wait(2.4)
        TweenService:Create(Title, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {TextTransparency = 0}):Play()
        task.wait(2.4)
    end
end)

local function MakeIconBtn(text, x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 30, 0, 30)
    b.Position = UDim2.new(1, x, 0.5, -15)
    b.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 17
    b.TextColor3 = Theme.Text1
    b.ZIndex = 52
    b.Parent = TitleBar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseEnter:Connect(function()
        TweenService:Create(b, Anim.Fast, {BackgroundColor3 = Color3.fromRGB(42, 42, 50)}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, Anim.Fast, {BackgroundColor3 = Color3.fromRGB(28, 28, 32)}):Play()
    end)
    return b
end

local MinBtn = MakeIconBtn("–", -70)
local CloseBtn = MakeIconBtn("×", -34)

CloseBtn.MouseButton1Click:Connect(function()
    local tw = TweenService:Create(Main, Anim.Normal, {Size = UDim2.new(0,0,0,0), Position = UDim2.new(0.5,0,0.5,0)})
    tw:Play()
    tw.Completed:Connect(function() ScreenGui:Destroy() end)
end)

--==================== MINIMIZED ====================--
local Mini = Instance.new("Frame")
Mini.Size = UDim2.new(0, 142, 0, 44)
Mini.Position = UDim2.new(0.5, -71, 0.12, 0)
Mini.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
Mini.BorderSizePixel = 0
Mini.Visible = false
Mini.Active = true
Mini.Draggable = true
Mini.ZIndex = 200
Mini.Parent = ScreenGui
Instance.new("UICorner", Mini).CornerRadius = UDim.new(0, 12)

local MiniStroke = Instance.new("UIStroke", Mini)
MiniStroke.Color = Color3.fromRGB(255, 255, 255)
MiniStroke.Thickness = 1.5
MiniStroke.Transparency = 0.12

local MiniTitle = Instance.new("TextLabel")
MiniTitle.Size = UDim2.new(1, -14, 1, 0)
MiniTitle.Position = UDim2.new(0, 7, 0, 0)
MiniTitle.BackgroundTransparency = 1
MiniTitle.Text = "Nova Legends"
MiniTitle.Font = Enum.Font.GothamMedium
MiniTitle.TextSize = 14
MiniTitle.TextColor3 = Theme.Text1
MiniTitle.ZIndex = 201
MiniTitle.Parent = Mini

Mini.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        State.Minimized = false
        Mini.Visible = false
        Main.Visible = true
        Main.Size = UDim2.new(0, 0, 0, 0)
        Main.Position = UDim2.new(0.5, 0, 0.5, 0)
        TweenService:Create(Main, Anim.Normal, {
            Size = UDim2.new(0, 350, 0, 520),
            Position = UDim2.new(0.5, -175, 0.5, -260)
        }):Play()
    end
end)

MinBtn.MouseButton1Click:Connect(function()
    State.Minimized = true
    local tw = TweenService:Create(Main, Anim.Normal, {Size = UDim2.new(0,0,0,0), Position = UDim2.new(0.5,0,0.5,0)})
    tw:Play()
    tw.Completed:Connect(function()
        Main.Visible = false
        Mini.Visible = true
        Mini.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(Mini, Anim.Normal, {Size = UDim2.new(0, 142, 0, 44)}):Play()
    end)
end)

--==================== TABS ====================--
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -24, 0, 34)
TabBar.Position = UDim2.new(0, 12, 0, 54)
TabBar.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
TabBar.BorderSizePixel = 0
TabBar.ZIndex = 40
TabBar.Parent = Main
Instance.new("UICorner", TabBar).CornerRadius = UDim.new(0, 9)

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 4)
TabLayout.Parent = TabBar

local TabPad = Instance.new("UIPadding")
TabPad.PaddingLeft = UDim.new(0, 4)
TabPad.PaddingTop = UDim.new(0, 4)
TabPad.Parent = TabBar

local Pages = {}
local TabBtns = {}

local function MakePage(name)
    local p = Instance.new("ScrollingFrame")
    p.Name = name
    p.Size = UDim2.new(1, -24, 1, -104)
    p.Position = UDim2.new(0, 12, 0, 96)
    p.BackgroundTransparency = 1
    p.ScrollBarThickness = 3
    p.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 90)
    p.AutomaticCanvasSize = Enum.AutomaticSize.Y
    p.Visible = false
    p.ZIndex = 10
    p.Parent = Main

    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 11)
    lay.HorizontalAlignment = Enum.HorizontalAlignment.Center
    lay.Parent = p

    local pad = Instance.new("UIPadding")
    pad.PaddingTop = UDim.new(0, 6)
    pad.PaddingBottom = UDim.new(0, 22)
    pad.Parent = p

    Pages[name] = p
    return p
end

local FarmPage = MakePage("Farm")
local PetsPage = MakePage("Pets")
local InfoPage = MakePage("Info")
local ConfigPage = MakePage("Config")
local RebirthPage = MakePage("Rebirth")
local TPPage = MakePage("TP")
FarmPage.Visible = true

local function SwitchTab(name, btn)
    for _, pg in pairs(Pages) do pg.Visible = false end
    Pages[name].Visible = true
    State.Page = name
    for _, b in pairs(TabBtns) do
        TweenService:Create(b, Anim.Fast, {BackgroundColor3 = Color3.fromRGB(26,26,30), TextColor3 = Theme.Text2}):Play()
    end
    TweenService:Create(btn, Anim.Fast, {BackgroundColor3 = Theme.Accent, TextColor3 = Color3.fromRGB(12,12,14)}):Play()
end

local function MakeTab(text, pageName)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 52, 0, 26)
    b.BackgroundColor3 = Color3.fromRGB(26, 26, 30)
    b.Text = text
    b.Font = Enum.Font.Gotham
    b.TextSize = 11
    b.TextColor3 = Theme.Text2
    b.ZIndex = 41
    b.Parent = TabBar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(function() SwitchTab(pageName, b) end)
    b.MouseEnter:Connect(function()
        if State.Page ~= pageName then
            TweenService:Create(b, Anim.Fast, {BackgroundColor3 = Color3.fromRGB(36,36,42)}):Play()
        end
    end)
    b.MouseLeave:Connect(function()
        if State.Page ~= pageName then
            TweenService:Create(b, Anim.Fast, {BackgroundColor3 = Color3.fromRGB(26,26,30)}):Play()
        end
    end)
    table.insert(TabBtns, b)
    return b
end

local TabFarm = MakeTab("Farm", "Farm")
local TabPets = MakeTab("Pets", "Pets")
local TabInfo = MakeTab("Info", "Info")
local TabCfg  = MakeTab("Config", "Config")
local TabReb  = MakeTab("Rebirth", "Rebirth")
local TabTP   = MakeTab("TP", "TP")

TabFarm.BackgroundColor3 = Theme.Accent
TabFarm.TextColor3 = Color3.fromRGB(12,12,14)

--==================== HELPERS ====================--
local function Card(parent, h)
    local c = Instance.new("Frame")
    c.Size = UDim2.new(1, 0, 0, h)
    c.BackgroundColor3 = Theme.Card
    c.BorderSizePixel = 0
    c.ZIndex = 11
    c.Parent = parent
    Instance.new("UICorner", c).CornerRadius = UDim.new(0, 11)
    local st = Instance.new("UIStroke", c)
    st.Color = Theme.Stroke
    st.Thickness = 1
    st.Transparency = 0.32
    c.MouseEnter:Connect(function()
        TweenService:Create(c, Anim.Fast, {BackgroundColor3 = Theme.CardHover}):Play()
    end)
    c.MouseLeave:Connect(function()
        TweenService:Create(c, Anim.Fast, {BackgroundColor3 = Theme.Card}):Play()
    end)
    return c
end

local function Section(parent, text)
    local t = Instance.new("TextLabel")
    t.Size = UDim2.new(1, -16, 0, 22)
    t.Position = UDim2.new(0, 12, 0, 10)
    t.BackgroundTransparency = 1
    t.Text = text
    t.Font = Enum.Font.GothamMedium
    t.TextSize = 14
    t.TextColor3 = Theme.Text1
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.ZIndex = 12
    t.Parent = parent
    return t
end

local function Toggle(parent, y, title, cb)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, -20, 0, 36)
    f.Position = UDim2.new(0, 10, 0, y)
    f.BackgroundTransparency = 1
    f.ZIndex = 12
    f.Parent = parent

    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(0.62, 0, 1, 0)
    l.BackgroundTransparency = 1
    l.Text = title
    l.Font = Enum.Font.Gotham
    l.TextSize = 12
    l.TextColor3 = Theme.Text1
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.ZIndex = 13
    l.Parent = f

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(0, 44, 0, 24)
    bg.Position = UDim2.new(1, -48, 0.5, -12)
    bg.BackgroundColor3 = Theme.ToggleOff
    bg.BorderSizePixel = 0
    bg.ZIndex = 13
    bg.Parent = f
    Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)

    local cir = Instance.new("Frame")
    cir.Size = UDim2.new(0, 18, 0, 18)
    cir.Position = UDim2.new(0, 3, 0.5, -9)
    cir.BackgroundColor3 = Color3.fromRGB(210, 210, 220)
    cir.BorderSizePixel = 0
    cir.ZIndex = 14
    cir.Parent = bg
    Instance.new("UICorner", cir).CornerRadius = UDim.new(1, 0)

    local on = false
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 15
    btn.Parent = f

    btn.MouseButton1Click:Connect(function()
        on = not on
        if on then
            TweenService:Create(bg, Anim.Fast, {BackgroundColor3 = Theme.ToggleOn}):Play()
            TweenService:Create(cir, Anim.Fast, {Position = UDim2.new(1, -21, 0.5, -9), BackgroundColor3 = Color3.fromRGB(14,14,17)}):Play()
        else
            TweenService:Create(bg, Anim.Fast, {BackgroundColor3 = Theme.ToggleOff}):Play()
            TweenService:Create(cir, Anim.Fast, {Position = UDim2.new(0, 3, 0.5, -9), BackgroundColor3 = Color3.fromRGB(210,210,220)}):Play()
        end
        if cb then cb(on) end
    end)
end

--==================== FAST FARM ====================--
local FarmCard = Card(FarmPage, 235)
Section(FarmCard, "Fast Farm • Intelligent System")

local SpeedFrame = Instance.new("Frame")
SpeedFrame.Size = UDim2.new(1, -24, 0, 30)
SpeedFrame.Position = UDim2.new(0, 12, 0, 40)
SpeedFrame.BackgroundTransparency = 1
SpeedFrame.ZIndex = 12
SpeedFrame.Parent = FarmCard

local SL = Instance.new("UIListLayout")
SL.FillDirection = Enum.FillDirection.Horizontal
SL.Padding = UDim.new(0, 6)
SL.Parent = SpeedFrame

for i, name in ipairs(SpeedInfo.Names) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 100, 0, 28)
    b.BackgroundColor3 = Color3.fromRGB(28, 28, 33)
    b.Text = name
    b.Font = Enum.Font.Gotham
    b.TextSize = 11
    b.TextColor3 = Theme.Text2
    b.ZIndex = 13
    b.Parent = SpeedFrame
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(function()
        State.Speed = i
        Notify("Speed", "Cambiado a " .. name, 2)
    end)
    b.MouseEnter:Connect(function()
        TweenService:Create(b, Anim.Fast, {BackgroundColor3 = Color3.fromRGB(40,40,48)}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, Anim.Fast, {BackgroundColor3 = Color3.fromRGB(28,28,33)}):Play()
    end)
end

local RepsLbl = Instance.new("TextLabel")
RepsLbl.Size = UDim2.new(1, -24, 0, 18)
RepsLbl.Position = UDim2.new(0, 12, 0, 78)
RepsLbl.BackgroundTransparency = 1
RepsLbl.Text = "Reps / segundo: 0"
RepsLbl.Font = Enum.Font.Gotham
RepsLbl.TextSize = 12
RepsLbl.TextColor3 = Theme.Success
RepsLbl.TextXAlignment = Enum.TextXAlignment.Left
RepsLbl.ZIndex = 12
RepsLbl.Parent = FarmCard

Toggle(FarmCard, 108, "Auto Strength", function(on)
    State.Strength = on
    if on then
        Notify("Farm", "Auto Strength ON", 2)
        local w = SpeedInfo.Wait[State.Speed]
        local th = SpeedInfo.Threads[State.Speed]
        for i = 1, th do
            task.spawn(function()
                while State.Strength do
                    pcall(function()
                        local e = LocalPlayer:FindFirstChild("muscleEvent")
                        if e then
                            e:FireServer("rep")
                            e:FireServer("rep")
                            State.Reps += 2
                        end
                        local re = ReplicatedStorage:FindFirstChild("rEvents")
                        if re and re:FindFirstChild("trainRemote") then
                            pcall(function() re.trainRemote:FireServer() end)
                        end
                    end)
                    task.wait(w + math.random() * 0.007)
                end
            end)
        end
    else
        Notify("Farm", "Auto Strength OFF", 2)
    end
end)

Toggle(FarmCard, 148, "Auto Agility", function(on)
    State.Agility = on
    if on then
        Notify("Farm", "Auto Agility ON", 2)
        task.spawn(function()
            while State.Agility do
                pcall(function()
                    for _, v in pairs(workspace:GetDescendants()) do
                        if v:IsA("ClickDetector") then
                            local n = (v.Parent and v.Parent.Name or ""):lower()
                            if n:find("tread") or n:find("caminadora") or n:find("machine") or n:find("agility") then
                                fireclickdetector(v)
                            end
                        end
                    end
                end)
                task.wait(0.10 + math.random() * 0.04)
            end
        end)
    end
end)

Toggle(FarmCard, 188, "Auto Durability", function(on)
    State.Durability = on
    if on then
        Notify("Farm", "Auto Durability ON", 2)
        task.spawn(function()
            while State.Durability do
                pcall(function()
                    local e = LocalPlayer:FindFirstChild("muscleEvent")
                    if e then
                        e:FireServer("punch", "rightHand")
                        e:FireServer("punch", "leftHand")
                        e:FireServer("punch")
                    end
                end)
                task.wait(0.026 + math.random() * 0.009)
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(1)
        RepsLbl.Text = "Reps / segundo: " .. tostring(State.Reps)
        State.Reps = 0
    end
end)

-- Gym list
local Gyms = {
    {N = "Zona Principal", I = {"Caminadoras", "Bench Press", "Squat", "Deadlift", "Pull-Up", "Punching Rock", "Large Rock"}},
    {N = "Legend Beach", I = {"Caminadoras avanzadas", "Golden Rock", "Bench Press", "Boulder"}},
    {N = "Frost Gym", I = {"Caminadoras Frost", "Roca 150K", "Bench 1K-15K", "Frost Crystal"}},
    {N = "Mythical Gym", I = {"Caminadoras Mythical", "Mystic Rock 400K", "Pull-Ups"}},
    {N = "Muscle King Gym", I = {"Máquinas del Rey", "Trono pasivo"}},
    {N = "Eternal Gym", I = {"Caminadora Eternal", "Eternal Rock", "Eternal Bench"}},
    {N = "Legends Gym", I = {"Caminadoras Legends", "Mejores tools", "Crystals"}},
    {N = "Jungle Gym", I = {"Ancient Jungle Rock 10M", "Bench 25K-100K", "Jungle Crystal"}},
}

for _, g in ipairs(Gyms) do
    local h = 42 + (#g.I * 17)
    local c = Card(FarmPage, h)
    Section(c, g.N)
    for i, item in ipairs(g.I) do
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(1, -28, 0, 16)
        l.Position = UDim2.new(0, 16, 0, 34 + (i-1)*17)
        l.BackgroundTransparency = 1
        l.Text = "•  " .. item
        l.Font = Enum.Font.Gotham
        l.TextSize = 11
        l.TextColor3 = Theme.Text3
        l.TextXAlignment = Enum.TextXAlignment.Left
        l.ZIndex = 12
        l.Parent = c
    end
end

--==================== PETS & AURA ====================--
local function ShopRow(parent, y, name, price, cb)
    local r = Instance.new("Frame")
    r.Size = UDim2.new(1, -20, 0, 34)
    r.Position = UDim2.new(0, 10, 0, y)
    r.BackgroundTransparency = 1
    r.ZIndex = 12
    r.Parent = parent

    local n = Instance.new("TextLabel")
    n.Size = UDim2.new(0.48, 0, 1, 0)
    n.BackgroundTransparency = 1
    n.Text = name
    n.Font = Enum.Font.Gotham
    n.TextSize = 12
    n.TextColor3 = Theme.Text1
    n.TextXAlignment = Enum.TextXAlignment.Left
    n.ZIndex = 13
    n.Parent = r

    local p = Instance.new("TextLabel")
    p.Size = UDim2.new(0.28, 0, 1, 0)
    p.Position = UDim2.new(0.48, 0, 0, 0)
    p.BackgroundTransparency = 1
    p.Text = price
    p.Font = Enum.Font.Gotham
    p.TextSize = 11
    p.TextColor3 = Theme.Success
    p.TextXAlignment = Enum.TextXAlignment.Right
    p.ZIndex = 13
    p.Parent = r

    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 58, 0, 26)
    b.Position = UDim2.new(1, -62, 0.5, -13)
    b.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
    b.Text = "Buy"
    b.Font = Enum.Font.Gotham
    b.TextSize = 11
    b.TextColor3 = Theme.Text1
    b.ZIndex = 14
    b.Parent = r
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(function()
        if cb then cb() end
        Notify("Shop", "Comprando " .. name, 2)
    end)
end

local PetCard = Card(PetsPage, 290)
Section(PetCard, "Pet Shop")

local pets = {
    {"Blue Crystal", "1K"},
    {"Green Crystal", "3K"},
    {"Frost Crystal", "5K"},
    {"Mythical Crystal", "8K"},
    {"Inferno Crystal", "15K"},
    {"Legends Crystal", "30K"},
    {"Jungle Crystal", "3M"},
}
for i, v in ipairs(pets) do
    ShopRow(PetCard, 40 + (i-1)*32, v[1], v[2] .. " Gems", function() end)
end

local AuraCard = Card(PetsPage, 210)
Section(AuraCard, "Aura Shop")

local auras = {
    {"Basic Aura", "1K"},
    {"Advanced Aura", "3K"},
    {"Rare Aura", "5K"},
    {"Epic Aura", "8K"},
    {"Unique Aura", "30K"},
}
for i, v in ipairs(auras) do
    ShopRow(AuraCard, 40 + (i-1)*30, v[1], v[2], function() end)
end

--==================== INFO ====================--
local InfoCard = Card(InfoPage, 165)
Section(InfoCard, "Info Player")

local function InfoRow(parent, y, label, val)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(0.45, 0, 0, 20)
    l.Position = UDim2.new(0, 14, 0, y)
    l.BackgroundTransparency = 1
    l.Text = label
    l.Font = Enum.Font.Gotham
    l.TextSize = 12
    l.TextColor3 = Theme.Text2
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.ZIndex = 12
    l.Parent = parent

    local v = Instance.new("TextLabel")
    v.Size = UDim2.new(0.5, 0, 0, 20)
    v.Position = UDim2.new(0.45, 0, 0, y)
    v.BackgroundTransparency = 1
    v.Text = val
    v.Font = Enum.Font.GothamMedium
    v.TextSize = 12
    v.TextColor3 = Theme.Text1
    v.TextXAlignment = Enum.TextXAlignment.Right
    v.ZIndex = 12
    v.Parent = parent
    return v
end

local UserV = InfoRow(InfoCard, 42, "User", LocalPlayer.Name)
local FpsV  = InfoRow(InfoCard, 68, "FPS", "—")
local PingV = InfoRow(InfoCard, 94, "Ping", "—")
local TimeV = InfoRow(InfoCard, 120, "Hora local", "--:--")

--==================== REBIRTH ====================--
local RebCard = Card(RebirthPage, 215)
Section(RebCard, "Auto Rebirths")

local TBox = Instance.new("TextBox")
TBox.Size = UDim2.new(1, -28, 0, 30)
TBox.Position = UDim2.new(0, 14, 0, 42)
TBox.BackgroundColor3 = Color3.fromRGB(28, 28, 33)
TBox.PlaceholderText = "Objetivo de rebirths"
TBox.Font = Enum.Font.Gotham
TBox.TextSize = 12
TBox.TextColor3 = Theme.Text1
TBox.ZIndex = 13
TBox.Parent = RebCard
Instance.new("UICorner", TBox).CornerRadius = UDim.new(0, 7)

local CurR = InfoRow(RebCard, 84, "Actuales", "—")
local LeftR = InfoRow(RebCard, 108, "Faltantes", "—")
local EstR = InfoRow(RebCard, 132, "Tiempo est.", "—")

Toggle(RebCard, 165, "Activar Auto Rebirth", function(on)
    State.Rebirth = on
    if on then
        Notify("Rebirth", "Auto Rebirth ON", 2)
        task.spawn(function()
            while State.Rebirth do
                pcall(function()
                    local re = ReplicatedStorage:FindFirstChild("rEvents")
                    if re then
                        if re:FindFirstChild("rebirthRemote") then
                            re.rebirthRemote:InvokeServer()
                        elseif re:FindFirstChild("rebirthEvent") then
                            re.rebirthEvent:FireServer()
                        end
                    end
                    local m = LocalPlayer:FindFirstChild("muscleEvent")
                    if m then m:FireServer("rebirth") end
                end)
                task.wait(2.1 + math.random() * 0.6)
            end
        end)
    end
end)

TBox.FocusLost:Connect(function()
    State.TargetRebirth = tonumber(TBox.Text) or 0
end)

task.spawn(function()
    while true do
        task.wait(2)
        pcall(function()
            local cur = 0
            if LocalPlayer:FindFirstChild("leaderstats") and LocalPlayer.leaderstats:FindFirstChild("Rebirths") then
                cur = LocalPlayer.leaderstats.Rebirths.Value
            elseif LocalPlayer:FindFirstChild("Rebirths") then
                cur = LocalPlayer.Rebirths.Value
            end
            CurR.Text = tostring(cur)
            local left = math.max(0, State.TargetRebirth - cur)
            LeftR.Text = tostring(left)
            if left > 0 then
                local s = left * 38
                EstR.Text = string.format("%dm %ds", math.floor(s/60), s%60)
            else
                EstR.Text = "—"
            end
        end)
    end
end)

--==================== TELEPORTS ====================--
local TPCard = Card(TPPage, 340)
Section(TPCard, "Teleports")

local TPs = {
    "Zona Principal", "Legend Beach", "Frost Gym", "Mythical Gym",
    "Muscle King", "Eternal Gym", "Legends Gym", "Jungle Gym"
}

for i, name in ipairs(TPs) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -28, 0, 32)
    b.Position = UDim2.new(0, 14, 0, 42 + (i-1)*36)
    b.BackgroundColor3 = Color3.fromRGB(28, 28, 33)
    b.Text = name
    b.Font = Enum.Font.Gotham
    b.TextSize = 12
    b.TextColor3 = Theme.Text1
    b.ZIndex = 13
    b.Parent = TPCard
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(function()
        pcall(function()
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                -- Posiciones placeholder - el usuario puede ajustar
                char.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
                Notify("TP", "Teleport: " .. name, 2)
            end
        end)
    end)
end

--==================== CONFIG ====================--
local CfgCard = Card(ConfigPage, 230)
Section(CfgCard, "Performance & Extra")

Toggle(CfgCard, 42, "Anti-Lag", function(on)
    State.AntiLag = on
    if on then
        pcall(function()
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") then
                    local n = v.Name:lower()
                    if n:find("statue") or n:find("weight") or n:find("decor") then
                        v:Destroy()
                    end
                end
            end
        end)
        Notify("Config", "Anti-Lag activado", 2)
    end
end)

Toggle(CfgCard, 82, "Low Graphics", function(on)
    if on then pcall(function() settings().Rendering.QualityLevel = 1 end) end
end)

Toggle(CfgCard, 122, "Particles ON/OFF", function(on)
    State.Particles = on
end)

Toggle(CfgCard, 162, "Performance Mode", function(on)
    if on then
        State.AntiLag = true
        pcall(function() settings().Rendering.QualityLevel = 1 end)
        Notify("Config", "Performance Mode ON", 2)
    end
end)

--==================== LOOP ====================--
local frames, last = 0, tick()
RunService.RenderStepped:Connect(function()
    frames += 1
    if tick() - last >= 1 then
        FpsV.Text = tostring(frames)
        frames = 0
        last = tick()
        local ping = 0
        pcall(function()
            ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
        end)
        PingV.Text = ping .. " ms"
        local t = os.date("*t")
        TimeV.Text = string.format("%02d:%02d", t.hour, t.min)
    end
end)

task.delay(0.7, function()
    Notify("Nova Legends", "Premium Advanced cargado", 3)
end)

print("[Nova Legends] Premium Advanced Edition lista")
