import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // =========================
  // AUTHENTICATION
  // =========================

  Future<AuthResponse> signUp(String email, String password) async {
    try {
      return await _client.auth.signUp(
        email: email,
        password: password,
      );
    } catch (e) {
      throw Exception('SignUp failed: $e');
    }
  }

  Future<AuthResponse> signIn(String email, String password) async {
    try {
      return await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      throw Exception('SignIn failed: $e');
    }
  }

  Future<void> signOut() async {
    try {
      await _client.auth.signOut();
    } catch (e) {
      throw Exception('SignOut failed: $e');
    }
  }

  User? get currentUser => _client.auth.currentUser;

  Stream<AuthState> get authStateChanges =>
      _client.auth.onAuthStateChange;

  // =========================
  // DATABASE CORE METHODS
  // =========================

  Future<void> createUserProfile(Map<String, dynamic> userData) async {
    try {
      await _client.from('utilisateurs').insert(userData);
    } catch (e) {
      throw Exception('Erreur création profil utilisateur: $e');
    }
  }

  Future<List<Map<String, dynamic>>> fetchAll(
    String table, {
    String? select,
  }) async {
    try {
      final query = _client.from(table);
      final data = select != null 
          ? await query.select(select) 
          : await query.select();
      return List<Map<String, dynamic>>.from(data);
    } catch (e) {
      throw Exception('FetchAll failed on $table: $e');
    }
  }

  Future<Map<String, dynamic>> fetchById(
      String table,
      String column,
      dynamic value,
      ) async {
    try {
      final data = await _client
          .from(table)
          .select()
          .eq(column, value)
          .single();

      return Map<String, dynamic>.from(data);
    } catch (e) {
      throw Exception('FetchById failed on $table: $e');
    }
  }

  Future<List<Map<String, dynamic>>> insert(
      String table,
      Map<String, dynamic> data,
      ) async {
    try {
      final response = await _client
          .from(table)
          .insert(data)
          .select();

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      throw Exception('Insert failed on $table: $e');
    }
  }

  Future<List<Map<String, dynamic>>> update(
      String table,
      Map<String, dynamic> data,
      String column,
      dynamic value,
      ) async {
    try {
      final response = await _client
          .from(table)
          .update(data)
          .eq(column, value)
          .select();

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      throw Exception('Update failed on $table: $e');
    }
  }

  Future<bool> delete(
      String table,
      String column,
      dynamic value,
      ) async {
    try {
      final response = await _client
          .from(table)
          .delete()
          .eq(column, value)
          .select();

      return response.isNotEmpty;
    } catch (e) {
      throw Exception('Delete failed on $table: $e');
    }
  }
}