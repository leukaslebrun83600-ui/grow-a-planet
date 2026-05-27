--[[
    SharedConfig — constantes utilisables côté client (UI, affichage)
    Ne PAS mettre de données sensibles (drop rates, formules économiques)
    Le serveur peut donner d'autres infos à la demande via RemoteFunctions.
]]

local SharedConfig = {}

SharedConfig.GAME_NAME = "Grow a Planet"
SharedConfig.CURRENCY_NAME = "CosmoCoins"
SharedConfig.CURRENCY_SHORT = "CC"
SharedConfig.CURRENCY_ICON = "🪙"

SharedConfig.RARITIES = {
    Commune    = { color = Color3.fromRGB(74, 222, 128),  emoji = "🟢", order = 1 },
    Rare       = { color = Color3.fromRGB(59, 130, 246),  emoji = "🔵", order = 2 },
    Epique     = { color = Color3.fromRGB(168, 85, 247),  emoji = "🟣", order = 3 },
    Legendaire = { color = Color3.fromRGB(250, 204, 21),  emoji = "🟡", order = 4 },
    Mythique   = { color = Color3.fromRGB(239, 68, 68),   emoji = "🔴", order = 5 },
}

SharedConfig.MUTATIONS = {
    Fire  = { color = Color3.fromRGB(239, 68, 68),   emoji = "🔥" },
    Ice   = { color = Color3.fromRGB(34, 211, 238),  emoji = "❄️" },
    Solar = { color = Color3.fromRGB(250, 204, 21),  emoji = "☀️" },
    Storm = { color = Color3.fromRGB(99, 102, 241),  emoji = "⚡" },
    Toxic = { color = Color3.fromRGB(132, 204, 22),  emoji = "☣️" },
    Void  = { color = Color3.fromRGB(88, 28, 135),   emoji = "🕳️" },
}

SharedConfig.UI_COLORS = {
    primary = Color3.fromRGB(27, 42, 78),
    secondary = Color3.fromRGB(157, 78, 221),
    accent = Color3.fromRGB(0, 245, 255),
    background = Color3.fromRGB(15, 23, 42),
    text = Color3.fromRGB(241, 245, 249),
    textDim = Color3.fromRGB(148, 163, 184),
}

return SharedConfig
