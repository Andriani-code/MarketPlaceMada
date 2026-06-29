import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:marketplacemada/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:marketplacemada/features/auth/domain/repositories/auth_repository.dart';
import 'package:marketplacemada/features/auth/domain/usecases/login_usecase.dart';
import 'package:marketplacemada/features/auth/domain/usecases/signup_usecase.dart';
import 'package:marketplacemada/features/auth/domain/usecases/logout_usecase.dart';
import 'package:marketplacemada/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Supabase client
  final supabaseClient = supabase.Supabase.instance.client;
  sl.registerLazySingleton<supabase.SupabaseClient>(() => supabaseClient);

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(sl()),
  );

  // Repository implementations
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => SignupUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));

  // Blocs
  sl.registerFactory(
    () => AuthBloc(
      loginUseCase: sl(),
      signupUseCase: sl(),
      logoutUseCase: sl(),
      getCurrentUserUseCase: sl(),
    ),
  );
}
