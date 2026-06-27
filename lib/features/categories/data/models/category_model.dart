import 'package:equatable/equatable.dart';

class CategoryModel extends Equatable {
  final int id;
  final String name;
  final String icon;
  final String? description;
  final int? parentCategoryId;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    this.description,
    this.parentCategoryId,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      name: json['name'] as String,
      icon: json['icon'] as String,
      description: json['description'] as String?,
      parentCategoryId: json['parent_category_id'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'description': description,
      'parent_category_id': parentCategoryId,
    };
  }

  @override
  List<Object?> get props => [id, name, icon, description, parentCategoryId];
}
