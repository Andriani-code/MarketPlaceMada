import 'package:market_place_mada/features/home/domain/entities/home_entities.dart';
import 'package:market_place_mada/features/products/data/models/product_model.dart';
import 'package:market_place_mada/features/home/domain/repositories/home_repository.dart';

class GetHomeDataUseCase {
  final HomeRepository _repository;

  GetHomeDataUseCase(this._repository);

  Future<({List<BannerEntity> banners, List<CategoryEntity> categories, List<ProductModel> popularProducts})> call() async {
    final banners = await _repository.getBanners();
    final categories = await _repository.getCategories();
    final popularProducts = await _repository.getPopularProducts();
    return (banners: banners, categories: categories, popularProducts: popularProducts);
  }
}
