import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String nom;
  final String? description;
  final double prix;
  final int stock;

  const Product({
    required this.id,
    required this.nom,
    this.description,
    required this.prix,
    required this.stock,
  });

  @override
  List<Object?> get props => [id, nom, description, prix, stock];
}
