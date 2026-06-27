class BannerEntity {
  final int id;
  final String imageUrl;
  final String title;

  const BannerEntity({required this.id, required this.imageUrl, required this.title});
}

class CategoryEntity {
  final int id;
  final String nom;
  final String? imageUrl;

  const CategoryEntity({required this.id, required this.nom, this.imageUrl});
}
