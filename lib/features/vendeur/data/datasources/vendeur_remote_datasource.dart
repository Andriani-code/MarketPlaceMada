import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/produits/data/models/produit_model.dart';
import 'package:marketplacemada/features/orders/data/models/commande_model.dart';

class VendeurRemoteDataSource {
  final supabase.SupabaseClient _client;

  VendeurRemoteDataSource(this._client);

  Future<List<ProduitModel>> getVendeurProduits(String idVendeur) async {
    final response = await _client
        .from('produits')
        .select('*, images_produits(*)')
        .eq('id_vendeur', idVendeur);
        
    return (response as List).map((json) => ProduitModel.fromSupabase(json)).toList();
  }

  Future<void> addProduit(Map<String, dynamic> produitData) async {
    await _client.from('produits').insert(produitData);
  }

  Future<void> updateProduit(int idProduit, Map<String, dynamic> updates) async {
    await _client.from('produits').update(updates).eq('id_produit', idProduit);
  }

  Future<void> deleteProduit(int idProduit) async {
    await _client.from('produits').delete().eq('id_produit', idProduit);
  }

  Future<List<CommandeModel>> getCommandesRecues(String idVendeur) async {
     final response = await _client
        .from('commandes')
        .select('*, detail_commandes(*, produits(*))')
        .eq('id_artisan', idVendeur);
        
     return (response as List).map((json) => CommandeModel.fromSupabase(json)).toList();
  }

  Future<void> updateCommandeStatut(int idCommande, String nouveauStatut) async {
    await _client.from('commandes').update({'statut_commande': nouveauStatut}).eq('id_commande', idCommande);
  }
}
