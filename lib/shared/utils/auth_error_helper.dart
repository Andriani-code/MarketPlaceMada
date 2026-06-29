import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:marketplacemada/features/auth/domain/exceptions/auth_exceptions.dart';
import 'package:marketplacemada/shared/utils/network_error_helper.dart';

/// Traduit les messages Supabase courants en français tout en conservant
/// le message original s'il n'est pas reconnu.
String mapAuthErrorToMessage(
  dynamic error, {
  String? fallback,
}) {
  if (error is EmailConfirmationRequiredException) {
    return 'Un email de confirmation a été envoyé à ${error.email}. '
        'Veuillez confirmer votre adresse avant de vous connecter.';
  }

  if (error is DuplicateEmailException) {
    return 'Un compte existe déjà avec cette adresse email. '
        'Connectez-vous ou réinitialisez votre mot de passe.';
  }

  if (error is ProfileCreationException) {
    return error.message;
  }

  if (isNetworkError(error)) {
    return 'Pas de connexion internet.\nVérifiez votre réseau et réessayez.';
  }

  if (error is AuthException) {
    return _translateKnownAuthMessage(error.message) ?? error.message;
  }

  if (error is PostgrestException) {
    return error.message;
  }

  return fallback ?? error.toString();
}

String? _translateKnownAuthMessage(String message) {
  const translations = {
    'Invalid login credentials': 'Identifiants incorrects ou email non confirmé.',
    'Email not confirmed': 'Veuillez confirmer votre adresse email avant de vous connecter.',
    'User already registered': 'Un compte existe déjà avec cette adresse email.',
    'Database error saving new user':
        'Erreur lors de la création du profil utilisateur. '
            'Vérifiez que le trigger handle_new_user() est bien déployé sur Supabase.',
    'Signup requires a valid password':
        'Le mot de passe ne respecte pas les exigences de sécurité.',
    'Password should be at least 6 characters':
        'Le mot de passe doit contenir au moins 6 caractères.',
  };

  for (final entry in translations.entries) {
    if (message.toLowerCase().contains(entry.key.toLowerCase())) {
      return entry.value;
    }
  }

  return null;
}
