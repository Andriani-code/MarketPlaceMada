import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/orders/domain/repositories/commande_repository.dart';

class CreateCommandeUseCase {
  final CommandeRepository repository;

  CreateCommandeUseCase(this.repository);

  Future<CommandeEntity> call({
    required String idClient,
    String? idArtisan,
    required double montantTotal,
    required String adresseLivraison,
    required List<Map<String, dynamic>> articles,
    int? idPaiement,
  }) {
    return repository.createCommande(
      idClient: idClient,
      idArtisan: idArtisan,
      montantTotal: montantTotal,
      adresseLivraison: adresseLivraison,
      articles: articles,
      idPaiement: idPaiement,
    );
  }
}
