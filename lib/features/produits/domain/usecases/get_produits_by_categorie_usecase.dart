import 'package:marketplacemada/features/produits/domain/repositories/produit_repository.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

class GetProduitsByCategorieUseCase {
  final ProduitRepository repository;

  GetProduitsByCategorieUseCase(this.repository);

  Future<List<ProduitEntity>> call(int idCategorie, {int limit = 50}) {
    return repository.getProduitsByCategorie(idCategorie, limit: limit);
  }
}
