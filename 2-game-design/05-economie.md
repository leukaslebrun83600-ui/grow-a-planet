# PRD 05 — Économie in-game

> Statut : **Brouillon v1** — fourni par Yann, à valider après équilibrage chiffré.

---

## Monnaie

| Monnaie | Icône | Comment l'obtenir | À quoi elle sert | Premium ? |
|---------|-------|-------------------|-------------------|-----------|
| **CosmoCoins** | 🪙 | Revenus passifs des planètes possédées (par seconde) | Upgrade planètes + Multi-Pull + Luck | Non |
| Robux (Dev Products / Gamepass) | R$ | Achat réel | Gamepass : Auto-Pull, Reduce Cooldown, etc. — cf PRD 12 | Oui |

---

## Formules de base

```
revenu_planete(lvl)   = revenu_base × 1.08 ^ (lvl - 1)
cout_upgrade(lvl)     = prix_base   × 1.12 ^ (lvl - 1)
niveau_max            = 75
```

- Revenus calculés **par seconde** (tick serveur 1 Hz)
- Progression : x1.08 par lvl → satisfaisante, non cassée en late game
- Coût upgrade : x1.12 par lvl → écart positif coût/revenu maintient le grind

### Exemple de progression — Terra (revenu base 5/s)

| Niveau | Revenu/s | Coût upgrade (prix base 250) |
|--------|----------|------------------------------|
| 1      | 5        | 250 |
| 10     | ~10      | ~693 |
| 25     | ~34      | ~3 720 |
| 50     | ~235     | ~71 750 |
| 75     | ~1 600   | ~1 380 000 |

→ sensation de progression énorme = clé du fun.

---

## Équilibrage par rareté

| Conversion | Ratio cible |
|---|---|
| 1 Rare ≈ 6–8 Communes |
| 1 Épique ≈ 5 Rares |
| 1 Légendaire ≈ 6 Épiques |
| 1 Mythique = endgame (objectif du joueur) |

Voir la liste complète des planètes dans **[PRD 08 — Items & Inventaire](08-items-inventaire.md)**.

---

## Sources de revenus (faucets)

| Source | Quantité | Fréquence |
|--------|----------|-----------|
| Revenus passifs planètes | Variable selon flotte + lvl + muta | Chaque seconde |
| Bonus pendant events (avec Solarius) | +50 % global | Pendant event |
| AFK / hors ligne (à définir) | À définir | À définir |

---

## Dépenses (sinks)

| Dépense | Coût | Catégorie |
|---------|------|-----------|
| Pull de planète | **Gratuit** (cooldown 5 s) | Acquisition |
| Upgrade planète existante | `prix_base × 1.12^(lvl-1)` | Progression |
| Upgrade Multi-Pull | 50 K → 2 milliards CC | Méta |
| Upgrade Luck (lvl 1 → 100) | `500 × 1.22^lvl` (jusqu'à ~204 milliards) | Méta |

⚠️ **Pas de rebirth** : la rétention long terme dépend de la cadence d'updates + nouvelles planètes / mutas.

---

## Note importante — les "prix" de planètes ne sont plus payés directement

Comme l'acquisition se fait par **Pull** (gratuit, cooldown 5 s), les prix listés dans le [PRD 08](08-items-inventaire.md) servent uniquement de **prix de référence économique** pour calculer le coût des upgrades via la formule `cout = prix_base × 1.12^(lvl-1)`.

---

## Questions ouvertes

- [ ] Cap sur les CosmoCoins hors ligne ? (combien d'heures max ?)
- [ ] Cooldown pull : 5 s OK ou ajuster ?
- [ ] Effets de synergie entre voisins : zone d'effet, stacking, cap ?
- [ ] Vente de planète : possible ? prix de revente ? (créerait un sink supplémentaire)
