if _G.PraidSCHubLoaded then return end
_G.PraidSCHubLoaded = true

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

-- Создание ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PraidSC_Premium"
ScreenGui.ResetOnSpawn = false
pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

-- Функция Drag (Перетаскивание окон)
local function makeDraggable(gui)
    local dragging, dragInput, dragStart, startPos
    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = gui.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    gui.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- ====================================================================
-- ОКНО АВТОРИЗАЦИИ (ВХОД + ПОЛУЧЕНИЕ ПАРОЛЯ В ТГ)
-- ====================================================================
local AuthFrame = Instance.new("Frame")
AuthFrame.Size = UDim2.new(0, 340, 0, 210)
AuthFrame.Position = UDim2.new(0.5, -170, 0.4, -105)
AuthFrame.BackgroundColor3 = Color3.fromRGB(10, 14, 23)
AuthFrame.BorderSizePixel = 0
AuthFrame.Parent = ScreenGui
makeDraggable(AuthFrame)

Instance.new("UICorner", AuthFrame).CornerRadius = UDim.new(0, 12)
local AuthStroke = Instance.new("UIStroke", AuthFrame)
AuthStroke.Color = Color3.fromRGB(0, 162, 255)
AuthStroke.Thickness = 2

local AuthTitle = Instance.new("TextLabel", AuthFrame)
AuthTitle.Size = UDim2.new(1, 0, 0, 45)
AuthTitle.BackgroundTransparency = 1
AuthTitle.Text = "PraidSC | Авторизация"
AuthTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
AuthTitle.Font = Enum.Font.GothamBold
AuthTitle.TextSize = 18

local PasswordBox = Instance.new("TextBox", AuthFrame)
PasswordBox.Size = UDim2.new(0, 280, 0, 35)
PasswordBox.Position = UDim2.new(0.5, -140, 0.3, 5)
PasswordBox.BackgroundColor3 = Color3.fromRGB(18, 26, 41)
PasswordBox.Text = ""
PasswordBox.PlaceholderText = "Введи пароль сюда..."
PasswordBox.TextColor3 = Color3.fromRGB(255, 255, 255)
PasswordBox.Font = Enum.Font.Gotham
PasswordBox.TextSize = 14
Instance.new("UICorner", PasswordBox).CornerRadius = UDim.new(0, 6)

-- КНОПКА 1: Войти
local LoginBtn = Instance.new("TextButton", AuthFrame)
LoginBtn.Size = UDim2.new(0, 135, 0, 35)
LoginBtn.Position = UDim2.new(0.5, -140, 0.6, 10)
LoginBtn.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
LoginBtn.Text = "Войти"
LoginBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginBtn.Font = Enum.Font.GothamBold
LoginBtn.TextSize = 14
Instance.new("UICorner", LoginBtn).CornerRadius = UDim.new(0, 6)

-- КНОПКА 2: Получить пароль
local GetKeyBtn = Instance.new("TextButton", AuthFrame)
GetKeyBtn.Size = UDim2.new(0, 135, 0, 35)
GetKeyBtn.Position = UDim2.new(0.5, 5, 0.6, 10)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(0, 136, 204)
GetKeyBtn.Text = "Получить пароль"
GetKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GetKeyBtn.Font = Enum.Font.GothamBold
GetKeyBtn.TextSize = 13
Instance.new("UICorner", GetKeyBtn).CornerRadius = UDim.new(0, 6)

local InfoLabel = Instance.new("TextLabel", AuthFrame)
InfoLabel.Size = UDim2.new(1, 0, 0, 25)
InfoLabel.Position = UDim2.new(0, 0, 0.85, 0)
InfoLabel.BackgroundTransparency = 1
InfoLabel.Text = "Пароль находится в нашем Telegram канале"
InfoLabel.TextColor3 = Color3.fromRGB(120, 130, 150)
InfoLabel.Font = Enum.Font.Gotham
InfoLabel.TextSize = 11

-- Ссылка ТГ для первой кнопки
GetKeyBtn.MouseButton1Click:Connect(function()
    setclipboard("https://t.me/praidscript")
    local hint = Instance.new("Hint", workspace)
    hint.Text = "Ссылка на Telegram скопирована! Открой ТГ и узнай пароль."
    task.wait(3.5)
    hint:Destroy()
end)

-- ====================================================================
-- ГЛАВНЫЙ ИНТЕРФЕЙС И ФУНКЦИИ ХАБА
-- ====================================================================
local MainFrame = Instance.new("Frame")
local ToggleButton = Instance.new("ImageButton")

local function BuildMainHub()
    -- Плавающая круглая кнопка меню
    ToggleButton.Size = UDim2.new(0, 65, 0, 65)
    ToggleButton.Position = UDim2.new(0.05, 0, 0.2, 0)
    ToggleButton.BackgroundColor3 = Color3.fromRGB(10, 14, 23)
    ToggleButton.Image = "rbxassetid://13401548074" 
    ToggleButton.Parent = ScreenGui
    makeDraggable(ToggleButton)
    Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(1, 0)
    local tStroke = Instance.new("UIStroke", ToggleButton)
    tStroke.Color = Color3.fromRGB(0, 162, 255)
    tStroke.Thickness = 2

    -- Главная панель хаба
    MainFrame.Size = UDim2.new(0, 440, 0, 300)
    MainFrame.Position = UDim2.new(0.5, -220, 0.5, -150)
    MainFrame.BackgroundColor3 = Color3.fromRGB(8, 10, 15)
    MainFrame.Visible = false
    MainFrame.Parent = ScreenGui
    makeDraggable(MainFrame)
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
    local mStroke = Instance.new("UIStroke", MainFrame)
    mStroke.Color = Color3.fromRGB(0, 162, 255)
    mStroke.Thickness = 1.5

    -- Сайдбар категорий
    local Sidebar = Instance.new("Frame", MainFrame)
    Sidebar.Size = UDim2.new(0, 120, 1, 0)
    Sidebar.BackgroundColor3 = Color3.fromRGB(12, 15, 23)
    Sidebar.BorderSizePixel = 0
    Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

    -- Контейнер для страниц
    local Container = Instance.new("Frame", MainFrame)
    Container.Size = UDim2.new(1, -130, 1, -10)
    Container.Position = UDim2.new(0, 125, 0, 5)
    Container.BackgroundTransparency = 1

    local tabs = {}

    local function createTab(name)
        local page = Instance.new("ScrollingFrame", Container)
        page.Size = UDim2.new(1, 0, 1, 0)
        page.BackgroundTransparency = 1
        page.Visible = false
        page.CanvasSize = UDim2.new(0, 0, 0, 400)
        page.ScrollBarThickness = 2
        Instance.new("UIListLayout", page).Padding = UDim.new(0, 6)

        local tBtn = Instance.new("TextButton", Sidebar)
        tBtn.Size = UDim2.new(1, -10, 0, 35)
        tBtn.Position = UDim2.new(0, 5, 0, #tabs * 40 + 10)
        tBtn.BackgroundColor3 = Color3.fromRGB(20, 25, 38)
        tBtn.Text = name
        tBtn.TextColor3 = Color3.fromRGB(150, 160, 180)
        tBtn.Font = Enum.Font.GothamBold
        tBtn.TextSize = 12
        Instance.new("UICorner", tBtn).CornerRadius = UDim.new(0, 5)

        tBtn.MouseButton1Click:Connect(function()
            for _, t in pairs(tabs) do
                t.page.Visible = false
                t.btn.BackgroundColor3 = Color3.fromRGB(20, 25, 38)
                t.btn.TextColor3 = Color3.fromRGB(150, 160, 180)
            end
            page.Visible = true
            tBtn.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
            tBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end)

        table.insert(tabs, {page = page, btn = tBtn})
        if #tabs == 1 then
            page.Visible = true
            tBtn.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
            tBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
        return page
    end

    local function addToggle(page, name, callback)
        local active = false
        local btn = Instance.new("TextButton", page)
        btn.Size = UDim2.new(1, -5, 0, 35)
        btn.BackgroundColor3 = Color3.fromRGB(18, 22, 33)
        btn.Text = "  " .. name .. ": OFF"
        btn.TextColor3 = Color3.fromRGB(240, 70, 70)
        btn.Font = Enum.Font.GothamMedium
        btn.TextSize = 12
        btn.TextXAlignment = Enum.TextXAlignment.Left
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

        btn.MouseButton1Click:Connect(function()
            active = not active
            btn.Text = "  " .. name .. (active and ": ON" or ": OFF")
            btn.TextColor3 = active and Color3.fromRGB(70, 240, 70) or Color3.fromRGB(240, 70, 70)
            btn.BackgroundColor3 = active and Color3.fromRGB(22, 36, 25) or Color3.fromRGB(18, 22, 33)
            task.spawn(callback, active)
        end)
    end

    local function addButton(page, name, callback)
        local btn = Instance.new("TextButton", page)
        btn.Size = UDim2.new(1, -5, 0, 35)
        btn.BackgroundColor3 = Color3.fromRGB(0, 110, 255)
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 12
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
        btn.MouseButton1Click:Connect(callback)
    end

    -- Категории хаба
    local MainTab = createTab("Главная")
    local TeleportTab = createTab("Телепорты")
    local PlayerTab = createTab("Игрок")
    local Misctab = createTab("Разное")

    -- --- ВКЛАДКА: ГЛАВНАЯ ---
    addToggle(MainTab, "⚡ Ультра Авто-Качалка", function(state)
        _G.UltraFarm = state
        while _G.UltraFarm do
            local char = LocalPlayer.Character
            if char then
                local tool = char:FindFirstChildOfClass("Tool") or LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
                if tool then
                    tool.Parent = char
                    tool:Activate()
                end
            end
            task.wait(0.001)
        end
    end)

    addToggle(MainTab, "⚔️ Kill Aura (Убить сервер)", function(state)
        _G.KAura = state
        while _G.KAura do
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if myRoot then
                        local oldCF = myRoot.CFrame
                        myRoot.CFrame = p.Character.HumanoidRootPart.CFrame
                        task.wait(0.02)
                        myRoot.CFrame = oldCF
                    end
                end
            end
            task.wait(0.3)
        end
    end)

    addToggle(MainTab, "📦 Сбор всех подарков", function(state)
        _G.CollectGifts = state
        while _G.CollectGifts do
            pcall(function()
                for _, gift in pairs(workspace:GetChildren()) do
                    if string.match(gift.Name:lower(), "gift") or string.match(gift.Name:lower(), "box") then
                        LocalPlayer.Character.HumanoidRootPart.CFrame = gift.CFrame
                        task.wait(0.2)
                    end
                end
            end)
            task.wait(5)
        end
    end)

    -- --- ВКЛАДКА: ТЕЛЕПОРТЫ ---
    addButton(TeleportTab, "🌀 Тэп к Самому Сильному игроку", function()
        local maxStrength = -1
        local targetChar = nil
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local leaderstats = p:FindFirstChild("leaderstats")
                local strength = leaderstats and (leaderstats:FindFirstChild("Strength") or leaderstats:FindFirstChild("Сила"))
                if strength and strength.Value > maxStrength then
                    maxStrength = strength.Value
                    targetChar = p.Character
                end
            end
        end
        if targetChar then
            LocalPlayer.Character.HumanoidRootPart.CFrame = targetChar.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
        end
    end)

    addButton(TeleportTab, "📍 Тэп на Безопасную Зону (Spawn)", function()
        local spawn = workspace:FindFirstChildOfClass("SpawnLocation")
        if spawn then
            LocalPlayer.Character.HumanoidRootPart.CFrame = spawn.CFrame + Vector3.new(0, 3, 0)
        end
    end)

    local dropdownFrame = Instance.new("Frame", TeleportTab)
    dropdownFrame.Size = UDim2.new(1, -5, 0, 100)
    dropdownFrame.BackgroundTransparency = 1
    
    local dScroll = Instance.new("ScrollingFrame", dropdownFrame)
    dScroll.Size = UDim2.new(1, 0, 1, 0)
    dScroll.BackgroundTransparency = 0.9
    dScroll.CanvasSize = UDim2.new(0, 0, 0, 300)
    Instance.new("UIListLayout", dScroll)

    local function updateTPList()
        dScroll:ClearAllChildren()
        Instance.new("UIListLayout", dScroll)
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                local pBtn = Instance.new("TextButton", dScroll)
                pBtn.Size = UDim2.new(1, 0, 0, 25)
                pBtn.BackgroundColor3 = Color3.fromRGB(25, 30, 45)
                pBtn.Text = "Тэп к: " .. p.Name
                pBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                pBtn.Font = Enum.Font.Gotham
                pBtn.TextSize = 11
                pBtn.MouseButton1Click:Connect(function()
                    if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        LocalPlayer.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame
                    end
                end)
            end
        end
    end
    addButton(TeleportTab, "🔄 Обновить Список Игроков", updateTPList)
    updateTPList()

    -- --- ВКЛАДКА: ИГРОК ---
    addToggle(PlayerTab, "👟 Скорость Бега (x100)", function(state)
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = state and 120 or 16
        end
    end)

    addToggle(PlayerTab, "🦘 Высокий Прыжок", function(state)
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.JumpPower = state and 150 or 50
        end
    end)

    addToggle(PlayerTab, "☁️ Бесконечный Прыжок", function(state)
        _G.InfJ = state
        UserInputService.JumpRequest:Connect(function()
            if _G.InfJ and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid:ChangeState("Jumping")
            end
        end)
    end)

    -- --- ВКЛАДКА: РАЗНОЕ ---
    addToggle(Misctab, "🎭 Spam Tool Lite (Лаггер Сервера)", function(state)
        _G.SpamT = state
        while _G.SpamT do
            local bp = LocalPlayer:FindFirstChild("Backpack")
            local char = LocalPlayer.Character
            if bp and char then
                for _, t in pairs(bp:GetChildren()) do
                    if t:IsA("Tool") then
                        t.Parent = char
                        t:Activate()
                        t.Parent = bp
                    end
                end
            end
            task.wait(0.01)
        end
    end)

    addButton(Misctab, "🚀 Очистить лаги игры (FPS Boost)", function()
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("Texture") or obj:IsA("Decal") then
                obj:Destroy()
            end
        end
    end)

    local TgBtn = Instance.new("TextButton", Misctab)
    TgBtn.Size = UDim2.new(1, -5, 0, 40)
    TgBtn.BackgroundColor3 = Color3.fromRGB(0, 136, 204)
    TgBtn.Text = "✈️ Наш Telegram Канал: PraidScript"
    TgBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    TgBtn.Font = Enum.Font.GothamBold
    TgBtn.TextSize = 12
    Instance.new("UICorner", TgBtn).CornerRadius = UDim.new(0, 5)

    TgBtn.MouseButton1Click:Connect(function()
        setclipboard("https://t.me/praidscript")
        local hint = Instance.new("Hint", workspace)
        hint.Text = "Ссылка скопирована! Открой Телеграм."
        task.wait(2)
        hint:Destroy()
    end)

    ToggleButton.MouseButton1Click:Connect(function()
        MainFrame.Visible = not MainFrame.Visible
    end)
end

-- Проверка пароля на кнопке «Войти»
LoginBtn.MouseButton1Click:Connect(function()
    if PasswordBox.Text == "vadereybystit0" then
        AuthFrame:Destroy()
        BuildMainHub()
    else
        PasswordBox.Text = ""
        PasswordBox.PlaceholderText = "НЕВЕРНЫЙ ПАРОЛЬ!"
    end
end)
