--[[
  Nat Hub - Blox Fruits
  Original starter hub for Delta Executor.
  This is an independent implementation, not a copy of HoHo Hub.
  Tested compatibility is not guaranteed; Roblox updates can change behavior.
]]

if game.PlaceId ~= 2753915549 and game.PlaceId ~= 4442272183 and game.PlaceId ~= 7449423635 then
    warn("[Nat Hub] This place does not appear to be Blox Fruits.")
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

local old = game:GetService("CoreGui"):FindFirstChild("NatBloxFruitsHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "NatBloxFruitsHub"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(310, 350)
frame.Position = UDim2.new(0.5, -155, 0.5, -175)
frame.BackgroundColor3 = Color3.fromRGB(22, 24, 32)
frame.BorderSizePixel = 0
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(90, 110, 180)
stroke.Thickness = 1
stroke.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -48, 0, 42)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "NAT HUB  |  BLOX FRUITS"
title.TextColor3 = Color3.fromRGB(235, 238, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32, 28)
close.Position = UDim2.new(1, -40, 0, 7)
close.BackgroundColor3 = Color3.fromRGB(150, 55, 65)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.Font = Enum.Font.GothamBold
close.TextSize = 13
close.Parent = frame
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -24, 0, 24)
subtitle.Position = UDim2.fromOffset(12, 42)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Delta-ready interface • independent script"
subtitle.TextColor3 = Color3.fromRGB(155, 160, 180)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = frame

local tabs = Instance.new("Frame")
tabs.Size = UDim2.new(1, -24, 0, 30)
tabs.Position = UDim2.fromOffset(12, 72)
tabs.BackgroundTransparency = 1
tabs.Parent = frame

local tabLayout = Instance.new("UIListLayout", tabs)
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 6)

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -24, 1, -116)
content.Position = UDim2.fromOffset(12, 108)
content.BackgroundColor3 = Color3.fromRGB(29, 32, 43)
content.BorderSizePixel = 0
content.ScrollBarThickness = 3
content.CanvasSize = UDim2.new()
content.Parent = frame
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 7)

local list = Instance.new("UIListLayout", content)
list.Padding = UDim.new(0, 7)
list.SortOrder = Enum.SortOrder.LayoutOrder
list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    content.CanvasSize = UDim2.fromOffset(0, list.AbsoluteContentSize.Y + 12)
end)
local padding = Instance.new("UIPadding", content)
padding.PaddingTop = UDim.new(0, 8)
padding.PaddingLeft = UDim.new(0, 8)
padding.PaddingRight = UDim.new(0, 8)
padding.PaddingBottom = UDim.new(0, 8)

local function clearContent()
    for _, child in ipairs(content:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
    end
end

local function section(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -4, 0, 24)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(130, 160, 255)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = content
end

local function info(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -4, 0, 42)
    label.BackgroundTransparency = 1
    label.TextWrapped = true
    label.Text = text
    label.TextColor3 = Color3.fromRGB(185, 190, 205)
    label.Font = Enum.Font.Gotham
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = content
end

local function button(text, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -4, 0, 34)
    b.BackgroundColor3 = Color3.fromRGB(47, 53, 72)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(240, 242, 250)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 12
    b.Parent = content
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(callback)
    return b
end

local function toggle(text, callback)
    local enabled = false
    local b
    local function setEnabled(value)
        value = not not value
        if enabled == value then return end
        enabled = value
        if b and b.Parent then
            b.Text = text .. (enabled and "  [ON]" or "  [OFF]")
            b.BackgroundColor3 = enabled and Color3.fromRGB(55, 105, 85) or Color3.fromRGB(47, 53, 72)
        end
        callback(enabled)
    end
    b = button(text .. "  [OFF]", function() setEnabled(not enabled) end)
    return setEnabled
end

local function showHome()
    clearContent()
    section("WELCOME")
    info("Nat Hub is loaded. Choose a tab to view available controls. Some Blox Fruits automation modules are not implemented yet.")
    section("PLAYER")
    toggle("WalkSpeed boost", function(on)
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = on and 32 or 16 end
    end)
    toggle("JumpPower boost", function(on)
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.UseJumpPower = true
            hum.JumpPower = on and 70 or 50
        end
    end)
    button("Reset character movement", function()
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16; hum.UseJumpPower = true; hum.JumpPower = 50 end
    end)
end

local function getPlayerLevel()
    local data = player:FindFirstChild("Data")
    local level = data and data:FindFirstChild("Level")
    return level and tonumber(level.Value) or 0
end

local function getSea2Recommendation(level)
    if level < 700 then return "Belum masuk Sea 2", "Selesaikan syarat Sea 2 hingga level 700."
    elseif level <= 874 then return "Kingdom of Rose", "Raider (700), Mercenary (725), Swan Pirate (775), Factory Staff (800)"
    elseif level <= 949 then return "Green Zone", "Marine Lieutenant (875), Marine Captain (900)"
    elseif level <= 999 then return "Graveyard", "Zombie (950), Vampire (975)"
    elseif level <= 1099 then return "Snow Mountain", "Snow Trooper (1000), Winter Warrior (1050)"
    elseif level <= 1249 then return "Hot and Cold", "Lab Subordinate (1100), Horned Warrior (1125), Magma Ninja (1175), Lava Pirate (1200)"
    elseif level <= 1349 then return "Cursed Ship", "Ship Deckhand (1250), Ship Engineer (1275), Ship Steward (1300), Ship Officer (1325)"
    elseif level <= 1424 then return "Ice Castle", "Arctic Warrior (1350), Snow Lurker (1375)"
    elseif level <= 1499 then return "Forgotten Island", "Sea Soldier (1425), Water Fighter (1450)"
    else return "Sea 2 selesai", "Level 1500: selesaikan syarat cerita untuk membuka Sea 3."
    end
end

local autoFarmEnabled = false
local farmThread = nil
local farmRunId = 0
local farmToggleSet = nil

local function findNearestEnemy()
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies then return nil end
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local best, bestDistance = nil, math.huge
    for _, model in ipairs(enemies:GetChildren()) do
        local hum = model:FindFirstChildOfClass("Humanoid")
        local enemyRoot = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head")
        if hum and hum.Health > 0 and enemyRoot then
            local distance = (root.Position - enemyRoot.Position).Magnitude
            if distance < bestDistance then
                best, bestDistance = model, distance
            end
        end
    end
    return best
end

local function activateEquippedTool()
    local char = player.Character
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then pcall(function() tool:Activate() end) end
end

local function stopAutoFarm()
    autoFarmEnabled = false
end

local function startAutoFarm()
    if farmThread then
        autoFarmEnabled = true
        return
    end
    autoFarmEnabled = true
    farmRunId += 1
    local runId = farmRunId
    farmThread = task.spawn(function()
        local ok, err = xpcall(function()
            while autoFarmEnabled and gui.Parent and runId == farmRunId do
                local char = player.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local target = findNearestEnemy()
                if root and hum and hum.Health > 0 and target then
                    local enemyRoot = target:FindFirstChild("HumanoidRootPart") or target:FindFirstChild("Head")
                    if enemyRoot then
                        root.CFrame = enemyRoot.CFrame * CFrame.new(0, 7, 3)
                        activateEquippedTool()
                    end
                end
                task.wait(0.25)
            end
        end, debug.traceback)
        if runId == farmRunId then
            farmThread = nil
            autoFarmEnabled = false
            if farmToggleSet then farmToggleSet(false) end
        end
        if not ok then warn("[Nat Hub] Auto Farm berhenti karena error:\n" .. tostring(err)) end
    end)
end

local function showFarm()
    clearContent()
    section("SEA 2 • FARM")
    info("Auto Farm menargetkan NPC hidup terdekat di folder workspace.Enemies. Equip senjata sebelum mengaktifkan.")
    farmToggleSet = toggle("Auto Farm (nearest NPC)", function(on)
        if on then startAutoFarm() else stopAutoFarm() end
    end)
    button("Stop Auto Farm", function()
        if farmToggleSet then farmToggleSet(false) else stopAutoFarm() end
    end)
    section("LEVEL")
    local level = getPlayerLevel()
    info("Level terdeteksi: " .. (level > 0 and tostring(level) or "tidak terbaca"))
    info("Auto Quest belum diaktifkan karena pemanggilan StartQuest perlu diverifikasi pada client game agar tidak mengambil quest yang salah.")
end

-- Visual helpers: client-side markers only; no game remotes are called.
local visualFolder = Instance.new("Folder")
visualFolder.Name = "NatHubVisuals"
visualFolder.Parent = gui
local tracked = {Fruit = {}, Chest = {}, Player = {}, Boss = {}}
local espConnections = {Fruit = {}, Chest = {}, Player = {}, Boss = {}}

local function clearMarkers(kind)
    local kinds = kind and {kind} or {"Fruit", "Chest", "Player", "Boss"}
    for _, name in ipairs(kinds) do
        for _, marker in pairs(tracked[name] or {}) do
            if marker and marker.Parent then marker:Destroy() end
        end
        tracked[name] = {}
        for _, connection in ipairs(espConnections[name] or {}) do
            if connection and connection.Connected then connection:Disconnect() end
        end
        espConnections[name] = {}
    end
end

local function addMarker(target, label, color, kind)
    kind = kind or "Fruit"
    if not target or not tracked[kind] or tracked[kind][target] then return end
    local adornee = target:IsA("BasePart") and target or target:FindFirstChildWhichIsA("BasePart", true)
    if not adornee then return end
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "NatHubMarker"
    billboard.Adornee = adornee
    billboard.Size = UDim2.fromOffset(150, 32)
    billboard.StudsOffset = Vector3.new(0, 2.5, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = visualFolder
    local text = Instance.new("TextLabel")
    text.Size = UDim2.fromScale(1, 1)
    text.BackgroundTransparency = 1
    text.Text = label
    text.TextColor3 = color
    text.TextStrokeTransparency = 0.25
    text.Font = Enum.Font.GothamBold
    text.TextSize = 12
    text.Parent = billboard
    tracked[kind][target] = billboard
end

local function isFruit(obj)
    return obj:IsA("Tool") and (obj.Name:lower():find("fruit") ~= nil or obj:FindFirstChild("Handle") ~= nil)
end

local function refreshFruitMarkers()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Tool") and obj.Parent == workspace and isFruit(obj) then
            addMarker(obj, "FRUIT: " .. obj.Name, Color3.fromRGB(100, 255, 150), "Fruit")
        end
    end
end

local function refreshChestMarkers()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj.Name:lower():find("chest") then
            addMarker(obj, obj.Name, Color3.fromRGB(255, 215, 90), "Chest")
        end
    end
end

local function refreshPlayerMarkers()
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and other.Character then
            addMarker(other.Character, "PLAYER: " .. other.Name, Color3.fromRGB(110, 190, 255), "Player")
        end
    end
end

local function showFruit()
    clearContent()
    section("VISUAL ESP")
    info("ESP menampilkan penanda lokal. Deteksi objek bergantung pada struktur game dan dapat berubah setelah update.")
    toggle("Fruit ESP", function(on)
        if on then
            refreshFruitMarkers()
            local connection = workspace.DescendantAdded:Connect(function(obj)
                task.wait(0.2)
                if obj:IsA("Tool") and obj.Parent == workspace and isFruit(obj) then
                    addMarker(obj, "FRUIT: " .. obj.Name, Color3.fromRGB(100, 255, 150), "Fruit")
                end
            end)
            table.insert(espConnections.Fruit, connection)
        else
            clearMarkers("Fruit")
        end
    end)
    toggle("Chest ESP", function(on)
        if on then
            refreshChestMarkers()
            table.insert(espConnections.Chest, workspace.DescendantAdded:Connect(function()
                task.wait(0.2)
                refreshChestMarkers()
            end))
        else clearMarkers("Chest") end
    end)
    toggle("Player ESP", function(on)
        if on then
            refreshPlayerMarkers()
            table.insert(espConnections.Player, Players.PlayerAdded:Connect(function(other)
                local connection = other.CharacterAdded:Connect(function()
                    task.wait(0.5)
                    if other.Character then addMarker(other.Character, "PLAYER: " .. other.Name, Color3.fromRGB(110, 190, 255), "Player") end
                end)
                table.insert(espConnections.Player, connection)
            end))
            table.insert(espConnections.Player, Players.PlayerRemoving:Connect(function(other)
                local marker = tracked.Player[other.Character]
                if marker then marker:Destroy() end
                tracked.Player[other.Character] = nil
            end))
        else clearMarkers("Player") end
    end)
    toggle("Boss ESP", function(on)
        if on then
            refreshBossMarkers()
            table.insert(espConnections.Boss, workspace.DescendantAdded:Connect(function()
                task.wait(0.3)
                refreshBossMarkers()
            end))
        else clearMarkers("Boss") end
    end)
    button("Refresh all ESP", function()
        clearMarkers()
        refreshFruitMarkers()
        refreshChestMarkers()
        refreshPlayerMarkers()
        refreshBossMarkers()
    end)
    button("Clear all ESP markers", clearMarkers)
end


-- Sea 2 feature pack: boss targeting, map teleport discovery, and boss ESP.
local autoBossEnabled, bossThread = false, nil
local bossRunId = 0
local bossToggleSet = nil
local sea2BossNames = {Diamond=true, Jeremy=true, Fajita=true, ["Don Swan"]=true,
 ["Smoke Admiral"]=true, ["Cursed Captain"]=true, ["Awakened Ice Admiral"]=true,
 ["Tide Keeper"]=true, Order=true, Darkbeard=true}

local function findNearestBoss()
 local enemies=workspace:FindFirstChild("Enemies")
 local char=player.Character
 local root=char and char:FindFirstChild("HumanoidRootPart")
 if not enemies or not root then return nil end
 local best,dist
 for _,m in ipairs(enemies:GetChildren()) do
  local h=m:FindFirstChildOfClass("Humanoid")
  local er=m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Head")
  local n=m.Name:gsub("%s*%[Lv%.?%s*%d+%]","")
  if h and h.Health>0 and er and (sea2BossNames[n] or m.Name:lower():find("boss")) then
   local d=(root.Position-er.Position).Magnitude
   if not dist or d<dist then best,dist=m,d end
  end
 end
 return best
end
local function stopAutoBoss() autoBossEnabled=false end
local function startAutoBoss()
 if bossThread then autoBossEnabled=true; return end
 autoBossEnabled=true
 bossRunId += 1
 local runId=bossRunId
 bossThread=task.spawn(function()
  local ok,err=xpcall(function()
   while autoBossEnabled and gui.Parent and runId==bossRunId do
    local ch=player.Character
    local root=ch and ch:FindFirstChild("HumanoidRootPart")
    local h=ch and ch:FindFirstChildOfClass("Humanoid")
    local target=findNearestBoss()
    local er=target and (target:FindFirstChild("HumanoidRootPart") or target:FindFirstChild("Head"))
    if root and h and h.Health>0 and er then
     root.CFrame=er.CFrame*CFrame.new(0,8,3)
     activateEquippedTool()
    end
    task.wait(0.3)
   end
  end,debug.traceback)
  if runId==bossRunId then
   bossThread=nil
   autoBossEnabled=false
   if bossToggleSet then bossToggleSet(false) end
  end
  if not ok then warn("[Nat Hub] Auto Boss berhenti karena error:\n"..tostring(err)) end
 end)
end
local function teleportToMapName(keyword)
 local map=workspace:FindFirstChild("Map")
 if not map then info("Map belum dimuat oleh game."); return end
 local found
 for _,obj in ipairs(map:GetDescendants()) do
  if obj.Name:lower():find(keyword:lower(),1,true) then
   if obj:IsA("BasePart") then found=obj; break end
   if obj:IsA("Model") then
    found=obj:FindFirstChildWhichIsA("BasePart",true)
    if found then break end
   end
  end
 end
 local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
 if found and root then root.CFrame=found.CFrame+Vector3.new(0,8,0)
 else info("Lokasi "..keyword.." tidak ditemukan pada Map yang dimuat.") end
end
local function refreshBossMarkers()
 local enemies=workspace:FindFirstChild("Enemies")
 if not enemies then return end
 for _,m in ipairs(enemies:GetChildren()) do
  local h=m:FindFirstChildOfClass("Humanoid")
  if h and h.Health>0 and (sea2BossNames[m.Name] or m.Name:lower():find("boss")) then
   addMarker(m,"BOSS: "..m.Name,Color3.fromRGB(255,95,95),"Boss")
  end
 end
end


local function showSea()
    clearContent()
    section("SEA 2")
    section("ISLAND STATUS")
    info("Teleport mencari nama lokasi di Map yang sedang dimuat; nama objek dapat berubah setelah update.")
    section("ISLAND TELEPORT")
    button("Kingdom of Rose", function() teleportToMapName("Kingdom of Rose") end)
    button("Green Zone", function() teleportToMapName("Green Zone") end)
    button("Graveyard", function() teleportToMapName("Graveyard") end)
    button("Snow Mountain", function() teleportToMapName("Snow Mountain") end)
    button("Hot and Cold", function() teleportToMapName("Hot and Cold") end)
    button("Cursed Ship", function() teleportToMapName("Cursed Ship") end)
    button("Ice Castle", function() teleportToMapName("Ice Castle") end)
    button("Forgotten Island", function() teleportToMapName("Forgotten Island") end)
    section("BOSS")
    bossToggleSet = toggle("Auto Boss (nearest detected)", function(on) if on then startAutoBoss() else stopAutoBoss() end end)
    button("Stop Auto Boss", function()
        if bossToggleSet then bossToggleSet(false) else stopAutoBoss() end
    end)
end

local function showRaid()
    clearContent()
    section("RAID")
    info("Raid Chip dan raid start automation belum diverifikasi pada versi game saat ini, jadi tidak saya pasang sebagai tombol palsu.")
    info("Pergi ke area Hot and Cold dan aktifkan raid melalui NPC resmi setelah menyiapkan Raid Chip.")
end

local lowGraphics = false
local savedEffects = {}
local graphicsToggleSet = nil
local function setLowGraphics(enabled)
    lowGraphics = enabled
    if enabled then
        table.clear(savedEffects)
        for _, obj in ipairs(game:GetDescendants()) do
            if obj:IsA("PostEffect") or obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire") or obj:IsA("Smoke") or obj:IsA("Sparkles") then
                savedEffects[obj] = obj.Enabled
                obj.Enabled = false
            end
        end
        pcall(function()
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        end)
    else
        for obj, wasEnabled in pairs(savedEffects) do
            if obj and obj.Parent then obj.Enabled = wasEnabled end
        end
        table.clear(savedEffects)
        pcall(function()
            settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
        end)
    end
end

local function showSettings()
    clearContent()
    section("SEA 2 • PERFORMANCE")
    info("Mode ringan mematikan efek visual lokal untuk membantu perangkat yang lag. Efek dapat dipulihkan dengan mematikan toggle.")
    graphicsToggleSet = toggle("Low Graphics / Reduce Effects", function(on)
        setLowGraphics(on)
    end)
    button("Restore visual effects", function()
        if graphicsToggleSet then graphicsToggleSet(false) else setLowGraphics(false) end
    end)
    section("INFO")
    info("Pengaturan ini hanya mengubah tampilan di perangkatmu, bukan server game.")
end

local function addTab(name, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(46, 28)
    b.BackgroundColor3 = Color3.fromRGB(47, 53, 72)
    b.Text = name
    b.TextColor3 = Color3.fromRGB(240, 242, 250)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 10
    b.Parent = tabs
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 5)
    b.MouseButton1Click:Connect(callback)
end

addTab("Home", showHome)
addTab("Farm", showFarm)
addTab("ESP", showFruit)
addTab("Sea", showSea)
addTab("Raid", showRaid)
addTab("Set", showSettings)
showHome()

-- Drag window on touch or mouse.
local dragging, dragInput, dragStart, startPos
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
title.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

print("[Nat Hub] Blox Fruits interface loaded.")
