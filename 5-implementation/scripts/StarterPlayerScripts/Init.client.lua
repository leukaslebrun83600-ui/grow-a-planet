--[[
    Init.client.lua — bootstrap client
    Pour le MVP : log les events serveur pour vérifier que tout fonctionne avant
    de construire l'UI réelle dans Studio.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Events = ReplicatedStorage:WaitForChild("Events")

local function ev(category, name)
    return Events:WaitForChild(category):WaitForChild(name)
end

-- Subscribe à TOUS les events serveur (log + dispatch UI plus tard)
ev("UIEvents", "UpdateCC").OnClientEvent:Connect(function(total, perSec)
    -- TODO : UIController.setCC(total, perSec)
    print(("[CC] total=%s | +%s/s"):format(total, perSec))
end)

ev("UIEvents", "UpdatePlanets").OnClientEvent:Connect(function(planets)
    local count = 0
    for _ in pairs(planets) do count = count + 1 end
    print(("[Planets] %d planètes en galaxie"):format(count))
end)

ev("UIEvents", "UpdateIndexes").OnClientEvent:Connect(function(planetCount, mutaCount)
    print(("[Index] Planètes %d/29 | Mutas %d/6"):format(planetCount, mutaCount))
end)

ev("UIEvents", "ShowNotification").OnClientEvent:Connect(function(text, style, duration)
    print(("[Notif] (%s) %s"):format(style or "info", text))
end)

ev("UpgradeEvents", "UpdateUpgrades").OnClientEvent:Connect(function(multiPull, luck)
    print(("[Upgrades] Multi-Pull=%d | Luck=%d"):format(multiPull, luck))
end)

ev("PullEvents", "PullResult").OnClientEvent:Connect(function(results)
    print(("[Pull] reçu %d planète(s)"):format(#results))
    for _, r in ipairs(results) do
        print(("  → %s [%s]"):format(r.planet.id, r.rarity))
    end
end)

ev("EventsEvents", "EventIncoming").OnClientEvent:Connect(function(eventType, secondsBefore)
    print(("⚡ [Event] %s arrive dans %ds !"):format(eventType, secondsBefore))
end)

ev("EventsEvents", "EventStarted").OnClientEvent:Connect(function(eventType, info)
    print(("🌌 [Event] %s commence (%ds)"):format(eventType, info.duration))
    -- TODO : VFX dans EventsController.client.lua
end)

ev("EventsEvents", "MutationApplied").OnClientEvent:Connect(function(planetUuid, mutaType)
    print(("🧬 [Muta] %s sur planète %s"):format(mutaType, planetUuid))
    -- TODO : VFX sur la planète dans la galaxie
end)

-- Récupérer les données complètes au join
local GetPlayerData = ev("Functions", "GetPlayerData")
task.spawn(function()
    task.wait(1) -- laisse le serveur charger
    local data = GetPlayerData:InvokeServer()
    if data then
        print("[Init] PlayerData reçu :", data.cosmoCoins, "CC")
    end
end)

print("[Client] ✅ Ready — en attente d'events serveur")
