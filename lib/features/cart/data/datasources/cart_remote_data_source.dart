import '../../../../core/services/supabase_service.dart';
import '../models/cart_item_model.dart';

class CartRemoteDataSource {
  final SupabaseService _supabaseService;

  CartRemoteDataSource(this._supabaseService);

  Future<List<CartItemModel>> getCartItems(String userId) async {
    final response = await _supabaseService.fetchAll('panier'); // Check table name in migrations
    // Need to filter by user: .eq('id_client', userId)
    return response.map((e) => CartItemModel.fromJson(e)).toList();
  }
}
