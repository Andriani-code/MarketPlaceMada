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

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id_avis'] ?? json['id'],
      note: json['note'],
      commentaire: json['commentaire'],
      idClient: json['id_client'],
      idProduit: json['id_produit'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_avis': id,
      'note': note,
      'commentaire': commentaire,
      'id_client': idClient,
      'id_produit': idProduit,
    };
  }

  ReviewModel copyWith({
    int? id,
    int? note,
    String? commentaire,
    String? idClient,
    int? idProduit,
  }) {
    return ReviewModel(
      id: id ?? this.id,
      note: note ?? this.note,
      commentaire: commentaire ?? this.commentaire,
      idClient: idClient ?? this.idClient,
      idProduit: idProduit ?? this.idProduit,
    );
  }
}
