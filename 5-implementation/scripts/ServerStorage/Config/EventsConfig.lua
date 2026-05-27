--[[
    EventsConfig — les 6 events de map qui déclenchent les mutations
    Les poids (spawnWeight) déterminent la probabilité d'apparition d'un event vs un autre.
]]

local EventsConfig = {
    Meteorites = {
        displayName = "☄️ Pluie de météorites",
        mutationType = "Fire",
        spawnWeight = 30,
    },
    IceStorm = {
        displayName = "❄️ Tempête glaciaire",
        mutationType = "Ice",
        spawnWeight = 25,
    },
    SolarFlare = {
        displayName = "☀️ Éruption solaire",
        mutationType = "Solar",
        spawnWeight = 20,
    },
    LightningStorm = {
        displayName = "⚡ Tempête électrique",
        mutationType = "Storm",
        spawnWeight = 15,
    },
    ToxicCloud = {
        displayName = "☣️ Nuage toxique",
        mutationType = "Toxic",
        spawnWeight = 8,
    },
    BlackHole = {
        displayName = "🕳️ Trou noir",
        mutationType = "Void",
        spawnWeight = 2,
    },
}

-- Constantes de timing
EventsConfig.MIN_INTERVAL_SEC = 180    -- 3 min
EventsConfig.MAX_INTERVAL_SEC = 480    -- 8 min
EventsConfig.EVENT_DURATION_SEC = 30
EventsConfig.WARNING_BEFORE_SEC = 5

-- Fraction de planètes touchées par un event (entre 0 et 1)
EventsConfig.HIT_FRACTION_MIN = 0.3
EventsConfig.HIT_FRACTION_MAX = 0.6

EventsConfig.AllTypes = { "Meteorites", "IceStorm", "SolarFlare", "LightningStorm", "ToxicCloud", "BlackHole" }

return EventsConfig
