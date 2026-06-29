import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/orders/domain/repositories/commande_repository.dart';

class GetCommandesClientUseCase {
  final CommandeRepository repository;

  GetCommandesClientUseCase(this.repository);

  Future<List<CommandeEntity>> call(String idClient) {
    return repository.getCommandesClient(idClient);
  }
}
