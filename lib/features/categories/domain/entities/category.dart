import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final int id;
  final String nom;
  final String? description;
  final String? iconName;
  final String? color;
  final String? bgColor;

  const Category({
    required this.id,
    required this.nom,
    this.description,
    this.iconName,
    this.color,
    this.bgColor,
  });

  @override
  List<Object?> get props => [id, nom, description, iconName, color, bgColor];
}
