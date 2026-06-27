import '../../../../core/services/supabase_service.dart';
import '../models/category_model.dart';

class CategoryRemoteDataSource {
  final SupabaseService _supabaseService;

  CategoryRemoteDataSource(this._supabaseService);

  Future<List<CategoryModel>> getCategories() async {
    // Supabase client call: select * from categories
    final response = await _supabaseService.fetchAll('categories');
    return response.map((e) => CategoryModel.fromJson(e)).toList();
  }
}
