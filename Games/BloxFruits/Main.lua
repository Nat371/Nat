-- Blox Fruits module: informational UI only.
local BloxFruits = {}

function BloxFruits.Start(ui)
    ui:SetGameName("Blox Fruits")
    ui:SetPageText("Farm", "Blox Fruits\n\nThis page is reserved for safe, informational helpers. No auto-farm, combat automation, teleport exploits, or bypasses are included.")
    ui:SetPageText("Settings", "NAT HUB Settings\n\nVersion: 0.4.0\nExperience: Blox Fruits\nUI: responsive, draggable, minimizable, closable")
end

return BloxFruits
