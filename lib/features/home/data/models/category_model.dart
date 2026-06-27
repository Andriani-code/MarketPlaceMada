class CategoryModel {
  final int id;
  final String nom;
  final String? description;
  final String? imageUrl;

  const CategoryModel({
    required this.id,
    required this.nom,
    this.description,
    this.imageUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id_categorie'],
      nom: json['nom'],
      description: json['description'],
      imageUrl: json['image_url'],
    );
  }
}
