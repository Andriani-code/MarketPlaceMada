import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/orders/domain/repositories/commande_repository.dart';

class UpdateStatutCommandeUseCase {
  final CommandeRepository repository;

  UpdateStatutCommandeUseCase(this.repository);

  Future<CommandeEntity> call(int idCommande, String nouveauStatut) {
    return repository.updateStatutCommande(idCommande, nouveauStatut);
  }
}
