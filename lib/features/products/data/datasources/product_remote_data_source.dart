import 'package:market_place_mada/core/services/supabase_service.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final SupabaseService _supabaseService;

  ProductRemoteDataSource(this._supabaseService);

  Future<List<ProductModel>> getProducts() async {
    // Join with images_produits to get the first image
    final response = await _supabaseService.fetchAll('produits', 
      select: '*, images_produits(image_url)');
    
    return response.map((e) {
      final images = e['images_produits'] as List?;
      final firstImageUrl = (images != null && images.isNotEmpty) 
          ? images[0]['image_url'] as String 
          : null;
      
      // Merge the image URL into the product map for the model
      return ProductModel.fromJson({
        ...e,
        'image_url': firstImageUrl,
      });
    }).toList();
  }
}
