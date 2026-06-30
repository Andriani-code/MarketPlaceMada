import 'package:marketplacemada/features/avis/domain/entities/avis_entity.dart';
import 'package:marketplacemada/features/avis/domain/repositories/avis_repository.dart';

class AddAvisUseCase {
  final AvisRepository repository;

  AddAvisUseCase(this.repository);

  Future<AvisEntity> call({
    required int note,
    String? commentaire,
    required String idClient,
    required int idProduit,
  }) async {
    return repository.addAvis(
      note: note,
      commentaire: commentaire,
      idClient: idClient,
      idProduit: idProduit,
    );
  }
}
