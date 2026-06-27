class CategoryModel extends Equatable {
  final int id;
  final String label;
  final String iconName;
  final String color;
  final String bgColor;
  final String? description;
  final int productCount;

  const Category({
    required this.id,
    required this.label,
    required this.iconName,
    required this.color,
    required this.bgColor,
    this.description,
    required this.productCount,
  });

  @override
  List<Object?> get props => [
    id,
    label,
    iconName,
    color,
    bgColor,
    description,
    productCount,
  ];
}