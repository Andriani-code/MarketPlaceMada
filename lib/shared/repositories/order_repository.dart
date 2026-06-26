import '../models/order_model.dart';

abstract class OrderRepository {
  Future<List<OrderModel>> getByUserId(String userId);

  Future<OrderModel> getById(int id);

  Future<void> create(OrderModel order);

  Future<void> updateStatus(int id, String status);

  Future<bool> delete(int id);
}
