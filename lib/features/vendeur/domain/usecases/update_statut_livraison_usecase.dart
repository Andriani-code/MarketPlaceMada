import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class UpdateStatutLivraisonUseCase {
  final VendeurRepository repository;

  UpdateStatutLivraisonUseCase(this.repository);

  Future<void> call(int idLivraison, String nouveauStatut) async {
    return await repository.updateStatutLivraison(idLivraison, nouveauStatut);
  }
}
