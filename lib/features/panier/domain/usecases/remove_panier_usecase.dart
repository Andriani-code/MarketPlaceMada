import 'package:marketplacemada/features/panier/domain/repositories/panier_repository.dart';

class RemovePanierUseCase {
  final PanierRepository repository;

  RemovePanierUseCase(this.repository);

  Future<void> call(String idClient, int idProduit) {
    return repository.removeFromPanier(idClient, idProduit);
  }
}
