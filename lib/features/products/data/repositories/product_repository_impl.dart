import '../datasources/product_remote_data_source.dart';
import '../../domain/entities/product.dart';

class ProductRepository {
  final ProductRemoteDataSource _remoteDataSource;

  ProductRepository(this._remoteDataSource);

  Future<List<Product>> getAllProducts() async {
    final models = await _remoteDataSource.getProducts();
    return models.map((m) => Product(
      id: m.id,
      name: m.name,
      description: m.description,
      price: m.price,
      imageUrl: m.imageUrl,
    )).toList();
  }
}
