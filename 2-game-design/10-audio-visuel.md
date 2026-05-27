# PRD 10 — Audio & Visuel

> Statut : **Brouillon v1** — 2026-05-27
> Direction : **Cosmic sci-fi cartoony** — accessible, mignon mais épique.

---

## Direction artistique

| | Choix |
|---|-------|
| **Style 3D** | Low-poly cosmic / cartoony (style proche de Cosmic Tycoon ou Astro's Playroom) |
| **Palette** | Néons sur fond sombre (bleu nuit, violet, cyan, magenta) |
| **Éclairage** | Atmosphérique, beaucoup de point lights colorés, glow sur les planètes |
| **Inspiration** | No Man's Sky (palette), Pet Simulator (lisibilité), Outer Wilds (échelle cosmic) |
| **Roblox tech** | Future Lighting + Glow PostFX |

### Mood board (références)

1. **Pet Simulator 99** — lisibilité des objets, UI claire, animations satisfaisantes
2. **No Man's Sky** — palette cosmique colorée, sense of wonder
3. **Cosmic Tycoon (Roblox)** — concept similaire, esthétique cosmic-cartoon
4. **Outer Wilds** — échelle des planètes, fond étoilé poétique

---

## Visuels par rareté de planète

| Rareté | Échelle visuelle | Aura | Particules |
|--------|------------------|------|------------|
| 🟢 Commune | Petite (1 unit) | Aucune | Aucune |
| 🔵 Rare | Moyenne (1.2) | Halo bleu doux | Étincelles subtiles |
| 🟣 Épique | Moyenne+ (1.4) | Halo violet pulsant | Petites particules orbitales |
| 🟡 Légendaire | Grande (1.6) | Halo doré strong | Anneaux + particules |
| 🔴 Mythique | XL (1.8) | Halo rouge cosmique + particules massives | Effets ambient permanents |

### Visuels par mutation (cf [PRD 14](14-mutations.md))

| Muta | Particules | Aura |
|------|-----------|------|
| 🔥 Fire | Flammes lentes orange | Halo rouge/orange |
| ❄️ Ice | Cristaux flottants | Halo cyan |
| ☀️ Solar | Étincelles dorées pulsantes | Halo doré |
| ⚡ Storm | Éclairs courts récurrents | Halo indigo |
| ☣️ Toxic | Bulles vertes montantes | Halo vert acide |
| 🕳️ Void | Particules absorbées en spirale | Halo noir + glow violet |

→ Void = effet visuel le plus impressionnant (pour les clips TikTok).

---

## Effets visuels (VFX) clés

| Effet | Quand | Style |
|-------|-------|-------|
| **Pull réussi** | Click bouton Pull | Flash UI + planète descend du ciel avec traînée |
| **Pull rare+** | Drop rare/épique/léger/mythique | Flash plein écran + glow couleur rareté |
| **Mythique drop** | Drop mythique | Slow-mo + chœur épique + cinématique 2 s |
| **Event approche** | 5 s avant | Banner top-screen pulse + son distinctif |
| **Event traverse** | Pendant l'event | Effet plein-monde (météorites tombent, etc.) |
| **Muta appliquée** | Event touche planète | Beam + particules + popup nom muta |
| **Upgrade planète** | Click upgrade | Glow puls + son crunchy + +X CC/s qui pop |
| **Cooldown pull** | Pendant cooldown | Anneau radial qui se vide autour du bouton |
| **Multi-Pull combo** | Multi pulls successifs | Particules connectent les planètes |

---

## Animations

| Animation | Sur quoi | Détail |
|-----------|----------|--------|
| Planète idle | Toutes les planètes | Rotation lente sur elle-même |
| Planète muta active | Mutées | Pulse + particules permanentes |
| Pull (bouton) | Bouton Pull | Pulse pendant cooldown, flash quand prêt |
| Caméra de la galaxie | Background | Lent drift cinematic |
| Avatar joueur (lobby) | Personnage | Anims Roblox par défaut |

**Source :** Roblox par défaut pour l'avatar. Custom pour les planètes (Moon Animator).

---

## Musique

| Piste | Contexte | Ambiance | Loop |
|-------|----------|----------|------|
| **Lobby Theme** | Lobby central | Chiptune cosmic + ambient | Oui (3 min) |
| **Galaxy Theme** | Galaxie perso | Ambient électronique calme + arpeggios doux | Oui (4 min) |
| **Event Storm** | Pendant event | Tension monte (synth pads, kicks) | Oui (1 min) |
| **Mythic Drop** | Drop mythique | Stinger orchestral épique | Non (5 s) |
| **Cosmic Drop** | Drop Cosmic muta (post-MVP) | Stinger ethereal | Non (3 s) |
| **Daily Reward** | Login bonus | Petite fanfare upbeat | Non (3 s) |

**Source :** Pistes Roblox Library (gratuites) pour le MVP. Compositions originales post-launch.

---

## Effets sonores (SFX)

| Son | Quand | Style |
|-----|-------|-------|
| Pull click | Bouton Pull | "Whoosh" léger |
| Pull reveal Commune | Drop commune | Petit "ding" |
| Pull reveal Rare | Drop rare | "Ding!" + harmonique |
| Pull reveal Épique | Drop épique | "Cling" cristallin |
| Pull reveal Légendaire | Drop légendaire | Fanfare courte |
| Pull reveal Mythique | Drop mythique | Chœur épique + slow-mo |
| Upgrade planète | Click upgrade | "Crunch" satisfaisant |
| CC tick | Chaque seconde (subtil) | Micro-tick à peine audible |
| Event approche | 5 s avant | Son selon type (météorite siffle, etc.) |
| Event impact | Touche planète | "BOOM" + son muta |
| Menu open/close | UI | "Whoosh" doux |
| Daily bonus | Login | Fanfare courte |

**Volume relatif :** SFX > Musique > Ambiance (réglable in-game).

---

## Éclairage par espace

| Espace | Type | Couleur dominante | Atmosphère |
|--------|------|---------------------|------------|
| Lobby | Lumineux warm + accents néon | Bleu + cyan + magenta | Accueillant futuriste |
| Galaxie perso | Sombre + lights par planète | Noir + couleurs planètes | Cosmique mystérieux |

---

## Skybox & Terrain

| | Détail |
|---|--------|
| **Skybox** | Custom : ciel étoilé + nébuleuse colorée (variations entre galaxie/lobby) |
| **Terrain** | Pas de terrain dans la galaxie (espace ouvert) ; Parts customs pour le lobby |
| **Eau** | N/A |
| **Brouillard** | Léger fog cosmique dans la galaxie pour profondeur |

---

## Performance / Optimisation

| Contrainte | Limite recommandée |
|------------|---------------------|
| Polycount par scène | < 80K triangles |
| Nombre de Parts (galaxie) | < 5K |
| Textures | 256×256 ou 512×512 max |
| Particules simultanées | < 300 (gros budget pour les events) |
| Lumières dynamiques | < 15 |
| Sons simultanés | < 8 |

→ **Critique mobile** : capper les particules d'events sur appareils faibles, mode "low" dans Settings.

---

## Questions clés

- [ ] La palette cosmic est-elle assez "kid-friendly" sans devenir générique ?
- [ ] Le pull mythique a-t-il un moment WOW assez fort (slow-mo + son) ?
- [ ] Les 6 mutas sont **visuellement distinctes** au premier coup d'œil ?
- [ ] Performance mobile OK avec 12-27 planètes + skybox + event ?
- [ ] On utilise la Roblox Library ou on commande des compos originales pour le MVP ?
