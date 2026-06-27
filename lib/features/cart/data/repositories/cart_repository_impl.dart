import '../datasources/cart_remote_data_source.dart';
import '../../domain/entities/cart_item.dart';

class CartRepository {
  final CartRemoteDataSource _remoteDataSource;

  CartRepository(this._remoteDataSource);

  Future<List<CartItem>> getCartItems(String userId) async {
    return await _remoteDataSource.getCartItems(userId);
  }
}
