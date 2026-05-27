--[[
    LeverBuilder.server.lua — crée le PullLever au runtime si pas déjà présent
    Placeholder visuel : un socle + une tige + une boule en haut. À remplacer par
    un vrai modèle 3D plus tard (garder le nom "PullLever" et le ProximityPrompt enfant).
]]

local Workspace = game:GetService("Workspace")

local function createLever()
    -- Position : rapprochée du spawn (8 studs au lieu de 20)
    local leverX, leverZ = 0, 8

    -- Socle (cylindre plat)
    local base = Instance.new("Part")
    base.Name = "LeverBase"
    base.Anchored = true
    base.CanCollide = true
    base.Shape = Enum.PartType.Cylinder
    base.Size = Vector3.new(2, 8, 8)
    base.Position = Vector3.new(leverX, 1, leverZ)
    base.Orientation = Vector3.new(0, 0, 90)
    base.Color = Color3.fromRGB(60, 60, 80)
    base.Material = Enum.Material.Metal
    base.Parent = Workspace

    -- Tige du levier
    local pole = Instance.new("Part")
    pole.Name = "LeverPole"
    pole.Anchored = true
    pole.CanCollide = false
    pole.Size = Vector3.new(0.5, 4, 0.5)
    pole.Position = Vector3.new(leverX, 4, leverZ)
    pole.Color = Color3.fromRGB(180, 180, 200)
    pole.Material = Enum.Material.Metal
    pole.Parent = Workspace

    -- Boule en haut (la planète "active" à pull) — on construit tout PUIS on parent
    local ball = Instance.new("Part")
    ball.Name = "PullLever"
    ball.Anchored = true
    ball.CanCollide = true
    ball.Shape = Enum.PartType.Ball
    ball.Size = Vector3.new(3, 3, 3)
    ball.Position = Vector3.new(leverX, 7, leverZ)
    ball.Color = Color3.fromRGB(157, 78, 221)
    ball.Material = Enum.Material.Neon

    -- ProximityPrompt sur la boule
    local prompt = Instance.new("ProximityPrompt")
    prompt.Name = "Prompt"
    prompt.ActionText = "Pull"
    prompt.ObjectText = "🎰 Cosmic Roller"
    prompt.HoldDuration = 0
    prompt.MaxActivationDistance = 30
    prompt.KeyboardKeyCode = Enum.KeyCode.E
    prompt.RequiresLineOfSight = false
    prompt.Parent = ball

    -- BillboardGui
    local bg = Instance.new("BillboardGui")
    bg.Size = UDim2.new(0, 200, 0, 50)
    bg.StudsOffset = Vector3.new(0, 3, 0)
    bg.AlwaysOnTop = true
    bg.Parent = ball

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(0, 245, 255)
    label.Font = Enum.Font.GothamBlack
    label.TextScaled = true
    label.Text = "🎰 PULL [E]"
    label.TextStrokeTransparency = 0.5
    label.Parent = bg

    -- Parent EN DERNIER (déclenche DescendantAdded avec le prompt déjà en place)
    ball.Parent = Workspace
end

-- Crée seulement si pas déjà là
if not Workspace:FindFirstChild("PullLever") then
    createLever()
    print("[LeverBuilder] ✅ PullLever créé en (0, 7, 20)")
else
    print("[LeverBuilder] PullLever déjà présent, skip")
end
