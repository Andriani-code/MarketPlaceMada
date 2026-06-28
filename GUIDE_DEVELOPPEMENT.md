# Guide de Développement : Projet "Marketplace"

Ce document est conçu comme une feuille de route pour apprendre à construire l'application actuelle pas à pas. Il définit une méthodologie de développement itératif.

## 1. Convention de Commit (Conventional Commits)
Chaque commit doit suivre cette structure : `type(scope): description courte`

- **feat**: Nouvelle fonctionnalité.
- **fix**: Correction de bug.
- **docs**: Modification de la documentation.
- **style**: Formatage, ajout de points-virgules, etc.
- **refactor**: Modification du code sans changer la fonctionnalité.
- **test**: Ajout de tests.
- **chore**: Tâches de maintenance, build, etc.

## 2. Ordre de Création Fichier par Fichier (Pas-à-Pas)

L'ordre ci-dessous respecte les dépendances de votre projet :

### Étape 1 : Le Socle Visuel
1. **`lib/theme/app_theme.dart`** : Définissez votre palette de couleurs (`lightTheme`, `darkTheme`).
2. **`lib/widgets/`** : Créez les widgets de base (ex: `custom_icon_widget.dart`, `custom_image_widget.dart`, `status_badge_widget.dart`).
3. **`lib/core/app_export.dart`** : Centralisez les exports de `material.dart`, `sizer.dart` et vos widgets créés.

### Étape 2 : La Navigation
4. **`lib/routes/app_routes.dart`** : Créez la structure initiale de `AppRoutes` avec les constantes des chemins (ex: `homeScreen = '/'`).

### Étape 3 : Le Point d'Entrée
5. **`lib/main.dart`** : Configurez `MaterialApp` avec le thème et le routage. Utilisez `Sizer` pour la réactivité.

### Étape 4 : Le Contenu Métier (Un écran à la fois)
Pour chaque écran dans `lib/presentation/` (ex: `home_screen`):
1. **Créer le dossier** : `lib/presentation/home_screen/`
2. **Créer le fichier écran** : `lib/presentation/home_screen/home_screen.dart` (Un widget simple au début).
3. **Enregistrer la route** : Ajoutez-le dans `lib/routes/app_routes.dart`.
4. **Itérer** : Ajoutez les widgets spécifiques de cet écran dans `lib/presentation/home_screen/widgets/`.

*Répétez cette étape pour chaque écran : `cart_screen`, `profile_screen`, `favorites_screen`, etc.*

---

## 3. Liste de Contrôle (TODO List)

Suivez cette liste pour ne rien oublier. Cochez les cases au fur et à mesure.

### 🔳 Étape 1 : Socle et Configuration
- [ ] Créer `lib/theme/app_theme.dart` (Thèmes Light/Dark)
- [ ] Créer `lib/core/app_export.dart` (Centralisation des imports)
- [ ] Implémenter les Widgets de Base :
    - [ ] `lib/widgets/custom_icon_widget.dart`
    - [ ] `lib/widgets/custom_image_widget.dart`
    - [ ] `lib/widgets/status_badge_widget.dart`
    - [ ] `lib/widgets/empty_state_widget.dart`
    - [ ] `lib/widgets/custom_error_widget.dart`
    - [ ] `lib/widgets/app_navigation.dart` (Navigation principale)

### 🔳 Étape 2 : Navigation et Entrée
- [ ] Créer `lib/routes/app_routes.dart` (Définition des chemins)
- [ ] Créer `lib/main.dart` (Initialisation de l'app et Sizer)

### 🔳 Étape 3 : Développement des Écrans (Ordre suggéré)
- [ ] **Home** (`lib/presentation/home_screen/`)
    - [ ] Enregistrer la route
    - [ ] UI de base
    - [ ] Widgets spécifiques
- [ ] **Cart** (`lib/presentation/cart_screen/`)
    - [ ] Enregistrer la route
    - [ ] UI de base
- [ ] **Categories** (`lib/presentation/categories_screen/`)
    - [ ] Enregistrer la route
    - [ ] Liste des catégories
- [ ] **Category Detail** (`lib/presentation/category_detail_screen/`)
    - [ ] Enregistrer la route
    - [ ] Filtrage par catégorie
- [ ] **Favorites** (`lib/presentation/favorites_screen/`)
    - [ ] Enregistrer la route
- [ ] **Profile** (`lib/presentation/profile_screen/`)
    - [ ] Enregistrer la route
- [ ] **Personal Info** (`lib/presentation/personal_info_screen/`)
    - [ ] Enregistrer la route
- [ ] **Notifications** (`lib/presentation/notifications_screen/`)
    - [ ] Enregistrer la route

---
*Ce document évoluera avec le projet.*
