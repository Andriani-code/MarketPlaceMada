import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class AdminRemoteDataSource {
  final supabase.SupabaseClient _client;

  AdminRemoteDataSource(this._client);

  Map<String, dynamic> getUserSelect() => {
    'id': true,
    'nom': true,
    'prenom': true,
    'telephone': true,
    'photo_profil': true,
    'role': true,
    'est_actif': true,
    'date_inscription': true,
  };

  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final response = await _client.from('utilisateurs').select('''
      id, nom, prenom, telephone, photo_profil, role, est_actif, date_inscription,
      vendeurs!left(id, nom_boutique, statut_validation)
    ''').order('date_inscription', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> suspendUser(String userId, bool suspend) async {
    await _client.from('utilisateurs').update({'est_actif': !suspend}).eq('id', userId);
  }

  Future<Map<String, dynamic>> getStats() async {
    final users = await _client.from('utilisateurs').select('id, role');
    final produits = await _client.from('produits').select('id_produit');
    final commandes = await _client.from('commandes').select('id_commande, montant_total, statut_commande');
    final avis = await _client.from('avis').select('id_avis');
    final vendeurs = await _client.from('vendeurs').select('id, statut_validation');

    final totalUsers = users.length;
    final totalProduits = produits.length;
    final totalCommandes = commandes.length;
    final totalAvis = avis.length;
    final totalVendeurs = vendeurs.length;
    final vendeursEnAttente = List<Map<String, dynamic>>.from(vendeurs).where((v) => v['statut_validation'] == 'EN_ATTENTE').length;

    double revenuTotal = 0;
    for (final c in List<Map<String, dynamic>>.from(commandes)) {
      if (c['statut_commande'] == 'LIVREE' || c['statut_commande'] == 'CONFIRMEE') {
        revenuTotal += (c['montant_total'] as num?)?.toDouble() ?? 0;
      }
    }

    return {
      'totalUsers': totalUsers,
      'totalProduits': totalProduits,
      'totalCommandes': totalCommandes,
      'totalAvis': totalAvis,
      'totalVendeurs': totalVendeurs,
      'vendeursEnAttente': vendeursEnAttente,
      'revenuTotal': revenuTotal,
    };
  }

  Future<List<Map<String, dynamic>>> getAllCategories() async {
    final response = await _client.from('categories').select('*').order('nom');
    return List<Map<String, dynamic>>.from(response);
  }

  Future<Map<String, dynamic>> createCategory(Map<String, dynamic> data) async {
    final response = await _client.from('categories').insert(data).select().single();
    return response;
  }

  Future<void> updateCategory(int id, Map<String, dynamic> data) async {
    await _client.from('categories').update(data).eq('id_categorie', id);
  }

  Future<void> deleteCategory(int id) async {
    await _client.from('categories').delete().eq('id_categorie', id);
  }

  Future<List<Map<String, dynamic>>> getAllProducts({String? statut}) async {
    final response = await _client.from('produits').select('''
      id_produit, nom, prix, stock, statut_produit, date_ajout,
      id_categorie, id_vendeur,
      categories!left(nom),
      images_produits!left(image_url),
      vendeurs!left(nom_boutique)
    ''').order('date_ajout', ascending: false);
    var result = List<Map<String, dynamic>>.from(response);
    if (statut != null) {
      result = result.where((p) => p['statut_produit'] == statut).toList();
    }
    return result;
  }

  Future<void> updateProductStatut(int id, String statut) async {
    await _client.from('produits').update({'statut_produit': statut}).eq('id_produit', id);
  }

  Future<void> deleteProduct(int id) async {
    await _client.from('images_produits').delete().eq('id_produit', id);
    await _client.from('produits').delete().eq('id_produit', id);
  }

  Future<List<Map<String, dynamic>>> getAllReviews() async {
    final response = await _client.from('avis').select('''
      id_avis, note, commentaire, date_avis,
      id_client, id_produit,
      utilisateurs!id_client(nom, prenom, photo_profil),
      produits!id_produit(nom)
    ''').order('date_avis', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> deleteReview(int id) async {
    await _client.from('avis').delete().eq('id_avis', id);
  }
}