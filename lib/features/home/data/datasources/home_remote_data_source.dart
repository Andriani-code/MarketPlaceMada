import 'package:market_place_mada/core/services/supabase_service.dart';
import '../models/banner_model.dart';
import '../models/category_model.dart';
import 'package:market_place_mada/features/products/data/models/product_model.dart';

class HomeRemoteDataSource {
  final SupabaseService _supabase;

  HomeRemoteDataSource(this._supabase);

  // Static banner data
  List<BannerModel> fetchBanners() => const [
        BannerModel(
          id: 1,
          imageUrl: 'assets/images/banner1.png',
          title: 'Soutenez nos artisans locaux',
        ),
      ];

  Future<List<CategoryModel>> fetchCategories() async {
    final data = await _supabase.fetchAll('categories');
    return data.map((json) => CategoryModel.fromJson(json)).toList();
  }

  Future<List<ProductModel>> fetchPopularProducts() async {
    final data = await _supabase.fetchAll('produits'); // Add limit/order by
    return data.map((json) => ProductModel.fromJson(json)).toList();
  }
}
