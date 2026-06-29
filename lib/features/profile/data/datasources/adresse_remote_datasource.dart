import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/profile/data/models/adresse_model.dart';
import 'package:marketplacemada/features/profile/domain/entities/adresse_entity.dart';

class AdresseRemoteDataSource {
  final supabase.SupabaseClient _client;

  AdresseRemoteDataSource(this._client);

  Future<List<AdresseModel>> getAdresses(String idClient) async {
    final response = await _client
        .from('adresses')
        .select()
        .eq('id_client', idClient)
        .order('est_principale', ascending: false);

    final data = response as List<dynamic>;
    return data.map((json) => AdresseModel.fromSupabase(json as Map<String, dynamic>)).toList();
  }

  Future<void> addAdresse(AdresseModel adresse) async {
    await _client.from('adresses').insert(adresse.toSupabase());
  }

  Future<void> updateAdresse(int idAdresse, Map<String, dynamic> updates) async {
    await _client.from('adresses').update(updates).eq('id_adresse', idAdresse);
  }

  Future<void> deleteAdresse(int idAdresse) async {
    await _client.from('adresses').delete().eq('id_adresse', idAdresse);
  }

  Future<void> setAdressePrincipale(int idAdresse, String idClient) async {
    // First set all addresses of client to false
    await _client.from('adresses').update({'est_principale': false}).eq('id_client', idClient);
    // Set the selected one to true
    await _client.from('adresses').update({'est_principale': true}).eq('id_adresse', idAdresse);
  }
}
