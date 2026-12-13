-- Responsive, non-invasive NAT HUB interface for Roblox Studio.
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local UI = {}

function UI.Create(title, subtitle)
    local player = Players.LocalPlayer
    assert(player, "NAT HUB UI must run from a LocalScript")

    local playerGui = player:WaitForChild("PlayerGui")
    local existing = playerGui:FindFirstChild("NATHubGui")
    if existing then existing:Destroy() end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "NATHubGui"
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.DisplayOrder = 20
    screenGui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Name = "Main"
    frame.Size = UDim2.fromOffset(340, 250)
    frame.Position = UDim2.new(0.5, -170, 0.5, -125)
    frame.BackgroundColor3 = Color3.fromRGB(24, 27, 35)
    frame.BorderSizePixel = 0
    frame.ClipsDescendants = true
    frame.Active = true
    frame.Parent = screenGui

    local uiScale = Instance.new("UIScale")
    uiScale.Name = "ResponsiveScale"
    uiScale.Parent = frame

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
        button.Active = true
        button.Selectable = true
        button.Parent = frame
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 7)
        c.Parent = button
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

    local nav = Instance.new("Frame")
    nav.Name = "Navigation"
    nav.Size = UDim2.new(1, -28, 0, 34)
    nav.Position = UDim2.fromOffset(14, 62)
    nav.BackgroundTransparency = 1
    nav.Parent = frame

    local navLayout = Instance.new("UIListLayout")
    navLayout.FillDirection = Enum.FillDirection.Horizontal
    navLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    navLayout.SortOrder = Enum.SortOrder.LayoutOrder
    navLayout.Padding = UDim.new(0, 7)
    navLayout.Parent = nav

    local pageHolder = Instance.new("Frame")
    pageHolder.Name = "Pages"
    pageHolder.Size = UDim2.new(1, -28, 1, -112)
    pageHolder.Position = UDim2.fromOffset(14, 104)
    pageHolder.BackgroundTransparency = 1
    pageHolder.Parent = frame

    local pages, tabButtons = {}, {}

    local function createPage(name, text)
        local page = Instance.new("Frame")
        page.Name = name
        page.Size = UDim2.fromScale(1, 1)
        page.BackgroundTransparency = 1
        page.Visible = false
        page.Parent = pageHolder

        local label = Instance.new("TextLabel")
        label.Name = "Content"
        label.Size = UDim2.fromScale(1, 1)
        label.BackgroundTransparency = 1
        label.Font = Enum.Font.Gotham
        label.Text = text
        label.TextColor3 = Color3.fromRGB(190, 198, 212)
        label.TextSize = 13
        label.TextWrapped = true
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextYAlignment = Enum.TextYAlignment.Top
        label.Parent = page
        pages[name] = { Frame = page, Label = label }
        return pages[name]
    end

    local function selectTab(name)
        if not pages[name] then return end
        for tabName, page in pairs(pages) do
            page.Frame.Visible = tabName == name
        end
        for tabName, button in pairs(tabButtons) do
            button.BackgroundColor3 = tabName == name
                and Color3.fromRGB(66, 103, 160)
                or Color3.fromRGB(48, 53, 65)
        end
    end

    local function addTab(name, order)
        local button = Instance.new("TextButton")
        button.Name = name .. "Tab"
        button.Size = UDim2.fromOffset(94, 32)
        button.BackgroundColor3 = Color3.fromRGB(48, 53, 65)
        button.BorderSizePixel = 0
        button.Font = Enum.Font.GothamSemibold
        button.Text = name
        button.TextColor3 = Color3.new(1, 1, 1)
        button.TextSize = 12
        button.LayoutOrder = order
        button.Active = true
        button.Selectable = true
        button.Parent = nav
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, 7)
        c.Parent = button
        tabButtons[name] = button
        button.Activated:Connect(function() selectTab(name) end)
    end

    addTab("Home", 1)
    addTab("Farm", 2)
    addTab("Settings", 3)

    createPage("Home", subtitle or "Welcome to NAT HUB.")
    createPage("Farm", "Farm tools will appear here when supported.\nThis page is informational and does not automate gameplay.")
    createPage("Settings", "NAT HUB interface settings.\nUse Minimize to collapse the panel, or Close to exit.")
    selectTab("Home")

    -- Scale the same layout to fit short emulator windows and small phone screens.
    local camera = workspace.CurrentCamera
    local function updateResponsiveScale()
        camera = workspace.CurrentCamera
        if not camera then return end
        local viewport = camera.ViewportSize
        local scaleX = (viewport.X - 24) / 340
        local scaleY = (viewport.Y - 24) / 250
        uiScale.Scale = math.clamp(math.min(1, scaleX, scaleY), 0.65, 1)
        frame.Position = UDim2.new(0.5, 0, 0.5, 0)
        frame.AnchorPoint = Vector2.new(0.5, 0.5)
    end
    updateResponsiveScale()
    local viewportConnection
    if camera then
        viewportConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateResponsiveScale)
    end

    -- Mouse and touch dragging from the title area.
    local dragging, dragInput, dragStart, startPosition = false, nil, nil, nil
    heading.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    heading.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    local inputConnection = UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
        end
    end)

    local minimized = false
    local expandedSize = UDim2.fromOffset(340, 250)
    local collapsedSize = UDim2.fromOffset(340, 56)
    local activeTween
    minimizeButton.Activated:Connect(function()
        minimized = not minimized
        if activeTween then activeTween:Cancel() end
        divider.Visible = not minimized
        nav.Visible = not minimized
        pageHolder.Visible = not minimized
        minimizeButton.Text = minimized and "+" or "−"
        activeTween = TweenService:Create(frame,
            TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Size = minimized and collapsedSize or expandedSize })
        activeTween:Play()
    end)
    closeButton.Activated:Connect(function()
        if viewportConnection then viewportConnection:Disconnect() end
        inputConnection:Disconnect()
        screenGui:Destroy()
    end)

    return {
        ScreenGui = screenGui,
        SetStatus = function(text)
            local home = pages.Home
            if home and home.Label.Parent then home.Label.Text = tostring(text) end
        end,
        SetPageText = function(tabName, text)
            local page = pages[tabName]
            if page and page.Label.Parent then page.Label.Text = tostring(text) end
        end,
        SelectTab = selectTab,
        Destroy = function()
            if viewportConnection then viewportConnection:Disconnect() end
            inputConnection:Disconnect()
            if screenGui.Parent then screenGui:Destroy() end
        end,
    }
end

return UI
