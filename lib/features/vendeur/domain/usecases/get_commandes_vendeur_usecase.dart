import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';

class GetCommandesVendeurUseCase {
  final VendeurRepository repository;

  GetCommandesVendeurUseCase(this.repository);

  Future<List<CommandeEntity>> call(String idVendeur) async {
    return await repository.getCommandesVendeur(idVendeur);
  }
}
