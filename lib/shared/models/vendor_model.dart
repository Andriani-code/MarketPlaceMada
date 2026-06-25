class VendorModel {
  final String id;
  final String nomBoutique;
  final String? description;
  final String? logo;
  final String? couverture;
  final String statut;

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
      statut: json['statut_validation'],
    );
  }
}