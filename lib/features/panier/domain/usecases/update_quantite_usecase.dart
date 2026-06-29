import 'package:marketplacemada/features/panier/domain/repositories/panier_repository.dart';

class UpdateQuantiteUseCase {
  final PanierRepository repository;

  UpdateQuantiteUseCase(this.repository);

  Future<void> call(String idClient, int idProduit, int quantite) {
    return repository.updateQuantite(idClient, idProduit, quantite);
  }
}
