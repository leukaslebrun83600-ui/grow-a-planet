# PRD 02 — Mécaniques de jeu

> Statut : **Brouillon v1** — 2026-05-27

---

## Liste des mécaniques

| # | Mécanique | Catégorie | Priorité MVP |
|---|-----------|-----------|--------------|
| 1 | **Pull de planète** | Acquisition | ✅ Oui |
| 2 | **Production de CosmoCoins** | Économie | ✅ Oui |
| 3 | **Upgrade de planète** (lvl 1→75) | Progression | ✅ Oui |
| 4 | **Events de map** | Dynamique | ✅ Oui |
| 5 | **Mutations** | Dynamique | ✅ Oui |
| 6 | **Upgrade Multi-Pull** (1→6) | Progression | ✅ Oui |
| 7 | **Upgrade Luck** (1→100) | Progression | ✅ Oui |
| 8 | **Vente / remplacement de planète** | Gestion | À décider |
| 9 | **Index de collection** (planètes + mutas) | Méta | ✅ Oui |
| 10 | Shop "Remover" + "Spray" | Économie | Post-MVP |

---

## Mécanique 1 : Pull de planète

**Résumé :** le joueur clique le bouton "Pull" → obtient 1 (ou plusieurs) planète(s) random selon les drop rates, placée(s) directement sur sa map.

**Inputs joueur :**
| Input | Action | Plateforme |
|-------|--------|------------|
| Clic / Tap "Pull" | Lance un pull | PC / Mobile |

**Comportement :**
1. Joueur clique "Pull"
2. Système vérifie cooldown (5 s par défaut)
3. Si OK → roll selon table de drop (modulée par Luck)
4. Affiche animation rapide + révèle planète(s)
5. Place sur le prochain slot libre de la map
6. Lance cooldown

**Règles :**
- **Coût** : gratuit (équilibre via cooldown)
- **Cooldown** : 5 s entre 2 pulls (à valider)
- **Multi-Pull** : selon lvl upgrade, 1 à 6 planètes par pull
- **Drop rates** : voir table ci-dessous, modulée par Luck

### Drop rates par rareté

| Rareté | Luck 1 | Luck 100 |
|--------|--------|----------|
| 🟢 Commune | 70 % | 30 % |
| 🔵 Rare | 20 % | 30 % |
| 🟣 Épique | 8 % | 20 % |
| 🟡 Légendaire | 1.9 % | 15 % |
| 🔴 Mythique | 0.1 % | 5 % |

**Interpolation** : linéaire entre Luck 1 et Luck 100 (à raffiner — peut basculer exponentiel si besoin).

**Feedback :**
- Visuel : flash de lumière sur le bouton, planète qui descend du ciel, glow selon rareté
- Sonore : "whoosh" + son de rareté (commune = ding, mythique = chœur épique)
- UI : pop-up nom + rareté de la planète obtenue

---

## Mécanique 2 : Production de CosmoCoins

**Résumé :** chaque planète possédée génère un revenu/s additionné dans le total CC du joueur.

**Règles :**
- Tick serveur **1 Hz** (1 fois par seconde)
- Revenu d'une planète = `revenu_base × 1.08 ^ (lvl - 1) × multi_muta × multi_effets`
- Empilement des effets (synergies voisins, mutas) : multiplicatifs
- Revenus AFK : à décider (cap horaire ? plein tarif ?)

---

## Mécanique 3 : Upgrade de planète

**Résumé :** dépenser des CC pour augmenter le revenu d'une planète, jusqu'au lvl 75.

**Règles :**
- Coût = `prix_base × 1.12 ^ (lvl - 1)`
- Revenu = `revenu_base × 1.08 ^ (lvl - 1)`
- Niveau max = 75
- Upgrade instantané (pas de timer)

---

## Mécanique 4 : Events de map → cf [PRD 13](13-evenements.md)

## Mécanique 5 : Mutations → cf [PRD 14](14-mutations.md)

## Mécanique 6 : Upgrade Multi-Pull → cf [PRD 04](04-progression.md)

## Mécanique 7 : Upgrade Luck → cf [PRD 04](04-progression.md)

---

## Formules clés

| Formule | Expression |
|---------|------------|
| Revenu planète | `revenu_base × 1.08^(lvl-1) × multi_muta × multi_effets` |
| Coût upgrade | `prix_base × 1.12^(lvl-1)` |
| Coût Luck lvl N | `500 × 1.22^N` |
| Coût Multi-Pull lvl N | voir [PRD 04](04-progression.md) |

---

## Questions ouvertes

- [ ] Cooldown pull : 5 s OK ou 3 s / 10 s ?
- [ ] Revenu hors ligne : cap ? formule ?
- [ ] Vente de planète : possible ? prix de revente ?
- [ ] Slots de map : combien max ? extension via gamepass ?
