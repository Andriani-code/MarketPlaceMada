class CategoryModel {
  final int id;
  final String nom;
  final String? description;

  CategoryModel({
    required this.id,
    required this.nom,
    this.description,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id_categorie'],
      nom: json['nom'],
      description: json['description'],
    );
  }
}