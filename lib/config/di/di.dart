import 'package:get_it/get_it.dart';
import '../../core/services/supabase_service.dart';
import '../../shared/repositories/auth_repository.dart';
import '../../shared/repositories_impl/auth_repository_impl.dart';
import '../../shared/repositories/user_repository.dart';
import '../../shared/repositories_impl/user_repository_impl.dart';
import '../../shared/repositories/product_repository.dart';
import '../../shared/repositories_impl/product_repository_impl.dart';
import '../../shared/repositories/category_repository.dart';
import '../../shared/repositories_impl/category_repository_impl.dart';
import '../../shared/repositories/vendor_repository.dart';
import '../../shared/repositories_impl/vendor_repository_impl.dart';
import '../../shared/repositories/cart_repository.dart';
import '../../shared/repositories_impl/cart_repository_impl.dart';
import '../../shared/repositories/order_repository.dart';
import '../../shared/repositories_impl/order_repository_impl.dart';
import '../../shared/repositories/payment_repository.dart';
import '../../shared/repositories_impl/payment_repository_impl.dart';
import '../../shared/repositories/delivery_repository.dart';
import '../../shared/repositories_impl/delivery_repository_impl.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Services
  sl.registerLazySingleton<SupabaseService>(
    () => SupabaseService(),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<CategoryRepository>(
    () => CategoryRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<VendorRepository>(
    () => VendorRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<DeliveryRepository>(
    () => DeliveryRepositoryImpl(sl()),
  );

  // Blocs
  sl.registerFactory(() => AuthBloc(sl()));
}
