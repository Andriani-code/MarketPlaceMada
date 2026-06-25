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
            (e) => e.name == json['role'].toLowerCase(),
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
}