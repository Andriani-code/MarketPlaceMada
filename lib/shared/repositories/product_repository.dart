import '../models/product_model.dart';

abstract class ProductRepository {
  Future<List<ProductModel>> getAll();

  Future<List<ProductModel>> getByCategory(int categoryId);

  Future<ProductModel> getById(int id);

  Future<void> create(ProductModel product);

  Future<void> update(ProductModel product);

  Future<bool> delete(int id);
}
