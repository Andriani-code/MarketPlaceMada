import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class GetCommandesRecuesUseCase {
  final VendeurRepository repository;

  GetCommandesRecuesUseCase(this.repository);

  Future<List<CommandeEntity>> call(String idVendeur) async {
    return await repository.getCommandesRecues(idVendeur);
  }
}
