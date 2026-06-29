import 'package:marketplacemada/features/panier/domain/entities/panier_entity.dart';

abstract class PanierRepository {
  Future<List<PanierEntity>> getPanier(String idClient);
  Future<void> addOrUpdatePanier(String idClient, int idProduit, int quantite);
  Future<void> removeFromPanier(String idClient, int idProduit);
  Future<void> updateQuantite(String idClient, int idProduit, int quantite);
  Future<void> clearPanier(String idClient);
}
