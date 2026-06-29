import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/produits/data/models/produit_model.dart';

class ProduitRemoteDataSource {
  final supabase.SupabaseClient _client;

  ProduitRemoteDataSource(this._client);

  String get _produitSelect =>
      'id_produit, nom, description, prix, stock, date_ajout, '
      'statut_produit, id_categorie, id_vendeur, '
      'images_produits(image_url), '
      'vendeurs(nom_boutique)';

  Future<List<ProduitModel>> getProduitsPopulaires({int limit = 10}) async {
    final response = await _client
        .from('produits')
        .select(_produitSelect)
        .eq('statut_produit', 'ACTIF')
        .order('date_ajout', ascending: false)
        .limit(limit);

    return response.map((json) => ProduitModel.fromSupabase(json)).toList();
  }

  Future<List<ProduitModel>> getProduitsByCategorie(
    int idCategorie, {
    int limit = 50,
  }) async {
    final response = await _client
        .from('produits')
        .select(_produitSelect)
        .eq('id_categorie', idCategorie)
        .eq('statut_produit', 'ACTIF')
        .order('date_ajout', ascending: false)
        .limit(limit);

    return response.map((json) => ProduitModel.fromSupabase(json)).toList();
  }

  Future<List<ProduitModel>> searchProduits(
    String query, {
    int limit = 20,
  }) async {
    final response = await _client
        .from('produits')
        .select(_produitSelect)
        .eq('statut_produit', 'ACTIF')
        .ilike('nom', '%$query%')
        .order('date_ajout', ascending: false)
        .limit(limit);

    return response.map((json) => ProduitModel.fromSupabase(json)).toList();
  }

  Future<ProduitModel?> getProduitById(int idProduit) async {
    final response = await _client
        .from('produits')
        .select(_produitSelect)
        .eq('id_produit', idProduit)
        .maybeSingle();

    if (response == null) return null;
    return ProduitModel.fromSupabase(response);
  }
}
