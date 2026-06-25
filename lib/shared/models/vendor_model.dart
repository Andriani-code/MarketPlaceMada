import '../enums/validation_status.dart';

class VendorModel {
  final String id;
  final String nomBoutique;
  final String? description;
  final String? logo;
  final String? couverture;
  final ValidationStatus statut;

  VendorModel({
    required this.id,
    required this.nomBoutique,
    this.description,
    this.logo,
    this.couverture,
    required this.statut,
  });

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      id: json['id'],
      nomBoutique: json['nom_boutique'],
      description: json['description'],
      logo: json['logo_boutique'],
      couverture: json['couverture_boutique'],
      statut: ValidationStatus.values.firstWhere(
        (e) =>
            e.name.toLowerCase().replaceAll('_', '') ==
            (json['statut_validation'] as String).toLowerCase().replaceAll(
              '_',
              '',
            ),
        orElse: () => ValidationStatus.enAttente,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom_boutique': nomBoutique,
      'description': description,
      'logo_boutique': logo,
      'couverture_boutique': couverture,
      'statut_validation': statut.name.toUpperCase(),
    };
  }

  VendorModel copyWith({
    String? id,
    String? nomBoutique,
    String? description,
    String? logo,
    String? couverture,
    ValidationStatus? statut,
  }) {
    return VendorModel(
      id: id ?? this.id,
      nomBoutique: nomBoutique ?? this.nomBoutique,
      description: description ?? this.description,
      logo: logo ?? this.logo,
      couverture: couverture ?? this.couverture,
      statut: statut ?? this.statut,
    );
  }
}
