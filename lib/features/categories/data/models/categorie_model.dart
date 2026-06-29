import 'package:marketplacemada/features/categories/domain/entities/categorie_entity.dart';

class CategorieModel extends CategorieEntity {
  const CategorieModel({
    required super.idCategorie,
    required super.nom,
    super.description,
    super.iconName,
    super.color,
    super.bgColor,
  });

  factory CategorieModel.fromSupabase(Map<String, dynamic> json) {
    return CategorieModel(
      idCategorie: json['id_categorie'] as int,
      nom: json['nom'] as String,
      description: json['description'] as String?,
      iconName: json['icon_name'] as String?,
      color: CategorieEntity.parseColor(json['color'] as String?),
      bgColor: CategorieEntity.parseColor(json['bg_color'] as String?),
    );
  }
}
