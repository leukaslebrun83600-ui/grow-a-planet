# Architecture Technique — Grow a Planet

> Statut : **Brouillon v1** — 2026-05-27
> Plan technique complet pour Roblox Studio.

---

## Vue d'ensemble

### Stack technique

| Composant | Technologie |
|-----------|------------|
| **Engine** | Roblox Studio |
| **Langage** | Luau |
| **Persistence** | DataStoreService (+ OrderedDataStore pour leaderboards) |
| **Communication** | RemoteEvents / RemoteFunctions |
| **UI** | ScreenGui (responsive PC + mobile) |
| **Audio** | SoundService |
| **Chat** | TextChatService |
| **Pricing** | MarketplaceService (gamepass + dev products) |

### Architecture client/serveur

```
┌─────────────────────────────────────────────────────┐
│                    SERVEUR                           │
│  ServerScriptService/                                │
│  ├── Init.server.lua            (bootstrap)          │
│  ├── GameManager.server.lua     (orchestration)      │
│  ├── DataManager.server.lua     (DataStore)          │
│  ├── PullManager.server.lua     (logique pull)       │
│  ├── EconomyManager.server.lua  (CC tick + upgrades) │
│  ├── EventsManager.server.lua   (map events)         │
│  ├── MutationsManager.server.lua(application mutas)  │
│  ├── ShopManager.server.lua     (gamepass + dev prod)│
│  └── LeaderboardManager.server  (OrderedDataStore)   │
│                                                       │
│  ServerStorage/                                       │
│  ├── Modules/                                         │
│  └── Data/  (configs en read-only serveur)            │
├──────────────────────┬───────────────────────────────┤
│   RemoteEvents       │   RemoteFunctions             │
├──────────────────────┴───────────────────────────────┤
│                    CLIENT                             │
│  StarterPlayerScripts/                                │
│  ├── Init.client.lua                                  │
│  ├── UIController.client.lua    (HUD, menus)         │
│  ├── PullController.client.lua  (anim pull)          │
│  ├── EventsController.client.lua(VFX events de map)  │
│  ├── CameraController.client.lua(orbit galaxie)      │
│  └── SoundController.client.lua (SFX, music)         │
│                                                       │
│  ReplicatedStorage/                                   │
│  ├── Modules/    (Types, Utils, Config partagée)     │
│  ├── Events/     (RemoteEvents)                       │
│  └── Assets/     (planètes templates, UI templates)   │
└─────────────────────────────────────────────────────┘
```

### Règle d'or
- **Tous les calculs CC, drop rates, mutations** = serveur uniquement
- **Toute UI, animation, son, caméra** = client
- **Configs (prix, drop rates, formules)** = partagées (ReplicatedStorage) mais source de vérité = serveur

---

## Structure des dossiers

```
game/
├── Workspace/
│   ├── Lobby/
│   │   ├── Spawn/
│   │   ├── NPCs/        (Tuto, Daily, Shop, Promo)
│   │   └── Leaderboards/
│   └── GalaxyTemplate/  (template clone par joueur)
│
├── ServerScriptService/
│   ├── Init.server.lua
│   ├── GameManager.server.lua
│   ├── DataManager.server.lua
│   ├── PullManager.server.lua
│   ├── EconomyManager.server.lua
│   ├── EventsManager.server.lua
│   ├── MutationsManager.server.lua
│   ├── ShopManager.server.lua
│   └── LeaderboardManager.server.lua
│
├── ServerStorage/
│   ├── Modules/
│   │   ├── DataModule.lua
│   │   ├── PullModule.lua
│   │   ├── EconomyModule.lua
│   │   ├── EventsModule.lua
│   │   └── MutationModule.lua
│   ├── PlanetTemplates/    (29 planètes 3D + scripts)
│   ├── MutationVFX/        (6 effets visuels muta)
│   ├── EventVFX/           (6 effets visuels events)
│   └── Config/
│       ├── PlanetsConfig.lua    (liste 29 planètes)
│       ├── MutationsConfig.lua  (6 mutas + multis + drops)
│       ├── EventsConfig.lua     (6 events + fréquences)
│       ├── EconomyConfig.lua    (formules CC, upgrades)
│       └── ShopConfig.lua       (gamepass + dev products)
│
├── ReplicatedStorage/
│   ├── Modules/
│   │   ├── Types.lua
│   │   ├── Utils.lua
│   │   └── SharedConfig.lua   (constantes UI-safe)
│   ├── Events/
│   │   ├── PullEvents/
│   │   ├── UpgradeEvents/
│   │   ├── EventsEvents/
│   │   ├── ShopEvents/
│   │   └── UIEvents/
│   └── Assets/
│       ├── UI/    (templates HUD, menus)
│       ├── SFX/
│       └── Music/
│
├── StarterGui/
│   ├── HUD/
│   ├── Menus/    (Index, Upgrade, Shop, Leaderboard)
│   └── Notifications/
│
├── StarterPlayerScripts/
│   └── [Controllers client]
│
├── Lighting/      (Future Lighting + Glow)
└── SoundService/  (Musiques + SFX bus)
```

---

## Schéma DataStore

```lua
PlayerData = {
    version = 1,
    firstJoin = timestamp,
    lastJoin = timestamp,
    totalPlayTime = number,

    -- Économie
    cosmoCoins = number,
    totalCCEarned = number,  -- pour leaderboard global

    -- Planètes possédées
    planets = {
        [uuid] = {
            id = "Pyron",       -- ref PlanetsConfig
            level = number,     -- 1 à 75
            mutation = "Fire" or nil,
            placedAt = {x, y, z}, -- position dans la galaxie
            acquiredAt = timestamp,
        },
    },

    -- Upgrades méta
    multiPullLevel = number,   -- 1 à 6
    luckLevel = number,        -- 1 à 100

    -- Mutations Index
    mutationsCollected = {
        Fire = bool,
        Ice = bool,
        Solar = bool,
        Storm = bool,
        Toxic = bool,
        Void = bool,
    },

    -- Achats
    purchases = {
        gamePasses = { [passId] = true },
    },

    -- Boosts temporaires
    activeBoosts = {
        luckBoostUntil = timestamp or 0,
        ccBoostUntil = timestamp or 0,
    },

    -- Settings
    settings = {
        musicVolume = number,
        sfxVolume = number,
        graphicsMode = "low" | "medium" | "high",
    },

    -- Login / Daily
    lastDailyReward = timestamp,
    dailyStreak = number,
}
```

### Stratégie de sauvegarde

| | Détail |
|---|--------|
| **Fréquence auto-save** | Toutes les 60 s (revenu continu = data critique) |
| **Save on leave** | OUI — PlayerRemoving + BindToClose |
| **Retry** | 3 tentatives avec backoff exponentiel (1s, 2s, 4s) |
| **Backup pre-write** | Conserver l'ancien snapshot avant overwrite |
| **Migrations** | Champ `version` checked au load, fonction `migrate_v1_to_v2()` etc |

### Leaderboards (OrderedDataStore séparés)

| Leaderboard | Clé | Valeur |
|-------------|-----|--------|
| `LB_CCPerSec` | userId | CC/s actuel |
| `LB_TotalCC` | userId | Total CC cumulés |
| `LB_RareMutas` | userId | Nombre de Toxic + Void mutas possédées |
| `LB_LuckLevel` | userId | Luck level atteint |
| `LB_IndexPct` | userId | % de l'Index complété |

---

## Map des RemoteEvents

### Client → Serveur

| Event | Payload | Validation serveur |
|-------|---------|---------------------|
| `RequestPull` | `{}` | Cooldown 5 s respecté, multiPullLevel valide |
| `RequestUpgradePlanet` | `{ planetUuid }` | Possession + CC suffisants |
| `RequestUpgradeMultiPull` | `{}` | CC suffisants + lvl < 6 |
| `RequestUpgradeLuck` | `{}` | CC suffisants + lvl < 100 |
| `RequestSellPlanet` | `{ planetUuid }` | (Si vente activée) possession |
| `RequestMovePlanet` | `{ planetUuid, newPos }` | Possession + slot libre |
| `RequestVisitGalaxy` | `{ targetUserId }` | TargetUserId valide |
| `RequestRedeemCode` | `{ code }` | Code valide + non-utilisé |
| `RequestUseConsumable` | `{ itemType, targetUuid? }` | Possession item + target valide |

### Serveur → Client

| Event | Payload | Usage |
|-------|---------|-------|
| `UpdateCC` | `{ total, perSec }` | Update HUD chaque tick (1 Hz) |
| `UpdatePlanets` | `{ planets[] }` | Sync galaxie après changement |
| `UpdateUpgrades` | `{ multiPullLvl, luckLvl }` | Sync méta-stats |
| `UpdateIndexes` | `{ planetCount, mutaCount }` | Sync indexes |
| `PullResult` | `{ planets[] (N selon MultiPull) }` | Anim révélation côté client |
| `EventIncoming` | `{ type, eta }` | Bannière warning |
| `EventStarted` | `{ type, trajectory }` | VFX traverse map |
| `MutationApplied` | `{ planetUuid, mutaType }` | VFX + popup |
| `ShowNotification` | `{ text, style, duration }` | Toast |
| `LeaderboardUpdate` | `{ type, entries[] }` | Refresh leaderboard UI |

### RemoteFunctions

| Function | Request | Response |
|----------|---------|----------|
| `GetPlayerData` | `{}` | `PlayerData` complet (au join) |
| `GetLeaderboard` | `{ type, limit }` | `entries[]` |
| `GetGalaxySnapshot` | `{ targetUserId }` | Snapshot read-only de la galaxie cible |

---

## Systèmes techniques (à coder)

| # | Système | Complexité | Dépendances | PRD source |
|---|---------|-----------|-------------|------------|
| 1 | Sauvegarde/Chargement DataStore | Haute | DataStoreService | Architecture |
| 2 | Pull System (cooldown + drop rates) | Moyenne | Random + Config + Anti-cheat | PRD 02 |
| 3 | Économie : tick CC/s | Moyenne | RunService Heartbeat | PRD 05 |
| 4 | Upgrade planète (lvl 1→75) | Basse | Config + DataStore | PRD 04 |
| 5 | Upgrade Multi-Pull / Luck | Basse | DataStore + Config | PRD 04 |
| 6 | Events de map (server-wide) | Haute | RunService + sync clients | PRD 13 |
| 7 | Mutations (application + visuel) | Moyenne | EventsManager + VFX | PRD 14 |
| 8 | Lobby + galaxie perso (instances) | Moyenne | Workspace clone par joueur | PRD 03 |
| 9 | UI / HUD responsive | Moyenne | ScreenGui + Tween | PRD 06 |
| 10 | Onboarding scripté | Basse | Tuto state machine | PRD 11 |
| 11 | Leaderboards | Moyenne | OrderedDataStore | PRD 07 |
| 12 | Gamepass + Dev Products | Moyenne | MarketplaceService | PRD 12 |
| 13 | Mutation Magnet / Lucky Charm | Basse | Modificateurs config | PRD 12 |
| 14 | Anti-cheat (validation + rate limit) | Moyenne | Per-player counters | Architecture |

---

## Sécurité & Anti-triche

| Menace | Protection |
|--------|-----------|
| Spam pull (bypass cooldown) | Cooldown enforcé serveur uniquement, rate limit 1 pull/4s safety net |
| Modif CC client | Affichage client purement décoratif, total auth serveur, push event 1 Hz |
| Dupe planète (téléport, copy) | Toutes les opérations passent par UUID serveur, validation possession à chaque action |
| Modif drop rates | Calcul drop 100 % serveur, client ne voit que le résultat |
| Skip cooldown via re-join | Cooldown stocké dans PlayerData (timestamp), validé au load |
| Exploit RemoteEvent | Rate limit 10 events/sec par joueur, kick si dépassement |
| Modif upgrade price | Prix calculé serveur via Config (jamais envoyé par client) |

### Patterns à appliquer
1. **Le client est un menteur** — jamais croire le client
2. **Rate limit chaque RemoteEvent** — counter par joueur, kick à 3 violations consécutives
3. **Sanitize tous les inputs** — type, range, longueur
4. **Log les patterns suspects** — pour reviewer post-launch

---

## Performance

### Budget

| Métrique | Objectif | Alerte |
|----------|---------|--------|
| FPS PC | > 60 | < 30 |
| FPS Mobile | > 30 | < 20 |
| Memory serveur | < 400 MB | > 700 MB |
| Instances Workspace | < 30K | > 50K |
| Scripts actifs | < 50 | > 100 |
| Particules simultanées | < 300 | > 500 |

### Optimisations

- **StreamingEnabled** : OUI, distance 256 (le lobby et chaque galaxie sont isolés)
- **Pooling planètes** : réutiliser les modèles plutôt que Clone+Destroy
- **Batch UI updates** : grouper les UpdateCC à 1 Hz max (pas 60 Hz)
- **VFX events** : capper le nombre de particules par event selon graphicsMode du joueur
- **Server tick CC** : 1 Hz unique, pas par planète (économise CPU)

---

## Services Roblox utilisés

| Service | Usage |
|---------|-------|
| DataStoreService | PlayerData |
| OrderedDataStore | Leaderboards |
| MarketplaceService | Gamepass + Dev Products |
| Players | Join/Leave hooks |
| RunService | Heartbeat (tick CC, events) |
| TweenService | Animations UI + planètes |
| SoundService | Musique + SFX |
| TextChatService | Chat in-game |
| TeleportService | (Si on split en plusieurs places plus tard) |
| HttpService | JSON encode + analytics éventuelles |

---

## Questions clés

- [ ] Galaxies perso = clone Workspace par joueur ou tout dans une seule scène isolée ?
- [ ] Events server-wide : limité à 1 serveur OU sync cross-serveur via MessagingService ?
- [ ] Anti-cheat : prévoir un dashboard admin pour logger les exploits ?
- [ ] OrderedDataStore monthly reset → MessagingService cross-serveur pour reset propre ?
- [ ] DataStore size : 27 planètes × data ≈ OK ; vérifier sub-4MB avec leaderboard cumulés
