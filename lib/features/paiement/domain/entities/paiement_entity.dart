enum StatutPaiement {
  EN_ATTENTE,
  A_VERIFIER,
  VALIDE,
  REJETE;

  String get value {
    switch (this) {
      case StatutPaiement.EN_ATTENTE:
        return 'EN_ATTENTE';
      case StatutPaiement.A_VERIFIER:
        return 'A_VERIFIER';
      case StatutPaiement.VALIDE:
        return 'VALIDE';
      case StatutPaiement.REJETE:
        return 'REJETE';
    }
  }

  static StatutPaiement fromString(String s) {
    switch (s) {
      case 'EN_ATTENTE':
        return StatutPaiement.EN_ATTENTE;
      case 'A_VERIFIER':
        return StatutPaiement.A_VERIFIER;
      case 'VALIDE':
        return StatutPaiement.VALIDE;
      case 'REJETE':
        return StatutPaiement.REJETE;
      default:
        return StatutPaiement.EN_ATTENTE;
    }
  }
}

class PaiementEntity {
  final int idPaiement;
  final double montant;
  final String modePaiement; // MVOLA, ORANGE_MONEY, CARTE, LIVRAISON
  final StatutPaiement statut;
  final DateTime datePaiement;
  final String? referencePaiement;
  final String? numeroExpediteur;
  final String? captureEcran;

  const PaiementEntity({
    required this.idPaiement,
    required this.montant,
    required this.modePaiement,
    required this.statut,
    required this.datePaiement,
    this.referencePaiement,
    this.numeroExpediteur,
    this.captureEcran,
  });
}

/// Helper pour transporter un paiement avec sa commande associée
/// (utilisé par getPaiementsEnAttente qui joint paiements + commandes)
class PaiementEntityWithCommande {
  final PaiementEntity paiement;
  final int idCommande;
  final String idClient;

  const PaiementEntityWithCommande({
    required this.paiement,
    required this.idCommande,
    required this.idClient,
  });
}

class CompteMobileMoneyEntity {
  final String operateur; // MVola, Orange Money, Airtel Money
  final String numero;
  final String nomProprietaire;

  const CompteMobileMoneyEntity({
    required this.operateur,
    required this.numero,
    required this.nomProprietaire,
  });
}
