# Plan d'implémentation MVP — Grow a Planet

> Statut : **Brouillon v1** — 2026-05-27
> Complément spécifique au projet (le guide [guide.md](guide.md) reste générique).

---

## Ordre de codage chronologique (story par story)

Suivre strictement [epics-stories.md](../4-production/epics-stories.md). Respecter les dépendances.

### Phase A — Fondations (sem 1)
1. `E1-S1` Structure dossiers Roblox
2. `E1-S4` Tous les Config (Planets, Mutations, Events, Economy, Shop)
3. `E1-S6` Types.lua + SharedConfig.lua
4. `E1-S3` RemoteEvents + RemoteFunctions stubs
5. `E1-S2` DataModule (load/save/cache)
6. `E1-S7` BindToClose + retry
7. `E1-S5` Rate limiter

### Phase B — Core Loop minimum jouable (sem 2-3)
8. `E2-S1` PullManager : roll drop rates
9. `E2-S2` Cooldown pull
10. `E2-S4` Tick CC/s 1 Hz
11. `E2-S5` Formule revenu (lvl + muta + effets)
12. `E2-S6` Upgrade planète
13. `E6-S1` HUD basique (CC + CC/s + bouton Pull)
14. `E6-S2` Cooldown overlay
15. `E6-S5` Anim pull reveal
16. `E3-S2` Instance galaxie perso
17. `E2-S7` Placement planète dans galaxie

→ **À ce stade : le jeu est jouable en boucle minimum (pull → CC → upgrade).**

### Phase C — Méta + UI complète (sem 4)
18. `E4-S1` Multi-Pull upgrade
19. `E4-S2` Luck upgrade
20. `E4-S3` Effet Luck sur drop rates
21. `E2-S3` Support Multi-Pull (N planètes par pull)
22. `E4-S4` UI Upgrade panel
23. `E6-S3` Fiche planète
24. `E6-S4` Index planètes
25. `E3-S1` Lobby de base
26. `E3-S4` Téléport Lobby↔Galaxie
27. `E3-S3` Camera orbit
28. `E3-S5` Grille de slots

### Phase D — Events + Mutations (sem 5)
29. `E5-S1` EventsManager scheduler
30. `E5-S2` Drop rate par type d'event
31. `E5-S3` Trajectoire + planètes touchées
32. `E5-S4` Application muta (1 max)
33. `E5-S5` Notification "Event approche"
34. `E5-S6` VFX events (6 types)
35. `E5-S7` VFX mutations sur planète
36. `E5-S8` Mutation Index + récompense 6/6
37. `E6-S6` Notifications toasts

### Phase E — Onboarding + Monétisation (sem 6-7)
38. `E7-S1`–`E7-S6` Onboarding complet
39. `E9-S1` Créer Game Passes Roblox (manuel via dashboard)
40. `E9-S2` Créer Dev Products
41. `E9-S3` ShopManager + MarketplaceService
42. `E9-S4` Auto-Pull
43. `E9-S5` Reduce Cooldown
44. `E9-S6` Mutation Magnet + Lucky Charm
45. `E9-S7` CC Packs
46. `E9-S8` Trigger / Choose Event
47. `E9-S9` UI Shop
48. `E10-S1` OrderedDataStore leaderboards
49. `E10-S2` Update leaderboards
50. `E10-S3` UI Leaderboard

### Phase F — Polish + Launch (sem 8)
51. `E8-S1` à `E8-S10` Assets finalisés (en parallèle dès sem 2)
52. `E6-S7` Settings menu
53. `E6-S8` Adaptation mobile
54. `E11-S1` QA complet
55. `E11-S2` Performance pass mobile
56. `E11-S3` Equilibrage final
57. `E11-S4`–`E11-S5` Icônes + descriptions
58. `E11-S6` Bêta privée 5-10 testeurs
59. `E11-S7` Discord + codes
60. `E11-S8` 🚀 Publication

---

## Configs critiques à coder en premier

Ces 5 fichiers sont la source de vérité. À les valider avant tout code logique :

### `ServerStorage/Config/PlanetsConfig.lua`
```lua
return {
    Communes = {
        { id = "Terra",   priceBase = 250, revenueBase = 5, effect = nil },
        { id = "Aqua",    priceBase = 300, revenueBase = 6, effect = "boost_neighbors_5pct" },
        { id = "Aridia",  priceBase = 200, revenueBase = 7, effect = nil },
        { id = "Flora",   priceBase = 350, revenueBase = 5, effect = "upgrade_speed_neighbors_10pct" },
        { id = "Rochex",  priceBase = 400, revenueBase = 4, effect = "stable_passive" },
        { id = "Glacius", priceBase = 280, revenueBase = 5, effect = "stabilize_neighbors" },
        { id = "Ventus",  priceBase = 320, revenueBase = 6, effect = "boost_per_commune_3pct" },
    },
    Rares = { ... },  -- 5 entrées
    Epiques = { ... },
    Legendaires = { ... },  -- 7 entrées (avec Solarius + Astralys)
    Mythiques = { ... },
}
```

### `ServerStorage/Config/MutationsConfig.lua`
```lua
return {
    Fire   = { multi = 2,  dropRate = 0.30 },
    Ice    = { multi = 3,  dropRate = 0.20 },
    Solar  = { multi = 5,  dropRate = 0.12 },
    Storm  = { multi = 8,  dropRate = 0.05 },
    Toxic  = { multi = 15, dropRate = 0.02 },
    Void   = { multi = 25, dropRate = 0.005 },
}
```

### `ServerStorage/Config/EventsConfig.lua`
```lua
return {
    Meteorites    = { mutationType = "Fire",  spawnWeight = 30 },
    IceStorm      = { mutationType = "Ice",   spawnWeight = 25 },
    SolarFlare    = { mutationType = "Solar", spawnWeight = 20 },
    LightningStorm= { mutationType = "Storm", spawnWeight = 15 },
    ToxicCloud    = { mutationType = "Toxic", spawnWeight = 8 },
    BlackHole     = { mutationType = "Void",  spawnWeight = 2 },

    MIN_INTERVAL_SEC = 180,
    MAX_INTERVAL_SEC = 480,
    EVENT_DURATION_SEC = 30,
    WARNING_BEFORE_SEC = 5,
}
```

### `ServerStorage/Config/EconomyConfig.lua`
```lua
return {
    REVENUE_GROWTH = 1.08,         -- revenue = base × 1.08^(lvl-1)
    UPGRADE_COST_GROWTH = 1.12,    -- cost = base × 1.12^(lvl-1)
    PLANET_LEVEL_MAX = 75,

    PULL_COOLDOWN_SEC = 5,
    PULL_COST_CC = 0,              -- gratuit

    MULTI_PULL_MAX = 6,
    MULTI_PULL_COSTS = { 0, 50000, 500000, 5000000, 100000000, 2000000000 },

    LUCK_MAX = 100,
    LUCK_COST_BASE = 500,
    LUCK_COST_GROWTH = 1.22,       -- cost(lvl) = 500 × 1.22^lvl

    -- Drop rates par rareté (luck 1 → luck 100)
    DROP_RATES_LUCK_1 = {
        Commune = 0.70, Rare = 0.20, Epique = 0.08, Legendaire = 0.019, Mythique = 0.001
    },
    DROP_RATES_LUCK_100 = {
        Commune = 0.30, Rare = 0.30, Epique = 0.20, Legendaire = 0.15, Mythique = 0.05
    },
}
```

### `ServerStorage/Config/ShopConfig.lua`
```lua
return {
    Gamepasses = {
        VIP            = { id = 0, price = 199 },  -- IDs à renseigner après création
        AutoPull       = { id = 0, price = 299 },
        ReduceCooldown = { id = 0, price = 199 },
        MultiPullStart = { id = 0, price = 249 },
        LuckStart      = { id = 0, price = 299 },
        LuckyCharm     = { id = 0, price = 399 },
        MutationMagnet = { id = 0, price = 349 },
        MapSlots       = { id = 0, price = 199 },
        PullHistory    = { id = 0, price = 99 },
    },
    DevProducts = {
        Pulls10        = { id = 0, price = 25 },
        Pulls100       = { id = 0, price = 199 },
        LuckBoost15min = { id = 0, price = 49 },
        CCBoost15min   = { id = 0, price = 49 },
        TriggerEvent   = { id = 0, price = 79 },
        ChooseEvent    = { id = 0, price = 149 },
        RandomSpray    = { id = 0, price = 99 },
        SpraySpecific = {
            Fire  = { id = 0, price = 199 },
            Ice   = { id = 0, price = 299 },
            Solar = { id = 0, price = 399 },
            Storm = { id = 0, price = 599 },
            Toxic = { id = 0, price = 799 },
            Void  = { id = 0, price = 999 },
        },
        MutationRemover = { id = 0, price = 149 },
        CCPackS = { id = 0, price = 49 },
        CCPackM = { id = 0, price = 199 },
        CCPackL = { id = 0, price = 999 },
    },
}
```

---

## Snippets clés à anticiper

### Tick CC/s (EconomyManager)
```lua
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local accumulator = 0
RunService.Heartbeat:Connect(function(dt)
    accumulator = accumulator + dt
    if accumulator < 1 then return end
    accumulator = accumulator - 1

    for _, player in Players:GetPlayers() do
        local data = DataModule.getData(player)
        if not data then continue end
        local cps = computeCCPerSec(data)  -- formule complète
        data.cosmoCoins = data.cosmoCoins + cps
        UpdateCC:FireClient(player, data.cosmoCoins, cps)
    end
end)
```

### Roll planète selon Luck (PullManager)
```lua
local function rollPlanetForPlayer(player)
    local data = DataModule.getData(player)
    local rarities = interpolateDropRates(data.luckLevel) -- entre LUCK_1 et LUCK_100
    local rarity = weightedRandom(rarities)
    local pool = PlanetsConfig[rarity]
    local planet = pool[math.random(#pool)]
    return planet
end
```

### Application muta (MutationsManager)
```lua
local function tryApplyMutation(player, planetUuid, eventType)
    local data = DataModule.getData(player)
    local planet = data.planets[planetUuid]
    if planet.mutation ~= nil then return false end  -- déjà mutée, échec

    local mutaType = EventsConfig[eventType].mutationType
    local mutaCfg = MutationsConfig[mutaType]
    if math.random() > mutaCfg.dropRate then return false end

    planet.mutation = mutaType
    data.mutationsCollected[mutaType] = true
    MutationApplied:FireClient(player, planetUuid, mutaType)
    return true
end
```

---

## Critères "MVP prêt à lancer"

- [ ] 30 min de jeu sans crash
- [ ] DataStore : sauvegarde + restore parfaits
- [ ] Tuto : nouveau joueur comprend en 5 min sans aide
- [ ] Pull cooldown 5 s strict serveur (impossibilité de cheat)
- [ ] Au moins 1 event observable en 5 min de jeu test
- [ ] 6 mutations distinctes visuellement
- [ ] Gamepass Auto-Pull fonctionne (paid Robux test)
- [ ] Mobile : 30 FPS minimum sur device milieu de gamme
- [ ] Pas de pay-to-win identifiable
- [ ] Page Roblox publique avec icône + 3 thumbnails

---

## Après le launch

1. **Semaine 1 post-launch** : hotfixes critiques uniquement
2. **Semaine 2-4** : équilibrage des prix, des drop rates, du cooldown selon analytics
3. **Mois 2** : shop "Remover / Spray" + premier event saisonnier
4. **Mois 3** : Cosmic Boss + leaderboards globaux mensuels
5. **Mois 4-6** : Battle Pass + Cosmic Clans + trading

Cf [PRD 13 — Événements](../2-game-design/13-evenements.md) pour la cadence d'updates.
