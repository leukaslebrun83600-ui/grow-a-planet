--[[
    PullModule — logique pure de roll de planète
]]

local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PlanetsConfig = require(ServerStorage.Config.PlanetsConfig)
local EconomyConfig = require(ServerStorage.Config.EconomyConfig)
local Utils = require(ReplicatedStorage.Modules.Utils)

local PullModule = {}

local rarityToList = {
    Commune = PlanetsConfig.Communes,
    Rare = PlanetsConfig.Rares,
    Epique = PlanetsConfig.Epiques,
    Legendaire = PlanetsConfig.Legendaires,
    Mythique = PlanetsConfig.Mythiques,
}

-- Roll une seule planète selon le luck du joueur
function PullModule.rollOnePlanet(luckLevel, luckEffectMultiplier, mythicChanceBonus)
    luckEffectMultiplier = luckEffectMultiplier or 1
    mythicChanceBonus = mythicChanceBonus or 0

    -- Drop rates interpolés
    local rates = EconomyConfig.getDropRates(luckLevel)

    -- Lucky Charm gamepass : boost l'efficacité (rares deviennent plus probables)
    if luckEffectMultiplier > 1 then
        for rarity, r in pairs(rates) do
            if rarity ~= "Commune" then
                rates[rarity] = r * luckEffectMultiplier
            end
        end
    end

    -- Astralys effet : +0.5 % chance Mythique
    if mythicChanceBonus > 0 then
        rates.Mythique = (rates.Mythique or 0) + mythicChanceBonus
    end

    -- Normalisation
    local sum = 0
    for _, r in pairs(rates) do sum = sum + r end
    if sum <= 0 then return nil end
    for rarity, r in pairs(rates) do
        rates[rarity] = r / sum
    end

    -- Tirage rareté puis planète
    local rarity = Utils.weightedRandom(rates)
    local pool = rarityToList[rarity]
    if not pool or #pool == 0 then return nil end

    local cfg = pool[math.random(#pool)]
    return {
        uuid = Utils.uuid(),
        id = cfg.id,
        level = 1,
        mutation = nil,
        position = { x = 0, y = 0, z = 0 }, -- à placer par le serveur
        acquiredAt = os.time(),
    }, rarity
end

-- Roll N planètes (Multi-Pull)
function PullModule.rollMultiple(n, luckLevel, luckEffectMultiplier, mythicChanceBonus)
    local results = {}
    for _ = 1, n do
        local p, r = PullModule.rollOnePlanet(luckLevel, luckEffectMultiplier, mythicChanceBonus)
        if p then table.insert(results, { planet = p, rarity = r }) end
    end
    return results
end

return PullModule
