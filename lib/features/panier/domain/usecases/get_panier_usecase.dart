import 'package:marketplacemada/features/panier/domain/repositories/panier_repository.dart';
import 'package:marketplacemada/features/panier/domain/entities/panier_entity.dart';

class GetPanierUseCase {
  final PanierRepository repository;

  GetPanierUseCase(this.repository);

  Future<List<PanierEntity>> call(String idClient) {
    return repository.getPanier(idClient);
  }
}
