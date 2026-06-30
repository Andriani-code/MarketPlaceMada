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

  Future<Map<String, dynamic>> addProduit(Map<String, dynamic> produitData) async {
    final response = await _client.from('produits').insert(produitData).select().single();
    return response;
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

  Future<CommandeModel> getDetailCommande(int idCommande) async {
    final response = await _client
        .from('commandes')
        .select('*, detail_commandes(*, produits(*))')
        .eq('id_commande', idCommande)
        .single();
    return CommandeModel.fromSupabase(response);
  }

  Future<void> updateCommandeStatut(int idCommande, String nouveauStatut) async {
    await _client.from('commandes').update({'statut_commande': nouveauStatut}).eq('id_commande', idCommande);
  }

  Future<void> addImageProduit(int idProduit, String imageUrl) async {
    await _client.from('images_produits').insert({
      'id_produit': idProduit,
      'image_url': imageUrl,
      'ordre': 1,
    });
  }

  Future<List<Map<String, dynamic>>> getImageProduits(int idProduit) async {
    final response = await _client
        .from('images_produits')
        .select('id_image, image_url')
        .eq('id_produit', idProduit);
    return (response as List).cast<Map<String, dynamic>>();
  }

  Future<void> updateImageProduit(int idImage, String imageUrl) async {
    await _client.from('images_produits').update({'image_url': imageUrl}).eq('id_image', idImage);
  }

  Future<void> deleteImageProduits(int idProduit) async {
    await _client.from('images_produits').delete().eq('id_produit', idProduit);
  }

  Future<Map<String, dynamic>?> getLivraisonCommande(int idCommande) async {
    final response = await _client
        .from('livraisons')
        .select()
        .eq('id_commande', idCommande)
        .maybeSingle();
    return response;
  }

  Future<void> updateStatutLivraison(int idLivraison, String nouveauStatut) async {
    await _client
        .from('livraisons')
        .update({'statut_livraison': nouveauStatut, 'date_expedition': DateTime.now().toIso8601String()})
        .eq('id_livraison', idLivraison);
  }

  Future<Map<String, dynamic>?> getClientById(String idClient) async {
    final response = await _client
        .from('utilisateurs')
        .select('nom, prenom, telephone, adresse')
        .eq('id', idClient)
        .maybeSingle();
    return response;
  }
}
