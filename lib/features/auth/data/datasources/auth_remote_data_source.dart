import '../../../../core/services/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../enums/user_role.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponse> signUp(String email, String password, String nom, String prenom, UserRole role);
  Future<AuthResponse> signIn(String email, String password);
  Future<void> signOut();
  User? get currentUser;
  Stream<AuthState> get authStateChanges;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseService _supabase;

  AuthRemoteDataSourceImpl(this._supabase);

  @override
  Future<AuthResponse> signUp(String email, String password, String nom, String prenom, UserRole role) async {
    final response = await _supabase.signUp(email, password);

    if (response.user != null) {
      await _supabase.createUserProfile({
        'id': response.user!.id,
        'nom': nom,
        'prenom': prenom,
        'role': role.name.toUpperCase(),
      });
    }
    return response;
  }


  @override
  Future<AuthResponse> signIn(String email, String password) {
    return _supabase.signIn(email, password);
  }

  @override
  Future<void> signOut() {
    return _supabase.signOut();
  }

  @override
  User? get currentUser => _supabase.currentUser;

  @override
  Stream<AuthState> get authStateChanges => _supabase.authStateChanges;
}
