--[[
    Types — annotations Luau partagées client + serveur
    Pas de logique, juste des shapes de données pour autocomplete + clarté.
]]

local Types = {}

export type Rarity = "Commune" | "Rare" | "Epique" | "Legendaire" | "Mythique"
export type MutationType = "Fire" | "Ice" | "Solar" | "Storm" | "Toxic" | "Void"
export type EventType = "Meteorites" | "IceStorm" | "SolarFlare" | "LightningStorm" | "ToxicCloud" | "BlackHole"

export type Planet = {
    uuid: string,        -- unique par possession (un joueur peut avoir 2x Terra)
    id: string,          -- ref PlanetsConfig.ById
    level: number,       -- 1 à 75
    mutation: MutationType?,
    position: { x: number, y: number, z: number },
    acquiredAt: number,
}

export type PlayerData = {
    version: number,
    firstJoin: number,
    lastJoin: number,
    totalPlayTime: number,

    cosmoCoins: number,
    totalCCEarned: number,

    planets: { [string]: Planet },

    multiPullLevel: number,
    luckLevel: number,

    mutationsCollected: { [string]: boolean },

    purchases: {
        gamePasses: { [string]: boolean },
    },

    activeBoosts: {
        luckBoostUntil: number,
        ccBoostUntil: number,
    },

    settings: {
        musicVolume: number,
        sfxVolume: number,
        graphicsMode: string,
    },

    lastDailyReward: number,
    dailyStreak: number,
    lastPullAt: number,
}

return Types
