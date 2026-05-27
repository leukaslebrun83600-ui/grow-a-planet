# PRD 14 — Mutations

> Statut : **Brouillon v1** — 2026-05-27
> Système clé d'addiction + viralité (clips TikTok, hype Discord).

---

## Règles globales

| Règle | Détail |
|-------|--------|
| **1 muta max par planète** | une fois mutée, elle est verrouillée |
| **Muta permanente** | reste pour toute la vie de la planète |
| **Collision** | si planète déjà mutée → event échoue sur elle |
| **Visible** | la planète change d'apparence selon la muta |
| **Cumulatif** | la muta multiplie le revenu **par-dessus** lvl + effets (multiplicatif) |
| **Suppression** | uniquement via item "Remover" du shop (post-MVP) |
| **Application choisie** | uniquement via item "Spray" du shop (post-MVP) |

---

## Liste des mutations

| Muta | Multi revenu | Drop rate | Provient de l'event |
|------|--------------|-----------|----------------------|
| 🔥 **Fire** | ×2 | 30 % | ☄️ Pluie de météorites |
| ❄️ **Ice** | ×3 | 20 % | ❄️ Tempête glaciaire |
| ☀️ **Solar** | ×5 | 12 % | ☀️ Éruption solaire |
| ⚡ **Storm** | ×8 | 5 % | ⚡ Tempête électrique |
| ☣️ **Toxic** | ×15 | 2 % | ☣️ Nuage toxique |
| 🕳️ **Void** | ×25 | 0.5 % | 🕳️ Trou noir |

*Les 30.5 % restants = l'event passe à côté de la planète, pas de muta.*

→ Cf [PRD 13](13-evenements.md) pour le déclenchement.

---

## Mécanique d'application

1. Un event spawn sur la map et trace une trajectoire
2. Pour chaque planète touchée non mutée :
   - Roll selon le drop rate du type d'event
   - Si succès → muta appliquée, animation + popup
   - Si échec → rien (peut-être petit effet visuel "frôlé")
3. Pour chaque planète touchée **déjà** mutée → ignore

---

## Visuels

| Muta | Aura | Particules |
|------|------|------------|
| 🔥 Fire | Halo rouge/orange | Flammes lentes |
| ❄️ Ice | Halo cyan | Cristaux qui flottent |
| ☀️ Solar | Halo doré pulsant | Étincelles dorées |
| ⚡ Storm | Halo indigo | Éclairs courts récurrents |
| ☣️ Toxic | Halo vert acide | Bulles vertes qui montent |
| 🕳️ Void | Halo noir + glow violet | Particules absorbées spirale |

→ Tier Void = visuel le plus impressionnant (clip TikTok).

---

## Index de collection

**Mutation Index** dans le menu :
- 6 emplacements (un par type)
- Coché si possédé au moins une fois
- Affiche : nom + multi + sur quelle planète
- Récompense quand 6/6 : titre cosmétique "**Cosmic Collector**" + +5 % revenu permanent

→ Remplit partiellement le rôle endgame que le rebirth aurait joué.

---

## Synergies avec les planètes

| Planète | Effet |
|---------|-------|
| **Toxis** (Rare) | +15 % chance qu'un event touche tes planètes |
| **Solarius** (Légendaire) | +50 % revenu pendant les events |

---

## Shop post-MVP

| Item | Effet | Rareté d'obtention |
|------|-------|---------------------|
| **Mutation Remover** | Retire la muta d'une planète (la rend re-mutable) | Très rare |
| **Mutation Spray** | Applique une muta au choix (type + force) sur une planète non mutée | Très rare |
| **Random Spray** | Force un roll de muta (random) sur une planète non mutée | Rare |

→ Détailler dans PRD 12 — Monétisation.

---

## Questions ouvertes

- [ ] Récompense "6/6" : +5 % suffisant ? Plus puissant ?
- [ ] Le Mutation Remover doit-il garder la muta (pour la re-vendre/échanger) ou la détruire ?
- [ ] Multi-mutations (plus tard) : autoriser 2+ mutas par planète via gamepass ?
- [ ] Les mutas se transmettent-elles si on revend une planète ? (si vente existe)
