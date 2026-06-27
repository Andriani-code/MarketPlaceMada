import '../models/vendor_model.dart';

abstract class VendorRepository {
  Future<List<VendorModel>> getAll();

  Future<VendorModel> getById(String id);

  Future<void> create(VendorModel vendor);

  Future<void> update(VendorModel vendor);

  Future<bool> delete(String id);
}
