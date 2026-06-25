import '../../core/services/supabase_service.dart';
import '../repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseService _supabase;

  AuthRepositoryImpl(this._supabase);

  @override
  Future<AuthResponse> signUp(String email, String password) {
    return _supabase.signUp(email, password);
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
