-- Blox Fruits module: informational UI only.
local BloxFruits = {}

function BloxFruits.Start(ui)
    ui:SetPageText("Home", table.concat({
        "NAT HUB v0.3.0",
        "",
        "Game: Blox Fruits",
        "Status: Module loaded",
        "PlaceId: " .. tostring(game.PlaceId),
        "",
        "NAT HUB is ready."
    }, "\n"))

    ui:SetPageText("Farm", table.concat({
        "Blox Fruits",
        "",
        "This page is reserved for safe, informational helpers.",
        "No auto-farm, combat automation, teleport exploits, or bypasses are included."
    }, "\n"))

    ui:SetPageText("Settings", table.concat({
        "NAT HUB Settings",
        "",
        "Version: 0.3.0",
        "Game module: Blox Fruits",
        "UI: draggable, minimizable, closable"
    }, "\n"))
end

return BloxFruits
