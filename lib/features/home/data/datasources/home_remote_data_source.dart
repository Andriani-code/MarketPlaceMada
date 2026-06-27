import '../../../../core/services/supabase_service.dart';
import '../models/banner_model.dart';
import '../../../shared/models/category_model.dart';
import '../../../shared/models/product_model.dart';

class HomeRemoteDataSource {
  final SupabaseService _supabase;

  HomeRemoteDataSource(this._supabase);

  Future<List<Map<String, dynamic>>> fetchBanners() => _supabase.fetchAll('bannieres');
  Future<List<Map<String, dynamic>>> fetchCategories() => _supabase.fetchAll('categories');
  Future<List<Map<String, dynamic>>> fetchPopularProducts() => _supabase.fetchAll('produits'); // Add limit/order by in SupabaseService if possible
}
