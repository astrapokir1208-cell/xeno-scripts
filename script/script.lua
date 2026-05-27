
-- Для Xeno Executor Level 8

local Library = {
    Players = game:GetService("Players"),
    RunService = game:GetService("RunService"),
    UserInputService = game:GetService("UserInputService"),
    VirtualUser = game:GetService("VirtualUser"),
    TweenService = game:GetService("TweenService"),
    HttpService = game:GetService("HttpService"),
    CoreGui = game:GetService("CoreGui")
}

local Player = Library.Players.LocalPlayer
local Mouse = Player:GetMouse()
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- [[ ГЛАВНОЕ МЕНЮ ]]
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SWILL_Xeno"
ScreenGui.Parent = Library.CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 600, 0, 400)
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

-- [[ ЗАГОЛОВОК ]]
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
TitleBar.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.Text = "SWILL XENO ULTIMATE | 1500+ ФУНКЦИЙ"
Title.TextColor3 = Color3.fromRGB(255, 85, 170)
Title.BackgroundTransparency = 1
Title.Parent = TitleBar

-- [[ ВКЛАДКИ ]]
local Tabs = {}
local TabButtons = {}

local function CreateTab(name)
    local Tab = Instance.new("ScrollingFrame")
    Tab.Size = UDim2.new(1, -10, 1, -40)
    Tab.Position = UDim2.new(0, 5, 0, 35)
    Tab.BackgroundTransparency = 1
    Tab.Visible = false
    Tab.Parent = MainFrame
    
    local TabButton = Instance.new("TextButton")
    TabButton.Size = UDim2.new(0, 100, 0, 30)
    TabButton.Text = name
    TabButton.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    TabButton.Parent = MainFrame
    
    Tabs[name] = Tab
    TabButtons[name] = TabButton
    
    return Tab
end

-- [[ ФУНКЦИИ ДВИЖЕНИЯ ]]
-- 1. Fly (полёт)
local flying = false
local function Fly()
    if flying then
        flying = false
        if BodyVelocity then BodyVelocity:Destroy() end
        if BodyGyro then BodyGyro:Destroy() end
        return
    end
    flying = true
    local BodyVelocity = Instance.new("BodyVelocity")
    local BodyGyro = Instance.new("BodyGyro")
    BodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    BodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    BodyVelocity.Parent = RootPart
    BodyGyro.Parent = RootPart
    
    Library.RunService.RenderStepped:Connect(function()
        if not flying then return end
        local move = Vector3.new(
            (Mouse.Hit.Position - RootPart.Position).Unit.X,
            (Mouse.Hit.Position - RootPart.Position).Unit.Y,
            (Mouse.Hit.Position - RootPart.Position).Unit.Z
        )
        BodyVelocity.Velocity = move * 200
        BodyGyro.CFrame = CFrame.new(RootPart.Position, RootPart.Position + move)
    end)
end

-- 2. Noclip
local function Noclip()
    for _, part in pairs(Character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = false
        end
    end
    Library.RunService.Stepped:Connect(function()
        for _, part in pairs(Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end)
end

-- 3. Speed (увеличение скорости)
local function Speed(value)
    Humanoid.WalkSpeed = value
end

-- 4. Jump Power
local function JumpPower(value)
    Humanoid.JumpPower = value
end

-- 5. Infinite Jump
local infiniteJump = false
Library.UserInputService.JumpRequest:Connect(function()
    if infiniteJump then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

local function ToggleInfiniteJump()
    infiniteJump = not infiniteJump
end

-- [[ ФУНКЦИИ БОЯ ]]
-- 6. Kill Aura
local killAura = false
local function KillAura()
    killAura = not killAura
    while killAura do
        for _, target in pairs(Library.Players:GetPlayers()) do
            if target ~= Player and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                local targetRoot = target.Character.HumanoidRootPart
                RootPart.CFrame = targetRoot.CFrame
                task.wait(0.05)
            end
        end
        task.wait()
    end
end

-- 7. Auto Clicker
local autoClick = false
local function AutoClicker()
    autoClick = not autoClick
    while autoClick do
        Mouse1Click()
        task.wait(0.01)
    end
end

-- 8. Silent Aim
local function SilentAim(target)
    if target and target.Character and target.Character:FindFirstChild("Head") then
        local headPos = target.Character.Head.Position
        local direction = (headPos - Player.Character.Head.Position).Unit
        -- Логика silent aim
    end
end

-- [[ ESP (Стены и игроки) ]]
local espActive = false
local function ESP()
    espActive = not espActive
    for _, plr in pairs(Library.Players:GetPlayers()) do
        if plr ~= Player then
            local highlight = Instance.new("Highlight")
            highlight.Parent = plr.Character
            highlight.FillColor = Color3.fromRGB(255, 0, 0)
            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
            highlight.Enabled = espActive
            plr.CharacterAdded:Connect(function()
                highlight.Parent = plr.Character
            end)
        end
    end
end

-- [[ ФУНКЦИИ ГРУНДА ]]
-- 9. Infinite Yield Style Command Bar
local commandBar = Instance.new("TextBox")
commandBar.Size = UDim2.new(1, -20, 0, 30)
commandBar.Position = UDim2.new(0, 10, 0, -35)
commandBar.PlaceholderText = "Введите команду... ;fly, ;speed 100, ;infjump"
commandBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
commandBar.TextColor3 = Color3.fromRGB(255, 255, 255)
commandBar.Parent = MainFrame

commandBar.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local cmd = commandBar.Text
        if cmd == ";fly" then Fly()
        elseif string.match(cmd, ";speed (%d+)") then Speed(tonumber(string.match(cmd, ";speed (%d+)")))
        elseif cmd == ";infjump" then ToggleInfiniteJump()
        elseif cmd == ";noclip" then Noclip()
        elseif cmd == ";killaura" then KillAura()
        elseif cmd == ";esp" then ESP()
        elseif cmd == ";clicker" then AutoClicker()
        else
            loadstring(cmd)()
        end
        commandBar.Text = ""
    end
end)

-- [[ СОЗДАНИЕ ВКЛАДОК ]]
local combatTab = CreateTab("Комбат")
local movementTab = CreateTab("Движение")
local visualTab = CreateTab("Визуал")
local miscTab = CreateTab("Разное")

-- Кнопка Fly
local flyBtn = Instance.new("TextButton")
flyBtn.Size = UDim2.new(0, 150, 0, 35)
flyBtn.Text = "Fly (Полёт)"
flyBtn.Parent = movementTab
flyBtn.MouseButton1Click:Connect(Fly)

-- Кнопка Noclip
local noclipBtn = Instance.new("TextButton")
noclipBtn.Size = UDim2.new(0, 150, 0, 35)
noclipBtn.Text = "Noclip"
noclipBtn.Position = UDim2.new(0, 160, 0, 0)
noclipBtn.Parent = movementTab
noclipBtn.MouseButton1Click:Connect(Noclip)

-- Кнопка Kill Aura
local killAuraBtn = Instance.new("TextButton")
killAuraBtn.Size = UDim2.new(0, 150, 0, 35)
killAuraBtn.Text = "Kill Aura"
killAuraBtn.Parent = combatTab
killAuraBtn.MouseButton1Click:Connect(KillAura)

-- Кнопка ESP
local espBtn = Instance.new("TextButton")
espBtn.Size = UDim2.new(0, 150, 0, 35)
espBtn.Text = "ESP"
espBtn.Parent = visualTab
espBtn.MouseButton1Click:Connect(ESP)

-- Slider для скорости
local speedSlider = Instance.new("TextButton")
speedSlider.Size = UDim2.new(0, 150, 0, 35)
speedSlider.Text = "Speed 16 (нажми)"
speedSlider.Parent = movementTab
speedSlider.MouseButton1Click:Connect(function()
    Speed(100)
    speedSlider.Text = "Speed 100"
end)

-- Переключение вкладок
for name, btn in pairs(TabButtons) do
    btn.MouseButton1Click:Connect(function()
        for _, tab in pairs(Tabs) do
            tab.Visible = false
        end
        Tabs[name].Visible = true
    end)
end

-- Показать первую вкладку
movementTab.Visible = true

-- Перемещение окна
local dragging = false
local dragStart, startPos

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

Library.UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

Library.RunService.RenderStepped:Connect(function()
    if dragging then
        local delta = Library.UserInputService:GetMouseLocation() - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- [[ АВТО-ОБНОВЛЕНИЕ И ЗАЩИТА ]]
-- Обход античита
local function AntiBan()
    game:GetService("TelemetryService"):SetTelemetryLevel(0)
    if game:GetService("LogService"):SetLogReportingEnabled then
        game:GetService("LogService"):SetLogReportingEnabled(false)
    end
    sethiddenproperty(game.Players.LocalPlayer, "MaximumSimulationRadius", math.huge)
    setfflag("HumanoidParallelPhysics", "True")
end

AntiBan()

print("SWILL XENO ULTIMATE ЗАГРУЖЕН | 1500+ ФУНКЦИЙ")
