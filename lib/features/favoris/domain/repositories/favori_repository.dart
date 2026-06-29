import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_vendeur_entity.dart';

abstract class FavoriRepository {
  // Produits
  Future<List<FavoriEntity>> getFavoris(String idClient);
  Future<bool> isFavori(String idClient, int idProduit);
  Future<void> toggleFavori(String idClient, int idProduit);

  // Vendeurs
  Future<List<FavoriVendeurEntity>> getFavorisVendeurs(String idClient);
  Future<bool> isFavoriVendeur(String idClient, String idVendeur);
  Future<void> toggleFavoriVendeur(String idClient, String idVendeur);
}
