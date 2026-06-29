import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:marketplacemada/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    required super.nom,
    required super.prenom,
    super.telephone,
    super.photoUrl,
    super.role,
  });

  factory UserModel.fromSupabase(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String? ?? '',
      nom: json['nom'] as String? ?? '',
      prenom: json['prenom'] as String? ?? '',
      telephone: json['telephone'] as String?,
      photoUrl: json['photo_profil'] as String?,
      role: json['role'] as String? ?? 'CLIENT',
    );
  }

  factory UserModel.fromSupabaseAuth(User user) {
    return UserModel(
      id: user.id,
      email: user.email ?? '',
      nom: user.userMetadata?['nom'] as String? ?? '',
      prenom: user.userMetadata?['prenom'] as String? ?? '',
      telephone: user.userMetadata?['telephone'] as String?,
      photoUrl: user.userMetadata?['photo_profil'] as String?,
      role: user.userMetadata?['role'] as String? ?? 'CLIENT',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'nom': nom,
      'prenom': prenom,
      'telephone': telephone,
      'photo_profil': photoUrl,
      'role': role,
    };
  }
}
