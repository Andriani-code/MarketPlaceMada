import '../models/cart_model.dart';

abstract class CartRepository {
  Future<List<CartModel>> getByUserId(String userId);

  Future<void> addToCart(CartModel item);

  Future<void> updateQuantity(int itemId, int quantity);

  Future<bool> removeFromCart(int itemId);

  Future<void> clearCart(String userId);
}
