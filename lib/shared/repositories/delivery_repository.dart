import '../models/delivery_model.dart';

abstract class DeliveryRepository {
  Future<DeliveryModel> getById(int id);

  Future<void> create(DeliveryModel delivery);

  Future<void> update(DeliveryModel delivery);

  Future<bool> delete(int id);
}
