# Plan de Production — Grow a Planet

> Statut : **Brouillon v1** — 2026-05-27
> Découpage MVP en epics + stories codables en 1-4 h chacune.

---

## Epics

| # | Epic | PRD source | Priorité | Estimation |
|---|------|------------|----------|------------|
| E1 | Infrastructure | Architecture | CRITIQUE | 1 sem |
| E2 | Core Loop (Pull + CC + Upgrade) | PRD 01, 02, 04, 05 | CRITIQUE | 2 sem |
| E3 | Galaxie & Lobby | PRD 03 | HAUTE | 1 sem |
| E4 | Méta-upgrades (Multi-Pull + Luck) | PRD 04 | HAUTE | 3 j |
| E5 | Events de map + Mutations | PRD 13, 14 | HAUTE | 1.5 sem |
| E6 | UI & HUD | PRD 06 | HAUTE | 1.5 sem |
| E7 | Onboarding | PRD 11 | HAUTE | 3 j |
| E8 | Audio & Visuel (planètes 3D) | PRD 10 | HAUTE | 2 sem (paralléle) |
| E9 | Monétisation (gamepass + dev prod) | PRD 12 | MOYENNE | 1 sem |
| E10 | Leaderboards & Social | PRD 07 | MOYENNE | 4 j |
| E11 | Polish & Launch | Tous | HAUTE | 1 sem |

**Total MVP estimé :** ~8-10 semaines solo, **~6 semaines en équipe (2-3 personnes)**.

---

## Scope MVP vs Post-MVP

| Feature | MVP ? | Notes |
|---------|-------|-------|
| Pull (gratuit cooldown 5 s) | ✅ | Cœur du jeu |
| 29 planètes | ✅ | Toutes |
| Upgrade lvl 1→75 | ✅ | Complet |
| Multi-Pull 1→6 + Luck 1→100 | ✅ | Complet |
| 6 mutations + 6 events | ✅ | Complet |
| Lobby + galaxie perso | ✅ | Basique |
| HUD + menus essentiels | ✅ | Complet mais sobre |
| Tuto 5 min scripté | ✅ | Complet |
| Sauvegarde DataStore | ✅ | Critique |
| Leaderboards basiques | ✅ | Server-level (post : globaux) |
| Shop gamepass + dev products | ✅ | Sélection essentielle |
| Trading inter-joueurs | ❌ | Post-MVP |
| Mutation Remover/Spray items | ❌ | Post-MVP |
| Cosmic Boss | ❌ | Post-MVP |
| Events saisonniers | ❌ | Post-MVP |
| Battle Pass | ❌ | Post-MVP |

---

## Stories détaillées

### E1 — Infrastructure (~5 j)

| # | Story | Critère "fait" | Estim | Dépend |
|---|-------|----------------|-------|--------|
| E1-S1 | Créer structure dossiers Roblox | Tous dossiers + Init scripts existent | 30 min | — |
| E1-S2 | Implémenter DataModule (load/save/cache) | Sauve & restore PlayerData entre sessions | 3 h | — |
| E1-S3 | Mettre en place tous les RemoteEvents + RemoteFunctions | Events créés, listeners stubs OK | 2 h | E1-S1 |
| E1-S4 | Créer GameConfig + tous les Config (Planets, Mutations, Events, Economy, Shop) | Tous les chiffres centralisés | 2 h | E1-S1 |
| E1-S5 | Rate limiter + anti-cheat de base | Tous les RemoteEvents passent par rateLimit | 2 h | E1-S3 |
| E1-S6 | Module Types.lua + SharedConfig.lua | Types Luau partagés client/serveur | 1 h | E1-S1 |
| E1-S7 | BindToClose + retry exponentiel save | Test : kick + retest data intact | 2 h | E1-S2 |

### E2 — Core Loop (~10 j)

| # | Story | Critère | Estim | Dépend |
|---|-------|---------|-------|--------|
| E2-S1 | PullManager : roll selon drop rates + Luck | Returns 1 planète random, check serveur | 3 h | E1-S2, E1-S4 |
| E2-S2 | PullManager : cooldown 5 s serveur | Spam test → bloqué | 1 h | E2-S1 |
| E2-S3 | PullManager : support Multi-Pull (1 à N) | N planètes par call | 2 h | E2-S1 |
| E2-S4 | EconomyManager : tick CC 1 Hz par joueur | CC monte chaque seconde, persiste | 3 h | E1-S2 |
| E2-S5 | EconomyManager : formule revenu (lvl + muta + effets) | Formule correcte testée à différents lvls | 2 h | E2-S4 |
| E2-S6 | EconomyManager : upgrade planète | Validate fonds, applique lvl++, save | 2 h | E2-S5 |
| E2-S7 | Placement planète dans galaxie (slot suivant libre) | Pull → planète placée visible | 2 h | E2-S1, E3-S1 |
| E2-S8 | Vente planète (basique) — décider si MVP | (Si MVP) Test sell + refund | 2 h | E2-S6 |

### E3 — Galaxie & Lobby (~5 j)

| # | Story | Critère | Estim | Dépend |
|---|-------|---------|-------|--------|
| E3-S1 | Construire le lobby de base (3D) | Spawn + NPCs slots + Leaderboard placeholder | 4 h | — |
| E3-S2 | Système instance galaxie perso | Chaque joueur a sa galaxie isolée au join | 4 h | E1-S2 |
| E3-S3 | Camera orbit autour de la galaxie | Drag/pinch zoom mobile + PC | 3 h | E3-S2 |
| E3-S4 | Téléport Lobby ↔ Galaxie | Bouton + animation fade | 2 h | E3-S1, E3-S2 |
| E3-S5 | Grille de slots de placement (12 + extension) | Snap to grid 3D | 3 h | E3-S2 |
| E3-S6 | Visite galaxie d'un autre joueur (read-only) | Click NPC "Visit Player" → caméra ami | 4 h | E3-S2 |
| E3-S7 | Skybox cosmic + fog | Visuel posé | 1 h | — |

### E4 — Méta-upgrades (~3 j)

| # | Story | Critère | Estim | Dépend |
|---|-------|---------|-------|--------|
| E4-S1 | Upgrade Multi-Pull : table prix + apply | lvl 1→6 fonctionne | 2 h | E1-S4 |
| E4-S2 | Upgrade Luck : formule + apply | lvl 1→100 fonctionne | 2 h | E1-S4 |
| E4-S3 | Effet Luck sur drop rates (interpolation) | Drop rates changent selon Luck | 2 h | E2-S1, E4-S2 |
| E4-S4 | UI Upgrade panel (boutons + coûts visibles) | Panel fonctionnel | 3 h | E4-S1, E4-S2 |

### E5 — Events de map + Mutations (~7-8 j)

| # | Story | Critère | Estim | Dépend |
|---|-------|---------|-------|--------|
| E5-S1 | EventsManager : scheduler aléatoire 3-8 min | Event triggered correctement | 2 h | — |
| E5-S2 | Drop rate par type d'event (Fire 30%, Void 0.5%) | Distribution testée 1000 trials | 2 h | E5-S1 |
| E5-S3 | Calcul trajectoire event + planètes touchées | Trajectoire linéaire, ~30-60 % planètes | 3 h | E5-S1 |
| E5-S4 | Application muta sur planète (1 max) | Si déjà mutée → échec | 2 h | E5-S3 |
| E5-S5 | Notification client : "Event approche" | Top banner 5 s avant | 1 h | E5-S1 |
| E5-S6 | VFX event (6 types) — météorites, trou noir, etc | Animation visible et fluide | 6 h | E5-S1 |
| E5-S7 | VFX mutation (6 types) sur planète mutée | Aura + particules permanentes | 4 h | E5-S4 |
| E5-S8 | Mutation Index (UI) + détection 6/6 → récompense | Index fonctionnel + reward "Cosmic Collector" | 2 h | E5-S4 |

### E6 — UI & HUD (~7 j)

| # | Story | Critère | Estim | Dépend |
|---|-------|---------|-------|--------|
| E6-S1 | HUD permanent (CC + CC/s + Pull + indexes) | Affiché tout le temps, responsive mobile | 4 h | E1-S3 |
| E6-S2 | Bouton Pull + cooldown overlay (anneau) | Visible et fonctionnel | 2 h | E2-S2 |
| E6-S3 | Fiche planète (popup détaillée) | Click planète → fiche | 3 h | E2-S6 |
| E6-S4 | Index planètes (29 cases) | Tri par rareté, état possédé/non | 3 h | E2-S1 |
| E6-S5 | Pull reveal animation (planète descend + son) | Anim fluide + son rareté | 4 h | E2-S1 |
| E6-S6 | Notifications toasts (success, info, hype) | 3 styles fonctionnels | 2 h | — |
| E6-S7 | Menu Settings (audio, graphique) | Sliders + apply | 2 h | — |
| E6-S8 | Adaptation mobile (boutons XL, swipe menus) | Test sur émulateur mobile OK | 4 h | E6-S1 |

### E7 — Onboarding (~3 j)

| # | Story | Critère | Estim | Dépend |
|---|-------|---------|-------|--------|
| E7-S1 | Détecter premier join (flag firstJoin) | Tuto trigger une seule fois | 1 h | E1-S2 |
| E7-S2 | Séquence tuto scriptée (5 étapes) | Joueur guidé pull → upgrade → event scripté | 4 h | E2-S1, E2-S6 |
| E7-S3 | Premier pull garanti Rare | Test 100 % proba | 1 h | E2-S1 |
| E7-S4 | Event Fire scripté pendant tuto | Anim event jouée à T=2:30 | 2 h | E5-S6 |
| E7-S5 | Tooltips contextuels (anti-spam max 1 visible) | Tooltips apparaissent au bon moment | 2 h | E6-S1 |
| E7-S6 | Daily login bonus (NPC Lobby) | +100 CC × streak quotidien | 2 h | — |

### E8 — Audio & Visuel (~10 j parallèle à E2-E5)

| # | Story | Critère | Estim | Dépend |
|---|-------|---------|-------|--------|
| E8-S1 | Modéliser 7 planètes Communes (low-poly) | 7 modèles + textures cosmic | 4 h | — |
| E8-S2 | Modéliser 5 Rares | 5 modèles + auras | 4 h | — |
| E8-S3 | Modéliser 5 Épiques | 5 modèles + halos | 4 h | — |
| E8-S4 | Modéliser 7 Légendaires | 7 modèles + glow strong | 5 h | — |
| E8-S5 | Modéliser 5 Mythiques | 5 modèles + effets permanents | 5 h | — |
| E8-S6 | Animation rotation idle (toutes planètes) | Rotation lente fluide | 1 h | — |
| E8-S7 | 6 VFX Events (météorites, glace, solar, storm, toxic, void) | Visuels fluides | 6 h | — |
| E8-S8 | 6 VFX Mutations (aura + particules permanentes) | Visuels distincts | 5 h | — |
| E8-S9 | Sourcer musique lobby + galaxie + stingers | 5 pistes assignées (Roblox lib OK MVP) | 2 h | — |
| E8-S10 | Sourcer SFX (pull, upgrade, event, muta) | Banque SFX fonctionnelle | 3 h | — |

### E9 — Monétisation (~5 j)

| # | Story | Critère | Estim | Dépend |
|---|-------|---------|-------|--------|
| E9-S1 | Créer les Game Passes (10 listés PRD 12) sur Roblox | Tous créés + IDs notés | 2 h | — |
| E9-S2 | Créer les Dev Products (10+ listés PRD 12) | Tous créés + IDs notés | 2 h | — |
| E9-S3 | ShopManager : MarketplaceService listeners | Achat → effet appliqué + persisté | 4 h | E9-S1, E9-S2 |
| E9-S4 | Auto-Pull (logique serveur) | Si gamepass possédé → auto-trigger pull | 3 h | E9-S3, E2-S2 |
| E9-S5 | Reduce Cooldown gamepass | Cooldown 5s → 2s | 30 min | E9-S3 |
| E9-S6 | Mutation Magnet + Lucky Charm (modificateurs) | Stats prises en compte serveur | 2 h | E9-S3 |
| E9-S7 | CC Packs (instant credit) | Achat → CC ajoutés | 1 h | E9-S3 |
| E9-S8 | Trigger Event + Choose Event (dev products) | Achat → event spawn | 2 h | E9-S3, E5-S1 |
| E9-S9 | UI Shop in-game (catégories + descriptions) | Shop browsable | 4 h | E6-S1 |

### E10 — Leaderboards & Social (~4 j)

| # | Story | Critère | Estim | Dépend |
|---|-------|---------|-------|--------|
| E10-S1 | OrderedDataStore : 5 leaderboards | LB_CCPerSec, TotalCC, RareMutas, Luck, IndexPct | 3 h | E1-S2 |
| E10-S2 | Update leaderboards au save + on-leave | Données fraîches après chaque session | 2 h | E10-S1 |
| E10-S3 | UI Leaderboard (5 onglets) au lobby | Affiche top 10 + position joueur | 3 h | E10-S1, E6-S1 |
| E10-S4 | Bonus "amis sur serveur" (+5 % CC par ami) | Test : 2 amis = +10 % | 2 h | E2-S4 |
| E10-S5 | Visit Player → snapshot galaxie lecture seule | Click NPC → caméra autre joueur | (cf E3-S6) | — |

### E11 — Polish & Launch (~7 j)

| # | Story | Critère | Estim | Dépend |
|---|-------|---------|-------|--------|
| E11-S1 | QA : checklist complète tous PRD | 100 % OK | 1 j | Tous |
| E11-S2 | Performance pass mobile (mode low) | 30 FPS minimum confirmed mobile | 4 h | — |
| E11-S3 | Equilibrage des prix (simulation Google Sheet) | Vérif progression 30 min / 5 h / 30 h | 4 h | Tous E2 + E4 |
| E11-S4 | Icône du jeu (512×512) + 3 thumbnails 16:9 | Assets prêts | 4 h | — |
| E11-S5 | Description + tags + genre Roblox | Page publique remplie | 1 h | — |
| E11-S6 | Privé bêta avec 5-10 testeurs | Feedback collecté + 3 fixes critiques | 2 j | E11-S1 |
| E11-S7 | Discord server + premiers codes promo | Discord live + 3 codes prêts | 2 h | — |
| E11-S8 | Publication publique | Bouton "Public" cliqué | — | Tous |

---

## Ordre de développement recommandé

```
SEM 1   : E1 Infrastructure (toute)
SEM 2-3 : E2 Core Loop (Pull + CC + Upgrade)  ╲
        : E8 Assets en parallèle (planètes)    ├─ pas bloquant
SEM 4   : E3 Galaxie & Lobby + E4 Méta-upgrades  ╱
SEM 5   : E5 Events + Mutations (chantier visuel + logique)
SEM 6   : E6 UI/HUD complet + E7 Onboarding
SEM 7   : E9 Monétisation + E10 Leaderboards
SEM 8   : E11 Polish + bêta privée + Launch
```

→ **Calendrier solo** : 8-10 sem. **Calendrier équipe (2-3 pers)** : 6 sem.

---

## Matrice priorité (Impact × Effort)

```
                IMPACT ÉLEVÉ
                     │
   ┌─────────────────┼────────────────┐
   │  QUICK WINS     │  BIG BETS       │
   │  - HUD          │  - Pull system  │
   │  - Cooldown UI  │  - Events       │
   │  - 1ère muta    │  - Mutations    │
EFFORT ────────────────────────── EFFORT
FAIBLE  │  FILL-INS  │  MONEY PITS    │  ÉLEVÉ
   │  - Settings    │  - Trading     │
   │  - Sound mix   │  - Cosmic Boss │
   │                 │  - Battle Pass │
   └─────────────────┼────────────────┘
                IMPACT FAIBLE
```

→ **MVP = QUICK WINS + BIG BETS. Tout le reste = post-launch.**

---

## Suivi de progression

| Epic | Stories total | Faites | En cours | TODO |
|------|---------------|--------|----------|------|
| E1 | 7 | 0 | 0 | 7 |
| E2 | 8 | 0 | 0 | 8 |
| E3 | 7 | 0 | 0 | 7 |
| E4 | 4 | 0 | 0 | 4 |
| E5 | 8 | 0 | 0 | 8 |
| E6 | 8 | 0 | 0 | 8 |
| E7 | 6 | 0 | 0 | 6 |
| E8 | 10 | 0 | 0 | 10 |
| E9 | 9 | 0 | 0 | 9 |
| E10 | 5 | 0 | 0 | 5 |
| E11 | 8 | 0 | 0 | 8 |
| **TOTAL** | **80** | **0** | **0** | **80** |

---

## Playtesting plan

**Quand :** dès que E2 + E3 + E6 minimum sont en place (semaine 4-5).

**Checklist avant chaque playtest :**
- [ ] Le jeu ne crash pas
- [ ] La sauvegarde marche
- [ ] Pull + Upgrade fonctionnent
- [ ] Au moins 1 event a lieu pendant la session

**Feedback à collecter :**
| Question | Méthode |
|----------|---------|
| Le pull est-il satisfaisant ? | Observation visage + question |
| Le 1er event a-t-il fait WOW ? | Question directe |
| Trop / pas assez de cooldown ? | Question + observation |
| Le joueur comprend Multi-Pull/Luck ? | Quiz informel |
| Revient demain ? | Question directe |

---

## Questions clés

- [ ] Chaque PRD est couvert ? **OUI** sauf PRD 09 (N/A) et features post-MVP
- [ ] Stories assez petites (1-4 h) ? **OUI** sauf E8 modélisation (sessions plus longues)
- [ ] Dépendances réalistes ? À valider en dev
- [ ] Scope MVP réellement jouable + fun ? **OUI** — toutes les boucles présentes
- [ ] Planning tenable solo ? **OK** sur 8-10 sem si discipline
