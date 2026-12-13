-- NAT HUB shared configuration
local Config = {}

Config.Name = "NAT HUB"
Config.Version = "0.2.0"

-- Roblox PlaceIds (not UniverseIds).
-- Blox Fruits has separate places for its three seas.
Config.Games = {
    BloxFruits = {
        Name = "Blox Fruits",
        PlaceIds = {
            2753915549, -- First Sea
            4442272183, -- Second Sea
            7449423635, -- Third Sea
        },
    },
    BeeSwarm = {
        Name = "Bee Swarm Simulator",
        PlaceIds = {
            1537690962,
        },
    },
}

return Config
