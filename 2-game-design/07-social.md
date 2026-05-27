# PRD 07 — Social & Multijoueur

> Statut : **Brouillon v1** — 2026-05-27
> Modèle : multi-joueur partagé sur un même serveur, mais chacun a sa **galaxie personnelle**. Pas de PvP.

---

## Type de multijoueur

| | Choix |
|---|-------|
| **Mode** | Multi partagé (Lobby commun) + Galaxie perso solo |
| **Joueurs par serveur** | **12** (à valider — équilibre social vs perfs) |
| **Serveurs privés** | OUI gratuit (peut être un Game Pass post-MVP) |
| **Cross-platform** | PC + Mobile + Console (standard Roblox) |

---

## Interactions entre joueurs

| Interaction | MVP ? | Détails |
|-------------|-------|---------|
| Chat texte | ✅ Oui | Roblox TextChatService (filtré auto) |
| Chat vocal | ❌ Non | Pas nécessaire pour ce genre |
| Emotes | ✅ Roblox default | Pas d'emotes custom MVP |
| Visiter la galaxie d'un autre joueur | ✅ Oui | Lecture seule (pas modifier) |
| Trade entre joueurs | ❌ Non MVP | Risque scam + complexité — post-launch |
| Gifting (1 pull offert) | 🤔 À évaluer | Gamepass "Cosmic Friend" ? |
| Cadeau quotidien aux amis | ❌ Non MVP | Post-launch |

---

## Galaxies visitables

| | Détail |
|---|--------|
| **Accès** | Lobby → "Visit Player" → liste amis ou top du serveur |
| **Mode** | Lecture seule (caméra libre, inspecte les planètes) |
| **Affichage** | Bandeau "Visite chez : [nom]" + bouton retour |
| **Pourquoi c'est cool** | Voir les big spenders, inspirer son setup, screenshot envieux |

→ Important pour la **viralité** : le top du serveur expose ses planètes mythiques mutées.

---

## Système d'équipes / Guildes

| | Détail MVP |
|---|------------|
| **Existe ?** | ❌ Non MVP |
| **Post-MVP idée** | "Cosmic Clans" — équipes de 5 joueurs avec leaderboard de clan, événements collectifs |

---

## Classements (Leaderboards)

| Classement | Critère | Reset | Récompenses |
|------------|---------|-------|-------------|
| **Top CC/s** (server) | CC/s actuel | Reset serveur | Badge in-game |
| **Top CC cumulés** (global) | Total CC accumulé | Mensuel | Titre exclusif top 10 |
| **Top Mutas Rares** (global) | Nombre de Toxic + Void | Mensuel | Cosmétique exclusif top 10 |
| **Top Luck** (global) | Luck lvl atteint | Saison | Trail "Lucky Lord" |
| **Top Index** (global) | Index planètes + mutas % | Permanent | Titre "Cosmic Master" |

→ Reset mensuel pour les compétitifs, permanent pour les complétionnistes.

---

## Système d'amis in-game

| | Détail |
|---|--------|
| **Au-delà de la friend list Roblox ?** | Non, on s'appuie sur Roblox Friends |
| **Bonus d'amis sur le même serveur** | +5 % CC global par ami présent (cap +25 %) |
| **Téléport vers ami** | OUI (standard Roblox Follow) |
| **Inviter** | OUI (Roblox party system) |

→ Le bonus "amis sur serveur" est une **incitation à jouer en bande**.

---

## Événements sociaux

| Événement | MVP ? | Détail |
|-----------|-------|--------|
| Event de map server-wide | ✅ Oui | Tous voient l'event en même temps (cf [PRD 13](13-evenements.md)) |
| Boss commun | ❌ Non MVP | Idée post-launch : "Cosmic Boss" rare qui boost tout le serveur s'il est vaincu |
| Tournoi PvP | ❌ Non | Pas de PvP |
| Code promo annoncé global | ✅ Oui | Notif dans le serveur quand un nouveau code drop |

---

## PvP

**N/A** — pas de PvP dans ce jeu. La compétition passe par le **leaderboard** uniquement.

---

## Modération & Sécurité

| Mesure | Implémentation |
|--------|---------------|
| Chat filtré | Roblox TextChatService (auto, filtre kid-safe) |
| Report joueur | Standard Roblox |
| Anti-spam pull | Cooldown 5 s côté serveur (pas exploitable client) |
| Anti-scam (trade) | N/A MVP (pas de trade) |
| Bannissement | Standard Roblox + ban manuel via admin panel post-launch |

---

## Questions clés

- [ ] 12 joueurs par serveur OK ou 20 mieux pour la sensation sociale ?
- [ ] Bonus "amis sur serveur" assez fort pour inciter mais pas pay-to-friends ?
- [ ] Les galaxies visitables sont vraiment intéressantes (pas juste regarder) ?
- [ ] Faut-il un système de "like" sur une galaxie visitée (validation sociale) ?
- [ ] Codes promo : qui les distribue ? Discord ? Twitter ? Tiktok ?
