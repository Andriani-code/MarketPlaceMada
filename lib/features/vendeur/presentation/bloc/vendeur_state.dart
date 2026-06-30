import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/vente_stat_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/entities/livraison_entity.dart';

abstract class VendeurState extends Equatable {
  const VendeurState();

  @override
  List<Object?> get props => [];
}

class VendeurInitial extends VendeurState {}

class VendeurLoading extends VendeurState {}

class VendeurDashboardLoaded extends VendeurState {
  final VenteStatEntity stats;
  final List<CommandeEntity> commandes;

  const VendeurDashboardLoaded({required this.stats, required this.commandes});

  @override
  List<Object?> get props => [stats, commandes];
}

class MesProduitsLoaded extends VendeurState {
  final List<ProduitEntity> produits;

  const MesProduitsLoaded({required this.produits});

  @override
  List<Object?> get props => [produits];
}

class CommandesLoaded extends VendeurState {
  final List<CommandeEntity> commandes;

  const CommandesLoaded({required this.commandes});

  @override
  List<Object?> get props => [commandes];
}

class DetailCommandeLoaded extends VendeurState {
  final CommandeEntity commande;
  final LivraisonEntity? livraison;
  final Map<String, dynamic>? client;

  const DetailCommandeLoaded({
    required this.commande,
    this.livraison,
    this.client,
  });

  @override
  List<Object?> get props => [commande, livraison, client];
}

class VendeurActionSuccess extends VendeurState {}

class VendeurError extends VendeurState {
  final String message;

  const VendeurError(this.message);

  @override
  List<Object?> get props => [message];
}
