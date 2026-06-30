import 'package:equatable/equatable.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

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

class LoadMesProduits extends VendeurEvent {
  final String idVendeur;
  const LoadMesProduits(this.idVendeur);

  @override
  List<Object?> get props => [idVendeur];
}

class CreateProduit extends VendeurEvent {
  final ProduitEntity produit;
  const CreateProduit(this.produit);

  @override
  List<Object?> get props => [produit];
}

class UpdateProduit extends VendeurEvent {
  final ProduitEntity produit;
  const UpdateProduit(this.produit);

  @override
  List<Object?> get props => [produit];
}

class DeleteProduit extends VendeurEvent {
  final int idProduit;
  final String idVendeur;
  const DeleteProduit(this.idProduit, this.idVendeur);

  @override
  List<Object?> get props => [idProduit, idVendeur];
}

class GetCommandesVendeur extends VendeurEvent {
  final String idVendeur;
  const GetCommandesVendeur(this.idVendeur);

  @override
  List<Object?> get props => [idVendeur];
}

class UpdateStatutCommande extends VendeurEvent {
  final int idCommande;
  final String nouveauStatut;
  final String idVendeur;
  const UpdateStatutCommande(this.idCommande, this.nouveauStatut, this.idVendeur);

  @override
  List<Object?> get props => [idCommande, nouveauStatut, idVendeur];
}
