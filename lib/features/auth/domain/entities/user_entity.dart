class UserEntity {
  final String id;
  final String email;
  final String nom;
  final String prenom;
  final String? telephone;
  final String? photoUrl;
  final String role;

  const UserEntity({
    required this.id,
    required this.email,
    required this.nom,
    required this.prenom,
    this.telephone,
    this.photoUrl,
    this.role = 'CLIENT',
  });

  String get fullName => '$prenom $nom';

  bool get isVendeur => role == 'VENDEUR';
  bool get isAdmin => role == 'ADMIN';
}
