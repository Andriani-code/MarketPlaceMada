import 'package:marketplacemada/features/avis/data/datasources/avis_remote_datasource.dart';
import 'package:marketplacemada/features/avis/domain/entities/avis_entity.dart';
import 'package:marketplacemada/features/avis/domain/repositories/avis_repository.dart';

class AvisRepositoryImpl implements AvisRepository {
  final AvisRemoteDataSource remoteDataSource;

  AvisRepositoryImpl(this.remoteDataSource);

  @override
  Future<AvisEntity> addAvis({
    required int note,
    String? commentaire,
    required String idClient,
    required int idProduit,
  }) async {
    final data = {
      'note': note,
      if (commentaire != null) 'commentaire': commentaire,
      'id_client': idClient,
      'id_produit': idProduit,
    };
    final model = await remoteDataSource.addAvis(data);
    return model.toEntity();
  }

  @override
  Future<List<AvisEntity>> getAvisByProduit(int idProduit) async {
    final models = await remoteDataSource.getAvisByProduit(idProduit);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<bool> hasClientReviewed(int idProduit, String idClient) async {
    return remoteDataSource.hasClientReviewed(idProduit, idClient);
  }
}
