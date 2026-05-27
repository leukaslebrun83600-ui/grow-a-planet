--[[
    PullController.client.lua — animation reveal au-dessus du PullLever
    Quand le serveur push PullResult, on spawn une planète "flottante" au-dessus
    du levier le plus proche, puis elle fade out.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Debris = game:GetService("Debris")

local Modules = ReplicatedStorage:WaitForChild("Modules")
local SharedConfig = require(Modules:WaitForChild("SharedConfig"))

local Events = ReplicatedStorage:WaitForChild("Events")
local PullResult = Events:WaitForChild("PullEvents"):WaitForChild("PullResult")

local player = Players.LocalPlayer

local function findNearestLever()
    local char = player.Character
    if not char or not char.PrimaryPart then return nil end
    local pos = char.PrimaryPart.Position
    local best, bestDist
    for _, d in Workspace:GetDescendants() do
        if d:IsA("BasePart") and d.Name == "PullLever" then
            local dist = (d.Position - pos).Magnitude
            if not bestDist or dist < bestDist then
                best, bestDist = d, dist
            end
        end
    end
    return best
end

local function spawnPlanetVisual(lever, planetData, rarity)
    local raCfg = SharedConfig.RARITIES[rarity] or { color = Color3.new(1, 1, 1) }

    -- Sphère temporaire qui représente la planète
    local sphere = Instance.new("Part")
    sphere.Shape = Enum.PartType.Ball
    sphere.Size = Vector3.new(3, 3, 3)
    sphere.Anchored = true
    sphere.CanCollide = false
    sphere.Material = Enum.Material.Neon
    sphere.Color = raCfg.color
    sphere.Position = lever.Position + Vector3.new(0, 8, 0)
    sphere.Parent = Workspace

    -- BillboardGui avec le nom + rareté
    local bg = Instance.new("BillboardGui")
    bg.Size = UDim2.new(0, 200, 0, 60)
    bg.StudsOffset = Vector3.new(0, 3, 0)
    bg.AlwaysOnTop = true
    bg.Parent = sphere

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 0.3
    label.BackgroundColor3 = Color3.new(0, 0, 0)
    label.TextColor3 = raCfg.color
    label.Font = Enum.Font.GothamBlack
    label.TextScaled = true
    label.Text = ("%s\n%s"):format(planetData.id, rarity)
    label.Parent = bg

    -- Animation : monte + rotation + fade out
    local riseTween = TweenService:Create(sphere, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = lever.Position + Vector3.new(0, 14, 0),
        Transparency = 1,
    })
    riseTween:Play()

    -- Rotation continue
    task.spawn(function()
        local t = 0
        while sphere.Parent and t < 2 do
            sphere.CFrame = sphere.CFrame * CFrame.Angles(0, math.rad(6), 0)
            t = t + 0.03
            task.wait(0.03)
        end
    end)

    Debris:AddItem(sphere, 2.2)
end

PullResult.OnClientEvent:Connect(function(results)
    local lever = findNearestLever()
    if not lever then return end

    -- Spawn séquentiel (0.4s entre chaque pour le multi-pull)
    for i, r in ipairs(results) do
        task.delay((i - 1) * 0.4, function()
            spawnPlanetVisual(lever, r.planet, r.rarity)
        end)
    end
end)

print("[PullController] ✅ Lever animations ready")
