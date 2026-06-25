import '../../core/services/supabase_service.dart';
import '../models/cart_model.dart';
import '../repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final SupabaseService _supabase;

  CartRepositoryImpl(this._supabase);

  @override
  Future<List<CartModel>> getByUserId(String userId) async {
    final data = await _supabase.fetchAll('panier');
    return data
        .where((json) => json['id_client'] == userId)
        .map((json) => CartModel.fromJson(json))
        .toList();
  }

  @override
  Future<void> addToCart(CartModel item) async {
    await _supabase.insert('panier', item.toJson());
  }

  @override
  Future<void> updateQuantity(int itemId, int quantity) async {
    await _supabase.update(
      'panier',
      {'quantite': quantity},
      'id_panier',
      itemId,
    );
  }

  @override
  Future<bool> removeFromCart(int itemId) async {
    return await _supabase.delete('panier', 'id_panier', itemId);
  }

  @override
  Future<void> clearCart(String userId) async {
    // This requires a custom delete where id_client = userId
    // Since SupabaseService.delete only supports single column eq, 
    // I'll implement this in a way that is compatible or assume 
    // we'll update SupabaseService later.
    final items = await getByUserId(userId);
    for (var item in items) {
      await removeFromCart(item.id);
    }
  }
}
