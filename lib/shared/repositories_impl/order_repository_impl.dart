import '../../core/services/supabase_service.dart';
import '../models/order_model.dart';
import '../repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final SupabaseService _supabase;

  OrderRepositoryImpl(this._supabase);

  @override
  Future<List<OrderModel>> getByUserId(String userId) async {
    final data = await _supabase.fetchAll('commandes');
    return data
        .where((json) => json['id_client'] == userId)
        .map((json) => OrderModel.fromJson(json))
        .toList();
  }

  @override
  Future<OrderModel> getById(int id) async {
    final data = await _supabase.fetchById('commandes', 'id_commande', id);
    return OrderModel.fromJson(data);
  }

  @override
  Future<void> create(OrderModel order) async {
    await _supabase.insert('commandes', order.toJson());
  }

  @override
  Future<void> updateStatus(int id, String status) async {
    await _supabase.update(
      'commandes',
      {'statut_commande': status},
      'id_commande',
      id,
    );
  }

  @override
  Future<bool> delete(int id) async {
    return await _supabase.delete('commandes', 'id_commande', id);
  }
}
