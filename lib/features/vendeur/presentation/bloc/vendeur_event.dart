import 'package:equatable/equatable.dart';

abstract class VendeurEvent extends Equatable {
  const VendeurEvent();

  @override
  List<Object?> get props => [];
}

class GetVendeurDashboard extends VendeurEvent {
  final String idVendeur;

  const GetVendeurDashboard(this.idVendeur);

  @override
  List<Object?> get props => [idVendeur];
}

class GetMesProduitsEvent extends VendeurEvent {
  final String idVendeur;

  const GetMesProduitsEvent(this.idVendeur);

  @override
  List<Object?> get props => [idVendeur];
}

class CreateProduitEvent extends VendeurEvent {
  final Map<String, dynamic> productData;
  final List<String> imageUrls;
  final String idVendeur;

  const CreateProduitEvent({
    required this.productData,
    required this.imageUrls,
    required this.idVendeur,
  });

  @override
  List<Object?> get props => [productData, imageUrls, idVendeur];
}

class UpdateProduitEvent extends VendeurEvent {
  final int idProduit;
  final Map<String, dynamic> productData;
  final List<String> imageUrls;
  final String idVendeur;

  const UpdateProduitEvent({
    required this.idProduit,
    required this.productData,
    required this.imageUrls,
    required this.idVendeur,
  });

  @override
  List<Object?> get props => [idProduit, productData, imageUrls, idVendeur];
}

class DeleteProduitEvent extends VendeurEvent {
  final int idProduit;
  final String idVendeur;

  const DeleteProduitEvent({required this.idProduit, required this.idVendeur});

  @override
  List<Object?> get props => [idProduit, idVendeur];
}

class UpdateStockEvent extends VendeurEvent {
  final int idProduit;
  final int stock;
  final String idVendeur;

  const UpdateStockEvent({
    required this.idProduit,
    required this.stock,
    required this.idVendeur,
  });

  @override
  List<Object?> get props => [idProduit, stock, idVendeur];
}

class GetCommandesVendeurEvent extends VendeurEvent {
  final String idVendeur;

  const GetCommandesVendeurEvent(this.idVendeur);

  @override
  List<Object?> get props => [idVendeur];
}

class GetDetailCommandeEvent extends VendeurEvent {
  final int idCommande;

  const GetDetailCommandeEvent(this.idCommande);

  @override
  List<Object?> get props => [idCommande];
}

class UpdateStatutCommandeEvent extends VendeurEvent {
  final int idCommande;
  final String statut;
  final String idVendeur;

  const UpdateStatutCommandeEvent({
    required this.idCommande,
    required this.statut,
    required this.idVendeur,
  });

  @override
  List<Object?> get props => [idCommande, statut, idVendeur];
}

class GetLivraisonCommandeEvent extends VendeurEvent {
  final int idCommande;

  const GetLivraisonCommandeEvent(this.idCommande);

  @override
  List<Object?> get props => [idCommande];
}

class UpdateStatutLivraisonEvent extends VendeurEvent {
  final int idCommande;
  final String statutLivraison;
  final String? numeroSuivi;
  final String? modeLivraison;
  final String? adresseLivraison;
  final String idVendeur;

  const UpdateStatutLivraisonEvent({
    required this.idCommande,
    required this.statutLivraison,
    this.numeroSuivi,
    this.modeLivraison,
    this.adresseLivraison,
    required this.idVendeur,
  });

  @override
  List<Object?> get props => [
        idCommande,
        statutLivraison,
        numeroSuivi,
        modeLivraison,
        adresseLivraison,
        idVendeur,
      ];
}
