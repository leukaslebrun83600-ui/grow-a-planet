--[[
    EconomyModule — calculs économiques purs (pas d'état, juste des fonctions)
]]

local ServerStorage = game:GetService("ServerStorage")
local EconomyConfig = require(ServerStorage.Config.EconomyConfig)
local MutationsConfig = require(ServerStorage.Config.MutationsConfig)
local PlanetsConfig = require(ServerStorage.Config.PlanetsConfig)

local EconomyModule = {}

-- Revenu d'une seule planète (sans bonus globaux)
function EconomyModule.computePlanetRevenue(planet)
    local cfg = PlanetsConfig.ById[planet.id]
    if not cfg then return 0 end

    local base = EconomyConfig.computeRevenue(cfg.revenueBase, planet.level)
    local mutaMulti = 1
    if planet.mutation then
        local mutaCfg = MutationsConfig[planet.mutation]
        if mutaCfg then mutaMulti = mutaCfg.multi end
    end
    return base * mutaMulti
end

-- Revenu total du joueur (par seconde), incluant bonus globaux
function EconomyModule.computePlayerCPS(playerData, contextFlags)
    contextFlags = contextFlags or {}
    local total = 0
    local hasSolarius = false
    local hasAuroria = false
    local hasPlasmor = false

    for _, planet in pairs(playerData.planets) do
        total = total + EconomyModule.computePlanetRevenue(planet)
        if planet.id == "Solarius" then hasSolarius = true end
        if planet.id == "Auroria" then hasAuroria = true end
        if planet.id == "Plasmor" then hasPlasmor = true end
    end

    -- Effets globaux des planètes
    if hasAuroria then total = total * 2 end
    if hasPlasmor then total = total * 1.25 end
    if hasSolarius and contextFlags.eventActive then total = total * 1.5 end

    -- VIP gamepass
    if playerData.purchases.gamePasses.VIP then
        total = total * 1.10
    end

    -- Boost CC temporaire
    if (playerData.activeBoosts.ccBoostUntil or 0) > os.time() then
        total = total * 2
    end

    -- Bonus amis sur serveur (à implémenter dans Manager si besoin via contextFlags.friendsBonus)
    if contextFlags.friendsBonus then
        total = total * (1 + contextFlags.friendsBonus)
    end

    return total
end

-- Coût d'upgrade d'une planète au prochain niveau
function EconomyModule.getNextUpgradeCost(planet)
    local cfg = PlanetsConfig.ById[planet.id]
    if not cfg then return math.huge end
    return EconomyConfig.computeUpgradeCost(cfg.priceBase, planet.level)
end

return EconomyModule
