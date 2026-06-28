import 'package:market_place_mada/features/home/domain/entities/home_entities.dart';
import 'package:market_place_mada/features/home/domain/repositories/home_repository.dart';
import 'package:market_place_mada/features/home/data/datasources/home_remote_data_source.dart';
import 'package:market_place_mada/features/products/data/models/product_model.dart';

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
              iconName: model.iconName,
              color: model.color,
              bgColor: model.bgColor,
            ))
        .toList();
  }

  @override
  Future<List<ProductModel>> getPopularProducts() {
    return _remoteDataSource.fetchPopularProducts();
  }
}
