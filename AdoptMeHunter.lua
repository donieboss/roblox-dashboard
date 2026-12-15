
-- AdoptMe Hunter v2
-- Floating GUI prototype

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "AdoptMeHunter"
gui.ResetOnSpawn = false

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(420, 300)
main.Position = UDim2.new(0.5, -210, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(15, 16, 21)
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "ADOPTME HUNTER v2"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 19
title.Parent = main

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(15, 55)
status.Size = UDim2.new(1, -30, 0, 30)
status.BackgroundTransparency = 1
status.Text = "Status: Ready"
status.TextColor3 = Color3.fromRGB(60,210,130)
status.Parent = main

local function createButton(name, y, color)
    local b = Instance.new("TextButton")
    b.Position = UDim2.fromOffset(15, y)
    b.Size = UDim2.new(1, -30, 0, 40)
    b.BackgroundColor3 = color
    b.Text = name
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.Parent = main
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,8)
    return b
end

local find = createButton(
    "FIND SERVER", 110,
    Color3.fromRGB(35,110,190)
)

local stop = createButton(
    "STOP LOOKING", 160,
    Color3.fromRGB(120,40,50)
)

local close = createButton(
    "CLOSE MENU", 210,
    Color3.fromRGB(45,48,58)
)

find.MouseButton1Click:Connect(function()
    status.Text = "Waiting for server data source..."
end)

stop.MouseButton1Click:Connect(function()
    status.Text = "Stopped"
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

gui.Parent = player:WaitForChild("PlayerGui")
