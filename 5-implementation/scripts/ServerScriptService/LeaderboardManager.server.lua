--[[
    LeaderboardManager — OrderedDataStores pour les 5 leaderboards
    Met à jour les LB au save (PlayerRemoving + auto-save).
]]

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataModule = require(ServerStorage.Modules.DataModule)
local EconomyModule = require(ServerStorage.Modules.EconomyModule)

local Events = ReplicatedStorage:WaitForChild("Events")
local LeaderboardUpdate = Events.UIEvents:WaitForChild("LeaderboardUpdate")
local GetLeaderboard = Events.Functions:WaitForChild("GetLeaderboard")

local stores = {
    LB_CCPerSec   = DataStoreService:GetOrderedDataStore("LB_CCPerSec_v1"),
    LB_TotalCC    = DataStoreService:GetOrderedDataStore("LB_TotalCC_v1"),
    LB_RareMutas  = DataStoreService:GetOrderedDataStore("LB_RareMutas_v1"),
    LB_LuckLevel  = DataStoreService:GetOrderedDataStore("LB_LuckLevel_v1"),
    LB_IndexPct   = DataStoreService:GetOrderedDataStore("LB_IndexPct_v1"),
}

local TOTAL_PLANETS = 29
local TOTAL_MUTATIONS = 6
local INDEX_TOTAL = TOTAL_PLANETS + TOTAL_MUTATIONS

local function safeSet(store, key, value)
    pcall(function()
        store:SetAsync(key, math.floor(value))
    end)
end

local function updatePlayerLeaderboards(player)
    local data = DataModule.getData(player)
    if not data then return end
    local key = tostring(player.UserId)

    local cps = EconomyModule.computePlayerCPS(data, {})
    safeSet(stores.LB_CCPerSec, key, cps)
    safeSet(stores.LB_TotalCC, key, data.totalCCEarned or 0)

    local rareMutas = 0
    for _, p in pairs(data.planets) do
        if p.mutation == "Toxic" or p.mutation == "Void" then
            rareMutas = rareMutas + 1
        end
    end
    safeSet(stores.LB_RareMutas, key, rareMutas)
    safeSet(stores.LB_LuckLevel, key, data.luckLevel or 1)

    -- Index : planètes uniques possédées + mutas collectées
    local uniqueIds = {}
    for _, p in pairs(data.planets) do uniqueIds[p.id] = true end
    local uniqueCount = 0
    for _ in pairs(uniqueIds) do uniqueCount = uniqueCount + 1 end
    local mutaCount = 0
    for _, has in pairs(data.mutationsCollected) do
        if has then mutaCount = mutaCount + 1 end
    end
    local pct = math.floor(((uniqueCount + mutaCount) / INDEX_TOTAL) * 100)
    safeSet(stores.LB_IndexPct, key, pct)
end

Players.PlayerRemoving:Connect(updatePlayerLeaderboards)

-- Auto-update LBs toutes les 2 min
task.spawn(function()
    while true do
        task.wait(120)
        for _, player in Players:GetPlayers() do
            updatePlayerLeaderboards(player)
        end
    end
end)

-- RemoteFunction : récupérer le top N d'un LB
GetLeaderboard.OnServerInvoke = function(player, lbType, limit)
    limit = tonumber(limit) or 10
    limit = math.clamp(limit, 1, 100)
    local store = stores[lbType]
    if not store then return {} end

    local pages
    local ok, err = pcall(function()
        pages = store:GetSortedAsync(false, limit) -- desc
    end)
    if not ok or not pages then return {} end

    local top = pages:GetCurrentPage()
    local result = {}
    for rank, entry in ipairs(top) do
        local userId = tonumber(entry.key)
        local name = "Unknown"
        if userId then
            local ok2, n = pcall(function() return Players:GetNameFromUserIdAsync(userId) end)
            if ok2 and n then name = n end
        end
        table.insert(result, { rank = rank, userId = userId, name = name, value = entry.value })
    end
    return result
end

print("[LeaderboardManager] ✅ Ready")
