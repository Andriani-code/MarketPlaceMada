class FavoriEntity {
  final int idFavori;
  final String idClient;
  final int idProduit;
  final DateTime? dateAjout;

  // Joined product info (from Supabase query)
  final String? nomProduit;
  final double? prixProduit;
  final String? imageUrl;
  final String? nomVendeur;
  final double? noteMoyenne;
  final int? nombreAvis;

  const FavoriEntity({
    required this.idFavori,
    required this.idClient,
    required this.idProduit,
    this.dateAjout,
    this.nomProduit,
    this.prixProduit,
    this.imageUrl,
    this.nomVendeur,
    this.noteMoyenne,
    this.nombreAvis,
  });
}
