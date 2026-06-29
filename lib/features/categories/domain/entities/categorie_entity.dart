import 'package:flutter/material.dart';

class CategorieEntity {
  final int idCategorie;
  final String nom;
  final String? description;
  final String? iconName;
  final Color? color;
  final Color? bgColor;

  const CategorieEntity({
    required this.idCategorie,
    required this.nom,
    this.description,
    this.iconName,
    this.color,
    this.bgColor,
  });

  /// Convertit une chaîne hex (#RRGGBB ou 0xFFFFFFFF) en Color
  static Color? parseColor(String? hex) {
    if (hex == null || hex.isEmpty) return null;
    try {
      String clean = hex.replaceAll('#', '').replaceAll('0x', '');
      if (clean.length == 6) clean = 'FF$clean';
      return Color(int.parse(clean, radix: 16));
    } catch (_) {
      return null;
    }
  }

  factory CategorieEntity.fromSupabase(Map<String, dynamic> json) {
    return CategorieEntity(
      idCategorie: json['id_categorie'] as int,
      nom: json['nom'] as String,
      description: json['description'] as String?,
      iconName: json['icon_name'] as String?,
      color: parseColor(json['color'] as String?),
      bgColor: parseColor(json['bg_color'] as String?),
    );
  }
}
