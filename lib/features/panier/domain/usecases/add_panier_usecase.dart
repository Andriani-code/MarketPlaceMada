import 'package:marketplacemada/features/panier/domain/repositories/panier_repository.dart';

class AddPanierUseCase {
  final PanierRepository repository;

  AddPanierUseCase(this.repository);

  Future<void> call(String idClient, int idProduit, {int quantite = 1}) {
    return repository.addOrUpdatePanier(idClient, idProduit, quantite);
  }
}
