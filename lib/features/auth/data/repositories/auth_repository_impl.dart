import 'package:market_place_mada/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:market_place_mada/features/auth/domain/repositories/auth_repository.dart';
import 'package:market_place_mada/features/auth/data/enums/user_role.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<AuthResponse> signUp(String email, String password, String nom, String prenom, UserRole role) {
    return _remoteDataSource.signUp(email, password, nom, prenom, role);
  }

  @override
  Future<AuthResponse> signIn(String email, String password) {
    return _remoteDataSource.signIn(email, password);
  }

  @override
  Future<void> signOut() {
    return _remoteDataSource.signOut();
  }

  @override
  User? get currentUser => _remoteDataSource.currentUser;

  @override
  Stream<AuthState> get authStateChanges => _remoteDataSource.authStateChanges;
}
