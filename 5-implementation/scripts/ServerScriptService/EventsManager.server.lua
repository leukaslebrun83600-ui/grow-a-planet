--[[
    EventsManager — orchestre les events de map server-wide + applique les mutations
]]

local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataModule = require(ServerStorage.Modules.DataModule)
local MutationModule = require(ServerStorage.Modules.MutationModule)
local EventsConfig = require(ServerStorage.Config.EventsConfig)
local ShopConfig = require(ServerStorage.Config.ShopConfig)

local Events = ReplicatedStorage:WaitForChild("Events")
local EventIncoming = Events.EventsEvents:WaitForChild("EventIncoming")
local EventStarted = Events.EventsEvents:WaitForChild("EventStarted")
local MutationApplied = Events.EventsEvents:WaitForChild("MutationApplied")
local UpdateIndexes = Events.UIEvents:WaitForChild("UpdateIndexes")
local UpdatePlanets = Events.UIEvents:WaitForChild("UpdatePlanets")
local ShowNotification = Events.UIEvents:WaitForChild("ShowNotification")

local function applyEventToAllPlayers(eventType)
    for _, player in Players:GetPlayers() do
        local data = DataModule.getData(player)
        if not data then continue end

        -- Mutation Magnet gamepass = +25 % chance d'être touché
        local hitFraction = math.random() * (EventsConfig.HIT_FRACTION_MAX - EventsConfig.HIT_FRACTION_MIN)
            + EventsConfig.HIT_FRACTION_MIN
        if data.purchases.gamePasses.MutationMagnet then
            local bonus = ShopConfig.GamepassEffects.MutationMagnet.eventHitChanceBonus or 0
            hitFraction = math.min(1, hitFraction + bonus)
        end

        -- Toxis effect : +15% par exemplaire possédé
        local toxisCount = 0
        for _, p in pairs(data.planets) do
            if p.id == "Toxis" then toxisCount = toxisCount + 1 end
        end
        hitFraction = math.min(1, hitFraction + toxisCount * 0.15)

        -- Sélectionne planètes touchées
        local planetList = {}
        for uuid, p in pairs(data.planets) do
            table.insert(planetList, { uuid = uuid, planet = p })
        end
        if #planetList == 0 then continue end

        -- Mélange aléatoire
        for i = #planetList, 2, -1 do
            local j = math.random(i)
            planetList[i], planetList[j] = planetList[j], planetList[i]
        end

        local hitCount = math.floor(#planetList * hitFraction + 0.5)
        local appliedAny = false
        for i = 1, hitCount do
            local entry = planetList[i]
            local ok, mutaType = MutationModule.tryApplyToPlanet(entry.planet, eventType)
            if ok then
                appliedAny = true
                data.mutationsCollected[mutaType] = true
                MutationApplied:FireClient(player, entry.uuid, mutaType)
            end
        end

        if appliedAny then
            UpdatePlanets:FireClient(player, data.planets)
            local mc = 0
            for _, has in pairs(data.mutationsCollected) do
                if has then mc = mc + 1 end
            end
            local pc = 0
            for _ in pairs(data.planets) do pc = pc + 1 end
            UpdateIndexes:FireClient(player, pc, mc)

            if mc == 6 then
                ShowNotification:FireClient(player, "🌌 Cosmic Collector — Index complet ! +5 % revenu permanent",
                    "success", 6)
            end
        end
    end
end

-- API publique exposée pour le ShopManager (Trigger Event, Choose Event)
_G.GAP_triggerEvent = function(eventType)
    eventType = eventType or MutationModule.pickRandomEventType()
    if not eventType then return end

    local cfg = EventsConfig[eventType]
    if not cfg then return end

    -- Notification incoming
    for _, player in Players:GetPlayers() do
        EventIncoming:FireAllClients(eventType, EventsConfig.WARNING_BEFORE_SEC)
    end
    task.wait(EventsConfig.WARNING_BEFORE_SEC)

    EventStarted:FireAllClients(eventType, { duration = EventsConfig.EVENT_DURATION_SEC })
    if _G.GAP_setEventActive then _G.GAP_setEventActive(true) end

    -- Appliquer après ~50 % de la durée (au pic du visuel)
    task.wait(EventsConfig.EVENT_DURATION_SEC * 0.5)
    applyEventToAllPlayers(eventType)

    -- Fin event
    task.wait(EventsConfig.EVENT_DURATION_SEC * 0.5)
    if _G.GAP_setEventActive then _G.GAP_setEventActive(false) end
end

-- Scheduler aléatoire
task.spawn(function()
    while true do
        local wait = math.random(EventsConfig.MIN_INTERVAL_SEC, EventsConfig.MAX_INTERVAL_SEC)
        task.wait(wait)
        if #Players:GetPlayers() > 0 then
            local evtType = MutationModule.pickRandomEventType()
            _G.GAP_triggerEvent(evtType)
        end
    end
end)

print("[EventsManager] ✅ Ready")
