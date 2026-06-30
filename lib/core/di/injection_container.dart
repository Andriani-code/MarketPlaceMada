import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:marketplacemada/core/services/storage_service.dart';
import 'package:marketplacemada/core/services/image_picker_service.dart';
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
import 'package:marketplacemada/features/produits/domain/usecases/get_produit_by_id_usecase.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_bloc.dart';

// Categories
import 'package:marketplacemada/features/categories/data/datasources/categorie_remote_datasource.dart';
import 'package:marketplacemada/features/categories/data/repositories/categorie_repository_impl.dart';
import 'package:marketplacemada/features/categories/domain/repositories/categorie_repository.dart';
import 'package:marketplacemada/features/categories/domain/usecases/get_categories_usecase.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_bloc.dart';

// Commande (Order)
import 'package:marketplacemada/features/orders/data/datasources/commande_remote_datasource.dart';
import 'package:marketplacemada/features/orders/data/repositories/commande_repository_impl.dart';
import 'package:marketplacemada/features/orders/domain/repositories/commande_repository.dart';
import 'package:marketplacemada/features/orders/domain/usecases/create_commande_usecase.dart';
import 'package:marketplacemada/features/orders/domain/usecases/get_commandes_client_usecase.dart';
import 'package:marketplacemada/features/orders/domain/usecases/update_statut_commande_usecase.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_bloc.dart';

// Paiement
import 'package:marketplacemada/features/paiement/data/datasources/paiement_remote_datasource.dart';
import 'package:marketplacemada/features/paiement/data/repositories/paiement_repository_impl.dart';
import 'package:marketplacemada/features/paiement/domain/repositories/paiement_repository.dart';
import 'package:marketplacemada/features/paiement/domain/usecases/create_paiement_usecase.dart';
import 'package:marketplacemada/features/paiement/domain/usecases/enregistrer_preuve_usecase.dart';
import 'package:marketplacemada/features/paiement/domain/usecases/get_paiements_en_attente_usecase.dart';
import 'package:marketplacemada/features/paiement/domain/usecases/update_statut_paiement_usecase.dart';
import 'package:marketplacemada/features/paiement/domain/usecases/get_compte_mobile_money_usecase.dart';
import 'package:marketplacemada/features/paiement/presentation/bloc/paiement_bloc.dart';

// Admin (Validation vendeurs)
import 'package:marketplacemada/features/admin/data/datasources/vendeur_admin_datasource.dart';
import 'package:marketplacemada/features/admin/data/repositories/vendeur_admin_repository_impl.dart';
import 'package:marketplacemada/features/admin/domain/repositories/vendeur_admin_repository.dart';
import 'package:marketplacemada/features/admin/domain/usecases/get_vendeurs_en_attente_usecase.dart';
import 'package:marketplacemada/features/admin/domain/usecases/update_statut_vendeur_usecase.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/vendeur_admin_bloc.dart';
import 'package:marketplacemada/features/admin/data/datasources/admin_remote_datasource.dart';
import 'package:marketplacemada/features/admin/data/repositories/admin_repository_impl.dart';
import 'package:marketplacemada/features/admin/domain/repositories/admin_repository.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_bloc.dart';

// Adresse (Profile)
import 'package:marketplacemada/features/profile/data/datasources/adresse_remote_datasource.dart';
import 'package:marketplacemada/features/profile/data/repositories/adresse_repository_impl.dart';
import 'package:marketplacemada/features/profile/domain/repositories/adresse_repository.dart';
import 'package:marketplacemada/features/profile/domain/usecases/get_adresses_usecase.dart';
import 'package:marketplacemada/features/profile/presentation/bloc/adresse_bloc.dart';

// Avis (Reviews)
import 'package:marketplacemada/features/avis/data/datasources/avis_remote_datasource.dart';
import 'package:marketplacemada/features/avis/data/repositories/avis_repository_impl.dart';
import 'package:marketplacemada/features/avis/domain/repositories/avis_repository.dart';
import 'package:marketplacemada/features/avis/domain/usecases/add_avis_usecase.dart';
import 'package:marketplacemada/features/avis/domain/usecases/get_avis_by_produit_usecase.dart';
import 'package:marketplacemada/features/avis/domain/usecases/has_client_reviewed_usecase.dart';
import 'package:marketplacemada/features/avis/presentation/bloc/avis_bloc.dart';

// Notifications
import 'package:marketplacemada/features/notifications/data/datasources/notification_remote_datasource.dart';
import 'package:marketplacemada/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:marketplacemada/features/notifications/domain/repositories/notification_repository.dart';
import 'package:marketplacemada/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:marketplacemada/features/notifications/domain/usecases/mark_as_read_usecase.dart';
import 'package:marketplacemada/features/notifications/domain/usecases/get_unread_count_usecase.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_bloc.dart';

// Vendeur
import 'package:marketplacemada/features/vendeur/data/datasources/vendeur_remote_datasource.dart';
import 'package:marketplacemada/features/vendeur/data/repositories/vendeur_repository_impl.dart';
import 'package:marketplacemada/features/vendeur/domain/repositories/vendeur_repository.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_mes_produits_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/create_produit_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_produit_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/delete_produit_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_stock_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_commandes_vendeur_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_detail_commande_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_statut_commande_vendeur_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_livraison_commande_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/update_statut_livraison_usecase.dart';
import 'package:marketplacemada/features/vendeur/domain/usecases/get_ventes_stats_usecase.dart';
import 'package:marketplacemada/features/vendeur/presentation/bloc/vendeur_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Supabase client
  final supabaseClient = supabase.Supabase.instance.client;
  sl.registerLazySingleton<supabase.SupabaseClient>(() => supabaseClient);

  // ==========================================
  // Services (Image Picker, Storage)
  // ==========================================

  sl.registerLazySingleton<ImagePickerService>(() => ImagePickerService());
  sl.registerLazySingleton<StorageService>(() => StorageService(supabaseClient));

  // ==========================================
  // Auth
  // ==========================================

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => SignupUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));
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

  sl.registerLazySingleton<FavoriRemoteDataSource>(
    () => FavoriRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<FavoriRepository>(
    () => FavoriRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetFavorisUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavoriUseCase(sl()));
  sl.registerLazySingleton(() => CheckFavoriUseCase(sl()));
  sl.registerLazySingleton(() => GetFavorisVendeursUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavoriVendeurUseCase(sl()));
  sl.registerLazySingleton(() => CheckFavoriVendeurUseCase(sl()));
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

  sl.registerLazySingleton<PanierRemoteDataSource>(
    () => PanierRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<PanierRepository>(
    () => PanierRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetPanierUseCase(sl()));
  sl.registerLazySingleton(() => AddPanierUseCase(sl()));
  sl.registerLazySingleton(() => RemovePanierUseCase(sl()));
  sl.registerLazySingleton(() => UpdateQuantiteUseCase(sl()));
  sl.registerLazySingleton(() => ClearPanierUseCase(sl()));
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

  sl.registerLazySingleton<ProduitRemoteDataSource>(
    () => ProduitRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<ProduitRepository>(
    () => ProduitRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetProduitsPopulairesUseCase(sl()));
  sl.registerLazySingleton(() => GetProduitsByCategorieUseCase(sl()));
  sl.registerLazySingleton(() => SearchProduitsUseCase(sl()));
  sl.registerLazySingleton(() => GetProduitByIdUseCase(sl()));
  sl.registerFactory(
    () => ProduitBloc(
      getProduitsPopulairesUseCase: sl(),
      getProduitsByCategorieUseCase: sl(),
      searchProduitsUseCase: sl(),
      getProduitByIdUseCase: sl(),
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

  // ==========================================
  // Commande (Order)
  // ==========================================

  sl.registerLazySingleton<CommandeRemoteDataSource>(
    () => CommandeRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<CommandeRepository>(
    () => CommandeRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => CreateCommandeUseCase(sl()));
  sl.registerLazySingleton(() => GetCommandesClientUseCase(sl()));
  sl.registerLazySingleton(() => UpdateStatutCommandeUseCase(sl()));
  sl.registerFactory(
    () => CommandeBloc(
      createCommandeUseCase: sl(),
      getCommandesClientUseCase: sl(),
      updateStatutCommandeUseCase: sl(),
    ),
  );

  // ==========================================
  // Paiement
  // ==========================================

  sl.registerLazySingleton<PaiementRemoteDataSource>(
    () => PaiementRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<PaiementRepository>(
    () => PaiementRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => CreatePaiementUseCase(sl()));
  sl.registerLazySingleton(() => EnregistrerPreuveUseCase(sl()));
  sl.registerLazySingleton(() => GetPaiementsEnAttenteUseCase(sl()));
  sl.registerLazySingleton(() => UpdateStatutPaiementUseCase(sl()));
  sl.registerLazySingleton(() => GetCompteMobileMoneyUseCase(sl()));
  sl.registerFactory(
    () => PaiementBloc(
      createPaiementUseCase: sl(),
      enregistrerPreuveUseCase: sl(),
      getPaiementsEnAttenteUseCase: sl(),
      updateStatutPaiementUseCase: sl(),
      getCompteMobileMoneyUseCase: sl(),
    ),
  );

  // ==========================================
  // Admin (Validation vendeurs)
  // ==========================================

  sl.registerLazySingleton<VendeurAdminRemoteDataSource>(
    () => VendeurAdminRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<VendeurAdminRepository>(
    () => VendeurAdminRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetVendeursEnAttenteUseCase(sl()));
  sl.registerLazySingleton(() => UpdateStatutVendeurUseCase(sl()));
  sl.registerFactory(
    () => VendeurAdminBloc(
      getVendeursEnAttenteUseCase: sl(),
      updateStatutVendeurUseCase: sl(),
    ),
  );

  // ==========================================
  // Admin (Admin général)
  // ==========================================

  sl.registerLazySingleton<AdminRemoteDataSource>(
    () => AdminRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<AdminRepository>(
    () => AdminRepositoryImpl(sl()),
  );
  sl.registerFactory(
    () => AdminBloc(adminRepository: sl()),
  );

  // ==========================================
  // Adresse (Profile)
  // ==========================================

  sl.registerLazySingleton<AdresseRemoteDataSource>(
    () => AdresseRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<AdresseRepository>(
    () => AdresseRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetAdressesUseCase(sl()));
  sl.registerFactory(
    () => AdresseBloc(
      getAdressesUseCase: sl(),
    ),
  );

  // ==========================================
  // Notifications
  // ==========================================

  sl.registerLazySingleton<NotificationRemoteDataSource>(
    () => NotificationRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetNotificationsUseCase(sl()));
  sl.registerLazySingleton(() => MarkAsReadUseCase(sl()));
  sl.registerLazySingleton(() => GetUnreadCountUseCase(sl()));
  sl.registerFactory(
    () => NotificationBloc(
      getNotificationsUseCase: sl(),
      markAsReadUseCase: sl(),
      getUnreadCountUseCase: sl(),
    ),
  );

  // ==========================================
  // Avis (Reviews)
  // ==========================================

  sl.registerLazySingleton<AvisRemoteDataSource>(
    () => AvisRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<AvisRepository>(
    () => AvisRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => AddAvisUseCase(sl()));
  sl.registerLazySingleton(() => GetAvisByProduitUseCase(sl()));
  sl.registerLazySingleton(() => HasClientReviewedUseCase(sl()));
  sl.registerFactory(
    () => AvisBloc(
      getAvisByProduitUseCase: sl(),
      addAvisUseCase: sl(),
      hasClientReviewedUseCase: sl(),
    ),
  );

  // ==========================================
  // Vendeur
  // ==========================================

  sl.registerLazySingleton<VendeurRemoteDataSource>(
    () => VendeurRemoteDataSource(sl()),
  );
  sl.registerLazySingleton<VendeurRepository>(
    () => VendeurRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => GetMesProduitsUseCase(sl()));
  sl.registerLazySingleton(() => CreateProduitUseCase(sl()));
  sl.registerLazySingleton(() => UpdateProduitUseCase(sl()));
  sl.registerLazySingleton(() => DeleteProduitUseCase(sl()));
  sl.registerLazySingleton(() => UpdateStockUseCase());
  sl.registerLazySingleton(() => GetCommandesVendeurUseCase(sl()));
  sl.registerLazySingleton(() => GetDetailCommandeUseCase(sl()));
  sl.registerLazySingleton(() => UpdateStatutCommandeVendeurUseCase(sl()));
  sl.registerLazySingleton(() => GetLivraisonCommandeUseCase(sl()));
  sl.registerLazySingleton(() => UpdateStatutLivraisonUseCase(sl()));
  sl.registerLazySingleton(() => GetVentesStatsUseCase(sl()));
  sl.registerFactory(
    () => VendeurBloc(
      getMesProduitsUseCase: sl(),
      createProduitUseCase: sl(),
      updateProduitUseCase: sl(),
      deleteProduitUseCase: sl(),
      updateStockUseCase: sl(),
      getCommandesVendeurUseCase: sl(),
      getDetailCommandeUseCase: sl(),
      updateStatutCommandeVendeurUseCase: sl(),
      getLivraisonCommandeUseCase: sl(),
      updateStatutLivraisonUseCase: sl(),
      getVentesStatsUseCase: sl(),
    ),
  );
}
