-- Simple, non-invasive NAT HUB interface for Roblox Studio.
local Players = game:GetService("Players")

local UI = {}

function UI.Create(title, subtitle)
    local player = Players.LocalPlayer
    assert(player, "NAT HUB UI must run from a LocalScript")

    local playerGui = player:WaitForChild("PlayerGui")
    local existing = playerGui:FindFirstChild("NATHubGui")
    if existing then
        existing:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "NATHubGui"
    screenGui.ResetOnSpawn = false
    screenGui.DisplayOrder = 20
    screenGui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Name = "Main"
    frame.Size = UDim2.fromOffset(320, 164)
    frame.Position = UDim2.new(0.5, -160, 0.5, -82)
    frame.BackgroundColor3 = Color3.fromRGB(24, 27, 35)
    frame.BorderSizePixel = 0
    frame.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(65, 75, 95)
    stroke.Transparency = 0.25
    stroke.Thickness = 1
    stroke.Parent = frame

    local heading = Instance.new("TextLabel")
    heading.Name = "Title"
    heading.Size = UDim2.new(1, -58, 0, 36)
    heading.Position = UDim2.fromOffset(14, 10)
    heading.BackgroundTransparency = 1
    heading.Font = Enum.Font.GothamBold
    heading.Text = title or "NAT HUB"
    heading.TextColor3 = Color3.new(1, 1, 1)
    heading.TextSize = 20
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Parent = frame

    local closeButton = Instance.new("TextButton")
    closeButton.Name = "Close"
    closeButton.Size = UDim2.fromOffset(30, 30)
    closeButton.Position = UDim2.new(1, -42, 0, 10)
    closeButton.BackgroundColor3 = Color3.fromRGB(48, 53, 65)
    closeButton.BorderSizePixel = 0
    closeButton.Font = Enum.Font.GothamBold
    closeButton.Text = "×"
    closeButton.TextColor3 = Color3.new(1, 1, 1)
    closeButton.TextSize = 20
    closeButton.Parent = frame

    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 7)
    closeCorner.Parent = closeButton

    local divider = Instance.new("Frame")
    divider.Name = "Divider"
    divider.Size = UDim2.new(1, -28, 0, 1)
    divider.Position = UDim2.fromOffset(14, 52)
    divider.BackgroundColor3 = Color3.fromRGB(65, 75, 95)
    divider.BorderSizePixel = 0
    divider.Parent = frame

    local message = Instance.new("TextLabel")
    message.Name = "Status"
    message.Size = UDim2.new(1, -28, 0, 86)
    message.Position = UDim2.fromOffset(14, 64)
    message.BackgroundTransparency = 1
    message.Font = Enum.Font.Gotham
    message.Text = subtitle or "Ready"
    message.TextColor3 = Color3.fromRGB(190, 198, 212)
    message.TextSize = 13
    message.TextWrapped = true
    message.TextXAlignment = Enum.TextXAlignment.Left
    message.TextYAlignment = Enum.TextYAlignment.Top
    message.Parent = frame

    closeButton.Activated:Connect(function()
        screenGui:Destroy()
    end)

    return {
        ScreenGui = screenGui,
        SetStatus = function(text)
            if message.Parent then
                message.Text = tostring(text)
            end
        end,
        Destroy = function()
            if screenGui.Parent then
                screenGui:Destroy()
            end
        end,
    }
end

return UI
