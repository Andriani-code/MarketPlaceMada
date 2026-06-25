import '../enums/product_status.dart';

class ProductModel {
  final int id;
  final String nom;
  final String? description;
  final double prix;
  final int stock;
  final ProductStatus statut;
  final int? idCategorie;
  final String? idVendeur;

  ProductModel({
    required this.id,
    required this.nom,
    this.description,
    required this.prix,
    required this.stock,
    required this.statut,
    this.idCategorie,
    this.idVendeur,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id_produit'],
      nom: json['nom'],
      description: json['description'],
      prix: (json['prix'] as num).toDouble(),
      stock: json['stock'],
      statut: ProductStatus.values.firstWhere(
            (e) => e.name == json['statut_produit'].toLowerCase(),
        orElse: () => ProductStatus.actif,
      ),
      idCategorie: json['id_categorie'],
      idVendeur: json['id_vendeur'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'description': description,
      'prix': prix,
      'stock': stock,
      'statut_produit': statut.name.toUpperCase(),
      'id_categorie': idCategorie,
      'id_vendeur': idVendeur,
    };
  }
}