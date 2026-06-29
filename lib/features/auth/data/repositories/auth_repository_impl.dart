import 'package:marketplacemada/features/auth/domain/entities/user_entity.dart';
import 'package:marketplacemada/features/auth/domain/repositories/auth_repository.dart';
import 'package:marketplacemada/features/auth/data/datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
  }) async {
    return await remoteDataSource.login(email: email, password: password);
  }

  @override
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
  }) async {
    return await remoteDataSource.signup(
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

  @override
  Future<void> logout() async {
    await remoteDataSource.logout();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    return await remoteDataSource.getCurrentUser();
  }

  @override
  Future<bool> isLoggedIn() async {
    final user = await remoteDataSource.getCurrentUser();
    return user != null;
  }

  @override
  Future<void> resetPassword(String email) async {
    await remoteDataSource.resetPassword(email);
  }
}
