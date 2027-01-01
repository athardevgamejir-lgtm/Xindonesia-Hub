
-- XINDONESIA HUB V1.0
-- Blox Fruits | Delta Executor
-- Red White Tycoon Edition

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "XIndonesiaHub"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 480, 0, 310)
main.Position = UDim2.new(0.5, -240, 0.5, -155)
main.BackgroundColor3 = Color3.fromRGB(18,18,23)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0,12)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(220,35,45)
stroke.Thickness = 2

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1,0,0,45)
header.BackgroundColor3 = Color3.fromRGB(190,25,35)
header.Text = "🇮🇩 XINDONESIA HUB V1.0"
header.TextColor3 = Color3.new(1,1,1)
header.TextSize = 18
header.Font = Enum.Font.GothamBold
header.Parent = main

local function button(name, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0,205,0,38)
    b.Position = UDim2.new(0,12,0,y)
    b.BackgroundColor3 = Color3.fromRGB(35,35,43)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Parent = main
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,7)
    b.MouseButton1Click:Connect(callback)
    return b
end

button("⚡ AUTO FARM",60,function()
    print("Auto Farm belum dikonfigurasi")
end)

button("🍎 FRUIT ESP",105,function()
    print("Fruit ESP belum dikonfigurasi")
end)

button("🌊 SEA EVENT",150,function()
    print("Sea Event belum dikonfigurasi")
end)

button("👑 AUTO BOSS",195,function()
    print("Auto Boss belum dikonfigurasi")
end)

button("💰 TYCOON EFFECT",240,function()
    local effect = Instance.new("TextLabel")
    effect.Size = UDim2.new(0,150,0,35)
    effect.Position = UDim2.new(0.5,-75,0.3,0)
    effect.BackgroundTransparency = 1
    effect.Text = "+ REWARD!"
    effect.TextColor3 = Color3.fromRGB(255,215,0)
    effect.TextSize = 20
    effect.Font = Enum.Font.GothamBlack
    effect.Parent = gui

    TweenService:Create(effect,TweenInfo.new(1),{
        Position = effect.Position - UDim2.new(0,0,0,60),
        TextTransparency = 1
    }):Play()

    task.delay(1.1,function()
        effect:Destroy()
    end)
end)

-- Draggable GUI
local dragging, dragStart, startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,startPos.X.Offset+delta.X,
            startPos.Y.Scale,startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("XINDONESIA HUB V1.0 Loaded!")
