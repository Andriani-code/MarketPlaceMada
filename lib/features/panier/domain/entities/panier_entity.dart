class PanierEntity {
  final int idPanier;
  final String idClient;
  final int idProduit;
  final int quantite;

  // Joined product info
  final String? nomProduit;
  final double? prixProduit;
  final String? imageUrl;
  final String? idVendeur;

  const PanierEntity({
    required this.idPanier,
    required this.idClient,
    required this.idProduit,
    required this.quantite,
    this.nomProduit,
    this.prixProduit,
    this.imageUrl,
    this.idVendeur,
  });
}
