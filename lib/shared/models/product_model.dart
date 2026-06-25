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
        (e) =>
            e.name.toLowerCase().replaceAll('_', '') ==
            (json['statut_produit'] as String).toLowerCase().replaceAll(
              '_',
              '',
            ),
        orElse: () => ProductStatus.actif,
      ),
      idCategorie: json['id_categorie'],
      idVendeur: json['id_vendeur'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_produit': id,
      'nom': nom,
      'description': description,
      'prix': prix,
      'stock': stock,
      'statut_produit': statut.name.toUpperCase(),
      'id_categorie': idCategorie,
      'id_vendeur': idVendeur,
    };
  }

  ProductModel copyWith({
    int? id,
    String? nom,
    String? description,
    double? prix,
    int? stock,
    ProductStatus? statut,
    int? idCategorie,
    String? idVendeur,
  }) {
    return ProductModel(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      description: description ?? this.description,
      prix: prix ?? this.prix,
      stock: stock ?? this.stock,
      statut: statut ?? this.statut,
      idCategorie: idCategorie ?? this.idCategorie,
      idVendeur: idVendeur ?? this.idVendeur,
    );
  }
}
