# MarketplaceMada Mobile

Application mobile de marketplace artisanale développée avec Flutter.

## Technologies

* Flutter
* Bloc (flutter_bloc)
* Clean Architecture
* Supabase
* PostgreSQL
* GoRouter
* GetIt

## Architecture

```text
lib/
│
├── core/
├── features/
├── di/
└── main.dart
```

Chaque fonctionnalité suit la structure :

```text
feature/
│
├── data/
├── domain/
└── presentation/
```

## Fonctionnalités principales

* Authentification
* Catalogue produits
* Recherche et filtres
* Favoris
* Panier
* Commandes
* Paiements Mobile Money
* Espace vendeur
* Administration
* Notifications

## Installation

```bash
flutter pub get
```

```bash
flutter run
```

## Dépendances principales

```yaml
flutter_bloc:
go_router:
get_it:
supabase_flutter:
google_sign_in:
equatable:
dartz:
```

## Objectif

Créer une plateforme moderne permettant aux artisans malgaches de vendre leurs produits en ligne et aux clients d'effectuer leurs achats facilement depuis une application mobile.

## Auteur

Andrififaliana RATSARAFIHAVY
