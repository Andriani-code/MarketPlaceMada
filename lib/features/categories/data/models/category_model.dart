import 'package:equatable/equatable.dart';

class CategoryModel extends Equatable {
  final int id;
  final String nom;
  final String? description;
  final String? iconName;
  final String? color;
  final String? bgColor;

  const CategoryModel({
    required this.id,
    required this.nom,
    this.description,
    this.iconName,
    this.color,
    this.bgColor,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id_categorie'] as int,
      nom: json['nom'] as String,
      description: json['description'] as String?,
      iconName: json['icon_name'] as String?,
      color: json['color'] as String?,
      bgColor: json['bg_color'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_categorie': id,
      'nom': nom,
      'description': description,
      'icon_name': iconName,
      'color': color,
      'bg_color': bgColor,
    };
  }

  @override
  List<Object?> get props => [id, nom, description, iconName, color, bgColor];
}
