import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class DeleteProduitUseCase {
  final VendeurRepository repository;

  DeleteProduitUseCase(this.repository);

  Future<void> call(int idProduit) async {
    return await repository.deleteProduit(idProduit);
  }
}
