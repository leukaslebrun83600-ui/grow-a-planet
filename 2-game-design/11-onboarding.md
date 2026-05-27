# PRD 11 — Onboarding & Tutoriel

> Statut : **Brouillon v1** — 2026-05-27
> Cible : un joueur Roblox 10–14 ans comprend en **2 minutes** et reste **5 minutes**.

---

## FTUE — chronologie

### Seconde 0–10 : Première impression

| | Ce qui se passe |
|---|-----------------|
| **Écran de chargement** | Logo + tagline : "Grow your cosmic empire ⭐" + tip court ("Pull des planètes rares !") |
| **Premier visuel** | Caméra zoom out depuis l'espace vers la galaxie vide du joueur, vide à part 1 planète offerte (Terra lvl 1) |
| **Premier son** | Ambient cosmic doux + petite fanfare quand la galaxie apparaît |
| **Action possible** | Bouton **🎰 PULL** déjà visible, qui pulse pour attirer l'œil |

### Seconde 10–30 : Le hook

| | Ce qui se passe |
|---|-----------------|
| **Texte guide** | Bulle "Touche le bouton Pull pour obtenir ta première planète !" + flèche pulsante |
| **Premier pull** | Cooldown ignoré pour le 1er. Garanti une **Rare** (Pyron par ex). Animation grand format. |
| **Pop-up** | "🎉 Pyron (Rare) ! Elle te rapporte 35 CC/s 🪙" |
| **Compteur CC s'anime** | Le total commence à monter visiblement → satisfaction immédiate |

### Minutes 1–3 : Apprentissage des 3 piliers

| Étape | Ce qu'on apprend | Comment | Durée |
|-------|------------------|---------|-------|
| 1 | Pull (cooldown 5 s) | Free pull #2, on attend → tooltip "Tu peux pull toutes les 5 s" | 30 s |
| 2 | Upgrade planète | Click Pyron → tooltip "Upgrade pour booster ton revenu" → 1er upgrade offert | 30 s |
| 3 | Event de map ⚡ | Event Fire **scripté** traverse la galaxie → muta Pyron en Fire ×2 | 45 s |
| 4 | Multi-Pull + Luck | Mini-popup "Upgrade tes pulls plus tard pour 2× à 6× et augmente ta chance" | 15 s |

### Minutes 3–5 : Premier objectif libre

- Popup objectif : **"Atteins 5 000 CC pour upgrade ton Multi-Pull"**
- Récompense visible (+1 Multi-Pull = 2 planètes par pull)
- Le joueur joue librement, le HUD pointe vers le bouton upgrade quand atteint

---

## Style de tutoriel

**Choisi : Hybride (Guidé minimaliste + tooltips contextuels)**

- Pas de gros tuto bloquant → respecte le rythme simulator
- Bulles + flèches qui apparaissent au bon moment
- Skippable bouton "Compris ✕" sur chaque tooltip
- Event tutoriel = scripté (pas random) pour garantir le moment WOW

---

## Objectifs visibles (premiers paliers)

| Moment | Objectif affiché | Récompense promise |
|--------|------------------|---------------------|
| Après 1er pull | "Pull 5 planètes" | +50 CC bonus |
| Après 5 pulls | "Atteins 5 000 CC" | Multi-Pull lvl 2 |
| Après MP2 | "Obtiens ta 1ère muta" | Visible dans l'Index |
| Après 1ère muta | "Possède 10 planètes" | Cosmétique Trail "Newbie Star" |
| Plus tard | "Obtiens ton 1er Épique" | +500 CC |

→ Toujours **1 objectif visible** dans le HUD ("Quest tracker" discret en bas-gauche).

---

## Tooltips contextuels

| Tooltip | Condition | Texte | Se cache |
|---------|-----------|-------|----------|
| Pull | Spawn | "Touche pour obtenir une planète" | 1er pull |
| Cooldown | Pull #2 trop tôt | "Attends 5 s ou debloque Auto-Pull plus tard" | Affichage |
| Upgrade planète | 1ère planète possédée | "Click sur ta planète pour l'améliorer" | 1er upgrade |
| Index | Après 3 planètes | "📚 Voir toutes les planètes" | Ouverture |
| Mutations | Après 1ère muta | "Une muta multiplie ton revenu !" | Lecture |
| Shop | Après 10 min ou 1ère épique | "Boost ta progression avec des gamepass" | Première ouverture |

→ **Anti-spam** : 1 tooltip max à la fois, espacé de min 10 s.

---

## Aides pour joueurs perdus

| Situation | Détection | Solution |
|-----------|-----------|---------|
| Inactif > 30 s sans pull | Timer | Flèche pulse vers bouton Pull |
| Cooldown fini mais aucun pull depuis 1 min | Timer | "Tu peux pull à nouveau !" + son |
| 30 min joué mais 0 muta | Counter | Tooltip "Les events de map donnent des mutas" |
| Total CC suffisant pour upgrade mais ignoré 5 min | Counter | Highlight le bouton upgrade |

---

## Rétention premiers jours

| Jour | Objectif | Mécanisme |
|------|----------|-----------|
| **J1** | Finir tuto + 1ère muta + 1ère upgrade Multi-Pull | Récompenses du tuto |
| **J2** | Revenir = bonus de connexion | Login Bonus : 100 CC × jour consécutif |
| **J3** | Atteindre 1ère Épique | Quête débloquée "Premier Légendaire dans 4 j" |
| **J7** | Multi-Pull lvl 4 + 3 mutas | Badge "Cosmic Explorer" + cosmétique |
| **J14** | 1ère Légendaire OU 1ère muta Cosmic | Titre "Galactic Pioneer" |

---

## Skippable ?

| | Détail |
|---|--------|
| **Tuto obligatoire ?** | OUI au 1er run (pas skippable) — il est court (3-5 min) |
| **Skippable au 2e perso ?** | Pas de "perso multiple" dans ce jeu, donc N/A |
| **Rejouer tuto ?** | OUI via Settings → "Rejouer le tutoriel" (reset visuel, pas perte de progression) |

---

## Questions clés

- [ ] Un kid de 10 ans comprend le pull en 30 s sans lire ?
- [ ] Le 1er event scripté est-il assez WOW pour faire crier "OMG" ?
- [ ] L'objectif "Multi-Pull lvl 2" en 5 min est atteignable même en 1ère partie ?
- [ ] La 1ère Rare garantie au pull #1 ne dévalue pas les rares plus tard ?
- [ ] Bonus de connexion J2/J3 assez attractif pour faire revenir ?
