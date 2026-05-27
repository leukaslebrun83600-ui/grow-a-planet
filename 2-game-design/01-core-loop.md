# PRD 01 — Core Loop

> Statut : **Brouillon v1** — 2026-05-27
> Synthèse des mécaniques détaillées dans les autres PRD.

---

## La boucle principale

### En une phrase

> **Pull une planète → elle produit des CosmoCoins → upgrade ou nouveaux pulls → planètes plus rares + mutas → encore plus de CC**

```
   PULL planète ──> PRODUCTION CC/s ──> UPGRADE (planète + Luck + Multi-Pull)
       ▲                                          │
       │                                          │
       └─────────── + chance / + de pulls ────────┘
                            │
            EVENTS de map ──┘──> MUTATIONS (×2 à ×25 revenu)
```

### Détail minute par minute (premier run)

| Temps | Ce que fait le joueur | Ce qu'il ressent |
|-------|----------------------|------------------|
| 0:00–0:30 | Tuto rapide, premier pull offert | "Wow, c'est quoi cette planète ?" |
| 0:30–1:00 | 2-3 pulls (cooldown 5 s) → 3 communes | "Cool, elles produisent toutes seules" |
| 1:00–2:00 | Upgrade Terra lvl 2-3, regarde CC monter | Sensation de croissance |
| 2:00–5:00 | 5-10 pulls, 1 rare tombe ! | "Yes, Pyron !" — pic de dopamine |
| 5:00–10:00 | Premier event de map traverse, 1 planète muta | "OMG une muta Fire ×2 !" — moment WOW |
| 10:00+ | Vise Multi-Pull lvl 2 (50 K CC) | Objectif clair court terme |

### Boucle session (15–30 min)

1. Connexion → CC accumulés AFK (selon design) + slot map à voir
2. Décide : "je dépense en upgrades ou je pull ?"
3. Pulls successifs jusqu'au prochain rare/épique
4. Upgrade ses meilleures planètes
5. Au moins 1 event de map → tension/excitation collective
6. Quitte avec un objectif visible (ex: Luck lvl 30 dans 2h)

### Boucle méta

- **Jour 1** : découverte, 1ère rare, 1ère muta, comprendre le pull
- **Jour 3** : Multi-Pull lvl 3, première épique, Luck ~20
- **Semaine 1** : flotte mixte, début légendaires, Index muta 2-3/6
- **Mois 1** : courrent les mythiques, Luck 60-80, Cosmic Void rêvée
- **Mois 3+** : Multi-Pull 6 + Luck 100, Index 6/6, focus events saisonniers + nouvelles updates

---

## Piliers de gameplay

| Pilier | Description | Importance |
|--------|-------------|------------|
| 🎰 **Pull** | Tirer au sort des planètes, dopamine du jackpot | **Principal** |
| 📈 **Accumuler** | Voir ses CC monter passivement, sentir la richesse | **Principal** |
| 🌌 **Muter** | Subir/profiter des events de map, transformer ses planètes | **Principal** |
| 🔧 **Optimiser** | Upgrade planètes + Luck + Multi-Pull, choix stratégiques | Secondaire |
| 📚 **Collectionner** | Compléter l'Index planètes (29) + Index mutas (6) | Secondaire |

---

## Rythme & Tension

```
Intensité
  ▲
  │             ⚡ EVENT MAP             ⚡ EVENT MAP
  │            ╱╲                      ╱╲
  │   PULL    ╱  ╲    UPGRADE        ╱  ╲    PULL
  │   ╱╲    ╱    ╲    ╱╲           ╱    ╲    ╱╲
  │  ╱  ╲  ╱      ╲  ╱  ╲         ╱      ╲  ╱  ╲
  │ ╱    ╲╱        ╲╱    ╲       ╱        ╲╱    ╲
  │╱                       ╲    ╱                 ╲
  └────────────────────────────────────────────────> Temps
```

- **Pics** : chaque pull (mini), chaque rare+ (medium), chaque event map (large), chaque muta réussie (énorme)
- **Calme** : upgrades, observation des CC qui montent, navigation menu
- **Climax de session** : un event ramène une muta rare → screenshot, partage, retour

---

## Feedback loops

### Immédiat (chaque action)
- 🎰 Pull : flash écran + son selon rareté + planète descend du ciel
- 💰 CC : chiffre qui monte en continu HUD
- 🔧 Upgrade : son crunchy + glow planète + revenu/s qui jump

### Court terme (chaque objectif atteint)
- 🌟 Nouvelle rareté obtenue : popup plein écran + son spécial
- 🧬 Muta appliquée : effet visuel sur la planète + entrée Index
- 🎯 Multi-Pull / Luck upgrade : nouveau cap visible

### Long terme (progression globale)
- Index planètes : `X/29` visible en HUD
- Index mutas : `X/6` visible en HUD
- Total CC cumulé (record perso)
- Leaderboard server (top CC/s, top mutas, top Luck)

---

## Questions à valider

- [ ] Premiers 30 s = fun sans tuto ? → Le pull doit être évident
- [ ] Le joueur a toujours un prochain objectif (upgrade Multi-Pull / Luck / planète manquante) ?
- [ ] Le pic d'event est-il assez espacé pour ne pas spammer mais pas trop pour ne pas frustrer ?
- [ ] La fin de session = naturelle (j'ai vu un event, j'ai upgrade, je reviens demain) ?
