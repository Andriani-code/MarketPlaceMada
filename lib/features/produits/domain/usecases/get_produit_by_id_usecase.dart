import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/produits/domain/repositories/produit_repository.dart';

class GetProduitByIdUseCase {
  final ProduitRepository repository;

  GetProduitByIdUseCase(this.repository);

  Future<ProduitEntity?> execute(int idProduit) async {
    return await repository.getProduitById(idProduit);
  }
}
