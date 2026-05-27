# PRD 13 — Événements de map

> Statut : **Brouillon v1** — 2026-05-27
> Périmètre : événements gameplay déclencheurs de mutations. Les events **saisonniers** (Halloween, Noël…) seront documentés post-launch.

---

## Concept

Des événements cosmiques traversent la map à intervalles réguliers. Quand un event "touche" une planète, il a une chance de lui appliquer une mutation **permanente** (cf [PRD 14](14-mutations.md)).

**Règle d'or :** 1 muta max par planète. Si la planète est déjà mutée → l'event **échoue** sur elle et continue son chemin.

---

## Types d'events et mutations liées

| Event | Type muta appliquée | Visuel suggéré |
|-------|---------------------|----------------|
| ☄️ Pluie de météorites | 🔥 Fire | Traînées rouges/orange traversant la map |
| ❄️ Tempête glaciaire | ❄️ Ice | Nuage bleu qui fige tout sur son passage |
| ☀️ Éruption solaire | ☀️ Solar | Vague jaune/dorée pulsant depuis un astre |
| ⚡ Tempête électrique | ⚡ Storm | Éclairs qui frappent en zigzag |
| ☣️ Nuage toxique | ☣️ Toxic | Brume verte rampante |
| 🕳️ Trou noir | 🕳️ Void | Distorsion sombre + particules absorbées |

---

## Fréquence & déclenchement

| Paramètre | Valeur (à valider) |
|-----------|---------------------|
| **Fréquence** | 1 event toutes les 3–8 min (random) |
| **Server-wide ?** | OUI — tout le serveur voit le même event |
| **Annonce** | Notification top-screen 5 s avant : "☄️ Pluie de météorites approche !" |
| **Durée d'un event** | ~30 s (traversée de la map) |
| **Zone d'effet** | Trajectoire linéaire qui touche ~30–60 % des planètes au sol |

→ Le **server-wide partagé** crée des moments collectifs (hype Discord, screenshots, etc.).

---

## Type d'event → type de muta

Pour chaque event, **le type de muta est fixe** (Pluie de météorites = toujours Fire). Le **multiplicateur** est tiré aléatoirement selon la grille du [PRD 14](14-mutations.md).

⚠️ Conséquence : si un joueur veut une muta Void rare, il doit attendre un event Trou noir. → naturellement rare puisqu'on tire le type d'event au hasard parmi les 6.

---

## Drop rate par type d'event

Plus la muta est puissante, plus son event est rare :

| Event | Probabilité de spawn |
|-------|---------------------|
| ☄️ Météorites (Fire ×2) | 30 % |
| ❄️ Tempête glaciaire (Ice ×3) | 25 % |
| ☀️ Éruption solaire (Solar ×5) | 20 % |
| ⚡ Tempête électrique (Storm ×8) | 15 % |
| ☣️ Nuage toxique (Toxic ×15) | 8 % |
| 🕳️ Trou noir (Void ×25) | 2 % |

---

## Interactions avec les planètes spéciales

| Planète | Effet sur les events |
|---------|----------------------|
| **Toxis** (Rare) | +15 % chance qu'un event touche tes planètes |
| **Solarius** (Légendaire) | +50 % revenu global PENDANT un event |

---

## Feedback joueur

- **Notification top-screen** : annonce 5 s avant (avec son spécial pour Void)
- **Animation map** : event visible qui traverse réellement la map
- **Pop-up muta** : "🌌 Pyron a muté en Cosmic Fire ×8 !" + animation sur la planète
- **Son** : son distinct par type d'event + son de muta réussie

---

## Events saisonniers (post-MVP)

À détailler dans un PRD séparé après le lancement :
- Halloween : event spécial "Citrouille spectrale" → muta Halloween limitée
- Noël : event "Pluie d'étoiles" → muta Frost limitée
- Anniversaire du jeu : event "Big Bang" → garantit Cosmic
- Codes promo, battle pass, etc.

---

## Questions ouvertes

- [ ] Fréquence 3–8 min OK ou trop fréquent ?
- [ ] Annonce 5 s suffisante ? Pré-warning 30 s pour Void ?
- [ ] Si serveur vide (1 seul joueur), garder le rythme ?
- [ ] Server-wide partagé : techniquement, sync entre tous les serveurs Roblox ou par serveur ?
