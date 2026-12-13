-- Detects supported experiences by their verified PlaceId.
local Config = require(script.Parent.Config)

local GameDetector = {}

function GameDetector.Detect(placeId)
    placeId = placeId or game.PlaceId

    for key, info in pairs(Config.Games) do
        for _, supportedPlaceId in ipairs(info.PlaceIds) do
            if supportedPlaceId == placeId then
                return key, info
            end
        end
    end

    return nil, nil
end

return GameDetector
