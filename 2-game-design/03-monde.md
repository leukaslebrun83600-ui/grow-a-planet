# PRD 03 — Monde & Map

> Statut : **Brouillon v1** — 2026-05-27

---

## Vue d'ensemble

| | Choix |
|---|-------|
| **Type de monde** | **Galaxie perso par joueur** + **Lobby central commun** |
| **Taille** | Galaxie = moyenne (vue zoomable). Lobby = petit (hub) |
| **Style général** | Espace cosmique, fond étoilé, nébuleuses, planètes orbitant |

---

## Carte des espaces

```
                ┌────────────────────┐
                │   LOBBY CENTRAL    │
                │   (Hub social)     │
                │  - Leaderboard     │
                │  - Shop visible    │
                │  - Codes promo     │
                │  - Visiter amis    │
                └─────────┬──────────┘
                          │ téléport gratuit
                          ▼
        ┌─────────────────────────────────────┐
        │   GALAXIE PERSONNELLE (par joueur)  │
        │                                     │
        │   * planètes placées en grille      │
        │     (libre dans une zone limitée)   │
        │                                     │
        │   * caméra orbite / zoom            │
        │                                     │
        │   * events de map traversent        │
        │     cette galaxie                   │
        └─────────────────────────────────────┘
```

---

## Espace : Lobby central

| | Détail |
|---|--------|
| **Thème** | Station spatiale futuriste / Anneau orbital |
| **Ambiance** | Lumineux, accueillant, ambient calme |
| **Accès** | Téléportation gratuite depuis sa galaxie |
| **Fonction** | Social + leaderboard + boutique + visite |

**Contenu :**
- Tableau **Leaderboard** géant (Top CC/s, Top Mutas, Top Luck)
- **Stèle "Shop"** (téléporte au shop in-game)
- **Portail "Visit Player"** (sélecteur des amis en ligne)
- **Stèle "Promo Codes"**
- **NPC "Daily Reward"** (login bonus quotidien)
- Joueurs visibles s'y baladent → vibe sociale

---

## Espace : Galaxie personnelle

| | Détail |
|---|--------|
| **Thème** | Espace profond, fond skybox étoilé, nébuleuses au loin |
| **Ambiance** | Cosmique mystérieux, musique ambient + chiptune léger |
| **Accès** | Spawn par défaut + téléport depuis lobby |
| **Fonction** | Placer + gérer ses planètes |

### Système de slots

| | Détail |
|---|--------|
| **Type** | Grille flottante 3D (positions snap) |
| **Slots de base** | 12 emplacements |
| **Extension** | +5 via gamepass "Map +5 Slots" (cf [PRD 12](12-monetisation.md)) |
| **Max théorique** | 27 slots (12 + 3 × gamepass) — à valider |

### Que se passe-t-il si on pull avec map pleine ?

**À décider** (cf question [PRD 08](08-items-inventaire.md)) :
- Option A : pull bloqué tant que slot libre
- Option B : nouvelle planète en "file d'attente" (max 5)
- Option C : auto-vente de la moins puissante
- Option D : popup demande au joueur de vendre/remplacer

---

## Navigation

| Action | Disponible | Détail |
|--------|------------|--------|
| Téléport Galaxie ↔ Lobby | Toujours | Instant + animation fade |
| Visiter galaxie d'un ami | Lobby | En lecture seule (pas modifier ses planètes) |
| Caméra | Drag/Rotate dans galaxie | Pinch zoom mobile |
| Sélection planète | Click/Tap | Ouvre fiche planète |

---

## Environnement dynamique

| Élément | Comportement | Impact gameplay |
|---------|--------------|-----------------|
| **Events de map** | 1 toutes les 3–8 min, server-wide | Mutent les planètes — cf [PRD 13](13-evenements.md) |
| **Cycle visuel** | Skybox lentement animée (étoiles + nébuleuses) | Aucun (esthétique) |
| **Trajectoires des planètes** | Légère orbite/rotation visuelle | Aucun (esthétique) |

→ Pas de cycle jour/nuit (on est dans l'espace).
→ Pas de météo "classique" (les events de map remplissent ce rôle).

---

## Spawn / Respawn

| | Détail |
|---|--------|
| **Spawn initial nouveau joueur** | Lobby central (devant un tuto-NPC) |
| **Spawn returning** | Dernière position (Lobby ou Galaxie perso) |
| **Pas de "mort"** | Pas de combat = pas de respawn |

---

## Questions clés

- [ ] Le joueur sait toujours où il est (Lobby vs Galaxie perso) ? Indicateur HUD ?
- [ ] La galaxie est lisible avec 27 planètes (pas overcrowded) ?
- [ ] Visiter la galaxie d'un ami apporte vraiment quelque chose (pas juste regarder) ?
- [ ] Lobby trop vide à 1 joueur → bots ou décor pour combler ?
- [ ] Performance mobile OK avec 27 planètes animées + skybox + events ?
