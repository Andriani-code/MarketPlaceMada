import '../datasources/category_remote_data_source.dart';
import '../../domain/entities/category.dart';

class CategoryRepository {
  final CategoryRemoteDataSource _remoteDataSource;

  CategoryRepository(this._remoteDataSource);

  Future<List<Category>> getAllCategories() async {
    final models = await _remoteDataSource.getCategories();
    return models.map((m) => Category(
      id: m.id,
      nom: m.nom,
      description: m.description,
      iconName: m.iconName,
      color: m.color,
      bgColor: m.bgColor,
    )).toList();
  }

  Future<List<Category>> getFeaturedCategories() async {
    final all = await getAllCategories();
    // Logic for featured: for now just take first few
    return all.take(4).toList();
  }
}
