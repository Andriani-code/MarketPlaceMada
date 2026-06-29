import 'package:marketplacemada/features/paiement/domain/entities/paiement_entity.dart';

class PaiementModel {
  final int idPaiement;
  final double montant;
  final String modePaiement;
  final String statut;
  final DateTime datePaiement;
  final String? referencePaiement;
  final String? numeroExpediteur;
  final String? captureEcran;

  const PaiementModel({
    required this.idPaiement,
    required this.montant,
    required this.modePaiement,
    required this.statut,
    required this.datePaiement,
    this.referencePaiement,
    this.numeroExpediteur,
    this.captureEcran,
  });

  factory PaiementModel.fromSupabase(Map<String, dynamic> json) {
    return PaiementModel(
      idPaiement: json['id_paiement'] as int,
      montant: (json['montant'] as num).toDouble(),
      modePaiement: json['mode_paiement'] as String? ?? 'MVOLA',
      statut: json['statut_paiement'] as String? ?? 'EN_ATTENTE',
      datePaiement: DateTime.parse(json['date_paiement'] as String),
      referencePaiement: json['reference_paiement'] as String?,
      numeroExpediteur: json['numero_expediteur'] as String?,
      captureEcran: json['capture_ecran'] as String?,
    );
  }

  Map<String, dynamic> toSupabase() {
    return {
      'montant': montant,
      'mode_paiement': modePaiement,
      'statut_paiement': statut,
      'date_paiement': datePaiement.toIso8601String(),
      if (referencePaiement != null) 'reference_paiement': referencePaiement,
      if (numeroExpediteur != null) 'numero_expediteur': numeroExpediteur,
      if (captureEcran != null) 'capture_ecran': captureEcran,
    };
  }

  PaiementEntity toEntity() {
    return PaiementEntity(
      idPaiement: idPaiement,
      montant: montant,
      modePaiement: modePaiement,
      statut: StatutPaiement.fromString(statut),
      datePaiement: datePaiement,
      referencePaiement: referencePaiement,
      numeroExpediteur: numeroExpediteur,
      captureEcran: captureEcran,
    );
  }
}
