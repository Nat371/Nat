-- Simple, non-invasive NAT HUB interface for Roblox Studio.
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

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
    frame.ClipsDescendants = true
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
    heading.Size = UDim2.new(1, -104, 0, 36)
    heading.Position = UDim2.fromOffset(14, 10)
    heading.BackgroundTransparency = 1
    heading.Font = Enum.Font.GothamBold
    heading.Text = title or "NAT HUB"
    heading.TextColor3 = Color3.new(1, 1, 1)
    heading.TextSize = 20
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Active = true
    heading.Parent = frame

    local function makeHeaderButton(name, text, xOffset)
        local button = Instance.new("TextButton")
        button.Name = name
        button.Size = UDim2.fromOffset(30, 30)
        button.Position = UDim2.new(1, xOffset, 0, 10)
        button.BackgroundColor3 = Color3.fromRGB(48, 53, 65)
        button.BorderSizePixel = 0
        button.Font = Enum.Font.GothamBold
        button.Text = text
        button.TextColor3 = Color3.new(1, 1, 1)
        button.TextSize = 20
        button.AutoButtonColor = true
        button.Parent = frame

        local buttonCorner = Instance.new("UICorner")
        buttonCorner.CornerRadius = UDim.new(0, 7)
        buttonCorner.Parent = button

        return button
    end

    local minimizeButton = makeHeaderButton("Minimize", "−", -78)
    local closeButton = makeHeaderButton("Close", "×", -42)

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

    -- Drag the panel by holding its title area (mouse or touch).
    local dragging = false
    local dragInput
    local dragStart
    local startPosition

    heading.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = frame.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    heading.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    local minimized = false
    local expandedSize = UDim2.fromOffset(320, 164)
    local collapsedSize = UDim2.fromOffset(320, 56)
    local activeTween

    minimizeButton.Activated:Connect(function()
        minimized = not minimized

        if activeTween then
            activeTween:Cancel()
        end

        divider.Visible = not minimized
        message.Visible = not minimized
        minimizeButton.Text = minimized and "+" or "−"

        activeTween = TweenService:Create(
            frame,
            TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Size = minimized and collapsedSize or expandedSize }
        )
        activeTween:Play()
    end)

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
