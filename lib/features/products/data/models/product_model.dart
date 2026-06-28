import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required int id,
    required String nom,
    String? description,
    required double prix,
    required int stock,
    String? imageUrl,
  }) : super(
          id: id,
          nom: nom,
          description: description,
          prix: prix,
          stock: stock,
          imageUrl: imageUrl,
        );

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id_produit'] as int,
      nom: json['nom'] as String,
      description: json['description'] as String?,
      prix: (json['prix'] as num).toDouble(),
      stock: json['stock'] as int,
      imageUrl: json['image_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_produit': id,
      'nom': nom,
      'description': description,
      'prix': prix,
      'stock': stock,
      'image_url': imageUrl,
    };
  }
}
