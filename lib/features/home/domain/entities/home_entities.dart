class BannerEntity {
  final int id;
  final String imageUrl;
  final String title;

  const BannerEntity({required this.id, required this.imageUrl, required this.title});
}

class CategoryEntity {
  final int id;
  final String nom;
  final String? iconName;
  final String? color;
  final String? bgColor;

  const CategoryEntity({
    required this.id, 
    required this.nom, 
    this.iconName, 
    this.color, 
    this.bgColor
  });
}
