import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/categories/data/models/categorie_model.dart';

class CategorieRemoteDataSource {
  final supabase.SupabaseClient _client;

  CategorieRemoteDataSource(this._client);

  Future<List<CategorieModel>> getCategories() async {
    final response = await _client
        .from('categories')
        .select('id_categorie, nom, description, icon_name, color, bg_color')
        .order('id_categorie', ascending: true);

    return response
        .map((json) => CategorieModel.fromSupabase(json))
        .toList();
  }
}
