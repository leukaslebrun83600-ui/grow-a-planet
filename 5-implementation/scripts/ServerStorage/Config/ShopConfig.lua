--[[
    ShopConfig — Game Passes et Developer Products
    ⚠️ IMPORTANT : les `id = 0` doivent être remplacés par les vrais IDs Roblox après
    avoir créé les passes et produits sur create.roblox.com.
]]

local ShopConfig = {}

ShopConfig.Gamepasses = {
    VIP            = { id = 0, price = 199 },
    AutoPull       = { id = 0, price = 299 },
    ReduceCooldown = { id = 0, price = 199 },
    MultiPullStart = { id = 0, price = 249 },
    LuckStart      = { id = 0, price = 299 },
    LuckyCharm     = { id = 0, price = 399 },
    MutationMagnet = { id = 0, price = 349 },
    MapSlots       = { id = 0, price = 199 },
    PullHistory    = { id = 0, price = 99 },
}

ShopConfig.DevProducts = {
    Pulls10        = { id = 0, price = 25,  effect = "instant_pulls",   amount = 10 },
    Pulls100       = { id = 0, price = 199, effect = "instant_pulls",   amount = 100 },
    LuckBoost15min = { id = 0, price = 49,  effect = "luck_boost",      durationSec = 900, multiplier = 2 },
    CCBoost15min   = { id = 0, price = 49,  effect = "cc_boost",        durationSec = 900, multiplier = 2 },
    TriggerEvent   = { id = 0, price = 79,  effect = "trigger_event_random" },
    ChooseEvent    = { id = 0, price = 149, effect = "trigger_event_choose" },
    RandomSpray    = { id = 0, price = 99,  effect = "spray_random" },
    SpraySpecificFire  = { id = 0, price = 199, effect = "spray_specific", mutationType = "Fire" },
    SpraySpecificIce   = { id = 0, price = 299, effect = "spray_specific", mutationType = "Ice" },
    SpraySpecificSolar = { id = 0, price = 399, effect = "spray_specific", mutationType = "Solar" },
    SpraySpecificStorm = { id = 0, price = 599, effect = "spray_specific", mutationType = "Storm" },
    SpraySpecificToxic = { id = 0, price = 799, effect = "spray_specific", mutationType = "Toxic" },
    SpraySpecificVoid  = { id = 0, price = 999, effect = "spray_specific", mutationType = "Void" },
    MutationRemover    = { id = 0, price = 149, effect = "muta_remove" },
    CCPackS = { id = 0, price = 49,  effect = "cc_pack", amount = 100000 },
    CCPackM = { id = 0, price = 199, effect = "cc_pack", amount = 1000000 },
    CCPackL = { id = 0, price = 999, effect = "cc_pack", amount = 10000000 },
}

-- Effets gamepass
ShopConfig.GamepassEffects = {
    VIP            = { ccGlobalBonus = 0.10 },
    AutoPull       = { autoPull = true },
    ReduceCooldown = { cooldownSec = 2 },
    MultiPullStart = { multiPullStart = 2 },
    LuckStart      = { luckStart = 25 },
    LuckyCharm     = { luckEffectMultiplier = 1.20 },
    MutationMagnet = { eventHitChanceBonus = 0.25 },
    MapSlots       = { extraSlots = 5 },
    PullHistory    = { pullHistory = true },
}

-- Helper : lookup gamepass par id Roblox
function ShopConfig.findGamepassByRobloxId(robloxId)
    for name, data in pairs(ShopConfig.Gamepasses) do
        if data.id == robloxId then
            return name, data
        end
    end
    return nil, nil
end

function ShopConfig.findDevProductByRobloxId(robloxId)
    for name, data in pairs(ShopConfig.DevProducts) do
        if data.id == robloxId then
            return name, data
        end
    end
    return nil, nil
end

return ShopConfig
