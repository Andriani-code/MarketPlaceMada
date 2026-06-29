import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class VendeurAdminRemoteDataSource {
  final supabase.SupabaseClient _client;

  VendeurAdminRemoteDataSource(this._client);

  Future<List<Map<String, dynamic>>> getVendeursEnAttente() async {
    final response = await _client.rpc('get_vendeurs_en_attente');
    return List<Map<String, dynamic>>.from(response as List);
  }

  Future<void> updateStatutVendeur(String idVendeur, String nouveauStatut) async {
    await _client.rpc('update_statut_vendeur', params: {
      'p_id_vendeur': idVendeur,
      'p_nouveau_statut': nouveauStatut,
    });
  }
}
