import 'package:marketplacemada/features/panier/domain/entities/panier_entity.dart';

class PanierModel extends PanierEntity {
  const PanierModel({
    required super.idPanier,
    required super.idClient,
    required super.idProduit,
    required super.quantite,
    super.nomProduit,
    super.prixProduit,
    super.imageUrl,
    super.idVendeur,
  });

  factory PanierModel.fromSupabase(Map<String, dynamic> json) {
    final produits = json['produits'] as Map<String, dynamic>?;
    final images = produits?['images_produits'] as List<dynamic>?;
    final imageUrl = (images != null && images.isNotEmpty)
        ? images.first['image_url'] as String?
        : null;

    return PanierModel(
      idPanier: json['id_panier'] as int,
      idClient: json['id_client'] as String,
      idProduit: json['id_produit'] as int,
      quantite: json['quantite'] as int,
      nomProduit: produits?['nom'] as String?,
      prixProduit: produits?['prix'] != null
          ? (produits!['prix'] as num).toDouble()
          : null,
      imageUrl: imageUrl,
      idVendeur: produits?['id_vendeur'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_panier': idPanier,
      'id_client': idClient,
      'id_produit': idProduit,
      'quantite': quantite,
    };
  }
}
