-- ADOPTME HUNTER v3 - Roblox Studio LocalScript prototype
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.
-- IMPORTANT: Inventory entries below are SAMPLE DATA only. This does not read other players' private inventories.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

local SAMPLE_PETS = {
    {name = "Giant Panda", value = 0.69},
    {name = "FR Parrot", value = 0.62},
    {name = "R Crow", value = 0.56},
    {name = "M Siamese Cat", value = 0.46},
    {name = "NFR Strawberry Shortcake Bat Dragon", value = 0.41},
    {name = "N Fairy Bat Dragon", value = 0.29},
    {name = "NFR Vampire Dragon", value = 0.18},
    {name = "FR Arctic Reindeer", value = 0.17},
}

local function round(n)
    return math.floor(n * 100 + 0.5) / 100
end

local totalValue = 0
for _, pet in ipairs(SAMPLE_PETS) do
    totalValue += pet.value
end

totalValue = round(totalValue)

local gui = Instance.new("ScreenGui")
gui.Name = "AdoptMeHunterV3"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(390, 470)
main.Position = UDim2.new(0.5, -195, 0.5, -235)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
main.BorderSizePixel = 0
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(67, 100, 57)
stroke.Thickness = 1
stroke.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 54)
header.BackgroundColor3 = Color3.fromRGB(23, 23, 27)
header.BorderSizePixel = 0
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(16, 0)
title.Size = UDim2.new(1, -70, 1, 0)
title.Font = Enum.Font.GothamBold
title.Text = "ADOPTME HUNTER v3"
title.TextColor3 = Color3.fromRGB(245, 245, 245)
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 30)
close.Position = UDim2.new(1, -44, 0, 12)
close.BackgroundColor3 = Color3.fromRGB(55, 55, 61)
close.Text = "×"
close.TextColor3 = Color3.new(1, 1, 1)
close.TextSize = 22
close.Font = Enum.Font.Gotham
close.Parent = header
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

local profile = Instance.new("Frame")
profile.Position = UDim2.fromOffset(14, 66)
profile.Size = UDim2.new(1, -28, 0, 106)
profile.BackgroundColor3 = Color3.fromRGB(25, 25, 29)
profile.BorderSizePixel = 0
profile.Parent = main
Instance.new("UICorner", profile).CornerRadius = UDim.new(0, 8)

local username = Instance.new("TextLabel")
username.BackgroundTransparency = 1
username.Position = UDim2.fromOffset(14, 12)
username.Size = UDim2.new(1, -28, 0, 24)
username.Font = Enum.Font.GothamBold
username.Text = player.DisplayName .. "  (sample profile)"
username.TextColor3 = Color3.fromRGB(245, 245, 245)
username.TextSize = 15
username.TextXAlignment = Enum.TextXAlignment.Left
username.Parent = profile

local handle = Instance.new("TextLabel")
handle.BackgroundTransparency = 1
handle.Position = UDim2.fromOffset(14, 37)
handle.Size = UDim2.new(1, -28, 0, 19)
handle.Font = Enum.Font.Gotham
handle.Text = "@" .. player.Name
handle.TextColor3 = Color3.fromRGB(160, 160, 166)
handle.TextSize = 12
handle.TextXAlignment = Enum.TextXAlignment.Left
handle.Parent = profile

local totalLabel = Instance.new("TextLabel")
totalLabel.BackgroundTransparency = 1
totalLabel.Position = UDim2.fromOffset(14, 65)
totalLabel.Size = UDim2.new(1, -28, 0, 25)
totalLabel.Font = Enum.Font.GothamBold
totalLabel.Text = "SAMPLE TOTAL VALUE: " .. string.format("%.2f", totalValue)
totalLabel.TextColor3 = Color3.fromRGB(105, 235, 76)
totalLabel.TextSize = 16
totalLabel.TextXAlignment = Enum.TextXAlignment.Left
totalLabel.Parent = profile

local section = Instance.new("TextLabel")
section.BackgroundTransparency = 1
section.Position = UDim2.fromOffset(16, 181)
section.Size = UDim2.new(1, -32, 0, 25)
section.Font = Enum.Font.GothamBold
section.Text = "PET INVENTORY  •  SAMPLE DATA"
section.TextColor3 = Color3.fromRGB(220, 220, 225)
section.TextSize = 12
section.TextXAlignment = Enum.TextXAlignment.Left
section.Parent = main

local list = Instance.new("ScrollingFrame")
list.Position = UDim2.fromOffset(14, 210)
list.Size = UDim2.new(1, -28, 0, 190)
list.BackgroundColor3 = Color3.fromRGB(20, 20, 23)
list.BorderSizePixel = 0
list.ScrollBarThickness = 5
list.CanvasSize = UDim2.new(0, 0, 0, #SAMPLE_PETS * 39)
list.Parent = main
Instance.new("UICorner", list).CornerRadius = UDim.new(0, 8)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 7)
padding.PaddingLeft = UDim.new(0, 7)
padding.PaddingRight = UDim.new(0, 7)
padding.Parent = list

for index, pet in ipairs(SAMPLE_PETS) do
    local row = Instance.new("Frame")
    row.LayoutOrder = index
    row.Size = UDim2.new(1, -4, 0, 32)
    row.BackgroundColor3 = Color3.fromRGB(34, 34, 38)
    row.BorderSizePixel = 0
    row.Parent = list
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 5)

    local petName = Instance.new("TextLabel")
    petName.BackgroundTransparency = 1
    petName.Position = UDim2.fromOffset(9, 0)
    petName.Size = UDim2.new(1, -75, 1, 0)
    petName.Font = Enum.Font.Gotham
    petName.Text = pet.name
    petName.TextColor3 = Color3.fromRGB(240, 240, 240)
    petName.TextSize = 12
    petName.TextXAlignment = Enum.TextXAlignment.Left
    petName.TextTruncate = Enum.TextTruncate.AtEnd
    petName.Parent = row

    local petValue = Instance.new("TextLabel")
    petValue.BackgroundTransparency = 1
    petValue.Position = UDim2.new(1, -66, 0, 0)
    petValue.Size = UDim2.fromOffset(57, 32)
    petValue.Font = Enum.Font.GothamBold
    petValue.Text = string.format("%.2f", pet.value)
    petValue.TextColor3 = Color3.fromRGB(105, 235, 76)
    petValue.TextSize = 12
    petValue.TextXAlignment = Enum.TextXAlignment.Right
    petValue.Parent = row
end

local note = Instance.new("TextLabel")
note.BackgroundTransparency = 1
note.Position = UDim2.fromOffset(16, 408)
note.Size = UDim2.new(1, -32, 0, 43)
note.Font = Enum.Font.Gotham
note.Text = "Demo only: values and pets are examples, not another player's live inventory."
note.TextColor3 = Color3.fromRGB(165, 165, 172)
note.TextSize = 10
note.TextWrapped = true
note.TextXAlignment = Enum.TextXAlignment.Left
note.Parent = main

-- Drag the panel by its header.
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)
