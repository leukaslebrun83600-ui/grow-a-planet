--[[
    ShopManager — gère les Game Passes et Developer Products
    Listens MarketplaceService et applique les effets serveur.
]]

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataModule = require(ServerStorage.Modules.DataModule)
local MutationModule = require(ServerStorage.Modules.MutationModule)
local ShopConfig = require(ServerStorage.Config.ShopConfig)
local MutationsConfig = require(ServerStorage.Config.MutationsConfig)
local PlanetsConfig = require(ServerStorage.Config.PlanetsConfig)

local Events = ReplicatedStorage:WaitForChild("Events")
local ShowNotification = Events.UIEvents:WaitForChild("ShowNotification")
local UpdatePlanets = Events.UIEvents:WaitForChild("UpdatePlanets")
local UpdateIndexes = Events.UIEvents:WaitForChild("UpdateIndexes")

-- ========================================
-- Game Passes
-- ========================================

local function applyGamepass(player, passName)
    local data = DataModule.getData(player)
    if not data then return end
    data.purchases.gamePasses[passName] = true
    ShowNotification:FireClient(player, ("✨ Gamepass activé : %s"):format(passName), "success", 4)
end

local function checkOwnedGamepasses(player)
    -- Vérifie les gamepasses possédés au join (au cas où achat hors-jeu)
    local data = DataModule.getData(player)
    if not data then return end
    for passName, info in pairs(ShopConfig.Gamepasses) do
        if info.id ~= 0 then
            local ok, owned = pcall(function()
                return MarketplaceService:UserOwnsGamePassAsync(player.UserId, info.id)
            end)
            if ok and owned then
                data.purchases.gamePasses[passName] = true
            end
        end
    end
end

Players.PlayerAdded:Connect(function(player)
    task.delay(3, function()
        if player.Parent then checkOwnedGamepasses(player) end
    end)
end)

MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(player, passId, wasPurchased)
    if not wasPurchased then return end
    local name = ShopConfig.findGamepassByRobloxId(passId)
    if name then applyGamepass(player, name) end
end)

-- ========================================
-- Developer Products
-- ========================================

local function findRandomUnmutatedPlanet(data)
    local candidates = {}
    for uuid, p in pairs(data.planets) do
        if p.mutation == nil then
            table.insert(candidates, { uuid = uuid, planet = p })
        end
    end
    if #candidates == 0 then return nil end
    return candidates[math.random(#candidates)]
end

local function applyDevProductEffect(player, productName, productData)
    local data = DataModule.getData(player)
    if not data then return false end
    local effect = productData.effect

    if effect == "instant_pulls" then
        -- Bypass cooldown : performe N pulls instantanés
        -- Pour la simplicité on lui donne l'équivalent en CC pour faire les pulls,
        -- ou alors on déclenche directement N rolls. Ici on déclenche les rolls.
        local PullModule = require(ServerStorage.Modules.PullModule)
        local results = PullModule.rollMultiple(productData.amount or 1, data.luckLevel or 1)
        for _, r in ipairs(results) do
            data.planets[r.planet.uuid] = r.planet
        end
        UpdatePlanets:FireClient(player, data.planets)
        ShowNotification:FireClient(player, ("🎁 %d pulls instantanés"):format(productData.amount or 1),
            "success", 3)

    elseif effect == "luck_boost" then
        data.activeBoosts.luckBoostUntil = math.max(data.activeBoosts.luckBoostUntil or 0, os.time())
            + (productData.durationSec or 900)
        ShowNotification:FireClient(player, "🍀 Luck Boost actif !", "success", 3)

    elseif effect == "cc_boost" then
        data.activeBoosts.ccBoostUntil = math.max(data.activeBoosts.ccBoostUntil or 0, os.time())
            + (productData.durationSec or 900)
        ShowNotification:FireClient(player, "💰 CC Boost actif !", "success", 3)

    elseif effect == "trigger_event_random" then
        if _G.GAP_triggerEvent then _G.GAP_triggerEvent() end

    elseif effect == "trigger_event_choose" then
        -- Pour le MVP : on tire random comme pour trigger_event_random
        -- (ChooseEvent demandera une UI dédiée pour choisir le type)
        if _G.GAP_triggerEvent then _G.GAP_triggerEvent() end

    elseif effect == "spray_random" then
        local entry = findRandomUnmutatedPlanet(data)
        if not entry then
            ShowNotification:FireClient(player, "❌ Aucune planète sans muta", "warning", 3)
            return false
        end
        local mutaType = MutationsConfig.AllTypes[math.random(#MutationsConfig.AllTypes)]
        entry.planet.mutation = mutaType
        data.mutationsCollected[mutaType] = true
        UpdatePlanets:FireClient(player, data.planets)
        ShowNotification:FireClient(player, ("🧪 Random Spray : %s"):format(mutaType), "success", 4)

    elseif effect == "spray_specific" then
        local entry = findRandomUnmutatedPlanet(data)
        if not entry then
            ShowNotification:FireClient(player, "❌ Aucune planète sans muta", "warning", 3)
            return false
        end
        local mutaType = productData.mutationType
        entry.planet.mutation = mutaType
        data.mutationsCollected[mutaType] = true
        UpdatePlanets:FireClient(player, data.planets)
        ShowNotification:FireClient(player, ("✨ Spray %s appliqué !"):format(mutaType), "success", 4)

    elseif effect == "muta_remove" then
        -- Pour le MVP : retire la 1ère muta trouvée (sera amélioré avec UI de sélection)
        for uuid, p in pairs(data.planets) do
            if p.mutation then
                p.mutation = nil
                UpdatePlanets:FireClient(player, data.planets)
                ShowNotification:FireClient(player, "🧹 Mutation retirée", "success", 3)
                return true
            end
        end
        ShowNotification:FireClient(player, "❌ Aucune muta à retirer", "warning", 3)
        return false

    elseif effect == "cc_pack" then
        data.cosmoCoins = data.cosmoCoins + (productData.amount or 0)
        ShowNotification:FireClient(player, ("💰 +%s CC"):format(productData.amount or 0), "success", 4)
    end

    -- Update index
    local mc = 0
    for _, has in pairs(data.mutationsCollected) do
        if has then mc = mc + 1 end
    end
    local pc = 0
    for _ in pairs(data.planets) do pc = pc + 1 end
    UpdateIndexes:FireClient(player, pc, mc)

    return true
end

MarketplaceService.ProcessReceipt = function(receiptInfo)
    local player = Players:GetPlayerByUserId(receiptInfo.PlayerId)
    if not player then return Enum.ProductPurchaseDecision.NotProcessedYet end

    local name, productData
    for n, d in pairs(ShopConfig.DevProducts) do
        if d.id == receiptInfo.ProductId then
            name, productData = n, d
            break
        end
    end
    if not productData then return Enum.ProductPurchaseDecision.NotProcessedYet end

    local ok = applyDevProductEffect(player, name, productData)
    if ok then
        return Enum.ProductPurchaseDecision.PurchaseGranted
    end
    return Enum.ProductPurchaseDecision.NotProcessedYet
end

print("[ShopManager] ✅ Ready")
