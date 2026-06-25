import '../../core/services/supabase_service.dart';
import '../models/vendor_model.dart';
import '../repositories/vendor_repository.dart';

class VendorRepositoryImpl implements VendorRepository {
  final SupabaseService _supabase;

  VendorRepositoryImpl(this._supabase);

  @override
  Future<List<VendorModel>> getAll() async {
    final data = await _supabase.fetchAll('vendeurs');
    return data.map((json) => VendorModel.fromJson(json)).toList();
  }

  @override
  Future<VendorModel> getById(String id) async {
    final data = await _supabase.fetchById('vendeurs', 'id', id);
    return VendorModel.fromJson(data);
  }

  @override
  Future<void> create(VendorModel vendor) async {
    await _supabase.insert('vendeurs', vendor.toJson());
  }

  @override
  Future<void> update(VendorModel vendor) async {
    await _supabase.update(
      'vendeurs',
      vendor.toJson(),
      'id',
      vendor.id,
    );
  }

  @override
  Future<bool> delete(String id) async {
    return await _supabase.delete('vendeurs', 'id', id);
  }
}
