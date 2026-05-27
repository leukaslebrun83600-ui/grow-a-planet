--[[
    DataModule — sauvegarde / chargement / cache des PlayerData
    Source unique de vérité pour les données joueur en mémoire.
]]

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")

local EconomyConfig = require(ServerStorage.Config.EconomyConfig)
local Utils = require(game:GetService("ReplicatedStorage").Modules.Utils)

local DataModule = {}

local DATASTORE_NAME = "PlayerData_v1"
local KEY_PREFIX = "Player_"

local dataStore = DataStoreService:GetDataStore(DATASTORE_NAME)
local cache = {}  -- [userId] = PlayerData

-- Default data pour nouveau joueur
local function getDefaultData()
    local now = os.time()
    return {
        version = 1,
        firstJoin = now,
        lastJoin = now,
        totalPlayTime = 0,

        cosmoCoins = 0,
        totalCCEarned = 0,

        planets = {},

        multiPullLevel = 1,
        luckLevel = 1,

        mutationsCollected = {},

        purchases = {
            gamePasses = {},
        },

        activeBoosts = {
            luckBoostUntil = 0,
            ccBoostUntil = 0,
        },

        settings = {
            musicVolume = 0.5,
            sfxVolume = 1.0,
            graphicsMode = "high",
        },

        lastDailyReward = 0,
        dailyStreak = 0,
        lastPullAt = 0,
    }
end

-- Migration future entre versions (v1 → v2 ajoutera des champs ici)
local function migrate(data)
    -- Pour l'instant, juste s'assurer que les champs par défaut existent
    local default = getDefaultData()
    for k, v in pairs(default) do
        if data[k] == nil then
            data[k] = v
        end
    end
    return data
end

function DataModule.loadData(player)
    local key = KEY_PREFIX .. player.UserId
    local success, result

    for attempt = 1, EconomyConfig.DATASTORE_RETRY_COUNT do
        success, result = pcall(function()
            return dataStore:GetAsync(key)
        end)
        if success then break end
        warn(("[Data] Load attempt %d failed for %s: %s"):format(attempt, player.Name, tostring(result)))
        task.wait(2 ^ attempt)
    end

    local data
    if success and result then
        data = migrate(result)
        data.lastJoin = os.time()
    else
        data = getDefaultData()
        print(("[Data] New player: %s"):format(player.Name))
    end

    cache[player.UserId] = data
    return data
end

function DataModule.saveData(player)
    local data = cache[player.UserId]
    if not data then return false end

    local key = KEY_PREFIX .. player.UserId
    local snapshot = Utils.deepCopy(data)

    local success, err
    for attempt = 1, EconomyConfig.DATASTORE_RETRY_COUNT do
        success, err = pcall(function()
            dataStore:SetAsync(key, snapshot)
        end)
        if success then break end
        warn(("[Data] Save attempt %d failed for %s: %s"):format(attempt, player.Name, tostring(err)))
        task.wait(2 ^ attempt)
    end

    if not success then
        warn(("[Data] ⚠️ FINAL SAVE FAILED for %s"):format(player.Name))
    end
    return success
end

function DataModule.getData(player)
    return cache[player.UserId]
end

function DataModule.clearCache(player)
    cache[player.UserId] = nil
end

function DataModule.getAllCached()
    return cache
end

return DataModule
