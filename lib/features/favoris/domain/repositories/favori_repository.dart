import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';

abstract class FavoriRepository {
  Future<List<FavoriEntity>> getFavoris(String idClient);
  Future<bool> isFavori(String idClient, int idProduit);
  Future<void> toggleFavori(String idClient, int idProduit);
}
