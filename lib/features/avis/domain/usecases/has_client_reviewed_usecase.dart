import 'package:marketplacemada/features/avis/domain/repositories/avis_repository.dart';

class HasClientReviewedUseCase {
  final AvisRepository repository;

  HasClientReviewedUseCase(this.repository);

  Future<bool> call(int idProduit, String idClient) async {
    return repository.hasClientReviewed(idProduit, idClient);
  }
}
