
--========================================
-- DONNE HUB VIP V4
-- NO KEY | MOBILE EDITION
--========================================

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local pg = player:WaitForChild("PlayerGui")

if pg:FindFirstChild("DONNE_V4") then
    pg.DONNE_V4:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "DONNE_V4"
gui.ResetOnSpawn = false
gui.Enabled = true
gui.DisplayOrder = 999999
gui.IgnoreGuiInset = true
gui.Parent = pg

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(350,390)
main.Position = UDim2.new(.5,-175,.5,-195)
main.BackgroundColor3 = Color3.fromRGB(15,18,25)
main.Parent = gui

Instance.new("UICorner",main).CornerRadius =
    UDim.new(0,14)

local border = Instance.new("UIStroke",main)
border.Color = Color3.fromRGB(0,255,170)
border.Thickness = 1.5

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-50,0,48)
title.Position = UDim2.fromOffset(12,0)
title.BackgroundTransparency = 1
title.Text = "DONNE HUB VIP"
title.TextColor3 = Color3.fromRGB(0,255,170)
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32,32)
close.Position = UDim2.new(1,-40,0,8)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(170,40,55)
close.Parent = main

local side = Instance.new("Frame")
side.Size = UDim2.new(0,105,1,-65)
side.Position = UDim2.fromOffset(8,55)
side.BackgroundColor3 = Color3.fromRGB(24,29,38)
side.Parent = main

Instance.new("UICorner",side).CornerRadius =
    UDim.new(0,8)

local content = Instance.new("Frame")
content.Size = UDim2.new(1,-125,1,-65)
content.Position = UDim2.fromOffset(118,55)
content.BackgroundTransparency = 1
content.Parent = main

local function label(text,y)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1,0,0,35)
    l.Position = UDim2.fromOffset(0,y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.fromRGB(0,255,170)
    l.Font = Enum.Font.GothamBold
    l.TextSize = 14
    l.Parent = content
    return l
end

local function button(text,y,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-8,0,38)
    b.Position = UDim2.fromOffset(4,y)
    b.BackgroundColor3 = Color3.fromRGB(35,44,53)
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 12
    b.Font = Enum.Font.GothamBold
    b.Parent = content

    Instance.new("UICorner",b).CornerRadius =
        UDim.new(0,7)

    b.MouseButton1Click:Connect(callback)
    return b
end

local function clear()
    for _,v in ipairs(content:GetChildren()) do
        v:Destroy()
    end
end

local oldQuality = Enum.QualityLevel.Automatic
local oldShadows = Lighting.GlobalShadows
local low = false

pcall(function()
    oldQuality = settings().Rendering.QualityLevel
end)

local function show(tab)

local function show(tab) 
    clear()
    label(tab,0)

    if tab == "MAIN" then
        label("Welcome to DONNE HUB!",45)
        label("Player: "..player.Name,85)
        label("User ID: "..player.UserId,120)

    elseif tab == "SETTINGS" then
        local b

        b = button("LOW GRAPHICS: OFF",45,function()
            low = not low
            Lighting.GlobalShadows = not low
            settings().Rendering.QualityLevel =
                low and Enum.QualityLevel.Level01 or oldQuality

            b.Text = low and
                "LOW GRAPHICS: ON" or
                "LOW GRAPHICS: OFF"
        end)

        button("RESTORE GRAPHICS",95,function()
            low = false
            Lighting.GlobalShadows = oldShadows
            settings().Rendering.QualityLevel = oldQuality
            b.Text = "LOW GRAPHICS: OFF"
        end)

    elseif tab == "FARM" then
        label("Farm module not installed.",50)

    elseif tab == "COMBAT" then
        label("Combat module not installed.",50)

    elseif tab == "BOSS" then
        label("Boss information module.",50)

    elseif tab == "FRUIT" then
        label("Fruit information module.",50)

    elseif tab == "SEA" then
        label("Sea information module.",50)

    elseif tab == "TELEPORT" then
        label("Teleport module not installed.",50)

    elseif tab == "VISUAL" then
        label("Visual module not installed.",50)
    end
end

local tabs = {
    "MAIN","FARM","COMBAT","BOSS",
    "FRUIT","SEA","TELEPORT","VISUAL","SETTINGS"
}

for i,name in ipairs(tabs) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-8,0,32)
    b.Position = UDim2.fromOffset(4,(i-1)*36+5)
    b.BackgroundColor3 = Color3.fromRGB(35,44,53)
    b.Text = name
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 11
    b.Font = Enum.Font.GothamBold
    b.Parent = side

    Instance.new("UICorner",b).CornerRadius =
        UDim.new(0,6)

    b.MouseButton1Click:Connect(function()
        show(name)
    end)
end

-- MOBILE DRAG
local dragging = false
local startInput
local startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        startInput = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position-startInput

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

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

show("MAIN")

print("DONNE HUB VIP V4 LOADED")
