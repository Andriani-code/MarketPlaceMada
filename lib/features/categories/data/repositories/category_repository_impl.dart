import '../datasources/category_remote_data_source.dart';
import '../../domain/entities/category.dart';

class CategoryRepository {
  final CategoryRemoteDataSource _remoteDataSource;

  CategoryRepository(this._remoteDataSource);

  Future<List<Category>> getAllCategories() async {
    final models = await _remoteDataSource.getCategories();
    return models.map((m) => Category(
      label: m.name,
      iconName: m.icon,
      // Map other fields as needed based on your domain entity
      color: 0xFF2A5F2A, // Default or map from DB
      bgColor: 0xFFE8F5E8, // Default or map from DB
      productCount: 0, // Should probably come from DB
      description: m.description,
    )).toList();
  }

  Future<List<Category>> getFeaturedCategories() async {
    // Implement featured logic based on DB structure (e.g. filtered by 'is_featured')
    final all = await getAllCategories();
    return all.take(2).toList();
  }
}

