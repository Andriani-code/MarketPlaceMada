import '../../../../core/services/supabase_service.dart';
import '../models/order_model.dart';

class OrderRemoteDataSource {
  final SupabaseService _supabaseService;

  OrderRemoteDataSource(this._supabaseService);

  Future<List<OrderModel>> getOrders() async {
    final response = await _supabaseService.fetchAll('orders');
    return response.map((e) => OrderModel.fromJson(e)).toList();
  }
}
