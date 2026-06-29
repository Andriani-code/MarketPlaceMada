import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/panier/data/models/panier_model.dart';

class PanierRemoteDataSource {
  final supabase.SupabaseClient _client;

  PanierRemoteDataSource(this._client);

  Future<List<PanierModel>> getPanier(String idClient) async {
    final response = await _client
        .from('panier')
        .select(
          'id_panier, id_client, id_produit, quantite, '
          'produits(nom, prix, id_vendeur, images_produits(image_url))',
        )
        .eq('id_client', idClient)
        .order('id_panier', ascending: false);

    return response
        .map((json) => PanierModel.fromSupabase(json))
        .toList();
  }

  Future<void> addOrUpdatePanier(
    String idClient,
    int idProduit,
    int quantite,
  ) async {
    final existing = await _client
        .from('panier')
        .select('id_panier, quantite')
        .eq('id_client', idClient)
        .eq('id_produit', idProduit)
        .maybeSingle();

    if (existing != null) {
      final currentQty = existing['quantite'] as int;
      await _client
          .from('panier')
          .update({'quantite': currentQty + quantite})
          .eq('id_client', idClient)
          .eq('id_produit', idProduit);
    } else {
      await _client.from('panier').insert({
        'id_client': idClient,
        'id_produit': idProduit,
        'quantite': quantite,
      });
    }
  }

  Future<void> removeFromPanier(String idClient, int idProduit) async {
    await _client
        .from('panier')
        .delete()
        .eq('id_client', idClient)
        .eq('id_produit', idProduit);
  }

  Future<void> updateQuantite(
    String idClient,
    int idProduit,
    int quantite,
  ) async {
    if (quantite <= 0) {
      await removeFromPanier(idClient, idProduit);
    } else {
      await _client
          .from('panier')
          .update({'quantite': quantite})
          .eq('id_client', idClient)
          .eq('id_produit', idProduit);
    }
  }

  Future<void> clearPanier(String idClient) async {
    await _client
        .from('panier')
        .delete()
        .eq('id_client', idClient);
  }
}
