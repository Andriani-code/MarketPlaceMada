class ProduitEntity {
  final int idProduit;
  final String nom;
  final String? description;
  final double prix;
  final int stock;
  final DateTime? dateAjout;
  final String? statutProduit;
  final int? idCategorie;
  final String? idVendeur;

  // Joined fields
  final String? imageUrl;
  final String? nomVendeur;
  final double? noteMoyenne;
  final int? nombreAvis;

  const ProduitEntity({
    required this.idProduit,
    required this.nom,
    this.description,
    required this.prix,
    required this.stock,
    this.dateAjout,
    this.statutProduit,
    this.idCategorie,
    this.idVendeur,
    this.imageUrl,
    this.nomVendeur,
    this.noteMoyenne,
    this.nombreAvis,
  });
}
