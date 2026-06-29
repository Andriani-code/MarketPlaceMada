import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  const LoginEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class SignupEvent extends AuthEvent {
  final String email;
  final String password;
  final String nom;
  final String prenom;

  const SignupEvent({
    required this.email,
    required this.password,
    required this.nom,
    required this.prenom,
  });

  @override
  List<Object?> get props => [email, password, nom, prenom];
}

class LogoutEvent extends AuthEvent {}

class CheckAuthEvent extends AuthEvent {}
