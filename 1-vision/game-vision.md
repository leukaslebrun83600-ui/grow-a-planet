# Vision du Jeu — Grow a Planet

> Date : 2026-05-27
> Statut : **VALIDÉ** (synthèse post game-design)

---

## Elevator Pitch

> **Grow a Planet** — C'est un jeu où tu **pull des planètes cosmiques gratuites** pour les voir produire des CosmoCoins en orbite, et tu profites des **événements de map** (météorites, trous noirs, tempêtes solaires) pour les transformer en **mutations rarissimes** qui boostent ta galaxie.

---

## Core Loop (en une phrase)

> **Pull planète → Production CC/s → Upgrade ou nouveaux pulls → Events de map mutent tes planètes → Encore plus de CC**

Cf [PRD 01 — Core Loop](../2-game-design/01-core-loop.md) pour le détail.

---

## Les 3 boucles de gameplay

### Boucle Micro (30 sec – 2 min)

Le joueur clique **🎰 Pull** toutes les 5 s, voit une planète descendre du ciel, choisit éventuellement d'upgrade sa meilleure planète. Petits pics de dopamine en continu, son et flash selon la rareté.

### Boucle Session (15 – 30 min)

Au moins **1 event de map** traverse la galaxie, applique une muta sur une de ses planètes. Le joueur upgrade ses meilleurs planètes pour accélérer le revenu, vise le prochain palier Multi-Pull ou Luck. Quitte avec un objectif visible.

### Boucle Méta (jours – semaines)

- **Jour 1** : tuto + première rare + première muta
- **Semaine 1** : Multi-Pull lvl 3, premières épiques, Index muta 2-3/6
- **Mois 1** : mythiques visés, Luck ~60, Cosmic Void rêvée
- **Mois 3+** : Index complet, focus events saisonniers + nouvelles updates

---

## Genre & Références

| | Détail |
|---|--------|
| **Genre principal** | Simulator / Idle / Collection |
| **Sous-genre** | Pull-based simulator cosmique |
| **Référence 1** | Pet Simulator 99 — On prend : pull + collection. On change : pas pay-to-progress |
| **Référence 2** | Grow a Garden — On prend : mutations addictives + events. On change : thème cosmic + plus polish visuel |
| **Référence 3** | Bubble Gum Simulator — On prend : feedback satisfaisant. On change : pas de rebirth |

---

## Public cible

| | Détail |
|---|--------|
| **Tranche d'âge** | 10-14 ans (extensible 8-18) |
| **Type de joueur** | Casual + Mid-core (les whales viennent du mid-core) |
| **Profil** | Joueurs Roblox déjà fans de simulators (Pet Sim, Grow a Garden) qui cherchent du frais |
| **Temps de session visé** | 15-30 min |
| **Solo / Multi** | Multi partagé (lobby + visite) + Galaxie perso solo |

---

## USP — Unique Selling Point

1. **Thème cosmic immersif** — palette néon, planètes 3D animées, fond galactique, mieux exécuté que les concurrents
2. **Mutations vidéo-virales** — la **Cosmic Void ×25** (0.5 % drop) est le moment "OMG TikTok" de tout simulator récent
3. **Pas pay-to-win, pas de rebirth** — promesse claire : ton temps de jeu compte, pas ta CB

**Le "hook" en une phrase :** "Tu joues 30 secondes, t'as déjà 3 planètes, ton compteur monte tout seul, et une **pluie de météorites** vient muter ta planète sous tes yeux."

---

## Ambiance & Mood

| | Choix |
|---|-------|
| **Ton** | Épique + mignon (kid-friendly cosmic) |
| **Palette couleurs** | Néons sur fond sombre (bleu nuit, violet, cyan, magenta) |
| **Style 3D** | Low-poly cosmic / cartoony |
| **Musique** | Ambient électronique + chiptune léger |
| **Ambiance générale** | Cosmique, mystérieux, gratifiant. Le joueur se sent **petit observateur d'un univers grandiose qui lui appartient**. |

Cf [PRD 10 — Audio & Visuel](../2-game-design/10-audio-visuel.md).

---

## Scope

### MVP (Version 1 — jouable)

- [x] Système de Pull (gratuit, cooldown 5 s)
- [x] 29 planètes (7+5+5+7+5)
- [x] Upgrade planète (lvl 1 → 75)
- [x] Upgrade Multi-Pull (1 → 6)
- [x] Upgrade Luck (1 → 100)
- [x] 6 events de map → 6 mutations
- [x] Lobby + galaxie perso
- [x] HUD + menus essentiels
- [x] Tuto 5 min
- [x] Sauvegarde DataStore
- [x] Gamepasses + Dev Products de base
- [x] Leaderboard server-level

### Version Complète (post-MVP, 3-6 mois)

- [ ] Tout le MVP +
- [ ] Shop "Remover" + "Spray" (items rares)
- [ ] Leaderboards globaux + saisonniers
- [ ] Visite des galaxies amies enrichie (likes, screenshots)
- [ ] Cosmic Boss server-wide (event rare)
- [ ] Trading entre joueurs (à valider)
- [ ] Battle Pass saison 1
- [ ] Events saisonniers (Halloween, Noël)

### Post-Launch (idées futures)

- [ ] Cosmic Clans (guildes 5 joueurs)
- [ ] Nouvelles raretés (Sacred ?) → expansion verticale
- [ ] Mini-jeu PvE coopératif (vaincre un boss commun)
- [ ] Multi-mutations par planète (gamepass)

---

## Risques identifiés

| Risque | Impact | Mitigation |
|--------|--------|------------|
| Endgame trop court (pas de rebirth) | **Haut** | Cadence d'updates rapide (events saisonniers tous les 1-2 mois), Cosmic Boss post-MVP |
| Marché saturé (Pet Sim, Grow a Garden) | **Haut** | USP visuel cosmic + Cosmic Void muta = viralité TikTok |
| Performance mobile avec 27 planètes + events | Moyen | Mode "Low" dans settings, particules cappées |
| Auto-Pull gamepass trop "obligatoire" | Moyen | Cooldown 5 s, pas 30 s. Garder F2P viable |
| DataStore : pertes de données | Faible | Backup à chaque save, version migration, BindToClose robuste |

---

## Validation

- [x] Pitch clair et donne envie
- [x] Core loop identifié et fun (note 19/25 fun)
- [x] Public cible précis (10-14 simulator fans)
- [x] USP convaincant (cosmic + Cosmic Void + no P2W)
- [x] Scope MVP réaliste (2-3 mois solo, 6 semaines équipe)
- [x] Ambiance cohérente avec gameplay (cosmic + simulator)

**Validé par :** Yann — **Date :** 2026-05-27
**Score Oracle :** 78/100 (GO) — cf [Phase 0 Oracle](../0-oracle/fiche-evaluation.md)
