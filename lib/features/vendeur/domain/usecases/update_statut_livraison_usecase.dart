import 'package:marketplacemada/features/vendeur/domain/entities/livraison_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class UpdateStatutLivraisonUseCase {
  final VendeurRepository repository;

  UpdateStatutLivraisonUseCase(this.repository);

  Future<LivraisonEntity> call({
    required int idCommande,
    required String statutLivraison,
    String? numeroSuivi,
    String? modeLivraison,
    String? adresseLivraison,
  }) async {
    return await repository.updateStatutLivraison(
      idCommande: idCommande,
      statutLivraison: statutLivraison,
      numeroSuivi: numeroSuivi,
      modeLivraison: modeLivraison,
      adresseLivraison: adresseLivraison,
    );
  }
}
