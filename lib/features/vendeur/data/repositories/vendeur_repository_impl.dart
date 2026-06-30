import 'package:marketplacemada/features/produits/data/models/produit_model.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/vendeur/data/datasources/vendeur_remote_datasource.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class VendeurRepositoryImpl implements VendeurRepository {
  final VendeurRemoteDataSource remoteDataSource;

  VendeurRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ProduitEntity>> getVendeurProduits(String idVendeur) async {
    return await remoteDataSource.getVendeurProduits(idVendeur);
  }

  @override
  Future<void> addProduit(ProduitEntity produit) async {
    final produitData = {
      'nom': produit.nom,
      'description': produit.description,
      'prix': produit.prix,
      'stock': produit.stock,
      'id_categorie': produit.idCategorie,
      'id_vendeur': produit.idVendeur,
    };
    await remoteDataSource.addProduit(produitData);
  }

  @override
  Future<void> updateProduit(ProduitEntity produit) async {
    final updates = {
      'nom': produit.nom,
      'description': produit.description,
      'prix': produit.prix,
      'stock': produit.stock,
      'id_categorie': produit.idCategorie,
    };
    await remoteDataSource.updateProduit(produit.idProduit, updates);
  }

  @override
  Future<void> deleteProduit(int idProduit) async {
    await remoteDataSource.deleteProduit(idProduit);
  }

  @override
  Future<List<CommandeEntity>> getCommandesVendeur(String idVendeur) async {
    final models = await remoteDataSource.getCommandesRecues(idVendeur);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<CommandeEntity> getDetailCommande(int idCommande) async {
    throw UnimplementedError();
  }

  @override
  Future<void> updateStatutCommande(int idCommande, String nouveauStatut) async {
    await remoteDataSource.updateCommandeStatut(idCommande, nouveauStatut);
  }

  @override
  Future<dynamic> getLivraisonCommande(int idCommande) async {
     throw UnimplementedError();
  }

  @override
  Future<void> updateStatutLivraison(int idLivraison, String nouveauStatut) async {
    throw UnimplementedError();
  }

  @override
  Future<dynamic> getVentesStats(String idVendeur) async {
    throw UnimplementedError();
  }
}
