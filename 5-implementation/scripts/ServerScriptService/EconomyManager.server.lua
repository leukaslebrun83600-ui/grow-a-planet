--[[
    EconomyManager — gère :
    - Le tick CC/s (1 Hz par joueur)
    - Les upgrades de planètes
    - Les upgrades Multi-Pull et Luck
    - Le load/save des données joueurs (orchestre DataModule)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataModule = require(ServerStorage.Modules.DataModule)
local EconomyModule = require(ServerStorage.Modules.EconomyModule)
local EconomyConfig = require(ServerStorage.Config.EconomyConfig)
local PlanetsConfig = require(ServerStorage.Config.PlanetsConfig)

local Events = ReplicatedStorage:WaitForChild("Events")
local UpdateCC = Events.UIEvents:WaitForChild("UpdateCC")
local UpdateUpgrades = Events.UpgradeEvents:WaitForChild("UpdateUpgrades")
local UpdatePlanets = Events.UIEvents:WaitForChild("UpdatePlanets")
local ShowNotification = Events.UIEvents:WaitForChild("ShowNotification")

local RequestUpgradePlanet = Events.UpgradeEvents:WaitForChild("RequestUpgradePlanet")
local RequestUpgradeMultiPull = Events.UpgradeEvents:WaitForChild("RequestUpgradeMultiPull")
local RequestUpgradeLuck = Events.UpgradeEvents:WaitForChild("RequestUpgradeLuck")

local GetPlayerData = Events.Functions:WaitForChild("GetPlayerData")

-- État global : drapeau "event actif" partagé pour le bonus Solarius
local eventActive = false
_G.GAP_setEventActive = function(active) eventActive = active end

-- Player join : load + setup
Players.PlayerAdded:Connect(function(player)
    DataModule.loadData(player)
    -- Forcer la sauvegarde initiale pour les nouveaux joueurs
    task.delay(2, function()
        if player.Parent then DataModule.saveData(player) end
    end)
end)

Players.PlayerRemoving:Connect(function(player)
    DataModule.saveData(player)
    DataModule.clearCache(player)
end)

game:BindToClose(function()
    for _, player in Players:GetPlayers() do
        DataModule.saveData(player)
    end
end)

-- Auto-save toutes les 60s
task.spawn(function()
    while true do
        task.wait(EconomyConfig.AUTO_SAVE_INTERVAL_SEC)
        for _, player in Players:GetPlayers() do
            DataModule.saveData(player)
        end
    end
end)

-- Tick CC/s (1 Hz)
local acc = 0
RunService.Heartbeat:Connect(function(dt)
    acc = acc + dt
    if acc < 1 then return end
    acc = acc - 1

    for _, player in Players:GetPlayers() do
        local data = DataModule.getData(player)
        if not data then continue end
        local cps = EconomyModule.computePlayerCPS(data, { eventActive = eventActive })
        data.cosmoCoins = data.cosmoCoins + cps
        data.totalCCEarned = (data.totalCCEarned or 0) + cps
        data.totalPlayTime = (data.totalPlayTime or 0) + 1
        UpdateCC:FireClient(player, data.cosmoCoins, cps)
    end
end)

-- Upgrade planète
RequestUpgradePlanet.OnServerEvent:Connect(function(player, planetUuid)
    if type(planetUuid) ~= "string" then return end
    local data = DataModule.getData(player)
    if not data then return end
    local planet = data.planets[planetUuid]
    if not planet then return end
    if planet.level >= EconomyConfig.PLANET_LEVEL_MAX then
        ShowNotification:FireClient(player, "Niveau max atteint", "info", 2)
        return
    end
    local cost = EconomyModule.getNextUpgradeCost(planet)
    if data.cosmoCoins < cost then
        ShowNotification:FireClient(player, "🪙 Pas assez de CC", "warning", 2)
        return
    end
    data.cosmoCoins = data.cosmoCoins - cost
    planet.level = planet.level + 1
    UpdatePlanets:FireClient(player, data.planets)
    UpdateCC:FireClient(player, data.cosmoCoins, EconomyModule.computePlayerCPS(data, { eventActive = eventActive }))
end)

-- Upgrade Multi-Pull
RequestUpgradeMultiPull.OnServerEvent:Connect(function(player)
    local data = DataModule.getData(player)
    if not data then return end
    local current = data.multiPullLevel or 1
    if current >= EconomyConfig.MULTI_PULL_MAX then
        ShowNotification:FireClient(player, "Multi-Pull max", "info", 2)
        return
    end
    local nextLevel = current + 1
    local cost = EconomyConfig.getMultiPullCost(nextLevel)
    if not cost then return end
    if data.cosmoCoins < cost then
        ShowNotification:FireClient(player, "🪙 Pas assez de CC", "warning", 2)
        return
    end
    data.cosmoCoins = data.cosmoCoins - cost
    data.multiPullLevel = nextLevel
    UpdateUpgrades:FireClient(player, data.multiPullLevel, data.luckLevel)
    UpdateCC:FireClient(player, data.cosmoCoins, EconomyModule.computePlayerCPS(data, { eventActive = eventActive }))
    ShowNotification:FireClient(player, ("Multi-Pull lvl %d !"):format(nextLevel), "success", 3)
end)

-- Upgrade Luck
RequestUpgradeLuck.OnServerEvent:Connect(function(player)
    local data = DataModule.getData(player)
    if not data then return end
    local current = data.luckLevel or 1
    if current >= EconomyConfig.LUCK_MAX then
        ShowNotification:FireClient(player, "Luck max", "info", 2)
        return
    end
    local cost = EconomyConfig.computeLuckCost(current)
    if data.cosmoCoins < cost then
        ShowNotification:FireClient(player, "🪙 Pas assez de CC", "warning", 2)
        return
    end
    data.cosmoCoins = data.cosmoCoins - cost
    data.luckLevel = current + 1
    UpdateUpgrades:FireClient(player, data.multiPullLevel, data.luckLevel)
    UpdateCC:FireClient(player, data.cosmoCoins, EconomyModule.computePlayerCPS(data, { eventActive = eventActive }))
    ShowNotification:FireClient(player, ("🍀 Luck lvl %d !"):format(data.luckLevel), "success", 2)
end)

-- RemoteFunction : récupérer ses données complètes (au join)
GetPlayerData.OnServerInvoke = function(player)
    local data = DataModule.getData(player)
    if not data then return nil end
    -- Retourne une copie pour pas que le client puisse muter le cache
    return {
        cosmoCoins = data.cosmoCoins,
        planets = data.planets,
        multiPullLevel = data.multiPullLevel,
        luckLevel = data.luckLevel,
        mutationsCollected = data.mutationsCollected,
        purchases = data.purchases,
    }
end

print("[EconomyManager] ✅ Ready")
