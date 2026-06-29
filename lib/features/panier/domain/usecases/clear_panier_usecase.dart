import 'package:marketplacemada/features/panier/domain/repositories/panier_repository.dart';

class ClearPanierUseCase {
  final PanierRepository repository;

  ClearPanierUseCase(this.repository);

  Future<void> call(String idClient) {
    return repository.clearPanier(idClient);
  }
}
