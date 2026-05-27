# PRD 09 — PNJ & Ennemis

> Statut : **N/A pour le MVP** — 2026-05-27

---

## Pourquoi N/A

**Grow a Planet** est un simulator passif/idle :
- Pas de combat → **pas d'ennemis**
- Pas de quêtes données par PNJ → **pas de quest-giver classique**
- L'antagoniste = les **events de map** ([PRD 13](13-evenements.md)) mais ils sont **bénéfiques** (mutent les planètes)

---

## PNJ légers utilisés dans le lobby

Quelques NPC purement fonctionnels au lobby (cf [PRD 03](03-monde.md)) :

| NPC | Rôle | Interaction |
|-----|------|-------------|
| **Tuto-NPC** | Guide les 5 premières minutes | Bulles texte scriptées, cf [PRD 11](11-onboarding.md) |
| **Daily Reward NPC** | Distribue le login bonus | Click → animation + CC offerts |
| **Promo Code NPC** | Saisir un code promo | Click → popup input |
| **Shop NPC** | Téléporte vers la boutique | Click → ouvre [PRD 12](12-monetisation.md) |

→ Aucune IA complexe. Modèles humanoïdes Roblox basique + animation idle.

---

## Idées post-MVP (à NE PAS implémenter pour le MVP)

### Cosmic Boss (event server-wide rare)

| | Détail |
|---|--------|
| **Concept** | Un mini-boss "Galactic Guardian" spawn rarement (1× / jour) |
| **Mécanique** | Tous les joueurs du serveur contribuent à le vaincre (clic sur lui) |
| **Récompense** | Si vaincu en temps limité → bonus CC × 2 pendant 10 min pour tout le serveur |
| **Pourquoi attendre** | Demande un système de combat + sync server-wide, gros chantier |

### Cosmic Trader (marchand temporaire)

| | Détail |
|---|--------|
| **Concept** | Un marchand spawn aléatoirement au lobby, vend 1 item rare contre CC |
| **Stock** | 1 muta spray random ou 1 boost temporaire à prix CC élevé |
| **Pourquoi attendre** | Demande système d'items + spawn aléatoire de NPC |

---

## Questions clés

- [x] PNJ/ennemis nécessaires au MVP ? **Non — uniquement NPC fonctionnels lobby**
- [ ] Cosmic Boss à introduire en update post-MVP (mois 2-3) ?
- [ ] Cosmic Trader vaut-il l'effort ou redondant avec le shop Robux ?
