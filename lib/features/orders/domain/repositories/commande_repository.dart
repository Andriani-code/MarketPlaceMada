import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';

abstract class CommandeRepository {
  Future<CommandeEntity> createCommande({
    required String idClient,
    String? idArtisan,
    required double montantTotal,
    required String adresseLivraison,
    required List<Map<String, dynamic>> articles, // [{idProduit, quantite, prix}]
    int? idPaiement,
  });

  Future<List<CommandeEntity>> getCommandesClient(String idClient);

  Future<CommandeEntity> updateStatutCommande(
    int idCommande,
    String nouveauStatut,
  );
}
