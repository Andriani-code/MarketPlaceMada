import '../datasources/order_remote_data_source.dart';
import '../../domain/entities/order.dart';

class OrderRepository {
  final OrderRemoteDataSource _remoteDataSource;

  OrderRepository(this._remoteDataSource);

  Future<List<Order>> getUserOrders() async {
    final models = await _remoteDataSource.getOrders();
    return models.map((m) => Order(
      id: m.id,
      total: m.total,
      status: m.status,
      createdAt: m.createdAt,
    )).toList();
  }
}
