import 'package:market_place_mada/features/auth/data/enums/user_role.dart';

abstract class AuthEvent {}

class AuthSignUpRequested extends AuthEvent {
  final String email;
  final String password;
  final String nom;
  final String prenom;
  final UserRole role;

  AuthSignUpRequested({
    required this.email,
    required this.password,
    required this.nom,
    required this.prenom,
    required this.role,
  });
}

class AuthSignInRequested extends AuthEvent {
  final String email;
  final String password;

  AuthSignInRequested({required this.email, required this.password});
}

class AuthSignOutRequested extends AuthEvent {}

class AuthCheckStatusRequested extends AuthEvent {}
