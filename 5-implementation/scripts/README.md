# Scripts MVP — placement dans Roblox Studio

> Tous les fichiers `.lua` sont à copier-coller dans Studio.
> L'arborescence du dossier `scripts/` **reflète exactement** l'arbre Roblox.

---

## Procédure

1. Ouvrir Roblox Studio sur un nouveau Place
2. Pour chaque fichier ci-dessous :
   - Trouver le dossier cible dans l'Explorer (Workspace, ServerScriptService, etc.)
   - Clic droit → Insert Object → choisir le bon type :
     - `*.server.lua` → **Script**
     - `*.client.lua` → **LocalScript**
     - autres `*.lua` → **ModuleScript**
   - Renommer l'objet avec le nom du fichier (sans `.lua` ni `.server`/`.client`)
   - Copier-coller le contenu

---

## Arbre à reproduire dans Studio

```
ServerScriptService/
  Init.server.lua           (Script)
  PullManager.server.lua    (Script)
  EconomyManager.server.lua (Script)
  EventsManager.server.lua  (Script)
  ShopManager.server.lua    (Script)
  LeaderboardManager.server.lua (Script)

ServerStorage/
  Config/
    PlanetsConfig.lua       (ModuleScript)
    MutationsConfig.lua     (ModuleScript)
    EventsConfig.lua        (ModuleScript)
    EconomyConfig.lua       (ModuleScript)
    ShopConfig.lua          (ModuleScript)
  Modules/
    DataModule.lua          (ModuleScript)
    PullModule.lua          (ModuleScript)
    EconomyModule.lua       (ModuleScript)
    MutationModule.lua      (ModuleScript)

ReplicatedStorage/
  Modules/
    Types.lua               (ModuleScript)
    SharedConfig.lua        (ModuleScript)
    Utils.lua               (ModuleScript)
  Events/                   (Folder — créé auto par Init.server.lua au 1er démarrage)

StarterPlayerScripts/
  Init.client.lua           (LocalScript)
  UIController.client.lua   (LocalScript)
```

---

## Ordre de mise en place recommandé

1. Créer tous les **Folders** ci-dessus (vides)
2. Placer les **5 Configs** dans `ServerStorage/Config/`
3. Placer les **3 Modules partagés** dans `ReplicatedStorage/Modules/`
4. Placer les **4 Modules serveur** dans `ServerStorage/Modules/`
5. Placer `Init.server.lua` dans `ServerScriptService/` et **lancer une partie** → ça crée automatiquement le dossier `ReplicatedStorage/Events/` avec tous les RemoteEvents
6. Placer les autres `Manager.server.lua` dans `ServerScriptService/`
7. Placer les `*.client.lua` dans `StarterPlayerScripts/`
8. **Play Solo (F5)** pour tester

---

## ⚠️ Important — à faire APRÈS avoir collé les fichiers

### Activer DataStoreService

`Home > Game Settings > Security` → cocher **"Enable Studio Access to API Services"**.

Sinon, les sauvegardes échouent en Studio.

### Créer les Gamepass + Dev Products sur le dashboard Roblox

Cf [PRD 12 — Monétisation](../../2-game-design/12-monetisation.md) pour la liste.

Une fois créés, renseigner leurs **IDs** dans `ShopConfig.lua` (champ `id = 0` à remplacer).

---

## Statut MVP des scripts

| Système | Statut |
|---------|--------|
| Configs (5) | ✅ Complets avec vraies valeurs |
| DataModule (sauvegarde) | ✅ Complet |
| PullManager (roll + cooldown) | ✅ Complet |
| EconomyManager (tick CC + upgrades) | ✅ Complet |
| EventsManager + Mutations | ✅ Complet (logique — VFX à ajouter dans Studio) |
| ShopManager (gamepass + dev products) | ✅ Complet |
| LeaderboardManager (OrderedDataStore) | ✅ Complet |
| Client UIController | 🟡 Basique (events écoutés, UI à construire en GUI) |
| VFX events de map | ⚠️ À créer dans Studio (modèles 3D + ParticleEmitter) |
| VFX mutations | ⚠️ À créer dans Studio |
| Modèles 3D des 29 planètes | ⚠️ À créer dans Studio ou via toolbox |
| GUI HUD + menus | ⚠️ À construire dans Studio (templates dans le PRD 06) |
