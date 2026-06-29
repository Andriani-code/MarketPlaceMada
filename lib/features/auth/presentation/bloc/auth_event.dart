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
  final String role;
  final String? telephone;
  final String? adresse;
  final String? nomBoutique;
  final String? description;

  const SignupEvent({
    required this.email,
    required this.password,
    required this.nom,
    required this.prenom,
    this.role = 'CLIENT',
    this.telephone,
    this.adresse,
    this.nomBoutique,
    this.description,
  });

  @override
  List<Object?> get props => [
    email, password, nom, prenom, role,
    telephone, adresse, nomBoutique, description,
  ];
}

class LogoutEvent extends AuthEvent {}

class CheckAuthEvent extends AuthEvent {}

/// Synchronise l'état Bloc avec la session Supabase sans afficher de chargement.
class SyncAuthSessionEvent extends AuthEvent {}
