import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class UpdateStatutCommandeVendeurUseCase {
  final VendeurRepository repository;

  UpdateStatutCommandeVendeurUseCase(this.repository);

  Future<void> call(int idCommande, String statut) async {
    await repository.updateStatutCommande(idCommande, statut);
  }
}
