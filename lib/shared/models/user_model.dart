import '../enums/user_role.dart';

class UserModel {
  final String id;
  final String nom;
  final String prenom;
  final String? telephone;
  final String? adresse;
  final String? photoProfil;
  final UserRole role;
  final bool estActif;

  UserModel({
    required this.id,
    required this.nom,
    required this.prenom,
    this.telephone,
    this.adresse,
    this.photoProfil,
    required this.role,
    required this.estActif,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      nom: json['nom'],
      prenom: json['prenom'],
      telephone: json['telephone'],
      adresse: json['adresse'],
      photoProfil: json['photo_profil'],
      role: UserRole.values.firstWhere(
        (e) =>
            e.name.toLowerCase().replaceAll('_', '') ==
            (json['role'] as String).toLowerCase().replaceAll('_', ''),
        orElse: () => UserRole.client,
      ),
      estActif: json['est_actif'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'telephone': telephone,
      'adresse': adresse,
      'photo_profil': photoProfil,
      'role': role.name.toUpperCase(),
      'est_actif': estActif,
    };
  }

  UserModel copyWith({
    String? id,
    String? nom,
    String? prenom,
    String? telephone,
    String? adresse,
    String? photoProfil,
    UserRole? role,
    bool? estActif,
  }) {
    return UserModel(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      prenom: prenom ?? this.prenom,
      telephone: telephone ?? this.telephone,
      adresse: adresse ?? this.adresse,
      photoProfil: photoProfil ?? this.photoProfil,
      role: role ?? this.role,
      estActif: estActif ?? this.estActif,
    );
  }
}
