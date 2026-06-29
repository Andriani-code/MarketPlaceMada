import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/favoris/data/models/favori_model.dart';
import 'package:marketplacemada/features/favoris/data/models/favori_vendeur_model.dart';

class FavoriRemoteDataSource {
  final supabase.SupabaseClient _client;

  FavoriRemoteDataSource(this._client);

  // ========== PRODUITS ==========

  Future<List<FavoriModel>> getFavoris(String idClient) async {
    final response = await _client
        .from('favoris')
        .select('''
          id_favori,
          id_client,
          id_produit,
          date_ajout,
          produits(
            nom,
            prix,
            images_produits(image_url)
          )
        ''')
        .eq('id_client', idClient)
        .order('date_ajout', ascending: false);

    return response.map((json) {
      final produits = json['produits'] as Map<String, dynamic>?;
      final images = produits?['images_produits'] as List<dynamic>?;
      final imageUrl = (images != null && images.isNotEmpty)
          ? images.first['image_url'] as String?
          : null;

      return FavoriModel(
        idFavori: json['id_favori'] as int,
        idClient: json['id_client'] as String,
        idProduit: json['id_produit'] as int,
        dateAjout: json['date_ajout'] != null
            ? DateTime.tryParse(json['date_ajout'] as String)
            : null,
        nomProduit: produits?['nom'] as String?,
        prixProduit: produits?['prix'] != null
            ? (produits!['prix'] as num).toDouble()
            : null,
        imageUrl: imageUrl,
      );
    }).toList();
  }

  Future<bool> isFavori(String idClient, int idProduit) async {
    final response = await _client
        .from('favoris')
        .select('id_favori')
        .eq('id_client', idClient)
        .eq('id_produit', idProduit);

    return response.isNotEmpty;
  }

  Future<void> toggleFavori(String idClient, int idProduit) async {
    final existing = await _client
        .from('favoris')
        .select('id_favori')
        .eq('id_client', idClient)
        .eq('id_produit', idProduit)
        .maybeSingle();

    if (existing != null) {
      await _client
          .from('favoris')
          .delete()
          .eq('id_client', idClient)
          .eq('id_produit', idProduit);
    } else {
      await _client.from('favoris').insert({
        'id_client': idClient,
        'id_produit': idProduit,
      });
    }
  }

  // ========== VENDEURS ==========

  Future<List<FavoriVendeurModel>> getFavorisVendeurs(String idClient) async {
    final response = await _client
        .from('favoris_vendeurs')
        .select('''
          id_favori_vendeur,
          id_client,
          id_vendeur,
          date_ajout,
          vendeurs(
            nom_boutique,
            description,
            logo_boutique
          )
        ''')
        .eq('id_client', idClient)
        .order('date_ajout', ascending: false);

    return response
        .map((json) => FavoriVendeurModel.fromSupabase(json))
        .toList();
  }

  Future<bool> isFavoriVendeur(String idClient, String idVendeur) async {
    final response = await _client
        .from('favoris_vendeurs')
        .select('id_favori_vendeur')
        .eq('id_client', idClient)
        .eq('id_vendeur', idVendeur);

    return response.isNotEmpty;
  }

  Future<void> toggleFavoriVendeur(String idClient, String idVendeur) async {
    final existing = await _client
        .from('favoris_vendeurs')
        .select('id_favori_vendeur')
        .eq('id_client', idClient)
        .eq('id_vendeur', idVendeur)
        .maybeSingle();

    if (existing != null) {
      await _client
          .from('favoris_vendeurs')
          .delete()
          .eq('id_client', idClient)
          .eq('id_vendeur', idVendeur);
    } else {
      await _client.from('favoris_vendeurs').insert({
        'id_client': idClient,
        'id_vendeur': idVendeur,
      });
    }
  }
}
