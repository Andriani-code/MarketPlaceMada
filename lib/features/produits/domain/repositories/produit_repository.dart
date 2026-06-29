import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

abstract class ProduitRepository {
  Future<List<ProduitEntity>> getProduitsPopulaires({int limit = 10});
  Future<List<ProduitEntity>> getProduitsByCategorie(int idCategorie, {int limit = 50});
  Future<List<ProduitEntity>> searchProduits(String query, {int limit = 20});
  Future<ProduitEntity?> getProduitById(int idProduit);
}
