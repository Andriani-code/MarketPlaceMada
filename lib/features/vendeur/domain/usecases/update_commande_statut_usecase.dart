import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class UpdateCommandeStatutUseCase {
  final VendeurRepository repository;

  UpdateCommandeStatutUseCase(this.repository);

  Future<void> call(int idCommande, String nouveauStatut) async {
    return await repository.updateCommandeStatut(idCommande, nouveauStatut);
  }
}
