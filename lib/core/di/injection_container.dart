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

// Favoris
import 'package:marketplacemada/features/favoris/data/datasources/favori_remote_datasource.dart';
import 'package:marketplacemada/features/favoris/data/repositories/favori_repository_impl.dart';
import 'package:marketplacemada/features/favoris/domain/repositories/favori_repository.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/get_favoris_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/toggle_favori_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/check_favori_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/get_favoris_vendeurs_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/toggle_favori_vendeur_usecase.dart';
import 'package:marketplacemada/features/favoris/domain/usecases/check_favori_vendeur_usecase.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_bloc.dart';

// Panier
import 'package:marketplacemada/features/panier/data/datasources/panier_remote_datasource.dart';
import 'package:marketplacemada/features/panier/data/repositories/panier_repository_impl.dart';
import 'package:marketplacemada/features/panier/domain/repositories/panier_repository.dart';
import 'package:marketplacemada/features/panier/domain/usecases/get_panier_usecase.dart';
import 'package:marketplacemada/features/panier/domain/usecases/add_panier_usecase.dart';
import 'package:marketplacemada/features/panier/domain/usecases/remove_panier_usecase.dart';
import 'package:marketplacemada/features/panier/domain/usecases/update_quantite_usecase.dart';
import 'package:marketplacemada/features/panier/domain/usecases/clear_panier_usecase.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_bloc.dart';

// Produits
import 'package:marketplacemada/features/produits/data/datasources/produit_remote_datasource.dart';
import 'package:marketplacemada/features/produits/data/repositories/produit_repository_impl.dart';
import 'package:marketplacemada/features/produits/domain/repositories/produit_repository.dart';
import 'package:marketplacemada/features/produits/domain/usecases/get_produits_populaires_usecase.dart';
import 'package:marketplacemada/features/produits/domain/usecases/get_produits_by_categorie_usecase.dart';
import 'package:marketplacemada/features/produits/domain/usecases/search_produits_usecase.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_bloc.dart';

// Categories
import 'package:marketplacemada/features/categories/data/datasources/categorie_remote_datasource.dart';
import 'package:marketplacemada/features/categories/data/repositories/categorie_repository_impl.dart';
import 'package:marketplacemada/features/categories/domain/repositories/categorie_repository.dart';
import 'package:marketplacemada/features/categories/domain/usecases/get_categories_usecase.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Supabase client
  final supabaseClient = supabase.Supabase.instance.client;
  sl.registerLazySingleton<supabase.SupabaseClient>(() => supabaseClient);

  // ==========================================
  // Auth
  // ==========================================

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

  // ==========================================
  // Favoris
  // ==========================================

  // Data sources
  sl.registerLazySingleton<FavoriRemoteDataSource>(
    () => FavoriRemoteDataSource(sl()),
  );

  // Repository implementations
  sl.registerLazySingleton<FavoriRepository>(
    () => FavoriRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetFavorisUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavoriUseCase(sl()));
  sl.registerLazySingleton(() => CheckFavoriUseCase(sl()));
  sl.registerLazySingleton(() => GetFavorisVendeursUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavoriVendeurUseCase(sl()));
  sl.registerLazySingleton(() => CheckFavoriVendeurUseCase(sl()));

  // Blocs
  sl.registerFactory(
    () => FavoriBloc(
      getFavorisUseCase: sl(),
      toggleFavoriUseCase: sl(),
      checkFavoriUseCase: sl(),
      getFavorisVendeursUseCase: sl(),
      toggleFavoriVendeurUseCase: sl(),
      checkFavoriVendeurUseCase: sl(),
    ),
  );

  // ==========================================
  // Panier
  // ==========================================

  // Data sources
  sl.registerLazySingleton<PanierRemoteDataSource>(
    () => PanierRemoteDataSource(sl()),
  );

  // Repository implementations
  sl.registerLazySingleton<PanierRepository>(
    () => PanierRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetPanierUseCase(sl()));
  sl.registerLazySingleton(() => AddPanierUseCase(sl()));
  sl.registerLazySingleton(() => RemovePanierUseCase(sl()));
  sl.registerLazySingleton(() => UpdateQuantiteUseCase(sl()));
  sl.registerLazySingleton(() => ClearPanierUseCase(sl()));

  // Blocs
  sl.registerFactory(
    () => PanierBloc(
      getPanierUseCase: sl(),
      addPanierUseCase: sl(),
      removePanierUseCase: sl(),
      updateQuantiteUseCase: sl(),
      clearPanierUseCase: sl(),
    ),
  );

  // ==========================================
  // Produits
  // ==========================================

  // Data sources
  sl.registerLazySingleton<ProduitRemoteDataSource>(
    () => ProduitRemoteDataSource(sl()),
  );

  // Repository implementations
  sl.registerLazySingleton<ProduitRepository>(
    () => ProduitRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetProduitsPopulairesUseCase(sl()));
  sl.registerLazySingleton(() => GetProduitsByCategorieUseCase(sl()));
  sl.registerLazySingleton(() => SearchProduitsUseCase(sl()));

  // Blocs
  sl.registerFactory(
    () => ProduitBloc(
      getProduitsPopulairesUseCase: sl(),
      getProduitsByCategorieUseCase: sl(),
      searchProduitsUseCase: sl(),
    ),
  );

  // ==========================================
  // Categories
  // ==========================================

  sl.registerLazySingleton<CategorieRemoteDataSource>(
    () => CategorieRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<CategorieRepository>(
    () => CategorieRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetCategoriesUseCase(sl()));
  sl.registerFactory(() => CategorieBloc(getCategoriesUseCase: sl()));
}
