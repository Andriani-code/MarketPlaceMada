import 'package:marketplacemada/features/avis/domain/entities/avis_entity.dart';

class AvisModel extends AvisEntity {
  const AvisModel({
    required super.idAvis,
    required super.note,
    super.commentaire,
    super.dateAvis,
    required super.idClient,
    required super.idProduit,
    super.nomClient,
    super.photoClient,
  });

  factory AvisModel.fromSupabase(Map<String, dynamic> json) {
    String? nomClient;
    String? photoClient;
    final utilisateurs = json['utilisateurs'] as Map<String, dynamic>?;
    if (utilisateurs != null) {
      nomClient = '${utilisateurs['prenom'] ?? ''} ${utilisateurs['nom'] ?? ''}'.trim();
      photoClient = utilisateurs['photo_profil'] as String?;
    }

    return AvisModel(
      idAvis: json['id_avis'] as int,
      note: json['note'] as int,
      commentaire: json['commentaire'] as String?,
      dateAvis: json['date_avis'] != null
          ? DateTime.tryParse(json['date_avis'] as String)
          : null,
      idClient: json['id_client'] as String,
      idProduit: json['id_produit'] as int,
      nomClient: nomClient,
      photoClient: photoClient,
    );
  }

  Map<String, dynamic> toSupabase() {
    return {
      'note': note,
      if (commentaire != null) 'commentaire': commentaire,
      'id_client': idClient,
      'id_produit': idProduit,
    };
  }

  AvisEntity toEntity() {
    return AvisEntity(
      idAvis: idAvis,
      note: note,
      commentaire: commentaire,
      dateAvis: dateAvis,
      idClient: idClient,
      idProduit: idProduit,
      nomClient: nomClient,
      photoClient: photoClient,
    );
  }
}
