--[[
    MutationModule — logique pure d'application de mutations
]]

local ServerStorage = game:GetService("ServerStorage")
local MutationsConfig = require(ServerStorage.Config.MutationsConfig)
local EventsConfig = require(ServerStorage.Config.EventsConfig)

local MutationModule = {}

-- Tente d'appliquer une mutation à une planète selon un type d'event
-- Retourne (true, mutaType) si appliquée, (false, raison) sinon
function MutationModule.tryApplyToPlanet(planet, eventType, dropRateBonus)
    dropRateBonus = dropRateBonus or 0

    if planet.mutation ~= nil then
        return false, "already_mutated"
    end

    local eventCfg = EventsConfig[eventType]
    if not eventCfg then return false, "invalid_event" end

    local mutaType = eventCfg.mutationType
    local mutaCfg = MutationsConfig[mutaType]
    if not mutaCfg then return false, "invalid_muta" end

    local dropRate = mutaCfg.dropRate + dropRateBonus
    if math.random() > dropRate then
        return false, "roll_failed"
    end

    planet.mutation = mutaType
    return true, mutaType
end

-- Choisit un event aléatoire selon les poids EventsConfig
function MutationModule.pickRandomEventType()
    local weights = {}
    for evtType, cfg in pairs(EventsConfig) do
        if type(cfg) == "table" and cfg.spawnWeight then
            weights[evtType] = cfg.spawnWeight
        end
    end
    local Utils = require(game:GetService("ReplicatedStorage").Modules.Utils)
    return Utils.weightedRandom(weights)
end

return MutationModule
