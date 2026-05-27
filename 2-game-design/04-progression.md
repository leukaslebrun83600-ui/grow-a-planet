# PRD 04 — Progression

> Comment le joueur monte en puissance et reste motivé sur le long terme.
> Statut : **Brouillon v1** — 2026-05-27

---

## Axes de progression

Le joueur progresse sur **3 axes parallèles** :

1. **Collection** — obtenir des planètes via Pull (cf [PRD 02](02-mecaniques.md))
2. **Upgrade de planètes** — monter chaque planète lvl 1 → 75
3. **Upgrade des méta-stats** — Multi-Pull (1 → 6) et Luck (1 → 100)

→ Pas de système de **rebirth** (choix de design). La rétention long terme passe par : collection complète + mutations + cadence d'updates ([PRD 13](13-evenements.md)).

---

## Axe 1 — Niveau de planète (1 → 75)

| | Détail |
|---|--------|
| **Niveau max** | 75 par planète |
| **Formule revenu** | `revenu_base × 1.08 ^ (lvl - 1)` |
| **Formule coût** | `prix_base × 1.12 ^ (lvl - 1)` |
| **Affichage** | Niveau actuel + bouton upgrade (coût + gain visibles) |

### Exemple — Terra (revenu base 5/s, prix base 250)

| Niveau | Revenu/s | Coût upgrade |
|--------|----------|--------------|
| 1 | 5 | 250 |
| 10 | ~10 | ~693 |
| 25 | ~34 | ~3 720 |
| 50 | ~235 | ~71 750 |
| 75 | ~1 600 | ~1 380 000 |

---

## Axe 2 — Upgrade Multi-Pull (1 → 6)

> Pour 1 clic "Pull", tu obtiens N planètes au lieu d'1.

| Lvl | Pulls / clic | Coût upgrade |
|-----|--------------|--------------|
| 1 | 1 | défaut (gratuit) |
| 2 | 2 | 50 000 CC |
| 3 | 3 | 500 000 CC |
| 4 | 4 | 5 000 000 CC |
| 5 | 5 | 100 000 000 CC |
| 6 | 6 | 2 000 000 000 CC |

→ Pouvoir réel ×6 sur la vitesse d'obtention de planètes.

---

## Axe 3 — Upgrade Luck (1 → 100)

> Augmente la chance d'obtenir des planètes rares à chaque pull.

**Formule coût :** `500 × 1.22 ^ lvl`

| Lvl | Coût approx |
|-----|-------------|
| 1 | 500 CC (défaut) |
| 10 | ~3 700 CC |
| 25 | ~71 000 CC |
| 50 | ~10 M CC |
| 75 | ~1.4 milliard CC |
| 100 | ~204 milliards CC |

### Effet sur les drop rates (interpolation linéaire entre Luck 1 et Luck 100)

| Rareté | Luck 1 | Luck 100 |
|--------|--------|----------|
| 🟢 Commune | 70 % | 30 % |
| 🔵 Rare | 20 % | 30 % |
| 🟣 Épique | 8 % | 20 % |
| 🟡 Légendaire | 1.9 % | 15 % |
| 🔴 Mythique | 0.1 % | **5 %** |

→ Luck 100 = vraie récompense endgame (~1-2 mois de grind sérieux).

---

## Macro-progression du joueur

| Étape | Objectif typique | Durée estimée |
|-------|------------------|---------------|
| 1. Découverte | Premiers pulls, premières communes | 5–10 min |
| 2. Démarrage | Multi-Pull lvl 2, début upgrade planètes | 30 min |
| 3. Spécialisation | Multi-Pull lvl 3-4, premières rares/épiques, première muta | 2–5 h |
| 4. Late game | Multi-Pull 5, Luck ~50, légendaires, mutas rares | 10–30 h |
| 5. Endgame | Multi-Pull 6, Luck 100, course aux mythiques + Cosmic muta + Index 6/6 | 30 h+ |

---

## Endgame (sans rebirth)

Après tout débloqué, le joueur a :

- ✅ **Collection planètes** : posséder les 29 planètes (29 = 7+5+5+7+5)
- ✅ **Mutation Index 6/6** : avoir chaque muta au moins une fois → titre "Cosmic Collector" + 5 % revenu permanent
- ✅ **Tous au lvl 75** : planète max
- ✅ **Multi-Pull 6 + Luck 100** : optimisation pull maxée
- 🔁 **Rerolls de muta** (post-MVP shop) : viser la Cosmic Void sur sa planète préférée
- 📅 **Events saisonniers** : mutas exclusives limitées dans le temps

⚠️ **Risque** : sans rebirth, le joueur peut "finir" le jeu. La cadence d'updates ([PRD 13](13-evenements.md)) devient critique.

---

## Questions clés

- [x] Le joueur sent-il qu'il progresse à chaque session ? ✅ (revenu/s + pulls + mutas)
- [ ] Toujours un prochain objectif visible ? À designer dans l'UI ([PRD 06](06-ui-hud.template.md))
- [ ] L'endgame tient-il sans rebirth ? **Risque identifié, à mitiger via updates**
- [ ] Courbes équilibrées sans mur ? **À simuler avec un sheet d'équilibrage**
