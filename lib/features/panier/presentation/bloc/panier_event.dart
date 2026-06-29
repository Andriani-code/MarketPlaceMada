import 'package:equatable/equatable.dart';

abstract class PanierEvent extends Equatable {
  const PanierEvent();

  @override
  List<Object?> get props => [];
}

class LoadPanier extends PanierEvent {
  final String idClient;

  const LoadPanier(this.idClient);

  @override
  List<Object?> get props => [idClient];
}

class AddToPanier extends PanierEvent {
  final String idClient;
  final int idProduit;
  final int quantite;

  const AddToPanier({
    required this.idClient,
    required this.idProduit,
    this.quantite = 1,
  });

  @override
  List<Object?> get props => [idClient, idProduit, quantite];
}

class RemoveFromPanier extends PanierEvent {
  final String idClient;
  final int idProduit;

  const RemoveFromPanier({
    required this.idClient,
    required this.idProduit,
  });

  @override
  List<Object?> get props => [idClient, idProduit];
}

class UpdateQuantite extends PanierEvent {
  final String idClient;
  final int idProduit;
  final int quantite;

  const UpdateQuantite({
    required this.idClient,
    required this.idProduit,
    required this.quantite,
  });

  @override
  List<Object?> get props => [idClient, idProduit, quantite];
}

class ClearPanier extends PanierEvent {
  final String idClient;

  const ClearPanier(this.idClient);

  @override
  List<Object?> get props => [idClient];
}

/// Réinitialise l'état local du panier sans appel API.
/// Utilisé notamment à la déconnexion.
class ResetPanier extends PanierEvent {
  const ResetPanier();
}

/// Ajout au panier avec vérification du vendeur.
/// Si le panier contient déjà des articles d'un autre artisan,
/// le Bloc émet [PanierVendorConflict] au lieu d'ajouter.
class AddToPanierWithCheck extends PanierEvent {
  final String idClient;
  final int idProduit;
  final String? idVendeur;
  final int quantite;

  const AddToPanierWithCheck({
    required this.idClient,
    required this.idProduit,
    this.idVendeur,
    this.quantite = 1,
  });

  @override
  List<Object?> get props => [idClient, idProduit, idVendeur, quantite];
}
