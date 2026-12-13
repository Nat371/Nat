-- Responsive NAT HUB interface for Roblox Studio.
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
    frame.Size = UDim2.fromOffset(340, 270)
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Position = UDim2.fromScale(0.5, 0.5)
    frame.BackgroundColor3 = Color3.fromRGB(20, 23, 31)
    frame.BorderSizePixel = 0
    frame.ClipsDescendants = true
    frame.Active = true
    frame.Parent = screenGui

    local uiScale = Instance.new("UIScale")
    uiScale.Name = "ResponsiveScale"
    uiScale.Parent = frame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = frame

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(65, 82, 112)
    stroke.Transparency = 0.2
    stroke.Thickness = 1
    stroke.Parent = frame

    local heading = Instance.new("TextLabel")
    heading.Name = "Title"
    heading.Size = UDim2.new(1, -104, 0, 36)
    heading.Position = UDim2.fromOffset(14, 10)
    heading.BackgroundTransparency = 1
    heading.Font = Enum.Font.GothamBold
    heading.Text = title or "NAT HUB"
    heading.TextColor3 = Color3.fromRGB(245, 247, 255)
    heading.TextSize = 20
    heading.TextXAlignment = Enum.TextXAlignment.Left
    heading.Active = true
    heading.Parent = frame

    local function makeHeaderButton(name, text, xOffset)
        local button = Instance.new("TextButton")
        button.Name = name
        button.Size = UDim2.fromOffset(30, 30)
        button.Position = UDim2.new(1, xOffset, 0, 10)
        button.BackgroundColor3 = Color3.fromRGB(45, 51, 65)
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
    divider.BackgroundColor3 = Color3.fromRGB(60, 69, 87)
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

    local function makeLabel(parent, name, size, position, text, font, textSize, color)
        local label = Instance.new("TextLabel")
        label.Name = name
        label.Size = size
        label.Position = position
        label.BackgroundTransparency = 1
        label.Font = font or Enum.Font.Gotham
        label.Text = text or ""
        label.TextColor3 = color or Color3.fromRGB(190, 198, 212)
        label.TextSize = textSize or 13
        label.TextWrapped = true
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextYAlignment = Enum.TextYAlignment.Top
        label.Parent = parent
        return label
    end

    local function createPage(name, text)
        local page = Instance.new("Frame")
        page.Name = name
        page.Size = UDim2.fromScale(1, 1)
        page.BackgroundTransparency = 1
        page.Visible = false
        page.Parent = pageHolder
        local label = makeLabel(page, "Content", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0),
            text, Enum.Font.Gotham, 13, Color3.fromRGB(190, 198, 212))
        pages[name] = { Frame = page, Label = label }
        return pages[name]
    end

    local homePage = Instance.new("Frame")
    homePage.Name = "Home"
    homePage.Size = UDim2.fromScale(1, 1)
    homePage.BackgroundTransparency = 1
    homePage.Visible = false
    homePage.Parent = pageHolder

    local hero = Instance.new("Frame")
    hero.Name = "WelcomeCard"
    hero.Size = UDim2.new(1, 0, 0, 112)
    hero.BackgroundColor3 = Color3.fromRGB(31, 39, 55)
    hero.BorderSizePixel = 0
    hero.Parent = homePage
    local heroCorner = Instance.new("UICorner")
    heroCorner.CornerRadius = UDim.new(0, 10)
    heroCorner.Parent = hero

    local logo = Instance.new("Frame")
    logo.Name = "LogoMark"
    logo.Size = UDim2.fromOffset(46, 46)
    logo.Position = UDim2.fromOffset(12, 12)
    logo.BackgroundColor3 = Color3.fromRGB(66, 103, 160)
    logo.BorderSizePixel = 0
    logo.Parent = hero
    local logoCorner = Instance.new("UICorner")
    logoCorner.CornerRadius = UDim.new(0, 12)
    logoCorner.Parent = logo
    local logoText = makeLabel(logo, "LogoText", UDim2.fromScale(1, 1), UDim2.fromScale(0, 0),
        "N", Enum.Font.GothamBlack, 25, Color3.new(1, 1, 1))
    logoText.TextXAlignment = Enum.TextXAlignment.Center
    logoText.TextYAlignment = Enum.TextYAlignment.Center

    makeLabel(hero, "Welcome", UDim2.new(1, -76, 0, 25), UDim2.fromOffset(68, 13),
        "Welcome to NAT HUB", Enum.Font.GothamBold, 14, Color3.fromRGB(248, 249, 255))
    makeLabel(hero, "Tagline", UDim2.new(1, -76, 0, 38), UDim2.fromOffset(68, 40),
        "Your game companion", Enum.Font.Gotham, 11, Color3.fromRGB(174, 187, 207))

    local gameCard = Instance.new("Frame")
    gameCard.Name = "GameCard"
    gameCard.Size = UDim2.new(1, 0, 0, 54)
    gameCard.Position = UDim2.fromOffset(0, 122)
    gameCard.BackgroundColor3 = Color3.fromRGB(29, 33, 44)
    gameCard.BorderSizePixel = 0
    gameCard.Parent = homePage
    local gameCorner = Instance.new("UICorner")
    gameCorner.CornerRadius = UDim.new(0, 9)
    gameCorner.Parent = gameCard

    makeLabel(gameCard, "GameCaption", UDim2.new(1, -20, 0, 16), UDim2.fromOffset(11, 7),
        "CURRENT EXPERIENCE", Enum.Font.GothamBold, 9, Color3.fromRGB(132, 153, 185))
    local gameNameLabel = makeLabel(gameCard, "GameName", UDim2.new(1, -20, 0, 22),
        UDim2.fromOffset(11, 25), "Detecting game...", Enum.Font.GothamSemibold, 13,
        Color3.fromRGB(238, 241, 248))

    local versionLabel = makeLabel(homePage, "Version", UDim2.new(1, 0, 0, 18),
        UDim2.fromOffset(1, 184), "NAT HUB  •  v0.4.0", Enum.Font.Gotham, 10,
        Color3.fromRGB(125, 139, 160))

    pages.Home = { Frame = homePage, Label = gameNameLabel }

    local function selectTab(name)
        if not pages[name] then return end
        for tabName, page in pairs(pages) do
            page.Frame.Visible = tabName == name
        end
        for tabName, button in pairs(tabButtons) do
            button.BackgroundColor3 = tabName == name
                and Color3.fromRGB(66, 103, 160)
                or Color3.fromRGB(45, 51, 65)
        end
    end

    local function addTab(name, order)
        local button = Instance.new("TextButton")
        button.Name = name .. "Tab"
        button.Size = UDim2.fromOffset(94, 32)
        button.BackgroundColor3 = Color3.fromRGB(45, 51, 65)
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
    createPage("Farm", "Game helpers will appear here when supported.\nThis page is informational and does not automate gameplay.")
    createPage("Settings", "NAT HUB interface settings.\nUse Minimize to collapse the panel, or Close to exit.")
    selectTab("Home")

    local camera = workspace.CurrentCamera
    local function updateResponsiveScale()
        camera = workspace.CurrentCamera
        if not camera then return end
        local viewport = camera.ViewportSize
        local scaleX = (viewport.X - 24) / 340
        local scaleY = (viewport.Y - 24) / 270
        uiScale.Scale = math.clamp(math.min(1, scaleX, scaleY), 0.65, 1)
    end
    updateResponsiveScale()
    local viewportConnection
    if camera then
        viewportConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateResponsiveScale)
    end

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
    local expandedSize = UDim2.fromOffset(340, 270)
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

    local function cleanup()
        if viewportConnection then viewportConnection:Disconnect() end
        if inputConnection then inputConnection:Disconnect() end
    end
    closeButton.Activated:Connect(function()
        cleanup()
        screenGui:Destroy()
    end)

    return {
        ScreenGui = screenGui,
        SetStatus = function(text)
            if gameNameLabel.Parent then gameNameLabel.Text = tostring(text) end
        end,
        SetPageText = function(tabName, text)
            local page = pages[tabName]
            if page and page.Label.Parent then page.Label.Text = tostring(text) end
        end,
        SetGameName = function(name)
            if gameNameLabel.Parent then gameNameLabel.Text = tostring(name) end
        end,
        SelectTab = selectTab,
        Destroy = function()
            cleanup()
            if screenGui.Parent then screenGui:Destroy() end
        end,
    }
end

return UI
