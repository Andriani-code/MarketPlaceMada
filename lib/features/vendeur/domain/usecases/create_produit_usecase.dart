import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class CreateProduitUseCase {
  final VendeurRepository repository;

  CreateProduitUseCase(this.repository);

  Future<void> call(ProduitEntity produit) async {
    return await repository.addProduit(produit);
  }
}
