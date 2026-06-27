import '../domain/entities/product.dart';
import 'package:equatable/equatable.dart';

class ProductModel extends Product with EquatableMixin {
  const ProductModel({
    required int id,
    required String nom,
    String? description,
    required double prix,
    required int stock,
  }) : super(
          id: id,
          nom: nom,
          description: description,
          prix: prix,
          stock: stock,
        );

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id_produit'] as int,
      nom: json['nom'] as String,
      description: json['description'] as String?,
      prix: (json['prix'] as num).toDouble(),
      stock: json['stock'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_produit': id,
      'nom': nom,
      'description': description,
      'prix': prix,
      'stock': stock,
    };
  }

  @override
  List<Object?> get props => [id, nom, description, prix, stock];
}
