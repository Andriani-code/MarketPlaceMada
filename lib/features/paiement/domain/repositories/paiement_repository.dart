import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';

abstract class PaiementRepository {
  Future<PaiementEntity> createPaiement({
    required double montant,
    required String modePaiement,
  });

  Future<PaiementEntity> enregistrerPreuve({
    required int idPaiement,
    required String numeroExpediteur,
    required String referenceTransaction,
    String? captureUrl,
  });

  Future<List<PaiementEntityWithCommande>> getPaiementsEnAttente(
    String idArtisan,
  );

  Future<PaiementEntity> updateStatutPaiement(
    int idPaiement,
    StatutPaiement nouveauStatut,
  );

  Future<CompteMobileMoneyEntity> getCompteMobileMoney(String idVendeur);
}
