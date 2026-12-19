# PencilDraw — Application de dessin iPad pour enfants

Une application de dessin complète pour iPad, optimisée pour l'Apple Pencil, avec calques, coloriages, galerie et mode tracer.

## Fonctionnalités

### Dessin
- **Support natif Apple Pencil** : pression, inclinaison, rejet de la paume
- **Outils Apple natifs** : stylo, marqueur, crayon, gomme, lasso, règle (via PKToolPicker)
- **Couleurs illimitées** : sélecteur de couleurs Apple intégré
- **Annuler / Rétablir** : gestures Apple natives (tap à 2 doigts / 3 doigts)

### Calques
- Jusqu'à **10 calques** superposés
- Ajouter / supprimer des calques
- Afficher / masquer un calque (icône œil)
- Verrouiller / déverrouiller un calque (icône cadenas)
- Réorganiser l'ordre des calques (appui long)

### Pages de coloriage
- **8 modèles intégrés** : maison, fleur, poisson, étoile, voiture, chat, arc-en-ciel, fusée
- Les modèles s'affichent en arrière-plan, l'enfant colorie par-dessus
- Parfait pour l'apprentissage du coloriage

### Mode Tracer
- **Importer une image** depuis les Photos
- L'image s'affiche en **transparence (30%)** en arrière-plan
- L'enfant dessine par-dessus pour apprendre à tracer
- Fonctionne aussi avec les modèles de coloriage en transparence

### Galerie
- **Sauvegarder** les dessins sur l'iPad
- **Galerie visuelle** avec miniatures de chaque dessin
- **Charger** un dessin sauvegardé pour continuer
- **Supprimer** des dessins (appui long)
- Sauvegarde automatique des calques, de l'arrière-plan et du mode tracer

### Export
- **Export PNG** : image haute résolution (2048×2048)
- **Export PDF** : document A4 prêt à imprimer
- Partage via AirDrop, Mail, Messages, Files, Photos...

## Interface

### Barre du haut
| Bouton | Couleur | Action |
|---|---|---|
| 📄+ | Orange | Nouveau dessin |
| 📁 | Violet | Ouvrir la galerie |
| 🖼️ | Turquoise | Arrière-plans (coloriages / tracer) |
| ⬇️ | Vert | Sauvegarder le dessin |
| ⬆️ | Bleu | Exporter (PNG / PDF) |

### Barre du bas
| Bouton | Couleur | Action |
|---|---|---|
| 🔲 | Bleu | Panneau des calques |
| ➕ | Vert | Ajouter un calque |
| 🗑️ | Rouge | Effacer le calque actif |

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

2. Glissez-déposez **tous** les fichiers `.swift` du dossier `PencilDraw/` de ce repository dans le dossier `PencilDraw` du navigator Xcode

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

### Colorier
- Appuyez sur le bouton **turquoise** (arrière-plans) en haut
- Choisissez un modèle dans l'onglet **Coloriages**
- Le modèle apparaît en arrière-plan, coloriez par-dessus !

### Tracer
- Appuyez sur le bouton **turquoise** (arrière-plans) en haut
- Allez dans l'onglet **Tracer**
- Appuyez sur **Choisir une image** pour importer depuis vos Photos
- L'image apparaît en transparence, dessinez par-dessus !

### Sauvegarder
- Appuyez sur le bouton **vert** (⬇️) en haut
- Donnez un nom à votre dessin
- Retrouvez-le dans la **galerie** (bouton violet 📁)

### Exporter
- Appuyez sur le bouton **bleu** (⬆️) en haut
- Choisissez **PNG** (image) ou **PDF** (document)
- Partagez via AirDrop, Mail, Files, Photos...

## Structure du code

| Fichier | Description |
|---|---|
| `PencilDrawApp.swift` | Point d'entrée de l'application |
| `ContentView.swift` | Vue principale, coordonne tout |
| `LayerModel.swift` | Modèle de données d'un calque |
| `LayerManager.swift` | Gestionnaire d'état des calques |
| `DrawingCanvasView.swift` | Wrapper SwiftUI autour de `PKCanvasView` |
| `ToolbarView.swift` | Barres d'outils (haut et bas) |
| `LayerPanelView.swift` | Panneau latéral de gestion des calques |
| `ProjectModel.swift` |Modèles de données pour la sauvegarde |
| `ProjectManager.swift` | Sauvegarde/chargement sur disque |
| `ExportManager.swift` | Export PNG/PDF |
| `ColoringPages.swift` | 8 modèles de coloriage dessinés en code |
| `ColoringPagesView.swift` | Sélecteur d'arrière-plans |
| `GalleryView.swift` | Galerie des dessins sauvegardés |
| `ShareSheet.swift` | Share sheet, image picker, dialogue de sauvegarde |

## Technologies utilisées

- **SwiftUI** : interface utilisateur déclarative
- **PencilKit** : framework Apple natif pour le dessin Apple Pencil
  - `PKCanvasView` : zone de dessin
  - `PKToolPicker` : palette d'outils native Apple
  - `PKDrawing` : représentation vectorielle du dessin
  - `PKInkingTool` : outils de dessin (stylo, marqueur, crayon)
- **PhotosUI** : sélection d'images pour le mode tracer
- **Core Graphics** : rendu des modèles de coloriage et exports

## Licence

Gratuit et open source. Faites-en ce que vous voulez !
