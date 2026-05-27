--[[
    PlanetsConfig — toutes les planètes du jeu
    Source de vérité serveur. Ne JAMAIS exposer côté client tel quel (le client peut voir
    les noms/effets via SharedConfig si besoin, mais les prix/revenus base restent serveur).
]]

local PlanetsConfig = {}

PlanetsConfig.Communes = {
    { id = "Terra",   displayName = "Terra",   priceBase = 250, revenueBase = 5, effect = nil },
    { id = "Aqua",    displayName = "Aqua",    priceBase = 300, revenueBase = 6, effect = "boost_neighbors_5pct" },
    { id = "Aridia",  displayName = "Aridia",  priceBase = 200, revenueBase = 7, effect = nil },
    { id = "Flora",   displayName = "Flora",   priceBase = 350, revenueBase = 5, effect = "upgrade_speed_neighbors_10pct" },
    { id = "Rochex",  displayName = "Rochex",  priceBase = 400, revenueBase = 4, effect = "stable_passive" },
    { id = "Glacius", displayName = "Glacius", priceBase = 280, revenueBase = 5, effect = "stabilize_neighbors" },
    { id = "Ventus",  displayName = "Ventus",  priceBase = 320, revenueBase = 6, effect = "boost_per_commune_3pct" },
}

PlanetsConfig.Rares = {
    { id = "Pyron",       displayName = "Pyron",        priceBase = 2000, revenueBase = 35, effect = "unstable_variations" },
    { id = "Cryon",       displayName = "Cryon",        priceBase = 2200, revenueBase = 30, effect = "value_plus20_speed_minus10" },
    { id = "Toxis",       displayName = "Toxis",        priceBase = 2500, revenueBase = 28, effect = "event_chance_15pct" },
    { id = "Voltaris",    displayName = "Voltaris",     priceBase = 3000, revenueBase = 32, effect = "global_speed_15pct" },
    { id = "NebulaMinor", displayName = "Nebula Minor", priceBase = 3500, revenueBase = 25, effect = "zone_boost_20pct" },
}

PlanetsConfig.Epiques = {
    { id = "Crystalis", displayName = "Crystalis", priceBase = 15000, revenueBase = 180, effect = "multiply_neighbors_1_25" },
    { id = "Voidra",    displayName = "Voidra",    priceBase = 18000, revenueBase = 220, effect = "drain_boost_1_4" },
    { id = "Plasmor",   displayName = "Plasmor",   priceBase = 20000, revenueBase = 200, effect = "global_boost_25pct" },
    { id = "Orbitron",  displayName = "Orbitron",  priceBase = 22000, revenueBase = 170, effect = "circular_chain" },
    { id = "Duplicara", displayName = "Duplicara", priceBase = 25000, revenueBase = 150, effect = "double_chance_10pct" },
}

PlanetsConfig.Legendaires = {
    { id = "Auroria",    displayName = "Auroria",    priceBase = 120000, revenueBase = 1200, effect = "global_revenue_x2" },
    { id = "Chronos",    displayName = "Chronos",    priceBase = 150000, revenueBase = 900,  effect = "global_speed_x1_5" },
    { id = "Singularis", displayName = "Singularis", priceBase = 180000, revenueBase = 1500, effect = "absorb_boost_massive" },
    { id = "Spectra",    displayName = "Spectra",    priceBase = 200000, revenueBase = 1100, effect = "multi_effects" },
    { id = "Graviton",   displayName = "Graviton",   priceBase = 220000, revenueBase = 1300, effect = "attract_synergies" },
    { id = "Solarius",   displayName = "Solarius",   priceBase = 250000, revenueBase = 1000, effect = "during_event_50pct" },
    { id = "Astralys",   displayName = "Astralys",   priceBase = 280000, revenueBase = 1400, effect = "mythic_chance_0_5pct" },
}

PlanetsConfig.Mythiques = {
    { id = "Eternium",      displayName = "Eternium",       priceBase = 1000000, revenueBase = 8000,  effect = "infinite_scaling" },
    { id = "Omnira",        displayName = "Omnira",         priceBase = 1200000, revenueBase = 7000,  effect = "copy_effects" },
    { id = "GalaxionPrime", displayName = "Galaxion Prime", priceBase = 1500000, revenueBase = 10000, effect = "boost_whole_map" },
    { id = "Abyssion",      displayName = "Abyssion",       priceBase = 2000000, revenueBase = 15000, effect = "risk_reward" },
    { id = "NovaDeus",      displayName = "Nova Deus",      priceBase = 3000000, revenueBase = 20000, effect = "periodic_explosions" },
}

-- Index plat pour lookup rapide par id
PlanetsConfig.ById = {}
for rarity, list in pairs({
    Commune = PlanetsConfig.Communes,
    Rare = PlanetsConfig.Rares,
    Epique = PlanetsConfig.Epiques,
    Legendaire = PlanetsConfig.Legendaires,
    Mythique = PlanetsConfig.Mythiques,
}) do
    for _, p in ipairs(list) do
        local entry = table.clone(p)
        entry.rarity = rarity
        PlanetsConfig.ById[p.id] = entry
    end
end

return PlanetsConfig
