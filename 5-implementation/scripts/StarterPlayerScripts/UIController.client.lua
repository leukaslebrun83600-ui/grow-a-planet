--[[
    UIController.client.lua — UI minimaliste fonctionnelle pour tester en Studio
    Construit un HUD basique 100% en code (à remplacer par des ScreenGui Studio plus tard).
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local SharedConfig = require(ReplicatedStorage.Modules.SharedConfig)
local Utils = require(ReplicatedStorage.Modules.Utils)

local Events = ReplicatedStorage:WaitForChild("Events")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ========================================
-- Build HUD
-- ========================================

local screen = Instance.new("ScreenGui")
screen.Name = "GAP_HUD"
screen.ResetOnSpawn = false
screen.IgnoreGuiInset = true
screen.Parent = playerGui

local function makeLabel(name, parent, props)
    local lbl = Instance.new("TextLabel")
    lbl.Name = name
    lbl.BackgroundTransparency = 0.5
    lbl.BackgroundColor3 = SharedConfig.UI_COLORS.background
    lbl.TextColor3 = SharedConfig.UI_COLORS.text
    lbl.Font = Enum.Font.GothamBold
    lbl.TextScaled = true
    lbl.BorderSizePixel = 0
    lbl.Parent = parent
    for k, v in pairs(props) do lbl[k] = v end
    return lbl
end

-- Top-left : CC + CC/s
local ccLabel = makeLabel("CC", screen, {
    Position = UDim2.new(0, 10, 0, 10),
    Size = UDim2.new(0, 280, 0, 36),
    Text = "🪙 0 CC",
    TextXAlignment = Enum.TextXAlignment.Left,
})
local cpsLabel = makeLabel("CPS", screen, {
    Position = UDim2.new(0, 10, 0, 50),
    Size = UDim2.new(0, 280, 0, 26),
    Text = "⚡ 0/s",
    TextXAlignment = Enum.TextXAlignment.Left,
    TextColor3 = SharedConfig.UI_COLORS.accent,
})

-- Top-right : Indexes
local indexLabel = makeLabel("Index", screen, {
    Position = UDim2.new(1, -290, 0, 10),
    Size = UDim2.new(0, 280, 0, 36),
    Text = "📚 0/29   🧬 0/6",
    TextXAlignment = Enum.TextXAlignment.Right,
})

-- Bottom-center : Pull button
local pullBtn = Instance.new("TextButton")
pullBtn.Name = "PullButton"
pullBtn.Size = UDim2.new(0, 300, 0, 90)
pullBtn.Position = UDim2.new(0.5, -150, 1, -120)
pullBtn.BackgroundColor3 = SharedConfig.UI_COLORS.secondary
pullBtn.TextColor3 = SharedConfig.UI_COLORS.text
pullBtn.Text = "🎰 PULL"
pullBtn.Font = Enum.Font.GothamBlack
pullBtn.TextScaled = true
pullBtn.BorderSizePixel = 0
pullBtn.AutoButtonColor = true
pullBtn.Parent = screen
local corner = Instance.new("UICorner", pullBtn)
corner.CornerRadius = UDim.new(0, 12)

-- Bottom-left : Multi-Pull + Luck (boutons upgrade)
local mpBtn = Instance.new("TextButton")
mpBtn.Name = "MultiPullBtn"
mpBtn.Size = UDim2.new(0, 200, 0, 50)
mpBtn.Position = UDim2.new(0, 10, 1, -130)
mpBtn.BackgroundColor3 = SharedConfig.UI_COLORS.primary
mpBtn.TextColor3 = SharedConfig.UI_COLORS.text
mpBtn.Text = "📈 Multi-Pull lvl 1"
mpBtn.Font = Enum.Font.GothamBold
mpBtn.TextScaled = true
mpBtn.BorderSizePixel = 0
mpBtn.Parent = screen
Instance.new("UICorner", mpBtn).CornerRadius = UDim.new(0, 8)

local luckBtn = Instance.new("TextButton")
luckBtn.Name = "LuckBtn"
luckBtn.Size = UDim2.new(0, 200, 0, 50)
luckBtn.Position = UDim2.new(0, 10, 1, -70)
luckBtn.BackgroundColor3 = SharedConfig.UI_COLORS.primary
luckBtn.TextColor3 = SharedConfig.UI_COLORS.text
luckBtn.Text = "🍀 Luck lvl 1"
luckBtn.Font = Enum.Font.GothamBold
luckBtn.TextScaled = true
luckBtn.BorderSizePixel = 0
luckBtn.Parent = screen
Instance.new("UICorner", luckBtn).CornerRadius = UDim.new(0, 8)

-- Notification toast
local notifLabel = Instance.new("TextLabel")
notifLabel.Size = UDim2.new(0, 500, 0, 50)
notifLabel.Position = UDim2.new(0.5, -250, 0, 100)
notifLabel.BackgroundColor3 = SharedConfig.UI_COLORS.background
notifLabel.BackgroundTransparency = 0.2
notifLabel.TextColor3 = SharedConfig.UI_COLORS.text
notifLabel.Font = Enum.Font.GothamBold
notifLabel.TextScaled = true
notifLabel.Visible = false
notifLabel.BorderSizePixel = 0
notifLabel.Parent = screen
Instance.new("UICorner", notifLabel).CornerRadius = UDim.new(0, 8)

-- ========================================
-- Wire events
-- ========================================

local function ev(cat, name)
    return Events:WaitForChild(cat):WaitForChild(name)
end

local RequestPull = ev("PullEvents", "RequestPull")
local RequestUpgradeMP = ev("UpgradeEvents", "RequestUpgradeMultiPull")
local RequestUpgradeLuck = ev("UpgradeEvents", "RequestUpgradeLuck")

pullBtn.MouseButton1Click:Connect(function()
    RequestPull:FireServer()
end)

mpBtn.MouseButton1Click:Connect(function()
    RequestUpgradeMP:FireServer()
end)

luckBtn.MouseButton1Click:Connect(function()
    RequestUpgradeLuck:FireServer()
end)

ev("UIEvents", "UpdateCC").OnClientEvent:Connect(function(total, perSec)
    ccLabel.Text = ("🪙 %s CC"):format(Utils.formatNumber(total))
    cpsLabel.Text = ("⚡ %s/s"):format(Utils.formatNumber(perSec))
end)

ev("UIEvents", "UpdateIndexes").OnClientEvent:Connect(function(pc, mc)
    indexLabel.Text = ("📚 %d/29   🧬 %d/6"):format(pc, mc)
end)

ev("UpgradeEvents", "UpdateUpgrades").OnClientEvent:Connect(function(mp, luck)
    mpBtn.Text = ("📈 Multi-Pull lvl %d"):format(mp)
    luckBtn.Text = ("🍀 Luck lvl %d"):format(luck)
end)

ev("UIEvents", "ShowNotification").OnClientEvent:Connect(function(text, style, duration)
    notifLabel.Text = text
    notifLabel.Visible = true
    task.delay(duration or 3, function()
        notifLabel.Visible = false
    end)
end)

ev("PullEvents", "PullResult").OnClientEvent:Connect(function(results)
    if #results == 0 then return end
    local msg = ""
    for _, r in ipairs(results) do
        local raCfg = SharedConfig.RARITIES[r.rarity]
        local emoji = raCfg and raCfg.emoji or "•"
        msg = msg .. ("%s %s\n"):format(emoji, r.planet.id)
    end
    notifLabel.Text = "🎰 " .. msg
    notifLabel.Visible = true
    task.delay(3, function() notifLabel.Visible = false end)
end)

ev("EventsEvents", "EventIncoming").OnClientEvent:Connect(function(eventType, secondsBefore)
    notifLabel.Text = ("⚡ %s arrive dans %ds !"):format(eventType, secondsBefore)
    notifLabel.Visible = true
    task.delay(secondsBefore, function() notifLabel.Visible = false end)
end)

ev("EventsEvents", "MutationApplied").OnClientEvent:Connect(function(planetUuid, mutaType)
    notifLabel.Text = ("🌌 Mutation %s appliquée !"):format(mutaType)
    notifLabel.Visible = true
    task.delay(3, function() notifLabel.Visible = false end)
end)

print("[UIController] ✅ HUD prêt")
