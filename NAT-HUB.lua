-- NAT HUB LocalScript entry point.
-- Studio setup: place this LocalScript in StarterPlayerScripts.
-- Place the Modules and Games folders under ReplicatedStorage.NatHub.
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local root = ReplicatedStorage:WaitForChild("NatHub")
local modules = root:WaitForChild("Modules")
local games = root:WaitForChild("Games")

local Config = require(modules:WaitForChild("Config"))
local GameDetector = require(modules:WaitForChild("GameDetector"))
local UI = require(modules:WaitForChild("UI"))

local ui = UI.Create(Config.Name, "NAT HUB v" .. Config.Version .. "\nDetecting current experience...")

local ok, err = pcall(function()
    local gameKey, gameInfo = GameDetector.Detect(game.PlaceId)
    if not gameKey then
        ui:SetStatus("Unsupported experience.\nPlaceId: " .. tostring(game.PlaceId))
        return
    end

    local gameFolder = games:FindFirstChild(gameKey)
    if not gameFolder then
        ui:SetStatus("Detected " .. gameInfo.Name .. ", but its folder is missing.")
        return
    end

    local mainModule = gameFolder:FindFirstChild("Main")
    if not mainModule or not mainModule:IsA("ModuleScript") then
        ui:SetStatus("Main ModuleScript is missing for " .. gameInfo.Name .. ".")
        return
    end

    local gameModule = require(mainModule)
    if type(gameModule) ~= "table" or type(gameModule.Start) ~= "function" then
        error("Game module must return a table with a Start(ui) function.")
    end

    ui:SetStatus(gameInfo.Name .. " detected. Loading module...")
    gameModule.Start(ui)
end)

if not ok then
    warn("[NAT HUB] Startup error: " .. tostring(err))
    ui:SetStatus("Startup error:\n" .. tostring(err))
end
