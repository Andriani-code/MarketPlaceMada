import 'package:marketplacemada/features/produits/domain/repositories/produit_repository.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

class GetProduitsPopulairesUseCase {
  final ProduitRepository repository;

  GetProduitsPopulairesUseCase(this.repository);

  Future<List<ProduitEntity>> call({int limit = 10}) {
    return repository.getProduitsPopulaires(limit: limit);
  }
}
