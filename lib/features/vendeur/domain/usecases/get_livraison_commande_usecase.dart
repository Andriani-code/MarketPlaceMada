import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class GetLivraisonCommandeUseCase {
  final VendeurRepository repository;

  GetLivraisonCommandeUseCase(this.repository);

  Future<dynamic> call(int idCommande) async {
    return await repository.getLivraisonCommande(idCommande);
  }
}
