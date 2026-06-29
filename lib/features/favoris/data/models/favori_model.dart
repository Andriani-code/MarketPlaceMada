import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';

class FavoriModel extends FavoriEntity {
  const FavoriModel({
    required super.idFavori,
    required super.idClient,
    required super.idProduit,
    super.dateAjout,
    super.nomProduit,
    super.prixProduit,
    super.imageUrl,
    super.nomVendeur,
    super.noteMoyenne,
    super.nombreAvis,
  });

  factory FavoriModel.fromSupabase(Map<String, dynamic> json) {
    return FavoriModel(
      idFavori: json['id_favori'] as int,
      idClient: json['id_client'] as String,
      idProduit: json['id_produit'] as int,
      dateAjout: json['date_ajout'] != null
          ? DateTime.tryParse(json['date_ajout'] as String)
          : null,
      nomProduit: json['nom_produit'] as String?,
      prixProduit: json['prix_produit'] != null
          ? (json['prix_produit'] as num).toDouble()
          : null,
      imageUrl: json['image_url'] as String?,
      nomVendeur: json['nom_boutique'] as String?,
      noteMoyenne: json['note_moyenne'] != null
          ? (json['note_moyenne'] as num).toDouble()
          : null,
      nombreAvis: json['nombre_avis'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_favori': idFavori,
      'id_client': idClient,
      'id_produit': idProduit,
      'date_ajout': dateAjout?.toIso8601String(),
    };
  }
}
