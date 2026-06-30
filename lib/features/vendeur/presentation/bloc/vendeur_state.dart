import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/livraison_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/vente_stat_entity.dart';

abstract class VendeurState extends Equatable {
  const VendeurState();

  @override
  List<Object?> get props => [];
}

class VendeurInitial extends VendeurState {}

class VendeurLoading extends VendeurState {}

class VendeurDashboardLoaded extends VendeurState {
  final VenteStatEntity stats;
  final List<ProduitEntity> produits;
  final List<CommandeEntity> commandes;

  const VendeurDashboardLoaded({
    required this.stats,
    required this.produits,
    required this.commandes,
  });

  @override
  List<Object?> get props => [stats, produits, commandes];
}

class MesProduitsLoaded extends VendeurState {
  final List<ProduitEntity> produits;

  const MesProduitsLoaded(this.produits);

  @override
  List<Object?> get props => [produits];
}

class VendeurActionSuccess extends VendeurState {
  final String message;

  const VendeurActionSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class DetailCommandeLoaded extends VendeurState {
  final List<Map<String, dynamic>> items;
  final LivraisonEntity? livraison;

  const DetailCommandeLoaded({
    required this.items,
    this.livraison,
  });

  @override
  List<Object?> get props => [items, livraison];
}

class LivraisonLoaded extends VendeurState {
  final LivraisonEntity livraison;

  const LivraisonLoaded(this.livraison);

  @override
  List<Object?> get props => [livraison];
}

class VendeurError extends VendeurState {
  final String message;

  const VendeurError(this.message);

  @override
  List<Object?> get props => [message];
}
