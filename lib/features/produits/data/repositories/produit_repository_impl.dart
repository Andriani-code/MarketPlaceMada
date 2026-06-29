import 'package:marketplacemada/features/produits/data/datasources/produit_remote_datasource.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/produits/domain/repositories/produit_repository.dart';

class ProduitRepositoryImpl implements ProduitRepository {
  final ProduitRemoteDataSource remoteDataSource;

  ProduitRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ProduitEntity>> getProduitsPopulaires({int limit = 10}) async {
    return await remoteDataSource.getProduitsPopulaires(limit: limit);
  }

  @override
  Future<List<ProduitEntity>> getProduitsByCategorie(
    int idCategorie, {
    int limit = 50,
  }) async {
    return await remoteDataSource.getProduitsByCategorie(
      idCategorie,
      limit: limit,
    );
  }

  @override
  Future<List<ProduitEntity>> searchProduits(
    String query, {
    int limit = 20,
  }) async {
    return await remoteDataSource.searchProduits(query, limit: limit);
  }

  @override
  Future<ProduitEntity?> getProduitById(int idProduit) async {
    return await remoteDataSource.getProduitById(idProduit);
  }
}
