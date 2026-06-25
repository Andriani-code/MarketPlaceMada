import '../../core/services/supabase_service.dart';
import '../models/category_model.dart';
import '../repositories/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final SupabaseService _supabase;

  CategoryRepositoryImpl(this._supabase);

  @override
  Future<List<CategoryModel>> getAll() async {
    final data = await _supabase.fetchAll('categories');
    return data.map((json) => CategoryModel.fromJson(json)).toList();
  }

  @override
  Future<CategoryModel> getById(int id) async {
    final data = await _supabase.fetchById(
      'categories',
      'id_categorie',
      id,
    );
    return CategoryModel.fromJson(data);
  }

  @override
  Future<void> create(CategoryModel category) async {
    await _supabase.insert('categories', category.toJson());
  }

  @override
  Future<void> update(CategoryModel category) async {
    await _supabase.update(
      'categories',
      category.toJson(),
      'id_categorie',
      category.id,
    );
  }

  @override
  Future<bool> delete(int id) async {
    return await _supabase.delete('categories', 'id_categorie', id);
  }
}
