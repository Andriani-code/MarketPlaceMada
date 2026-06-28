import 'package:market_place_mada/features/home/domain/entities/home_entities.dart';
import 'package:market_place_mada/features/products/data/models/product_model.dart';

abstract class HomeRepository {
  Future<List<BannerEntity>> getBanners();
  Future<List<CategoryEntity>> getCategories();
  Future<List<ProductModel>> getPopularProducts();
}
