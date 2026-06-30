import 'package:marketplacemada/features/vendeur/domain/entities/livraison_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class GetLivraisonCommandeUseCase {
  final VendeurRepository repository;

  GetLivraisonCommandeUseCase(this.repository);

  Future<LivraisonEntity?> call(int idCommande) async {
    return await repository.getLivraisonCommande(idCommande);
  }
}
