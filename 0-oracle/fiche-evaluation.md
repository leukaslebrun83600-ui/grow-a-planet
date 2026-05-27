# Fiche d'évaluation — Grow a Planet

> Date : 2026-05-27
> Auteur de l'idée : Yann

---

## Pitch (1-2 phrases)

**Grow a Planet** : un simulator cosmic sur Roblox où tu pull des planètes (gratuites, cooldown 5 s), les vois produire des CosmoCoins, les upgrade jusqu'au lvl 75, et les laisses muter via des events de map (météorites, trous noirs, tempêtes solaires…). Tu collectionnes 29 planètes et 6 mutations rares pour devenir le maître ultime de ta galaxie.

## Genre & Références

- **Genre principal :** Simulator / Idle / Collection
- **Jeux de référence :** Pet Simulator 99 (pull + collection), Grow a Garden (mutations + events), Bubble Gum Simulator (multi-pull mechanics)
- **Twist :** Thématique cosmique + 6 mutas visuelles puissantes + lobby social avec galaxies visitables, **sans rebirth** (jamais reset, focus collection + events)

---

## Scoring

### FUN (19/25)

| Critère | Score | Justification |
|---------|-------|---------------|
| Core loop addictif | **7/8** | Pull/upgrade/muta = mécaniques éprouvées qui tournent depuis 3+ ans sur les hits Roblox |
| Rejouabilité | **4/6** | Collection (29 planètes + 6 mutas) + events random. Plafond atteignable sans rebirth — risque endgame |
| Originalité | **3/5** | Mix de mécaniques connues, thème cosmic distinctif mais pas révolutionnaire |
| Moment "wow" | **3/3** | Première mythique pull + Cosmic Void muta = wow garantis avec slow-mo + son épique |
| Flow/Rythme | **2/3** | Events espacés bien (3-8 min), mais cooldown 5 s peut frustrer en early sans gamepass |
| **TOTAL FUN** | **19/25** | |

### MARCHÉ (18/25)

| Critère | Score | Justification |
|---------|-------|---------------|
| Popularité du genre | **6/7** | Simulator + pull mechanics dominent Roblox 2025-2026 |
| Concurrence | **3/6** | Pet Sim 99, Grow a Garden, Bubble Gum sont dominants. Cosmic theme = niche identifiable mais marché saturé |
| Recherche/Découverte | **3/5** | "cosmic simulator", "planet simulator" recherchés mais pas top du discovery |
| Public cible clair | **4/4** | 10-14 ans, fans de simulators, joueurs mobile majoritaires |
| Timing | **2/3** | Pull-mechanics encore hot mais saturation visible — fenêtre OK pas idéale |
| **TOTAL MARCHÉ** | **18/25** | |

**Top concurrents (à compléter avec données live) :**

| Jeu | CCU estimé | Likes | Force | Faiblesse |
|-----|------------|-------|-------|-----------|
| Pet Simulator 99 | 250K+ | 95 %+ | Massive collection, monétisation fine | Pay-to-progress agressif |
| Grow a Garden | 100K+ | 90 %+ | Mutations addictives, viralité | Visuels simples |
| Bubble Gum Sim | 50K | 92 % | Multi-pull satisfaisant | Concept usé |

→ Notre angle : **thème cosmic + viralité Cosmic Void muta + lobby social fort + pas pay-to-win**.

### FAISABILITÉ (17/25)

| Critère | Score | Justification |
|---------|-------|---------------|
| Complexité technique | **6/8** | ~10 systèmes (Pull, CC tick, Upgrade, Events, Mutations, Multi-Pull, Luck, Leaderboard, Lobby, Shop) → moyenne-haute |
| Assets nécessaires | **4/6** | 29 planètes 3D animées + 6 visuels muta + UI cosmic + sons. Beaucoup mais low-poly = faisable |
| Taille équipe | **3/5** | Idéal 2-3 (dev + 3D artist + designer). Solo possible mais long |
| Compétences requises | **2/3** | Luau, GUI Roblox, animations, particules. Apprenables, pas exotique |
| Temps au MVP | **2/3** | 2-3 mois solo / 6 semaines en équipe |
| **TOTAL FAISABILITÉ** | **17/25** | |

**Systèmes techniques identifiés :** voir [Phase 3 — Architecture](../3-architecture/architecture.md)

### MONÉTISATION (24/25)

| Critère | Score | Justification |
|---------|-------|---------------|
| Game Passes naturels | **8/8** | Auto-Pull, Reduce Cooldown, +Multi-Pull Start, +Luck Start, Lucky Charm, Mutation Magnet, +5 Slots = jackpot naturel |
| Developer Products | **6/6** | Sprays (jusqu'à 999 R$ Specific Void), CC Packs, Trigger Event, Random Spray = très naturels |
| Retention → Monét | **4/5** | Frustration cooldown 5 s + grind Luck → tentation Auto-Pull / Luck Boost. Très bon |
| Prix acceptable | **3/3** | Gamme 49-999 R$ alignée marché Roblox |
| Éthique | **3/3** | Tout F2P viable (équivalent existe pour chaque dev product), pas pay-to-win cassé |
| **TOTAL MONÉTISATION** | **24/25** | |

Détail complet : [PRD 12 — Monétisation](../2-game-design/12-monetisation.md)

---

## 🏆 SCORE TOTAL : **78/100**

## Verdict : **GO** ✅ (seuil 75/100 = idée solide)

### Points forts
- 💰 Monétisation excellente (24/25) — gamepasses naturels et éthiques
- 🎰 Core loop éprouvé (Pet Sim / Grow a Garden formule)
- 📈 Marché compris, public cible précis
- 🌌 Viralité native via Cosmic Void muta (clips TikTok)

### Points faibles
- 🚪 Endgame fragile sans rebirth — risque que les joueurs "finissent" le jeu en 1-2 mois
- 🥊 Concurrence dominante (Pet Sim 99, Grow a Garden)
- 🎨 Originalité moyenne (mix de concepts existants)
- ⏳ Time-to-MVP non négligeable (2-3 mois solo)

### Conditions de réussite

- Exécuter le visuel cosmic **mieux** que les concurrents (c'est le différenciateur clé)
- Tenir une **cadence d'updates rapide** post-launch (nouveaux events saisonniers tous les 1-2 mois)
- Marketing TikTok dès le jour 1 (clips Cosmic Void, leaderboards de hype)
- Pousser tôt la fonction "visiter la galaxie d'un ami" — c'est l'aspect social fort qui peut différencier

---

## Notes libres

- Le **pivot vers Pull system** (au lieu d'achat direct des planètes) est une décision tardive qui a beaucoup amélioré le potentiel monétisation et le fun. À retenir comme décision-clé.
- Le refus du rebirth est risqué mais cohérent avec le public visé (pas de complexité supplémentaire).
- Le système de **Mutation Spray Specific Void à 999 R$** est le whale-bait à valider en AB-test post-launch.
- Penser à un **partenariat Discord** dès le lancement pour les codes promo (canal viralité).
