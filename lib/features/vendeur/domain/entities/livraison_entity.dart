class LivraisonEntity {
  final int idLivraison;
  final String modeLivraison;
  final String adresseLivraison;
  final DateTime? dateExpedition;
  final DateTime? dateLivraisonPrevue;
  final DateTime? dateLivraison;
  final String statutLivraison;
  final String? numeroSuivi;
  final int idCommande;

  const LivraisonEntity({
    required this.idLivraison,
    required this.modeLivraison,
    required this.adresseLivraison,
    this.dateExpedition,
    this.dateLivraisonPrevue,
    this.dateLivraison,
    required this.statutLivraison,
    this.numeroSuivi,
    required this.idCommande,
  });
}
