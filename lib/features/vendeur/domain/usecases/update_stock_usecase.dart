import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class UpdateStockUseCase {
  final VendeurRepository repository;

  UpdateStockUseCase(this.repository);

  Future<void> call(int idProduit, int nouveauStock) async {
    // Implement stock update logic
  }
}
