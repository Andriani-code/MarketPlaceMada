class ReviewModel {
  final int id;
  final int note;
  final String? commentaire;
  final String idClient;
  final int idProduit;

  ReviewModel({
    required this.id,
    required this.note,
    this.commentaire,
    required this.idClient,
    required this.idProduit,
  });
}
