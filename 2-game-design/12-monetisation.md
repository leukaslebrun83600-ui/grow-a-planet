# PRD 12 — Monétisation

> Statut : **Brouillon v1** — 2026-05-27
> Modèle : F2P + Robux. Aucun pay-to-win, mais beaucoup de **confort** + **dopamine** monétisables.

---

## Philosophie

| | Choix |
|---|-------|
| **Modèle** | Free-to-play + Game Passes + Developer Products |
| **Pay-to-win ?** | **NON** — toutes les puissances sont accessibles F2P, le payant accélère ou personnalise |
| **Cible dépense joueur payant** | 200–800 Robux total |
| **% payants estimé** | 3–6 % (typique simulator Roblox) |
| **Public** | Mineurs majoritairement → prix raisonnables, pas de FOMO toxique |

---

## 🎫 Game Passes (achats uniques permanents)

| Game Pass | Prix (R$) | Effet | Catégorie |
|-----------|-----------|-------|-----------|
| **VIP** | 199 | Tag VIP + chat coloré + +10 % CC global + Lobby VIP | Cosmétique + Confort |
| **Auto-Pull** | 299 | Clique automatiquement le bouton Pull au cooldown | **Confort majeur** |
| **Reduce Cooldown** | 199 | Cooldown Pull 5 s → 2 s | Confort |
| **+1 Multi-Pull Start** | 249 | Commence partie à Multi-Pull lvl 2 | Démarrage |
| **+25 Luck Start** | 299 | Commence partie à Luck lvl 25 | Démarrage |
| **Lucky Charm** | 399 | +20 % effet Luck (multiplicateur permanent sur la stat) | Stat boost |
| **Mutation Magnet** | 349 | +25 % chance qu'un event touche tes planètes | Mutation |
| **Map +5 Slots** | 199 | +5 emplacements de planètes sur ta map | Capacité |
| **Pull History** | 99 | Voir les 50 derniers pulls (historique) | QoL |
| **Trail / Aura cosmétique** | 79–149 | Effet visuel autour du perso | Pur cosmétique |

**Notes design :**
- Auto-Pull = LE gamepass star (équivalent "auto-clicker", très demandé en simulator)
- Reduce Cooldown + Auto-Pull = combo confort ultime (mais reste atteignable F2P en cliquant)
- Map +5 Slots = critique si on cap les slots, à valider PRD 08
- Pas de "+ revenus permanent" massif (sinon pay-to-win sur la course)

---

## 💎 Developer Products (achats répétables)

| Produit | Prix (R$) | Effet |
|---------|-----------|-------|
| **10 Pulls instantanés** | 25 | Skip cooldown × 10 (équivaut à 50 s de farm) |
| **100 Pulls instantanés** | 199 | × 100 (= ~8 min de farm) |
| **Luck Boost 15 min** | 49 | × 2 Luck pendant 15 min (drop rates boostés temporairement) |
| **CC Boost 15 min** | 49 | × 2 revenus globaux 15 min |
| **Trigger Event** | 79 | Force le spawn d'un event de map immédiatement |
| **Choose Event** | 149 | Force un event spécifique (choix du joueur) |
| **Random Spray** | 99 | Applique une muta aléatoire sur 1 planète non mutée |
| **Specific Spray** (Fire/Ice/Solar/Storm/Toxic/Void) | 199–999 | Applique LA muta choisie (prix selon rareté ; Void = 999) |
| **Mutation Remover** | 149 | Retire la muta d'une planète |
| **CC Pack S / M / L** | 49 / 199 / 999 | Pack de CosmoCoins instantanés (calibré sur 1h / 4h / 24h de farm moyen) |

**Notes design :**
- Sprays = mécanique gachapon contrôlée (le joueur choisit ou random)
- Specific Void Spray à 999 R$ = jackpot premium, le whale-bait
- Trigger Event / Choose Event = créatif, permet aux créateurs de contenu de "scripter" leurs vidéos

---

## 🔁 Boucle économique Robux

```
Joueur F2P joue ──> sent la lenteur (cooldown 5 s) ──> tenté par Auto-Pull
                                                            │
Joueur progresse ──> veut ses mythiques plus vite ──> tenté par Lucky Charm + Luck Boost
                                                            │
Joueur vise muta rare ──> attente events random ──> tenté par Trigger Event / Spray
                                                            │
Joueur endgame ──> veut Cosmic Void ──> tenté par Specific Spray Void (999 R$)
```

Chaque palier de jeu débloque une nouvelle tentation **sans bloquer la progression F2P**.

---

## 📊 Projection revenus

### Hypothèses 500 DAU mois 1

| Source | Calcul | Robux/mois |
|--------|--------|------------|
| Game Passes (nouveaux) | 500 × 4 % × 300 R$ moyen | 6 000 |
| Dev Products (récurrent) | 500 × 3 % × 150 R$ | 2 250 |
| Premium Payouts (engagement) | Estimation | 500–1 500 |
| **Total brut** | | **~8 750 – 9 750 R$/mois** |
| **Net dev (après 75 % Roblox)** | | ~2 200 – 2 450 R$/mois (~$8–9) |

### Hypothèses 5 000 DAU (hit)

| Source | Robux/mois |
|--------|------------|
| Total brut | ~95 000 R$/mois |
| **Net dev** | **~24 000 R$/mois (~$85)** |

→ La vraie monétisation arrive avec le scaling. 500 DAU = test, 5K DAU = early hit, 50K DAU = top simulator.

---

## ❌ Ce qu'on NE FAIT PAS

| Pratique | Pourquoi |
|----------|----------|
| Vendre directement des planètes Mythiques | Tue la fierté F2P et la valeur des pulls |
| Multi-Pull lvl 7+ exclusif Robux | Cassure de l'équilibre F2P |
| Spray Cosmic Void à 99 R$ | Trop cheap, dévalue la viralité |
| Lootbox opaque | Réglementations + image |
| Timer payant pour bloquer le jeu | Pas de pression artificielle |
| FOMO agressif sur enfants | Public sensible, responsabilité |

---

## ✅ Ce qu'on FAIT

| Pratique | Pourquoi |
|----------|----------|
| Tous les Dev Products répétables ont équivalent F2P (juste plus lent) | F2P viable à 100 % |
| Prix des Specific Sprays alignés sur la rareté | Le Cosmic Void cher = clip viral mérité |
| Transparence des drop rates affichée in-game | Confiance + réglementaire |
| Pity system optionnel sur les pulls (TBD) | Réduit la frustration |

---

## 🛍️ Boutique in-game

| Section | Contenu |
|---------|---------|
| **Game Passes** | Liste, prix, icône, description |
| **Currency** (CC Packs) | Pack S/M/L avec promo si applicable |
| **Sprays & Removers** | Section spéciale "Lab" avec preview muta |
| **Events** | Trigger Event / Choose Event |
| **Cosmétiques** | Trails, auras, titres |
| **Offre du jour** | Rotation quotidienne pour FOMO contrôlée |

---

## 🌟 Premium Payouts (Roblox Premium)

| Élément | Détail |
|---------|--------|
| **Engagement temps** | Les boucles addictives (pull, events, upgrades) → temps de jeu élevé → revenus passifs Premium |
| **Bonus Premium** | Badge "Premium" + +5 % CC + chat coloré |

---

## Questions clés

- [ ] Auto-Pull à 299 R$ : OK ou plutôt 199 R$ pour démocratiser ?
- [ ] Specific Spray Void à 999 R$ : trop cher pour le public Roblox ? (à AB-tester)
- [ ] Pity system sur les pulls : on l'ajoute ou pas ?
- [ ] Offre de bienvenue (pack starter 79 R$ avec 50 pulls + Luck Boost) ?
- [ ] Battle Pass à venir saison 1 ?
