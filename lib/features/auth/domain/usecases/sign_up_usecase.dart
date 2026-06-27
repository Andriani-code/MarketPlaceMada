import '../repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignUpUseCase {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  Future<AuthResponse> call(String email, String password, String name) {
    return repository.signUp(email, password, name);
  }
}
