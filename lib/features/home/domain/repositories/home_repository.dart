import '../entities/home_entities.dart';
import '../../../shared/models/product_model.dart';

abstract class HomeRepository {
  Future<List<BannerEntity>> getBanners();
  Future<List<CategoryEntity>> getCategories();
  Future<List<ProductModel>> getPopularProducts();
}
