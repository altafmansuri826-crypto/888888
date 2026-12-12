-- JISHA HUB | Dark Edition
-- Roblox Studio starter for YOUR OWN Roblox experience.
-- Put this LocalScript in StarterPlayer > StarterPlayerScripts.
-- It creates the UI and sends requests to server-side handlers.
-- You must implement/validate each minigame and purchase on the server.
-- This is not an executor script and will not automate Escape Tsunami for Brainrots.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create these RemoteEvents in ReplicatedStorage for your own game:
-- JishaHubAction (RemoteEvent)
-- JishaHubPurchase (RemoteEvent)
local actionEvent = ReplicatedStorage:FindFirstChild("JishaHubAction")
local purchaseEvent = ReplicatedStorage:FindFirstChild("JishaHubPurchase")

local DARK = Color3.fromRGB(15, 16, 24)
local PANEL = Color3.fromRGB(25, 27, 39)
local PANEL2 = Color3.fromRGB(35, 37, 53)
local PURPLE = Color3.fromRGB(145, 85, 255)
local WHITE = Color3.fromRGB(245, 245, 250)
local MUTED = Color3.fromRGB(165, 168, 185)
local GREEN = Color3.fromRGB(65, 210, 140)

local gui = Instance.new("ScreenGui")
gui.Name = "JishaHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(340, 480)
main.Position = UDim2.new(0.5, -170, 0.5, -240)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke")
stroke.Color = PURPLE
stroke.Thickness = 1.5
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -52, 0, 42)
title.Position = UDim2.fromOffset(14, 6)
title.BackgroundTransparency = 1
title.Text = "JISHA HUB"
title.TextColor3 = WHITE
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -28, 0, 22)
subtitle.Position = UDim2.fromOffset(14, 43)
subtitle.BackgroundTransparency = 1
subtitle.Text = "DARK EDITION  •  STUDIO STARTER"
subtitle.TextColor3 = PURPLE
subtitle.TextSize = 10
subtitle.Font = Enum.Font.GothamBold
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -40, 0, 10)
close.BackgroundColor3 = PANEL2
close.Text = "×"
close.TextColor3 = WHITE
close.TextSize = 22
close.Font = Enum.Font.GothamBold
close.Parent = main
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)
close.Activated:Connect(function() gui.Enabled = false end)

local body = Instance.new("ScrollingFrame")
body.Position = UDim2.fromOffset(12, 76)
body.Size = UDim2.new(1, -24, 1, -88)
body.BackgroundTransparency = 1
body.BorderSizePixel = 0
body.ScrollBarThickness = 4
body.ScrollBarImageColor3 = PURPLE
body.CanvasSize = UDim2.new()
body.AutomaticCanvasSize = Enum.AutomaticSize.Y
body.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = body

local function section(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -4, 0, 24)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = MUTED
    label.TextSize = 12
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = body
    return label
end

local function button(text, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -4, 0, 36)
    b.BackgroundColor3 = PANEL
    b.Text = text
    b.TextColor3 = WHITE
    b.TextSize = 13
    b.Font = Enum.Font.GothamMedium
    b.AutoButtonColor = true
    b.Parent = body
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    local s = Instance.new("UIStroke")
    s.Color = PANEL2
    s.Thickness = 1
    s.Parent = b
    b.Activated:Connect(callback)
    return b
end

local function sendAction(action, value)
    if actionEvent and actionEvent:IsA("RemoteEvent") then
        actionEvent:FireServer(action, value)
    else
        warn("JISHA HUB: Add a RemoteEvent named JishaHubAction in ReplicatedStorage.")
    end
end

section("MINIGAMES  •  YOUR GAME ONLY")
local games = {
    "Candy Bomb",
    "Popcorn Burst",
    "Four in a Row",
    "Hot Potato",
    "Bat Battle",
    "Battleship",
    "Football Draft",
}
for _, gameName in ipairs(games) do
    button("▶  " .. gameName, function()
        sendAction("OpenMinigame", gameName)
    end)
end

section("AUTO-PLAY OPTIONS")
local autoPlay = false
local autoButton = button("Auto Play: OFF", function() end)
autoButton.Activated:Connect(function()
    autoPlay = not autoPlay
    autoButton.Text = "Auto Play: " .. (autoPlay and "ON" or "OFF")
    autoButton.BackgroundColor3 = autoPlay and Color3.fromRGB(34, 65, 56) or PANEL
    sendAction("SetAutoPlay", autoPlay)
end)

section("PARADOX PURCHASE")
local limit = 100
local limitLabel = Instance.new("TextLabel")
limitLabel.Size = UDim2.new(1, -4, 0, 24)
limitLabel.BackgroundTransparency = 1
limitLabel.Text = "Limit: 100"
limitLabel.TextColor3 = WHITE
limitLabel.TextSize = 13
limitLabel.Font = Enum.Font.GothamMedium
limitLabel.TextXAlignment = Enum.TextXAlignment.Left
limitLabel.Parent = body

local slider = Instance.new("Frame")
slider.Size = UDim2.new(1, -4, 0, 28)
slider.BackgroundColor3 = PANEL2
slider.Parent = body
Instance.new("UICorner", slider).CornerRadius = UDim.new(1, 0)

local fill = Instance.new("Frame")
fill.Size = UDim2.new(0, 0, 1, 0)
fill.BackgroundColor3 = PURPLE
fill.Parent = slider
Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

local knob = Instance.new("TextButton")
knob.Size = UDim2.fromOffset(22, 22)
knob.AnchorPoint = Vector2.new(0.5, 0.5)
knob.Position = UDim2.new(0, 11, 0.5, 0)
knob.BackgroundColor3 = WHITE
knob.Text = ""
knob.Parent = slider
Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

local dragging = false
local UserInputService = game:GetService("UserInputService")

local function setLimitFromX(x)
    local relative = math.clamp((x - slider.AbsolutePosition.X) / slider.AbsoluteSize.X, 0, 1)
    limit = math.floor((100 + relative * 900) / 10 + 0.5) * 10
    limit = math.clamp(limit, 100, 1000)
    local alpha = (limit - 100) / 900
    fill.Size = UDim2.new(alpha, 0, 1, 0)
    knob.Position = UDim2.new(alpha, 0, 0.5, 0)
    limitLabel.Text = "Limit: " .. limit
end

slider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        setLimitFromX(input.Position.X)
    end
end)
knob.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        setLimitFromX(input.Position.X)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        setLimitFromX(input.Position.X)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

button("🛒  Request Paradox Purchase", function()
    if purchaseEvent and purchaseEvent:IsA("RemoteEvent") then
        purchaseEvent:FireServer("Paradox", limit)
    else
        warn("JISHA HUB: Add a RemoteEvent named JishaHubPurchase in ReplicatedStorage.")
    end
end)

section("SETUP NOTES")
local note = Instance.new("TextLabel")
note.Size = UDim2.new(1, -4, 0, 58)
note.BackgroundTransparency = 1
note.TextWrapped = true
note.Text = "UI starter only. Server must check currency, stock, permissions, cooldowns and minigame state. Never trust client purchase requests."
note.TextColor3 = MUTED
note.TextSize = 11
note.Font = Enum.Font.Gotham
note.TextXAlignment = Enum.TextXAlignment.Left
note.TextYAlignment = Enum.TextYAlignment.Top
note.Parent = body

-- Make the window draggable on mouse/touch.
local draggingWindow = false
local dragStart, startPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        draggingWindow = true
        dragStart = input.Position
        startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if draggingWindow and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        draggingWindow = false
    end
end)
