--[[
    PullManager — gère les pulls de planètes (cooldown, roll, sécurité)
]]

local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local DataModule = require(ServerStorage.Modules.DataModule)
local PullModule = require(ServerStorage.Modules.PullModule)
local EconomyConfig = require(ServerStorage.Config.EconomyConfig)
local ShopConfig = require(ServerStorage.Config.ShopConfig)

local Events = ReplicatedStorage:WaitForChild("Events")
local RequestPull = Events.PullEvents:WaitForChild("RequestPull")
local PullResult = Events.PullEvents:WaitForChild("PullResult")
local UpdatePlanets = Events.UIEvents:WaitForChild("UpdatePlanets")
local UpdateIndexes = Events.UIEvents:WaitForChild("UpdateIndexes")
local ShowNotification = Events.UIEvents:WaitForChild("ShowNotification")

-- Rate-limit simple par joueur
local lastPullByUser = {}

local function getCooldown(playerData)
    if playerData.purchases.gamePasses.ReduceCooldown then
        return EconomyConfig.PULL_COOLDOWN_WITH_GAMEPASS
    end
    return EconomyConfig.PULL_COOLDOWN_SEC
end

local function placePlanetInGalaxy(playerData, planet)
    -- Pour le MVP : positions séquentielles dans une grille 6x6
    local count = 0
    for _ in pairs(playerData.planets) do count = count + 1 end
    local maxSlots = EconomyConfig.MAP_SLOTS_BASE
    if playerData.purchases.gamePasses.MapSlots then
        maxSlots = maxSlots + EconomyConfig.MAP_SLOTS_BONUS_PER_GAMEPASS
    end
    if count >= maxSlots then
        return false -- pas de slot libre
    end
    -- Position simple : grille 6 colonnes
    local col = count % 6
    local row = math.floor(count / 6)
    planet.position = { x = col * 20, y = 5, z = row * 20 }
    playerData.planets[planet.uuid] = planet
    return true
end

local function performPull(player)
    local data = DataModule.getData(player)
    if not data then return end

    -- Cooldown check
    local now = os.time()
    local cooldown = getCooldown(data)
    local lastPull = data.lastPullAt or 0
    if (now - lastPull) < cooldown then
        ShowNotification:FireClient(player, "Cooldown actif…", "info", 1)
        return
    end

    -- Multi-Pull effectif
    local multiPull = data.multiPullLevel or 1
    if data.purchases.gamePasses.MultiPullStart and multiPull < 2 then
        multiPull = math.max(multiPull, 2)
    end

    -- Modificateurs Luck
    local luckLevel = data.luckLevel or 1
    if data.purchases.gamePasses.LuckStart and luckLevel < 25 then
        luckLevel = math.max(luckLevel, 25)
    end
    if (data.activeBoosts.luckBoostUntil or 0) > now then
        luckLevel = math.min(EconomyConfig.LUCK_MAX, luckLevel * 2)
    end

    local luckEffectMulti = 1
    if data.purchases.gamePasses.LuckyCharm then
        luckEffectMulti = (ShopConfig.GamepassEffects.LuckyCharm.luckEffectMultiplier or 1.20)
    end

    -- Bonus passif Astralys (+0.5 % Mythique par exemplaire)
    local astralysBonus = 0
    for _, planet in pairs(data.planets) do
        if planet.id == "Astralys" then
            astralysBonus = astralysBonus + 0.005
        end
    end

    -- Roll
    local results = PullModule.rollMultiple(multiPull, luckLevel, luckEffectMulti, astralysBonus)

    -- Placement
    local placedResults = {}
    for _, r in ipairs(results) do
        if placePlanetInGalaxy(data, r.planet) then
            table.insert(placedResults, r)
        else
            ShowNotification:FireClient(player, "🚫 Map pleine — pull bloqué", "warning", 3)
            break
        end
    end

    if #placedResults == 0 then return end

    data.lastPullAt = now

    -- Push au client
    PullResult:FireClient(player, placedResults)
    UpdatePlanets:FireClient(player, data.planets)

    -- Update Index
    local planetCount = 0
    for _ in pairs(data.planets) do planetCount = planetCount + 1 end
    local mutaCount = 0
    for _, has in pairs(data.mutationsCollected) do if has then mutaCount = mutaCount + 1 end end
    UpdateIndexes:FireClient(player, planetCount, mutaCount)
end

RequestPull.OnServerEvent:Connect(function(player)
    -- Rate-limit hard (anti spam-click si client compromis)
    local now = tick()
    local last = lastPullByUser[player.UserId] or 0
    if now - last < 0.5 then return end
    lastPullByUser[player.UserId] = now

    performPull(player)
end)

-- Hook ProximityPrompt sur tous les Parts "PullLever" dans Workspace
local Workspace = game:GetService("Workspace")

local hookedPrompts = {}

local function hookPrompt(prompt)
    if hookedPrompts[prompt] then return end
    -- On hook tous les ProximityPrompts dont le parent est un Part nommé "PullLever"
    local parent = prompt.Parent
    if not parent or not parent:IsA("BasePart") or parent.Name ~= "PullLever" then return end
    hookedPrompts[prompt] = true
    prompt.Triggered:Connect(function(player)
        print(("[PullManager] Prompt triggered by %s"):format(player.Name))
        local now = tick()
        local last = lastPullByUser[player.UserId] or 0
        if now - last < 0.5 then return end
        lastPullByUser[player.UserId] = now
        performPull(player)
    end)
    print("[PullManager] ✅ Hooked prompt on PullLever")
end

-- Scan initial
for _, d in Workspace:GetDescendants() do
    if d:IsA("ProximityPrompt") then hookPrompt(d) end
end

-- Et écoute les nouveaux ProximityPrompts ajoutés à Workspace
Workspace.DescendantAdded:Connect(function(d)
    if d:IsA("ProximityPrompt") then
        task.wait(0.05)
        hookPrompt(d)
    end
end)

-- Auto-Pull gamepass : tick auto pour les joueurs qui le possèdent
task.spawn(function()
    while true do
        task.wait(1)
        for _, player in Players:GetPlayers() do
            local data = DataModule.getData(player)
            if data and data.purchases.gamePasses.AutoPull then
                local cooldown = getCooldown(data)
                local lastPull = data.lastPullAt or 0
                if (os.time() - lastPull) >= cooldown then
                    performPull(player)
                end
            end
        end
    end
end)

Players.PlayerRemoving:Connect(function(player)
    lastPullByUser[player.UserId] = nil
end)

print("[PullManager] ✅ Ready")
