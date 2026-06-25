import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  //AUTHENTICATION
  Future<AuthResponse> signUp(String email, String password) async {
    return await _client.auth.signUp(email: email, password: password);
  }

  Future<AuthResponse> signIn(String email, String password) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  User? get currentUser => _client.auth.currentUser;

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  //METHODE GENERIQUE POUR LA BASE DES DONNEES

  //getAll

  Future<List<Map<String, dynamic>>> fetchAll(String table) async {
    final data = await _client.from(table).select();
    return List<Map<String, dynamic>>.from(data);
  }

  //de l'id

  Future<Map<String, dynamic>> fetchById(
    String table,
    String column,
    dynamic value,
  ) async {
    final data = await _client.from(table).select().eq(column, value).single();

    return data;
  }

  //insertion

  Future<List<Map<String, dynamic>>> insert(
    String table,
    Map<String, dynamic> data,
  ) async {
    final response = await _client.from(table).insert(data).select();
    return response;
  }

  //mise a jour

  Future<List<Map<String, dynamic>>> update(
    String table,
    Map<String, dynamic> data,
    String column,
    dynamic value,
  ) async {
    final response = await _client
        .from(table)
        .update(data)
        .eq(column, value)
        .select();
    return response;
  }

  //Suppression

  Future<bool> delete(String table, String column, String value) async {
    final response = await _client
        .from(table)
        .delete()
        .eq(column, value)
        .select();

    return response.isNotEmpty;
  }
}
