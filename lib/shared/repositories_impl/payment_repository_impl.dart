import '../../core/services/supabase_service.dart';
import '../models/payment_model.dart';
import '../repositories/payment_repository.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final SupabaseService _supabase;

  PaymentRepositoryImpl(this._supabase);

  @override
  Future<PaymentModel> getById(int id) async {
    final data = await _supabase.fetchById('paiements', 'id_paiement', id);
    return PaymentModel.fromJson(data);
  }

  @override
  Future<void> create(PaymentModel payment) async {
    await _supabase.insert('paiements', payment.toJson());
  }

  @override
  Future<void> updateStatus(int id, String status) async {
    await _supabase.update(
      'paiements',
      {'statut': status},
      'id_paiement',
      id,
    );
  }

  @override
  Future<bool> delete(int id) async {
    return await _supabase.delete('paiements', 'id_paiement', id);
  }
}
