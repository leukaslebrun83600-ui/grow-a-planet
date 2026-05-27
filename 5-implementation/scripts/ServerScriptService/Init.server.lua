--[[
    Init.server.lua — bootstrap serveur
    - Crée les dossiers et RemoteEvents dans ReplicatedStorage si absents
    - Doit s'exécuter en PREMIER (priorité d'init par défaut OK)
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Liste des dossiers et events à créer
local EVENT_TREE = {
    PullEvents = {
        "RequestPull",          -- Client → Serveur
        "PullResult",           -- Serveur → Client
    },
    UpgradeEvents = {
        "RequestUpgradePlanet",
        "RequestUpgradeMultiPull",
        "RequestUpgradeLuck",
        "UpdateUpgrades",
    },
    EventsEvents = {
        "EventIncoming",
        "EventStarted",
        "MutationApplied",
    },
    ShopEvents = {
        "RequestUseConsumable",
    },
    UIEvents = {
        "UpdateCC",
        "UpdatePlanets",
        "UpdateIndexes",
        "ShowNotification",
        "LeaderboardUpdate",
        "RequestVisitGalaxy",
    },
}

local function ensureFolder(parent, name)
    local f = parent:FindFirstChild(name)
    if not f then
        f = Instance.new("Folder")
        f.Name = name
        f.Parent = parent
    end
    return f
end

local function ensureRemoteEvent(parent, name)
    local r = parent:FindFirstChild(name)
    if not r then
        r = Instance.new("RemoteEvent")
        r.Name = name
        r.Parent = parent
    end
    return r
end

local function ensureRemoteFunction(parent, name)
    local r = parent:FindFirstChild(name)
    if not r then
        r = Instance.new("RemoteFunction")
        r.Name = name
        r.Parent = parent
    end
    return r
end

local eventsRoot = ensureFolder(ReplicatedStorage, "Events")

for category, eventNames in pairs(EVENT_TREE) do
    local catFolder = ensureFolder(eventsRoot, category)
    for _, evtName in ipairs(eventNames) do
        ensureRemoteEvent(catFolder, evtName)
    end
end

-- RemoteFunctions (request-response)
local funcsFolder = ensureFolder(eventsRoot, "Functions")
ensureRemoteFunction(funcsFolder, "GetPlayerData")
ensureRemoteFunction(funcsFolder, "GetLeaderboard")
ensureRemoteFunction(funcsFolder, "GetGalaxySnapshot")

print("[Init] ✅ Events tree ready")
