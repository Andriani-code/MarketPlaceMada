import '../repositories/auth_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignInUseCase {
  final AuthRepository repository;

  SignInUseCase(this.repository);

  Future<AuthResponse> call(String email, String password) {
    return repository.signIn(email, password);
  }
}
