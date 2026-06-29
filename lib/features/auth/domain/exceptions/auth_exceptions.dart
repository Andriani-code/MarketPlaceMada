/// Levée quand l'inscription réussit mais qu'aucune session n'est créée
/// (confirmation d'email requise côté Supabase).
class EmailConfirmationRequiredException implements Exception {
  final String email;

  const EmailConfirmationRequiredException(this.email);

  @override
  String toString() =>
      'EmailConfirmationRequiredException: confirmation requise pour $email';
}

/// Levée quand Supabase renvoie un utilisateur sans identité (email déjà utilisé).
class DuplicateEmailException implements Exception {
  const DuplicateEmailException();

  @override
  String toString() =>
      'DuplicateEmailException: un compte existe déjà avec cet email';
}

/// Levée quand le profil `utilisateurs` n'a pas pu être créé ni récupéré.
class ProfileCreationException implements Exception {
  final String message;
  final Object? cause;

  const ProfileCreationException(this.message, [this.cause]);

  @override
  String toString() => message;
}
