--[[
    Utils — fonctions utilitaires partagées
]]

local Utils = {}

-- UUID simple (suffisant pour identifier des planètes par joueur)
function Utils.uuid()
    local function s4()
        return string.format("%04x", math.random(0, 0xffff))
    end
    return s4() .. s4() .. "-" .. s4() .. "-" .. s4() .. "-" .. s4() .. s4() .. s4()
end

-- Format des grands nombres : 1234567 → "1.23M"
function Utils.formatNumber(n)
    n = tonumber(n) or 0
    local absN = math.abs(n)
    local sign = n < 0 and "-" or ""
    if absN >= 1e12 then
        return sign .. string.format("%.2fT", absN / 1e12)
    elseif absN >= 1e9 then
        return sign .. string.format("%.2fB", absN / 1e9)
    elseif absN >= 1e6 then
        return sign .. string.format("%.2fM", absN / 1e6)
    elseif absN >= 1e3 then
        return sign .. string.format("%.2fK", absN / 1e3)
    else
        return sign .. tostring(math.floor(absN))
    end
end

-- Roulette pondérée : choisit une clé selon les poids
-- weights = { keyA = 10, keyB = 5, keyC = 1 }
function Utils.weightedRandom(weights)
    local total = 0
    for _, w in pairs(weights) do
        total = total + w
    end
    if total <= 0 then return nil end

    local roll = math.random() * total
    local cumulative = 0
    for key, w in pairs(weights) do
        cumulative = cumulative + w
        if roll <= cumulative then
            return key
        end
    end
    -- fallback (ne devrait pas arriver)
    for key in pairs(weights) do return key end
end

-- Deep copy d'une table (pour DataStore avant write par ex)
function Utils.deepCopy(t)
    if type(t) ~= "table" then return t end
    local copy = {}
    for k, v in pairs(t) do
        copy[k] = Utils.deepCopy(v)
    end
    return copy
end

return Utils
