# Projet MarketplaceMada

## Conventions

- Langue : Français.
- Style de commit : `type: description` en français.
  Exemple : `feat: ajout de la page panier`.
- Shell PowerShell : utiliser `;` pour enchaîner les commandes (jamais `&&`).

---

# Architecture (OBLIGATOIRE)

Le projet suit une Clean Architecture avec :

- Flutter
- Bloc (flutter_bloc)
- Supabase
- GoRouter
- Repository Pattern
- Dependency Injection

Tu dois toujours respecter cette architecture.

Interdiction de déplacer des fichiers, renommer des dossiers ou modifier l'architecture sans demande explicite.

---

# Règles de développement

- Toujours réutiliser le code existant.
- Respecter les conventions déjà présentes.
- Ne jamais réécrire un fichier complet lorsqu'une modification locale suffit.
- Modifier uniquement les lignes nécessaires.
- Ne jamais supprimer du code sans justification.
- Ne jamais créer de doublons.
- Préserver les commentaires existants.

---

# Dépendances

Ne jamais :

- ajouter un package Flutter ;
- supprimer un package ;
- mettre à jour une version ;
- modifier pubspec.yaml ;
- modifier pubspec.lock ;

sans autorisation explicite.

---

# Android

Ne jamais modifier :

- build.gradle.kts
- settings.gradle.kts
- gradle.properties
- AndroidManifest.xml
- proguard-rules.pro
- Kotlin
- Java
- Gradle
- AGP

sans autorisation.

---

# iOS

Ne jamais modifier :

- Podfile
- Info.plist
- Runner.xcodeproj
- Runner.xcworkspace

sans autorisation.

---

# Supabase

- Ne jamais modifier le schéma SQL.
- Ne jamais renommer une table.
- Ne jamais supprimer une colonne.
- Ne jamais modifier les politiques RLS.
- Ne jamais modifier les migrations.

Sauf demande explicite.

---

# Navigation

Utiliser exclusivement GoRouter.

Ne jamais utiliser Navigator.push(), pushNamed() ou MaterialPageRoute sauf demande explicite.

---

# Gestion d'état

Utiliser exclusivement Bloc.

Ne jamais introduire :

- Provider
- Riverpod
- GetX
- MobX
- setState() comme solution principale

sans autorisation.

---

# Clean Architecture

Respecter les responsabilités :

presentation
↓
bloc
↓
usecase
↓
repository
↓
datasource
↓
Supabase

Ne jamais appeler Supabase directement depuis :

- une page
- un widget
- un Bloc
- un UseCase

Les appels Supabase doivent être réalisés uniquement dans les DataSources.

---

# Modèles

Les Models sont réservés à la couche Data.

Les Entities sont réservées à la couche Domain.

Ne jamais mélanger Model et Entity.

---

# Qualité du code

- Code simple.
- SOLID.
- DRY.
- KISS.
- Nommage clair.
- Pas de code mort.
- Pas de commentaires inutiles.

---

# Avant toute modification

Toujours vérifier :

- la cohérence avec l'architecture existante ;
- les impacts sur les autres modules ;
- les imports inutiles ;
- les warnings ;
- les erreurs d'analyse.

---

# Avant de proposer une solution

Toujours privilégier :

1. une correction minimale ;
2. la réutilisation du code existant ;
3. la compatibilité avec l'architecture actuelle.

Éviter toute refactorisation importante si elle n'est pas demandée.

---

# Interdictions

Ne jamais :

- changer la structure des dossiers ;
- déplacer les fichiers ;
- renommer les classes publiques ;
- casser l'API existante ;
- modifier plusieurs modules si un seul est concerné ;
- reformater tout un fichier pour une petite modification.

---

# En cas de doute

Poser une question avant de modifier le code.

Ne jamais faire d'hypothèse sur l'architecture ou les besoins métier.