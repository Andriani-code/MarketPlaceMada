import 'package:marketplacemada/features/avis/domain/entities/avis_entity.dart';
import 'package:marketplacemada/features/avis/domain/repositories/avis_repository.dart';

class GetAvisByProduitUseCase {
  final AvisRepository repository;

  GetAvisByProduitUseCase(this.repository);

  Future<List<AvisEntity>> call(int idProduit) async {
    return repository.getAvisByProduit(idProduit);
  }
}
