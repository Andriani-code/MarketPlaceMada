import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class GetDetailCommandeUseCase {
  final VendeurRepository repository;

  GetDetailCommandeUseCase(this.repository);

  Future<List<Map<String, dynamic>>> call(int idCommande) async {
    return await repository.getDetailCommande(idCommande);
  }
}
