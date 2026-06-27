import '../entities/home_entities.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';
import '../../../shared/models/product_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource _remoteDataSource;

  HomeRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<BannerEntity>> getBanners() async {
    return _remoteDataSource
        .fetchBanners()
        .map((model) => BannerEntity(
              id: model.id,
              imageUrl: model.imageUrl,
              title: model.title,
            ))
        .toList();
  }

  @override
  Future<List<CategoryEntity>> getCategories() async {
    final models = await _remoteDataSource.fetchCategories();
    return models
        .map((model) => CategoryEntity(
              id: model.id,
              nom: model.nom,
              imageUrl: model.imageUrl,
            ))
        .toList();
  }

  @override
  Future<List<ProductModel>> getPopularProducts() {
    return _remoteDataSource.fetchPopularProducts();
  }
}
