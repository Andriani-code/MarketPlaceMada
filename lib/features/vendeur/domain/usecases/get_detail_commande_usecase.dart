import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class GetDetailCommandeUseCase {
  final VendeurRepository repository;

  GetDetailCommandeUseCase(this.repository);

  Future<CommandeEntity> call(int idCommande) async {
    return await repository.getDetailCommande(idCommande);
  }
}
