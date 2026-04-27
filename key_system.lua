local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Player = Players.LocalPlayer

local DB_BASE_URL = "https://xmessagess-default-rtdb.europe-west1.firebasedatabase.app/keys/"
local SCRIPT_URL = ""

local guiParent = pcall(function() return CoreGui.Name end) and CoreGui or Player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PremiumLoaderV4"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = guiParent

-- === ГЛАВНОЕ ОКНО (ВХОД) ===
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 320, 0, 190)
Main.Position = UDim2.new(0.5, -160, 0.5, -95)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true -- Окно входа двигать МОЖНО
Main.ClipsDescendants = true
Main.Parent = ScreenGui

Main.Size = UDim2.new(0, 0, 0, 0)
TweenService:Create(Main, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.new(0, 320, 0, 190)}):Play()

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(80, 80, 255)
MainStroke.Thickness = 2
MainStroke.Transparency = 0.3

local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "⚡ PREMIUM ACCESS"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 18

local Line = Instance.new("Frame", Main)
Line.Size = UDim2.new(0.9, 0, 0, 1)
Line.Position = UDim2.new(0.05, 0, 0, 40)
Line.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
Line.BorderSizePixel = 0

local Box = Instance.new("TextBox", Main)
Box.Size = UDim2.new(0.85, 0, 0, 45)
Box.Position = UDim2.new(0.075, 0, 0.35, 0)
Box.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Box.PlaceholderText = "Вставь лицензионный ключ..."
Box.Text = ""
Box.TextColor3 = Color3.fromRGB(255, 255, 255)
Box.Font = Enum.Font.GothamMedium
Box.TextSize = 14
Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 8)
local BoxStroke = Instance.new("UIStroke", Box)
BoxStroke.Color = Color3.fromRGB(100, 100, 100)
BoxStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local Btn = Instance.new("TextButton", Main)
Btn.Size = UDim2.new(0.85, 0, 0, 45)
Btn.Position = UDim2.new(0.075, 0, 0.65, 0)
Btn.BackgroundColor3 = Color3.fromRGB(40, 80, 255)
Btn.Text = "АВТОРИЗАЦИЯ"
Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
Btn.Font = Enum.Font.GothamBold
Btn.TextSize = 16
Btn.AutoButtonColor = false
Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)

local BtnGradient = Instance.new("UIGradient", Btn)
BtnGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 80, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 40, 180))
}

Btn.MouseEnter:Connect(function()
    TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 100, 255)}):Play()
end)
Btn.MouseLeave:Connect(function()
    TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40, 80, 255)}):Play()
end)


local function createCompactTimer(expiry)
    TweenService:Create(Main, TweenInfo.new(0.4), {Size = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1}):Play()
    task.wait(0.4)
    Main:Destroy()

    local TFrame = Instance.new("Frame", ScreenGui)
    TFrame.Size = UDim2.new(0, 150, 0, 35)
    TFrame.Position = UDim2.new(1, 200, 0, 15) -- За экраном
    TFrame.AnchorPoint = Vector2.new(1, 0)
    TFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
    
    -- ОТКЛЮЧЕНО ПЕРЕТАСКИВАНИЕ
    TFrame.Active = false 
    TFrame.Draggable = false 
    
    Instance.new("UICorner", TFrame).CornerRadius = UDim.new(0, 8)
    local TStroke = Instance.new("UIStroke", TFrame)
    TStroke.Color = Color3.fromRGB(0, 255, 128)
    TStroke.Thickness = 1.5
    
    -- Плавный выезд
    TweenService:Create(TFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(1, -15, 0, 15)}):Play()

    local TimeLbl = Instance.new("TextLabel", TFrame)
    TimeLbl.Size = UDim2.new(1, 0, 1, 0)
    TimeLbl.BackgroundTransparency = 1
    TimeLbl.TextColor3 = Color3.fromRGB(0, 255, 128)
    TimeLbl.Font = Enum.Font.GothamBold
    TimeLbl.TextSize = 14

    task.spawn(function()
        while task.wait(1) do
            local left = math.floor(expiry - os.time())
            if left <= 0 then Player:Kick("\n[TIME OUT]\nПодписка истекла!") break end
            
            local d = math.floor(left / 86400)
            local h = math.floor((left % 86400) / 3600)
            local m = math.floor((left % 3600) / 60)
            local s = left % 60
            
            -- Формат: 0д | 00:00:00 (Оставил секунды, чтобы было видно, что таймер не завис)
            TimeLbl.Text = string.format("%dд | %02d:%02d:%02d", d, h, m, s)
        end
    end)
end


local function startAntiDelete(key)
    task.spawn(function()
        while task.wait(15) do
            local s, r = pcall(function() return game:HttpGet(DB_BASE_URL .. key .. ".json") end)
            if not s or r == "null" then
                Player:Kick("\n[SECURITY]\nВаш ключ был аннулирован.")
                break
            end
        end
    end)
end


Btn.MouseButton1Click:Connect(function()
    local key = Box.Text:gsub("%s+", "")
    if key == "" then return end
    
    Btn.Text = "ПРОВЕРКА..."
    
    local success, response = pcall(function()
        return game:HttpGet(DB_BASE_URL .. key .. ".json")
    end)
    
    if success and response ~= "null" then
        local data = HttpService:JSONDecode(response)
        local expiry = tonumber(data.expiry) / 1000
        
        if expiry > os.time() then
            Btn.Text = "УСПЕШНО!"
            Btn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
            task.wait(0.5)
            
            createCompactTimer(expiry)
            startAntiDelete(key)
            
            pcall(function()
                loadstring(game:HttpGet(SCRIPT_URL))()
            end)
        else
            Btn.Text = "КЛЮЧ ИСТЕК!"
            Btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
            task.wait(2)
            Btn.Text = "АВТОРИЗАЦИЯ"
            Btn.BackgroundColor3 = Color3.fromRGB(40, 80, 255)
        end
    else
        Btn.Text = "НЕВЕРНЫЙ КЛЮЧ"
        Btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        task.wait(2)
        Btn.Text = "АВТОРИЗАЦИЯ"
        Btn.BackgroundColor3 = Color3.fromRGB(40, 80, 255)
    end
end)
