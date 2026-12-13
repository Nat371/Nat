-- NAT HUB shared configuration
local Config = {}

Config.Name = "NAT HUB"
Config.Version = "0.1.0"

-- Add verified Roblox PlaceIds here before enabling game detection.
Config.Games = {
    BloxFruits = {
        Name = "Blox Fruits",
        PlaceIds = {},
    },
    BeeSwarm = {
        Name = "Bee Swarm Simulator",
        PlaceIds = {},
    },
}

return Config
