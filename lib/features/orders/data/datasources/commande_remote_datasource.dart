import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/orders/data/models/commande_model.dart';

class CommandeRemoteDataSource {
  final supabase.SupabaseClient _client;

  CommandeRemoteDataSource(this._client);

  Future<CommandeModel> createCommande(Map<String, dynamic> data) async {
    final response = await _client
        .from('commandes')
        .insert(data)
        .select()
        .single();
    return CommandeModel.fromSupabase(response);
  }

  Future<List<CommandeModel>> getCommandesClient(String idClient) async {
    final response = await _client
        .from('commandes')
        .select('''
          id_commande, id_client, id_artisan, date_commande,
          statut_commande, montant_total, adresse_livraison, id_paiement
        ''')
        .eq('id_client', idClient)
        .order('date_commande', ascending: false);

    return response
        .map((json) => CommandeModel.fromSupabase(json))
        .toList();
  }

  Future<CommandeModel> updateStatutCommande(
    int idCommande,
    String nouveauStatut,
  ) async {
    final response = await _client
        .from('commandes')
        .update({'statut_commande': nouveauStatut})
        .eq('id_commande', idCommande)
        .select()
        .single();
    return CommandeModel.fromSupabase(response);
  }
}
