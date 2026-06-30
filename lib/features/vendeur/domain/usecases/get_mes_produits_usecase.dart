import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class GetMesProduitsUseCase {
  final VendeurRepository repository;

  GetMesProduitsUseCase(this.repository);

  Future<List<ProduitEntity>> call(String idVendeur) async {
    return await repository.getVendeurProduits(idVendeur);
  }
}
