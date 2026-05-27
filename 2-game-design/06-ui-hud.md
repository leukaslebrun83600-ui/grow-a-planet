# PRD 06 — UI & HUD

> Statut : **Brouillon v1** — 2026-05-27
> Cible : mobile-first (60–70 % du trafic Roblox).

---

## HUD principal (en jeu)

```
┌──────────────────────────────────────────────────────────┐
│ 🪙 12 345 678 CC           [Nom Joueur]      ⚙️  ❓  🛍️ │
│ ⚡ 1 234/s                  Galaxie de [Nom]            │
│                                                          │
│                                                          │
│              [VUE DE LA GALAXIE DU JOUEUR]               │
│                       (planètes)                         │
│                                                          │
│                                                          │
│ Index: 12/29 🌍   Mutas: 3/6 🧬                          │
│                                                          │
│ [📈 Multi-Pull lvl 3]   [🍀 Luck lvl 27]                 │
│                                                          │
│ ┌──────────────────────┐   ┌──────────────────────┐      │
│ │   🎰  PULL  (5s)     │   │  📚 Index  💰 Shop   │      │
│ └──────────────────────┘   └──────────────────────┘      │
└──────────────────────────────────────────────────────────┘
```

### Éléments du HUD permanents

| Élément | Position | Info | Mobile / PC |
|---------|----------|------|-------------|
| 🪙 Total CC | Haut-gauche | Compte cumulé du joueur | Toujours |
| ⚡ CC/s | Sous total | Revenu instantané | Toujours |
| 🎰 Bouton Pull | Bas-centre (large) | Avec cooldown overlay | **Critique mobile** |
| 📈 Multi-Pull lvl | Bas (mini) | Click → menu upgrade | Toujours |
| 🍀 Luck lvl | Bas (mini) | Click → menu upgrade | Toujours |
| 📚 Index planètes | Bas-droite | `X/29` cliquable | Toujours |
| 🧬 Index mutas | Bas-droite | `X/6` cliquable | Toujours |
| 🛍️ Shop | Haut-droite | Robux + sprays | Toujours |
| ⚙️ Settings | Haut-droite | Audio, perfs, controls | Toujours |
| Event banner | Top-screen | Affiché 5 s avant event | Conditionnel |

---

## Arborescence des menus

```
HUD (in-game permanent)
├── 🎰 Pull (action directe)
├── 📚 Index Planètes (29)
│   ├── Onglet : Communes / Rares / Épiques / Légendaires / Mythiques
│   └── Click planète → fiche détail (revenu, lvl, muta, bouton upgrade)
├── 🧬 Index Mutations (6)
│   └── Fiche par muta (multi, sur quelle(s) planète(s))
├── 🌍 Galaxie (vue principale)
│   └── Click planète → fiche détail (raccourci)
├── 📈 Upgrades méta
│   ├── Multi-Pull (1→6)
│   └── Luck (1→100)
├── 🛍️ Shop
│   ├── Game Passes
│   ├── Currency (CC Packs)
│   ├── Sprays & Removers
│   └── Cosmétiques
├── 🏆 Leaderboard
│   ├── Top CC/s du serveur
│   ├── Top Mutas (Cosmic count)
│   └── Top Luck
├── 👥 Social
│   ├── Amis en ligne
│   └── Visiter la galaxie d'un ami
├── 🎁 Codes promo
└── ⚙️ Settings
    ├── Audio
    ├── Graphismes
    └── Tutoriel (rejouer)
```

---

## Détail écrans clés

### Écran : Fiche Planète

**Accès :** click sur une planète de la galaxie OU via l'Index.

```
┌────────────────────────────────────┐
│ 🪐 PYRON (Rare)            [X]    │
│────────────────────────────────────│
│ [Aperçu 3D de la planète + muta]   │
│                                    │
│ Niveau : 12 / 75                   │
│ Revenu : 75/s (×8 muta Storm)      │
│ Muta : ⚡ Storm (permanent)        │
│ Effet : +25 % revenu adjacent      │
│                                    │
│ ─────────────────────────────────  │
│ [⬆️ UPGRADE — 4 200 CC]            │
│ [🗑️ Vendre]   [🧬 Voir muta]      │
└────────────────────────────────────┘
```

### Écran : Pull → animation de révélation

1. Click bouton Pull → flash écran
2. Si Multi-Pull > 1 → N planètes révélées séquentiellement (0.5 s chacune)
3. Chaque planète apparaît du ciel avec un son selon sa rareté
4. Pop-up final résume : "Tu as obtenu : Pyron (Rare) + Terra + Terra"
5. Si une planète **mythique** → flash plein écran + son épique + slow-mo

---

## Notifications & Popups

| Notification | Quand | Durée | Position | Style |
|--------------|-------|-------|----------|-------|
| ⚡ Event approche | 5 s avant event | 5 s | Top-screen | Banner pulse selon type |
| 🌌 Muta appliquée | Event touche une planète | 3 s | Centre | Animation + son |
| 🎉 Nouvelle planète | Pull réussi | 2 s | Centre | Glow selon rareté |
| ⭐ Index complété | Atteint 29/29 ou 6/6 | 5 s | Plein écran | Cinematic |
| 🆙 Upgrade dispo | CC suffisants pour next upgrade | Toast | Bas-droite | Discret |
| 🏆 Top 10 leaderboard | Atteint top | 3 s | Top-screen | Doré |

---

## Responsive

| Élément | PC | Mobile |
|---------|-----|--------|
| Bouton Pull | Click, taille moyenne | Tap, **taille XL** (min 80×80px) |
| Menus | Fenêtres modales | Pleine page swipeable |
| HUD top | Texte normal | Texte réduit, icons | 
| Cooldown overlay | Anneau autour du bouton | Idem + texte secondes |

---

## Thème visuel UI

| Propriété | Choix |
|-----------|-------|
| Style | Sci-fi cosmic, glassmorphism léger |
| Couleur primaire | Bleu profond (#1B2A4E) |
| Couleur secondaire | Violet/Magenta (#9D4EDD) |
| Couleur accent | Cyan néon (#00F5FF) |
| Couleurs rareté | 🟢 #4ADE80 / 🔵 #3B82F6 / 🟣 #A855F7 / 🟡 #FACC15 / 🔴 #EF4444 |
| Typographie | Roblox Builder Sans (par défaut) ou Custom Orbitron pour titres |
| Coins boutons | Arrondis (8–12 px) |
| Animations | Subtiles partout, prononcées sur pulls/mutas |

---

## Questions clés

- [ ] Le bouton Pull est-il toujours accessible au pouce mobile ?
- [ ] Le cooldown est-il visible visuellement (anneau + texte) ?
- [ ] Trop d'éléments en HUD → simplifier ? Cacher Multi-Pull/Luck dans un menu déroulant ?
- [ ] Notifications event vs notif pull → conflit visuel ?
- [ ] Tooltip "comment ça marche" pour nouveaux joueurs sur chaque élément ?
