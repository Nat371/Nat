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

local ui = UI.Create(Config.Name, "Checking current experience...")

local gameKey = GameDetector.Detect(game.PlaceId)
if not gameKey then
    ui:SetStatus("This experience is not configured yet. Add its verified PlaceId in Modules/Config.lua.")
    return
end

local gameFolder = games:FindFirstChild(gameKey)
if not gameFolder then
    ui:SetStatus("The detected game module is missing: " .. gameKey)
    return
end

local mainModule = gameFolder:FindFirstChild("Main")
if not mainModule then
    ui:SetStatus("Main module is missing for " .. gameKey)
    return
end

local gameModule = require(mainModule)
gameModule.Start(ui)
