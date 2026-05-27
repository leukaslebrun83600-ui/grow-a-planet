# 🌌 Grow a Planet

> Simulator cosmic pour Roblox — pull des planètes, accumule des CosmoCoins, profite des events de map pour les muter, deviens le maître ultime de ta galaxie.

---

## 📂 Structure du repo

```
.
├── 0-oracle/             # Évaluation initiale (score 78/100)
├── 1-vision/             # Vision et pitch
├── 2-game-design/        # 13 PRD + PRD 14 (mutations)
├── 3-architecture/       # Plan technique Roblox
├── 4-production/         # Epics & stories (80 stories)
├── 5-implementation/
│   ├── guide.md          # Guide d'implémentation Roblox
│   ├── plan-mvp.md       # Ordre de codage
│   └── scripts/          # ⚡ Code Luau prêt à coller
│       ├── ServerScriptService/
│       ├── ServerStorage/
│       ├── ReplicatedStorage/
│       └── StarterPlayerScripts/
└── default.project.json  # Config Rojo
```

---

## 🚀 Quickstart (avec Rojo)

```bash
# 1. Installer Rojo (si pas déjà fait)
# https://rojo.space/docs/v7/getting-started/installation/

# 2. Cloner le repo
git clone https://github.com/leukaslebrun83600-ui/grow-a-planet.git
cd grow-a-planet

# 3. Démarrer le serveur Rojo
rojo serve

# 4. Dans Roblox Studio :
#    - Installer le plugin Rojo
#    - Cliquer "Connect" en haut → ça sync tout
```

---

## 🎯 État du projet

| Phase | Statut |
|-------|--------|
| 0. Oracle (évaluation) | ✅ Score 78/100 — GO |
| 1. Vision | ✅ Validée |
| 2. Game Design (14 PRD) | ✅ Complet |
| 3. Architecture | ✅ Complet |
| 4. Production (80 stories) | ✅ Complet |
| 5. Implémentation code | ✅ 20 scripts Luau prêts |
| **Assets 3D + VFX** | 🟡 À créer dans Studio |
| **Lobby + galaxie 3D** | 🟡 À créer dans Studio |
| **Bêta & launch** | ⏳ À venir |

---

## 📖 Documents clés

- [Évaluation Oracle](0-oracle/fiche-evaluation.md) — score détaillé sur 4 axes
- [Vision du jeu](1-vision/game-vision.md) — pitch, USP, scope
- [PRD Core Loop](2-game-design/01-core-loop.md) — la boucle gameplay
- [PRD Économie](2-game-design/05-economie.md) — formules et balance
- [PRD Mutations](2-game-design/14-mutations.md) — système muta
- [Architecture](3-architecture/architecture.md) — plan technique
- [Plan MVP](5-implementation/plan-mvp.md) — ordre de codage
- [README scripts](5-implementation/scripts/README.md) — où placer chaque fichier dans Studio

---

## 🛠️ Tech stack

- **Engine** : Roblox Studio
- **Langage** : Luau
- **Sync** : Rojo 7+
- **Persistence** : DataStoreService + OrderedDataStore (leaderboards)

---

## 📊 Concept en 1 phrase

> Tu **pull des planètes** (gratuit, cooldown 5s) qui produisent des CosmoCoins en orbite ; tu les upgrade jusqu'au lvl 75 ; les **events de map** (météorites, trous noirs, tempêtes solaires) viennent les **muter** avec des multiplicateurs ×2 à ×25 ; tu collectionnes 29 planètes et 6 mutations pour devenir le **Cosmic Collector**.

**Pas de rebirth, pas de pay-to-win.** Juste du grind satisfaisant + des moments WOW viraux (Cosmic Void muta = 0.5% drop).
