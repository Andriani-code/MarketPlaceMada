class FavoriVendeurEntity {
  final int idFavoriVendeur;
  final String idClient;
  final String idVendeur;
  final DateTime? dateAjout;

  // Joined vendor info
  final String? nomBoutique;
  final String? description;
  final String? logoBoutique;

  const FavoriVendeurEntity({
    required this.idFavoriVendeur,
    required this.idClient,
    required this.idVendeur,
    this.dateAjout,
    this.nomBoutique,
    this.description,
    this.logoBoutique,
  });
}
