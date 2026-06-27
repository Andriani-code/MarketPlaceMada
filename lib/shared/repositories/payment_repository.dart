import '../models/payment_model.dart';

abstract class PaymentRepository {
  Future<PaymentModel> getById(int id);

  Future<void> create(PaymentModel payment);

  Future<void> updateStatus(int id, String status);

  Future<bool> delete(int id);
}
