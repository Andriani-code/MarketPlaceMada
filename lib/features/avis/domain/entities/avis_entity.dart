class AvisEntity {
  final int idAvis;
  final int note;
  final String? commentaire;
  final DateTime? dateAvis;
  final String idClient;
  final int idProduit;
  final String? nomClient;
  final String? photoClient;

  const AvisEntity({
    required this.idAvis,
    required this.note,
    this.commentaire,
    this.dateAvis,
    required this.idClient,
    required this.idProduit,
    this.nomClient,
    this.photoClient,
  });
}
