import '../repositories/auth_repository.dart';
import 'package:market_place_mada/features/auth/data/enums/user_role.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignUpUseCase {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  Future<AuthResponse> call(String email, String password, String nom, String prenom, UserRole role) {
    return repository.signUp(email, password, nom, prenom, role);
  }
}
