import '../../../../core/services/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponse> signUp(String email, String password, String name);
  Future<AuthResponse> signIn(String email, String password);
  Future<void> signOut();
  User? get currentUser;
  Stream<AuthState> get authStateChanges;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseService _supabase;

  AuthRemoteDataSourceImpl(this._supabase);

  @override
  Future<AuthResponse> signUp(String email, String password, String name) {
    return _supabase.signUp(email, password); // Note: Should probably include name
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
