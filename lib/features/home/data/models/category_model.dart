class CategoryModel {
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
      id: json['id_categorie'],
      nom: json['nom'],
      description: json['description'],
      iconName: json['icon_name'],
      color: json['color'],
      bgColor: json['bg_color'],
    );
  }
}
