import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

class ProduitModel extends ProduitEntity {
  const ProduitModel({
    required super.idProduit,
    required super.nom,
    super.description,
    required super.prix,
    required super.stock,
    super.dateAjout,
    super.statutProduit,
    super.idCategorie,
    super.idVendeur,
    super.imageUrl,
    super.nomVendeur,
    super.noteMoyenne,
    super.nombreAvis,
  });

  factory ProduitModel.fromSupabase(Map<String, dynamic> json) {
    final images = json['images_produits'] as List<dynamic>?;
    final imageUrl = (images != null && images.isNotEmpty)
        ? images.first['image_url'] as String?
        : null;

    // Try to extract vendeur data from nested join
    String? nomVendeur;
    final vendeurs = json['vendeurs'] as Map<String, dynamic>?;
    if (vendeurs != null) {
      nomVendeur = vendeurs['nom_boutique'] as String?;
    }

    return ProduitModel(
      idProduit: json['id_produit'] as int,
      nom: json['nom'] as String,
      description: json['description'] as String?,
      prix: (json['prix'] as num).toDouble(),
      stock: json['stock'] as int,
      dateAjout: json['date_ajout'] != null
          ? DateTime.tryParse(json['date_ajout'] as String)
          : null,
      statutProduit: json['statut_produit'] as String?,
      idCategorie: json['id_categorie'] as int?,
      idVendeur: json['id_vendeur'] as String?,
      imageUrl: imageUrl,
      nomVendeur: nomVendeur,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_produit': idProduit,
      'nom': nom,
      'description': description,
      'prix': prix,
      'stock': stock,
      'id_categorie': idCategorie,
      'id_vendeur': idVendeur,
    };
  }
}
