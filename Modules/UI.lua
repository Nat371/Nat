-- Simple, non-invasive NAT HUB interface for Roblox Studio.
local Players = game:GetService("Players")

local UI = {}

function UI.Create(title, subtitle)
    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")

    local existing = playerGui:FindFirstChild("NATHubGui")
    if existing then
        existing:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "NATHubGui"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Name = "Main"
    frame.Size = UDim2.fromOffset(300, 150)
    frame.Position = UDim2.new(0.5, -150, 0.5, -75)
    frame.BackgroundColor3 = Color3.fromRGB(24, 27, 35)
    frame.BorderSizePixel = 0
    frame.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local heading = Instance.new("TextLabel")
    heading.Name = "Title"
    heading.Size = UDim2.new(1, -24, 0, 34)
    heading.Position = UDim2.fromOffset(12, 10)
    heading.BackgroundTransparency = 1
    heading.Font = Enum.Font.GothamBold
    heading.Text = title or "NAT HUB"
    heading.TextColor3 = Color3.new(1, 1, 1)
    heading.TextSize = 20
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Parent = frame

    local message = Instance.new("TextLabel")
    message.Name = "Status"
    message.Size = UDim2.new(1, -24, 0, 70)
    message.Position = UDim2.fromOffset(12, 54)
    message.BackgroundTransparency = 1
    message.Font = Enum.Font.Gotham
    message.Text = subtitle or "Ready"
    message.TextColor3 = Color3.fromRGB(190, 198, 212)
    message.TextSize = 13
    message.TextWrapped = true
    message.TextXAlignment = Enum.TextXAlignment.Left
    message.TextYAlignment = Enum.TextYAlignment.Top
    message.Parent = frame

    return {
        ScreenGui = screenGui,
        SetStatus = function(text)
            message.Text = tostring(text)
        end,
    }
end

return UI
