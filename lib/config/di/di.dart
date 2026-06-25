import 'package:get_it/get_it.dart';
import '../../core/services/supabase_service.dart';

final sl = GetIt.instance;

Future<void> init() async{
  sl.registerLazySingleton<SupabaseService>(
      () => SupabaseService(),
  );
}