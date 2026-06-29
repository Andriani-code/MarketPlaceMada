import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_vendeur_entity.dart';
import 'package:marketplacemada/features/favoris/domain/repositories/favori_repository.dart';
import 'package:marketplacemada/features/favoris/data/datasources/favori_remote_datasource.dart';

class FavoriRepositoryImpl implements FavoriRepository {
  final FavoriRemoteDataSource remoteDataSource;

  FavoriRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<FavoriEntity>> getFavoris(String idClient) {
    return remoteDataSource.getFavoris(idClient);
  }

  @override
  Future<bool> isFavori(String idClient, int idProduit) {
    return remoteDataSource.isFavori(idClient, idProduit);
  }

  @override
  Future<void> toggleFavori(String idClient, int idProduit) {
    return remoteDataSource.toggleFavori(idClient, idProduit);
  }

  @override
  Future<List<FavoriVendeurEntity>> getFavorisVendeurs(String idClient) {
    return remoteDataSource.getFavorisVendeurs(idClient);
  }

  @override
  Future<bool> isFavoriVendeur(String idClient, String idVendeur) {
    return remoteDataSource.isFavoriVendeur(idClient, idVendeur);
  }

  @override
  Future<void> toggleFavoriVendeur(String idClient, String idVendeur) {
    return remoteDataSource.toggleFavoriVendeur(idClient, idVendeur);
  }
}
