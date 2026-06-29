import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';

class CommandeModel {
  final int idCommande;
  final String idClient;
  final String? idArtisan;
  final DateTime dateCommande;
  final String statut;
  final double montantTotal;
  final String adresseLivraison;
  final int? idPaiement;
  final int articleCount;

  const CommandeModel({
    required this.idCommande,
    required this.idClient,
    this.idArtisan,
    required this.dateCommande,
    required this.statut,
    required this.montantTotal,
    required this.adresseLivraison,
    this.idPaiement,
    this.articleCount = 0,
  });

  factory CommandeModel.fromSupabase(Map<String, dynamic> json) {
    return CommandeModel(
      idCommande: json['id_commande'] as int,
      idClient: json['id_client'] as String,
      idArtisan: json['id_artisan'] as String?,
      dateCommande: DateTime.parse(json['date_commande'] as String),
      statut: json['statut_commande'] as String? ?? 'EN_ATTENTE',
      montantTotal: (json['montant_total'] as num).toDouble(),
      adresseLivraison: json['adresse_livraison'] as String? ?? '',
      idPaiement: json['id_paiement'] as int?,
      articleCount: (json['article_count'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toSupabase() {
    return {
      'id_client': idClient,
      'date_commande': dateCommande.toIso8601String(),
      'statut_commande': statut,
      'montant_total': montantTotal,
      'adresse_livraison': adresseLivraison,
      if (idPaiement != null) 'id_paiement': idPaiement,
      if (idArtisan != null) 'id_artisan': idArtisan,
    };
  }

  CommandeEntity toEntity() {
    return CommandeEntity(
      idCommande: idCommande,
      idClient: idClient,
      idArtisan: idArtisan,
      dateCommande: dateCommande,
      statut: statut,
      montantTotal: montantTotal,
      adresseLivraison: adresseLivraison,
      idPaiement: idPaiement,
      articleCount: articleCount,
    );
  }
}
