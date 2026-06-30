import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/core/di/injection_container.dart';

class UpdateStockUseCase {
  Future<void> call(int idProduit, int nouveauStock) async {
    final client = sl<supabase.SupabaseClient>();
    await client.from('produits').update({'stock': nouveauStock}).eq('id_produit', idProduit);
  }
}
