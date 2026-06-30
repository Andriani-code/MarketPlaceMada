import 'package:marketplacemada/features/vendeur/domain/entities/livraison_entity.dart';

class LivraisonModel extends LivraisonEntity {
  const LivraisonModel({
    required super.idLivraison,
    required super.modeLivraison,
    required super.adresseLivraison,
    super.dateExpedition,
    super.dateLivraisonPrevue,
    super.dateLivraison,
    required super.statutLivraison,
    super.numeroSuivi,
    required super.idCommande,
  });

  factory LivraisonModel.fromSupabase(Map<String, dynamic> json) {
    return LivraisonModel(
      idLivraison: json['id_livraison'] as int,
      modeLivraison: json['mode_livraison'] as String,
      adresseLivraison: json['adresse_livraison'] as String,
      dateExpedition: json['date_expedition'] != null
          ? DateTime.parse(json['date_expedition'] as String)
          : null,
      dateLivraisonPrevue: json['date_livraison_prevue'] != null
          ? DateTime.parse(json['date_livraison_prevue'] as String)
          : null,
      dateLivraison: json['date_livraison'] != null
          ? DateTime.parse(json['date_livraison'] as String)
          : null,
      statutLivraison: json['statut_livraison'] as String? ?? 'EN_ATTENTE',
      numeroSuivi: json['numero_suivi'] as String?,
      idCommande: json['id_commande'] as int,
    );
  }

  Map<String, dynamic> toSupabase() {
    return {
      'mode_livraison': modeLivraison,
      'adresse_livraison': adresseLivraison,
      if (dateExpedition != null) 'date_expedition': dateExpedition!.toIso8601String(),
      if (dateLivraisonPrevue != null) 'date_livraison_prevue': dateLivraisonPrevue!.toIso8601String(),
      if (dateLivraison != null) 'date_livraison': dateLivraison!.toIso8601String(),
      'statut_livraison': statutLivraison,
      if (numeroSuivi != null) 'numero_suivi': numeroSuivi,
      'id_commande': idCommande,
    };
  }

  LivraisonEntity toEntity() {
    return LivraisonEntity(
      idLivraison: idLivraison,
      modeLivraison: modeLivraison,
      adresseLivraison: adresseLivraison,
      dateExpedition: dateExpedition,
      dateLivraisonPrevue: dateLivraisonPrevue,
      dateLivraison: dateLivraison,
      statutLivraison: statutLivraison,
      numeroSuivi: numeroSuivi,
      idCommande: idCommande,
    );
  }
}
