# PRD 08 — Planètes & Inventaire

> Liste complète des planètes possédables. Source économique unique du jeu.
> Formules globales : voir **[PRD 05 — Économie](05-economie.md)**.

---

## Système de rareté

| Rareté | Couleur | Nombre | Rôle gameplay |
|--------|---------|--------|---------------|
| 🟢 Commune | Vert | 7 | Baseline early game |
| 🔵 Rare | Bleu | 5 | Premier palier de spécialisation |
| 🟣 Épique | Violet | 5 | Mid game, synergies fortes |
| 🟡 Légendaire | Or | 7 | Late game, multiplicateurs |
| 🔴 Mythique | Rouge | 5 | Endgame, objectifs ultimes |

**Total : 29 planètes uniques à collectionner.**

> Note : depuis le pivot vers le système de Pull ([PRD 02](02-mecaniques.md)), les "Prix (CC)" ci-dessous servent uniquement de **prix de référence** pour la formule de coût d'upgrade (`prix_base × 1.12^(lvl-1)`). Les planètes ne s'achètent pas directement.

---

## 🟢 Communes

| # | Nom | Prix (CC) | Revenu lvl 1 | Effet |
|---|-----|-----------|--------------|-------|
| 1 | Terra | 250 | 5/s | Baseline neutre |
| 2 | Aqua | 300 | 6/s | +5 % aux voisins |
| 3 | Aridia | 200 | 7/s | Pas de scaling bonus |
| 4 | Flora | 350 | 5/s | +10 % vitesse upgrade voisins |
| 5 | Rochex | 400 | 4/s | 🛡️ Bonus passif stable |
| 6 | **Glacius** | 280 | 5/s | 🧊 Stabilise les voisins (annule variations négatives, ex : Pyron) |
| 7 | **Ventus** | 320 | 6/s | 🌬️ +3 % revenu par planète Commune possédée |

## 🔵 Rares

| # | Nom | Prix (CC) | Revenu lvl 1 | Effet |
|---|-----|-----------|--------------|-------|
| 1 | Pyron | 2 000 | 35/s | 🔥 Revenus élevés mais instables (variations) |
| 2 | Cryon | 2 200 | 30/s | ❄️ +20 % valeur mais −10 % vitesse globale |
| 3 | Toxis | 2 500 | 28/s | ☣️ +15 % chance mutation |
| 4 | Voltaris | 3 000 | 32/s | ⚡ +15 % vitesse globale |
| 5 | Nebula Minor | 3 500 | 25/s | 🌌 +20 % boost zone |

## 🟣 Épiques

| # | Nom | Prix (CC) | Revenu lvl 1 | Effet |
|---|-----|-----------|--------------|-------|
| 1 | Crystalis | 15 000 | 180/s | 💎 Multiplie voisins ×1.25 |
| 2 | Voidra | 18 000 | 220/s | 🕳️ Drain + boost ×1.4 |
| 3 | Plasmor | 20 000 | 200/s | ⚡ +25 % global |
| 4 | Orbitron | 22 000 | 170/s | 🔄 Effet en chaîne circulaire |
| 5 | Duplicara | 25 000 | 150/s | 🎲 10 % chance double production |

## 🟡 Légendaires

| # | Nom | Prix (CC) | Revenu lvl 1 | Effet |
|---|-----|-----------|--------------|-------|
| 1 | Auroria | 120 000 | 1 200/s | 🟡 ×2 revenus |
| 2 | Chronos | 150 000 | 900/s | ⏳ ×1.5 vitesse globale |
| 3 | Singularis | 180 000 | 1 500/s | 🕳️ Absorbe + boost massif |
| 4 | Spectra | 200 000 | 1 100/s | 🌈 Multi-effets |
| 5 | Graviton | 220 000 | 1 300/s | 🧲 Attire synergies |
| 6 | **Solarius** | 250 000 | 1 000/s | 🌞 +50 % revenu global PENDANT un event de map |
| 7 | **Astralys** | 280 000 | 1 400/s | ✨ +0.5 % chance Mythique au pull |

## 🔴 Mythiques (Endgame)

| # | Nom | Prix (CC) | Revenu lvl 1 | Effet |
|---|-----|-----------|--------------|-------|
| 1 | Eternium | 1 000 000 | 8 000/s | ♾️ Scaling infini |
| 2 | Omnira | 1 200 000 | 7 000/s | 🧠 Copie effets |
| 3 | Galaxion Prime | 1 500 000 | 10 000/s | 🌌 Boost toute la map |
| 4 | Abyssion | 2 000 000 | 15 000/s | ⚠️ Risque / gain |
| 5 | Nova Deus | 3 000 000 | 20 000/s | 💥 Explosions périodiques |

---

## Inventaire / Slots

- À définir : nombre de planètes possédables simultanément ? (utile car pull = obtention rapide)
- À définir : zones placement (grille libre ? slots fixes ?)
- Slots additionnels via gamepass ? → cf PRD 12
- Que se passe-t-il si on pull et qu'il n'y a plus de slot ? (file d'attente ? auto-replace de la moins puissante ? blocage du pull ?)

---

## Mutations applicables

Toutes les planètes peuvent recevoir 1 muta max (Fire/Ice/Solar/Storm/Toxic/Void) via les events de map. Voir [PRD 14](14-mutations.md).

---

## Questions ouvertes

- [ ] Définir précisément les effets "voisin" (rayon, stack, cap)
- [ ] Préciser "scaling infini" Eternium (formule)
- [ ] Préciser "risque / gain" Abyssion (mécanique)
- [ ] Préciser "explosions périodiques" Nova Deus (cadence, effet)
- [ ] Valider les nouvelles : Glacius, Ventus, Solarius, Astralys (nom + effet)
