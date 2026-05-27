--[[
    MutationsConfig — les 6 mutations + leurs multiplicateurs et drop rates
    Plus le multiplicateur est gros, plus le drop est rare.
]]

local MutationsConfig = {
    Fire  = { multi = 2,  dropRate = 0.30 },
    Ice   = { multi = 3,  dropRate = 0.20 },
    Solar = { multi = 5,  dropRate = 0.12 },
    Storm = { multi = 8,  dropRate = 0.05 },
    Toxic = { multi = 15, dropRate = 0.02 },
    Void  = { multi = 25, dropRate = 0.005 },
}

MutationsConfig.AllTypes = { "Fire", "Ice", "Solar", "Storm", "Toxic", "Void" }

return MutationsConfig
