import '../../core/services/supabase_service.dart';
import '../models/product_model.dart';
import '../repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final SupabaseService _supabase;

  ProductRepositoryImpl(this._supabase);

  @override
  Future<List<ProductModel>> getAll() async {
    final data = await _supabase.fetchAll('produits');
    return data.map((json) => ProductModel.fromJson(json)).toList();
  }

  @override
  Future<List<ProductModel>> getByCategory(int categoryId) async {
    // This is a custom query, but we can reuse fetchAll and filter locally 
    // or add a custom method to SupabaseService. For now, let's assume 
    // SupabaseService.fetchAll handles it or we implement a filter.
    // Since SupabaseService doesn't have a filter yet, I'll use a simple trick 
    // or suggest adding one. Let's implement a simple filter here.
    final data = await _supabase.fetchAll('produits');
    return data
        .where((json) => json['id_categorie'] == categoryId)
        .map((json) => ProductModel.fromJson(json))
        .toList();
  }

  @override
  Future<ProductModel> getById(int id) async {
    final data = await _supabase.fetchById('produits', 'id_produit', id);
    return ProductModel.fromJson(data);
  }

  @override
  Future<void> create(ProductModel product) async {
    await _supabase.insert('produits', product.toJson());
  }

  @override
  Future<void> update(ProductModel product) async {
    await _supabase.update(
      'produits',
      product.toJson(),
      'id_produit',
      product.id,
    );
  }

  @override
  Future<bool> delete(int id) async {
    return await _supabase.delete('produits', 'id_produit', id);
  }
}
