
-- ZnnxHub | Wake Animals
-- Mobile GUI

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "ZnnxHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 190)
frame.Position = UDim2.new(0.5, -125, 0.5, -95)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "ZnnxHub | Wake Animals"
title.TextColor3 = Color3.fromRGB(0, 255, 170)
title.TextSize = 18
title.Parent = frame

local autoWake = false

local function createButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.85, 0, 0, 40)
    button.Position = UDim2.new(0.075, 0, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(40, 120, 100)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 16
    button.Text = name
    button.Parent = frame

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = button

    return button
end

local wakeButton = createButton("Auto Wake: OFF", 55)
local closeButton = createButton("Close GUI", 105)

wakeButton.MouseButton1Click:Connect(function()
    autoWake = not autoWake
    wakeButton.Text = autoWake and "Auto Wake: ON" or "Auto Wake: OFF"
end)

closeButton.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("ZnnxHub Loaded")
