-- Bee Swarm Simulator module: informational UI only.
local BeeSwarm = {}

function BeeSwarm.Start(ui)
    ui:SetGameName("Bee Swarm Simulator")
    ui:SetPageText("Farm", "Bee Swarm Simulator\n\nThis page is reserved for safe, informational helpers. No auto-farm, quest automation, teleport exploits, or bypasses are included.")
    ui:SetPageText("Settings", "NAT HUB Settings\n\nVersion: 0.4.0\nExperience: Bee Swarm Simulator\nUI: responsive, draggable, minimizable, closable")
end

return BeeSwarm
