# PencilDraw — Application de dessin iPad pour enfants

Une application de dessin simple et intuitive pour iPad, optimisée pour l'Apple Pencil, avec support des calques.

## Fonctionnalités

- **Support natif Apple Pencil** : pression, inclinaison, rejet de la paume
- **Outils Apple natifs** : stylo, marqueur, crayon, gomme, lasso, règle (via PKToolPicker)
- **Couleurs illimitées** : sélecteur de couleurs Apple intégré
- **Calques** : jusqu'à 10 calques superposés
  - Ajouter / supprimer des calques
  - Afficher / masquer un calque
  - Verrouiller / déverrouiller un calque
  - Réorganiser l'ordre des calques
- **Interface enfant-friendly** : gros boutons colorés, navigation simple
- **Annuler / Rétablir** : gestures Apple natives (tap à 2 doigts / 3 doigts)

## Prérequis

- Un Mac avec **Xcode 15+** (gratuit sur le Mac App Store)
- Un **Apple ID** (gratuit) pour déployer sur votre iPad
- Un iPad avec **iPadOS 16+**
- Un **Apple Pencil** (tous modèles supportés)

## Construction du projet dans Xcode

### Étape 1 : Créer le projet Xcode

1. Ouvrez **Xcode** sur votre Mac
2. Cliquez sur **File > New > Project...**
3. Choisissez **iOS > App** puis cliquez **Next**
4. Remplissez les informations :
   - **Product Name** : `PencilDraw`
   - **Team** : sélectionnez votre Apple ID (ou "None" pour l'instant)
   - **Organization Identifier** : `com.votrenom` (ex: `com.jean.dupont`)
   - **Interface** : **SwiftUI**
   - **Language** : **Swift**
   - Décochez **Use Core Data** et **Include Tests**
5. Cliquez **Next** et choisissez un emplacement (ex: `~/Documents/PencilDraw`)
6. Cliquez **Create**

### Étape 2 : Ajouter les fichiers source

1. Dans le navigator Xcode (panneau de gauche), supprimez les fichiers générés :
   - `ContentView.swift` (clic droit > Delete > Move to Trash)
   - `PencilDrawApp.swift` (clic droit > Delete > Move to Trash)

2. Glissez-déposez **tous** les fichiers `.swift` de ce repository dans le dossier `PencilDraw` du navigator Xcode :
   - `PencilDrawApp.swift`
   - `ContentView.swift`
   - `LayerModel.swift`
   - `LayerManager.swift`
   - `DrawingCanvasView.swift`
   - `ToolbarView.swift`
   - `LayerPanelView.swift`

3. Dans la boîte de dialogue qui apparaît, assurez-vous que :
   - **Copy items if needed** est **coché**
   - **Add to targets** : `PencilDraw` est **coché**
   - Cliquez **Finish**

### Étape 3 : Configurer le projet

1. Sélectionnez le projet **PencilDraw** (icône bleue) dans le navigator
2. Sélectionnez la target **PencilDraw** > **Signing & Capabilities**
3. Cochez **Automatically manage signing**
4. Dans **Team**, sélectionnez votre Apple ID
   - Si votre Apple ID n'apparaît pas : **Xcode > Settings > Accounts > +** pour l'ajouter
5. Dans **General** > **Deployment Info** :
   - **iOS Deployment Target** : `16.0` (ou supérieur)
   - **iPhone/iPad** : sélectionnez **iPad** ou **Universal**

### Étape 4 : Compiler et installer sur l'iPad

1. Connectez votre **iPad** à votre Mac via USB
2. Dans Xcode, sélectionnez votre **iPad** dans le menu des devices (en haut, à côté du bouton Play)
3. Cliquez sur le bouton **Play** (▶) ou `Cmd + R`
4. **Première fois uniquement** : sur l'iPad, allez dans **Réglages > Général > VPN et gestion de l'appareil**, sélectionnez votre Apple ID et appuyez sur **Faire confiance**
5. L'app se lance sur l'iPad !

> **Note** : Avec un Apple ID gratuit, l'app expire après 7 jours. Il suffit de la recompiler depuis Xcode pour la renouveler.

## Utilisation

### Dessiner
- Utilisez l'**Apple Pencil** pour dessiner naturellement
- Appuyez sur la **palette d'outils** (en bas de l'écran) pour changer de plume, couleur ou gomme
- **Annuler** : tap à 2 doigts sur le canvas
- **Rétablir** : tap à 3 doigts sur le canvas

### Gérer les calques
- Appuyez sur le bouton **bleu** (icône calques empilés) pour ouvrir le panneau des calques
- Appuyez sur le bouton **vert** (+) pour ajouter un nouveau calque
- Dans le panneau des calques :
  - **Tap** sur un calque pour le sélectionner
  - **Œil** : afficher/masquer le calque
  - **Cadenas** : verrouiller/déverrouiller le calque
  - **Appui long** : options (monter, descendre, supprimer)
- Appuyez sur le bouton **rouge** (poubelle) pour effacer le calque actif

## Structure du code

| Fichier | Description |
|---|---|
| `PencilDrawApp.swift` | Point d'entrée de l'application |
| `ContentView.swift` | Vue principale, assemble canvas + toolbar + panneau calques |
| `LayerModel.swift` | Modèle de données d'un calque |
| `LayerManager.swift` | Gestionnaire d'état des calques (ObservableObject) |
| `DrawingCanvasView.swift` | Wrapper SwiftUI autour de `PKCanvasView` |
| `ToolbarView.swift` | Barre d'outils avec gros boutons colorés |
| `LayerPanelView.swift` | Panneau latéral de gestion des calques |

## Technologies utilisées

- **SwiftUI** : interface utilisateur déclarative
- **PencilKit** : framework Apple natif pour le dessin Apple Pencil
  - `PKCanvasView` : zone de dessin
  - `PKToolPicker` : palette d'outils native Apple
  - `PKDrawing` : représentation vectorielle du dessin
  - `PKInkingTool` : outils de dessin (stylo, marqueur, crayon)

## Licence

Gratuit et open source. Faites-en ce que vous voulez !
