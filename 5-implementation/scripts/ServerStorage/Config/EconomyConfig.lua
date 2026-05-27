--[[
    EconomyConfig — toutes les constantes économiques du jeu
    Source unique de vérité pour les formules.
]]

local EconomyConfig = {}

-- Planet upgrades
EconomyConfig.REVENUE_GROWTH = 1.08          -- revenue(lvl) = base × 1.08^(lvl-1)
EconomyConfig.UPGRADE_COST_GROWTH = 1.12     -- cost(lvl) = priceBase × 1.12^(lvl-1)
EconomyConfig.PLANET_LEVEL_MAX = 75

-- Pull
EconomyConfig.PULL_COOLDOWN_SEC = 5
EconomyConfig.PULL_COOLDOWN_WITH_GAMEPASS = 2 -- avec "Reduce Cooldown"
EconomyConfig.PULL_COST_CC = 0                -- gratuit

-- Multi-Pull (lvl 1 à 6)
EconomyConfig.MULTI_PULL_MAX = 6
EconomyConfig.MULTI_PULL_COSTS = {
    -- index = niveau cible. costs[2] = coût pour passer du lvl 1 → lvl 2
    [2] = 50000,
    [3] = 500000,
    [4] = 5000000,
    [5] = 100000000,
    [6] = 2000000000,
}

-- Luck (lvl 1 à 100)
EconomyConfig.LUCK_MAX = 100
EconomyConfig.LUCK_COST_BASE = 500
EconomyConfig.LUCK_COST_GROWTH = 1.22

-- Drop rates (interpolation linéaire entre LUCK_1 et LUCK_100)
EconomyConfig.DROP_RATES_LUCK_1 = {
    Commune = 0.70,
    Rare = 0.20,
    Epique = 0.08,
    Legendaire = 0.019,
    Mythique = 0.001,
}
EconomyConfig.DROP_RATES_LUCK_100 = {
    Commune = 0.30,
    Rare = 0.30,
    Epique = 0.20,
    Legendaire = 0.15,
    Mythique = 0.05,
}

-- Galaxie
EconomyConfig.MAP_SLOTS_BASE = 12
EconomyConfig.MAP_SLOTS_BONUS_PER_GAMEPASS = 5

-- Save / Load
EconomyConfig.AUTO_SAVE_INTERVAL_SEC = 60
EconomyConfig.DATASTORE_RETRY_COUNT = 3

-- Anti-cheat
EconomyConfig.RATE_LIMIT_EVENTS_PER_SEC = 10

-- Helpers
function EconomyConfig.computeRevenue(revenueBase, level)
    return revenueBase * (EconomyConfig.REVENUE_GROWTH ^ (level - 1))
end

function EconomyConfig.computeUpgradeCost(priceBase, level)
    return math.floor(priceBase * (EconomyConfig.UPGRADE_COST_GROWTH ^ (level - 1)))
end

function EconomyConfig.computeLuckCost(level)
    return math.floor(EconomyConfig.LUCK_COST_BASE * (EconomyConfig.LUCK_COST_GROWTH ^ level))
end

function EconomyConfig.getMultiPullCost(targetLevel)
    return EconomyConfig.MULTI_PULL_COSTS[targetLevel]
end

-- Drop rates interpolés selon luck
function EconomyConfig.getDropRates(luckLevel)
    local t = (luckLevel - 1) / (EconomyConfig.LUCK_MAX - 1) -- 0 à 1
    t = math.clamp(t, 0, 1)
    local result = {}
    for rarity, rate1 in pairs(EconomyConfig.DROP_RATES_LUCK_1) do
        local rate100 = EconomyConfig.DROP_RATES_LUCK_100[rarity]
        result[rarity] = rate1 + (rate100 - rate1) * t
    end
    return result
end

return EconomyConfig
