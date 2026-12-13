-- Bee Swarm Simulator module: informational UI only.
local BeeSwarm = {}

function BeeSwarm.Start(ui)
    ui:SetPageText("Home", table.concat({
        "NAT HUB v0.3.0",
        "",
        "Game: Bee Swarm Simulator",
        "Status: Module loaded",
        "PlaceId: " .. tostring(game.PlaceId),
        "",
        "NAT HUB is ready."
    }, "\n"))

    ui:SetPageText("Farm", table.concat({
        "Bee Swarm Simulator",
        "",
        "This page is reserved for safe, informational helpers.",
        "No auto-farm, quest automation, teleport exploits, or bypasses are included."
    }, "\n"))

    ui:SetPageText("Settings", table.concat({
        "NAT HUB Settings",
        "",
        "Version: 0.3.0",
        "Game module: Bee Swarm Simulator",
        "UI: draggable, minimizable, closable"
    }, "\n"))
end

return BeeSwarm
