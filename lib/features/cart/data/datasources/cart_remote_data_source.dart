import '../../../core/services/supabase_service.dart';
import '../models/cart_item_model.dart';

class CartRemoteDataSource {
  final SupabaseService _supabaseService;

  CartRemoteDataSource(this._supabaseService);

  Future<List<CartItemModel>> getCartItems() async {
    // In a real scenario, fetch from a 'cart' table in Supabase
    return [];
  }
}
