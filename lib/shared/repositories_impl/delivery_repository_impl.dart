import '../../core/services/supabase_service.dart';
import '../models/delivery_model.dart';
import '../repositories/delivery_repository.dart';

class DeliveryRepositoryImpl implements DeliveryRepository {
  final SupabaseService _supabase;

  DeliveryRepositoryImpl(this._supabase);

  @override
  Future<DeliveryModel> getById(int id) async {
    final data = await _supabase.fetchById('livraisons', 'id_livraison', id);
    return DeliveryModel.fromJson(data);
  }

  @override
  Future<void> create(DeliveryModel delivery) async {
    await _supabase.insert('livraisons', delivery.toJson());
  }

  @override
  Future<void> update(DeliveryModel delivery) async {
    await _supabase.update(
      'livraisons',
      delivery.toJson(),
      'id_livraison',
      delivery.id,
    );
  }

  @override
  Future<bool> delete(int id) async {
    return await _supabase.delete('livraisons', 'id_livraison', id);
  }
}
