import 'package:marketplacemada/features/avis/domain/entities/avis_entity.dart';

abstract class AvisRepository {
  Future<AvisEntity> addAvis({
    required int note,
    String? commentaire,
    required String idClient,
    required int idProduit,
  });
  Future<List<AvisEntity>> getAvisByProduit(int idProduit);
  Future<bool> hasClientReviewed(int idProduit, String idClient);
}
