import 'package:marketplacemada/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login({required String email, required String password});
  Future<UserEntity> signup({
    required String email,
    required String password,
    required String nom,
    required String prenom,
    String role = 'CLIENT',
    String? telephone,
    String? adresse,
    String? nomBoutique,
    String? description,
  });
  Future<void> logout();
  Future<UserEntity?> getCurrentUser();
  Future<bool> isLoggedIn();
  Future<void> resetPassword(String email);
}
