
-- AdoptMe Hunter
-- Original floating GUI prototype

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "AdoptMeHunter"
gui.ResetOnSpawn = false

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(430, 310)
main.Position = UDim2.new(0.5, -215, 0.5, -155)
main.BackgroundColor3 = Color3.fromRGB(15, 16, 20)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "ADOPTME HUNTER"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.TextSize = 21
title.Font = Enum.Font.GothamBold
title.Parent = main

local status = Instance.new("TextLabel")
status.Position = UDim2.fromOffset(20, 65)
status.Size = UDim2.new(1, -40, 0, 30)
status.BackgroundTransparency = 1
status.Text = "Status: Ready"
status.TextColor3 = Color3.fromRGB(60,210,130)
status.TextSize = 14
status.Parent = main

local function makeButton(text, y, color)
    local button = Instance.new("TextButton")
    button.Position = UDim2.fromOffset(20, y)
    button.Size = UDim2.new(1, -40, 0, 42)
    button.BackgroundColor3 = color
    button.Text = text
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = main

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = button

    return button
end

local find = makeButton(
    "FIND RICH SERVER", 110,
    Color3.fromRGB(35,110,190)
)

local stop = makeButton(
    "STOP LOOKING", 165,
    Color3.fromRGB(120,40,50)
)

local close = makeButton(
    "CLOSE MENU", 220,
    Color3.fromRGB(45,48,58)
)

find.MouseButton1Click:Connect(function()
    status.Text = "Status: Ready for server discovery"
end)

stop.MouseButton1Click:Connect(function()
    status.Text = "Status: Stopped"
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

gui.Parent = player:WaitForChild("PlayerGui")
