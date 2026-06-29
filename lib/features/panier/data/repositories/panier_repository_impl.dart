import 'package:marketplacemada/features/panier/data/datasources/panier_remote_datasource.dart';
import 'package:marketplacemada/features/panier/domain/entities/panier_entity.dart';
import 'package:marketplacemada/features/panier/domain/repositories/panier_repository.dart';

class PanierRepositoryImpl implements PanierRepository {
  final PanierRemoteDataSource remoteDataSource;

  PanierRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<PanierEntity>> getPanier(String idClient) async {
    return await remoteDataSource.getPanier(idClient);
  }

  @override
  Future<void> addOrUpdatePanier(
    String idClient,
    int idProduit,
    int quantite,
  ) async {
    await remoteDataSource.addOrUpdatePanier(idClient, idProduit, quantite);
  }

  @override
  Future<void> removeFromPanier(String idClient, int idProduit) async {
    await remoteDataSource.removeFromPanier(idClient, idProduit);
  }

  @override
  Future<void> updateQuantite(
    String idClient,
    int idProduit,
    int quantite,
  ) async {
    await remoteDataSource.updateQuantite(idClient, idProduit, quantite);
  }

  @override
  Future<void> clearPanier(String idClient) async {
    await remoteDataSource.clearPanier(idClient);
  }
}
