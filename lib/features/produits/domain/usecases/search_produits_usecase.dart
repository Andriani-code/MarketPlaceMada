import 'package:marketplacemada/features/produits/domain/repositories/produit_repository.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

class SearchProduitsUseCase {
  final ProduitRepository repository;

  SearchProduitsUseCase(this.repository);

  Future<List<ProduitEntity>> call(String query, {int limit = 20}) {
    return repository.searchProduits(query, limit: limit);
  }
}
