import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/auth/data/models/user_model.dart';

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
    final user = response.user;
    if (user == null) throw Exception('Échec de la connexion');

    final profile = await _getUserProfile(user.id);
    return profile ?? UserModel.fromSupabaseAuth(user);
  }

  Future<UserModel> signup({
    required String email,
    required String password,
    required String nom,
    required String prenom,
    String role = 'CLIENT',
    String? nomBoutique,
    String? description,
  }) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
      data: {
        'nom': nom,
        'prenom': prenom,
        'role': role,
      },
    );
    final user = response.user;
    if (user == null) throw Exception("Échec de l'inscription");

    // Créer le profil dans public.utilisateurs
    await _client.from('utilisateurs').insert({
      'id': user.id,
      'nom': nom,
      'prenom': prenom,
      'role': role,
      'est_actif': true,
    });

    // Si c'est un vendeur, créer aussi son entrée dans la table vendeurs
    if (role == 'VENDEUR') {
      await _client.from('vendeurs').insert({
        'id': user.id,
        'nom_boutique': nomBoutique ?? 'Boutique de $prenom $nom',
        if (description != null) 'description': description,
      });
    }

    return UserModel(
      id: user.id,
      email: email,
      nom: nom,
      prenom: prenom,
      role: role,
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
    return profile ?? UserModel.fromSupabaseAuth(user);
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
