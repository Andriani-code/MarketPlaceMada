import '../../../core/services/supabase_service.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final SupabaseService _supabaseService;

  ProductRemoteDataSource(this._supabaseService);

  Future<List<ProductModel>> getProducts() async {
    final response = await _supabaseService.fetchAll('products');
    return response.map((e) => ProductModel.fromJson(e)).toList();
  }
}
