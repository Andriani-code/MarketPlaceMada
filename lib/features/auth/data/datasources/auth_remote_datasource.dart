import 'dart:developer' as developer;

import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import 'package:marketplacemada/features/auth/data/models/user_model.dart';
import 'package:marketplacemada/features/auth/domain/exceptions/auth_exceptions.dart';

class AuthRemoteDataSource {
  final supabase.SupabaseClient _client;

  AuthRemoteDataSource(this._client);

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    return _resolveAuthenticatedUser(
      response: response,
      fallbackEmail: email,
    );
  }

  Future<UserModel> signup({
    required String email,
    required String password,
    required String nom,
    required String prenom,
    String role = 'CLIENT',
    String? telephone,
    String? adresse,
    String? nomBoutique,
    String? description,
  }) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
      emailRedirectTo: 'com.example.marketplacemada://login-callback',
      data: {
        'nom': nom,
        'prenom': prenom,
        'role': role,
        if (telephone != null) 'telephone': telephone,
        if (adresse != null) 'adresse': adresse,
        if (nomBoutique != null) 'nom_boutique': nomBoutique,
        if (description != null) 'description': description,
      },
    );

    final user = response.user;
    if (user == null) {
      throw supabase.AuthException(
        "Échec de l'inscription : aucun utilisateur retourné par Supabase.",
      );
    }

    if (user.identities == null || user.identities!.isEmpty) {
      throw const DuplicateEmailException();
    }

    if (response.session == null) {
      throw EmailConfirmationRequiredException(email);
    }

    return _ensureUserProfile(
      userId: user.id,
      email: email,
      nom: nom,
      prenom: prenom,
      role: role,
      telephone: telephone,
      adresse: adresse,
      nomBoutique: nomBoutique,
      description: description,
    );
  }

  Future<void> logout() async {
    await _client.auth.signOut();
  }

  Future<UserModel?> getCurrentUser() async {
    final session = _client.auth.currentSession;
    final user = _client.auth.currentUser;
    if (session == null || user == null) return null;

    final profile = await _getUserProfile(user.id);
    if (profile != null) {
      return profile.copyWithEmail(user.email ?? profile.email);
    }

    return UserModel.fromSupabaseAuth(user);
  }

  Future<UserModel> _resolveAuthenticatedUser({
    required supabase.AuthResponse response,
    required String fallbackEmail,
  }) async {
    final user = response.user;
    if (user == null) {
      throw supabase.AuthException('Échec de la connexion : utilisateur absent.');
    }

    if (response.session == null) {
      throw EmailConfirmationRequiredException(fallbackEmail);
    }

    final metadata = user.userMetadata ?? {};
    return _ensureUserProfile(
      userId: user.id,
      email: user.email ?? fallbackEmail,
      nom: metadata['nom'] as String? ?? '',
      prenom: metadata['prenom'] as String? ?? '',
      role: metadata['role'] as String? ?? 'CLIENT',
      telephone: metadata['telephone'] as String?,
      adresse: metadata['adresse'] as String?,
      nomBoutique: metadata['nom_boutique'] as String?,
      description: metadata['description'] as String?,
    );
  }

  Future<UserModel> _ensureUserProfile({
    required String userId,
    required String email,
    required String nom,
    required String prenom,
    required String role,
    String? telephone,
    String? adresse,
    String? nomBoutique,
    String? description,
  }) async {
    for (var attempt = 0; attempt < 3; attempt++) {
      if (attempt > 0) {
        await Future<void>.delayed(Duration(milliseconds: 250 * attempt));
      }

      final profile = await _getUserProfile(userId);
      if (profile != null) {
        return profile.copyWithEmail(email);
      }
    }

    developer.log(
      'Le trigger handle_new_user() n\'a pas créé le profil pour $userId. '
      'Tentative de fallback Flutter (secours uniquement).',
      name: 'AuthRemoteDataSource',
      level: 900,
    );

    await _createProfileFallback(
      userId: userId,
      nom: nom,
      prenom: prenom,
      role: role,
      telephone: telephone,
      adresse: adresse,
      nomBoutique: nomBoutique,
      description: description,
    );

    final profileAfterFallback = await _getUserProfile(userId);
    if (profileAfterFallback != null) {
      return profileAfterFallback.copyWithEmail(email);
    }

    final authUser = _client.auth.currentUser;
    if (authUser != null) {
      return UserModel.fromSupabaseAuth(authUser);
    }

    throw ProfileCreationException(
      'Compte créé dans Supabase Auth, mais le profil utilisateur est introuvable. '
      'Vérifiez que la migration handle_new_user() est appliquée sur Supabase.',
    );
  }

  Future<void> _createProfileFallback({
    required String userId,
    required String nom,
    required String prenom,
    required String role,
    String? telephone,
    String? adresse,
    String? nomBoutique,
    String? description,
  }) async {
    try {
      await _client.from('utilisateurs').insert({
        'id': userId,
        'nom': nom,
        'prenom': prenom,
        'role': role,
        'est_actif': true,
        if (telephone != null) 'telephone': telephone,
        if (adresse != null) 'adresse': adresse,
      });

      if (role == 'VENDEUR') {
        await _client.from('vendeurs').insert({
          'id': userId,
          'nom_boutique': nomBoutique ?? 'Boutique de $prenom $nom',
          if (description != null) 'description': description,
          'statut_validation': 'EN_ATTENTE',
        });
      }
    } on supabase.PostgrestException catch (e) {
      if (e.code == '23505') {
        developer.log(
          'Fallback ignoré : profil déjà existant pour $userId.',
          name: 'AuthRemoteDataSource',
        );
        return;
      }
      rethrow;
    }
  }

  Future<UserModel?> _getUserProfile(String userId) async {
    final response = await _client
        .from('utilisateurs')
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (response == null) return null;
    return UserModel.fromSupabase(response);
  }

  Future<void> resetPassword(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }
}

extension on UserModel {
  UserModel copyWithEmail(String email) {
    return UserModel(
      id: id,
      email: email,
      nom: nom,
      prenom: prenom,
      telephone: telephone,
      photoUrl: photoUrl,
      role: role,
    );
  }
}
