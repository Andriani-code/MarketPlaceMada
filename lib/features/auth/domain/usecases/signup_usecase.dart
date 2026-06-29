import 'package:marketplacemada/features/auth/domain/entities/user_entity.dart';
import 'package:marketplacemada/features/auth/domain/repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase(this.repository);

  Future<UserEntity> call({
    required String email,
    required String password,
    required String nom,
    required String prenom,
    String role = 'CLIENT',
    String? telephone,
    String? adresse,
    String? nomBoutique,
    String? description,
  }) {
    return repository.signup(
      email: email,
      password: password,
      nom: nom,
      prenom: prenom,
      role: role,
      telephone: telephone,
      adresse: adresse,
      nomBoutique: nomBoutique,
      description: description,
    );
  }
}
