class CommandeEntity {
  final int idCommande;
  final String idClient;
  final String? idArtisan;
  final DateTime dateCommande;
  final String statut; // EN_ATTENTE, CONFIRMEE, EXPEDIEE, LIVREE, ANNULEE
  final double montantTotal;
  final String adresseLivraison;
  final int? idPaiement;
  final int articleCount;

  const CommandeEntity({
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
}
