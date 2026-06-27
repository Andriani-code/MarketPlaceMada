import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:market_place_mada/features/auth/data/enums/user_role.dart';

abstract class AuthRepository {
  Future<AuthResponse> signUp(String email, String password, String nom, String prenom, UserRole role);
  Future<AuthResponse> signIn(String email, String password);
  Future<void> signOut();
  User? get currentUser;
  Stream<AuthState> get authStateChanges;
}
