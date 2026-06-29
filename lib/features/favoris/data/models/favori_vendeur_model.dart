import 'package:marketplacemada/features/favoris/domain/entities/favori_vendeur_entity.dart';

class FavoriVendeurModel extends FavoriVendeurEntity {
  const FavoriVendeurModel({
    required super.idFavoriVendeur,
    required super.idClient,
    required super.idVendeur,
    super.dateAjout,
    super.nomBoutique,
    super.description,
    super.logoBoutique,
  });

  factory FavoriVendeurModel.fromSupabase(Map<String, dynamic> json) {
    final vendeurs = json['vendeurs'] as Map<String, dynamic>?;

    return FavoriVendeurModel(
      idFavoriVendeur: json['id_favori_vendeur'] as int,
      idClient: json['id_client'] as String,
      idVendeur: json['id_vendeur'] as String,
      dateAjout: json['date_ajout'] != null
          ? DateTime.tryParse(json['date_ajout'] as String)
          : null,
      nomBoutique: vendeurs?['nom_boutique'] as String?,
      description: vendeurs?['description'] as String?,
      logoBoutique: vendeurs?['logo_boutique'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_favori_vendeur': idFavoriVendeur,
      'id_client': idClient,
      'id_vendeur': idVendeur,
      'date_ajout': dateAjout?.toIso8601String(),
    };
  }
}
