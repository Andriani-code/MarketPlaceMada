import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/avis/data/models/avis_model.dart';

class AvisRemoteDataSource {
  final supabase.SupabaseClient _client;

  AvisRemoteDataSource(this._client);

  Future<AvisModel> addAvis(Map<String, dynamic> data) async {
    final response = await _client
        .from('avis')
        .insert(data)
        .select()
        .single();
    return AvisModel.fromSupabase(response);
  }

  Future<List<AvisModel>> getAvisByProduit(int idProduit) async {
    final response = await _client
        .from('avis')
        .select('*, utilisateurs(nom, prenom, photo_profil)')
        .eq('id_produit', idProduit)
        .order('date_avis', ascending: false);

    return (response as List).map((json) => AvisModel.fromSupabase(json)).toList();
  }

  Future<bool> hasClientReviewed(int idProduit, String idClient) async {
    final response = await _client
        .from('avis')
        .select('id_avis')
        .eq('id_produit', idProduit)
        .eq('id_client', idClient);

    return (response as List).isNotEmpty;
  }
}
