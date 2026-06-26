import '../models/category_model.dart';

abstract class CategoryRepository {
  Future<List<CategoryModel>> getAll();

  Future<CategoryModel> getById(int id);

  Future<void> create(CategoryModel category);

  Future<void> update(CategoryModel category);

  Future<bool> delete(int id);
}
