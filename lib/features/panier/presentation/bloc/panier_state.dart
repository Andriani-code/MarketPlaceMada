import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/panier/domain/entities/panier_entity.dart';

abstract class PanierState extends Equatable {
  const PanierState();

  @override
  List<Object?> get props => [];
}

class PanierInitial extends PanierState {}

class PanierLoading extends PanierState {}

class PanierLoaded extends PanierState {
  final List<PanierEntity> panier;
  final double? total;

  const PanierLoaded({
    required this.panier,
    this.total,
  });

  @override
  List<Object?> get props => [panier, total];
}

class PanierError extends PanierState {
  final String message;

  const PanierError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Émis lorsque l'utilisateur tente d'ajouter un produit
/// d'un artisan différent de ceux déjà dans le panier.
class PanierVendorConflict extends PanierState {
  final String idClient;
  final int idProduit;
  final int quantite;
  final String? nouveauVendeurId;

  const PanierVendorConflict({
    required this.idClient,
    required this.idProduit,
    this.quantite = 1,
    this.nouveauVendeurId,
  });

  @override
  List<Object?> get props => [idClient, idProduit, quantite, nouveauVendeurId];
}
