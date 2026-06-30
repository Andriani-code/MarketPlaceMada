import 'package:go_router/go_router.dart';
import 'package:marketplacemada/features/cart/presentation/pages/cart_screen.dart';
import 'package:marketplacemada/features/home/presentation/pages/home_screen.dart';
import 'package:marketplacemada/features/profile/presentation/pages/profile_screen.dart';
import 'package:marketplacemada/features/favoris/presentation/pages/favorites_screen.dart';
import 'package:marketplacemada/features/categories/presentation/pages/categories_screen.dart';
import 'package:marketplacemada/features/category_detail/presentation/pages/category_detail_screen.dart';
import 'package:marketplacemada/features/notifications/presentation/pages/notification_screen.dart';

import 'package:marketplacemada/features/produits/presentation/pages/product_detail_page.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/auth/presentation/pages/login_page.dart';
import 'package:marketplacemada/features/auth/presentation/pages/sign_up_page.dart';
import 'package:marketplacemada/features/profile/presentation/pages/personal_info_screen.dart';
import 'package:marketplacemada/features/profile/presentation/pages/security_screen.dart';
import 'package:marketplacemada/features/orders/presentation/pages/orders_list_screen.dart';
import 'package:marketplacemada/features/orders/presentation/pages/order_detail_screen.dart';
import 'package:marketplacemada/features/checkout/presentation/pages/checkout_screen.dart';
import 'package:marketplacemada/features/produits/presentation/pages/search_screen.dart';
import 'package:marketplacemada/features/paiement/presentation/pages/paiement_flow_screen.dart';
import 'package:marketplacemada/features/paiement/presentation/pages/artisan_verification_screen.dart';
import 'package:marketplacemada/features/admin/presentation/pages/vendeur_validation_screen.dart';
import 'package:marketplacemada/features/admin/presentation/pages/admin_dashboard_screen.dart';
import 'package:marketplacemada/features/admin/presentation/pages/admin_users_screen.dart';
import 'package:marketplacemada/features/admin/presentation/pages/admin_categories_screen.dart';
import 'package:marketplacemada/features/admin/presentation/pages/admin_products_screen.dart';
import 'package:marketplacemada/features/admin/presentation/pages/admin_reviews_screen.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/avis/presentation/pages/avis_form_screen.dart';

// Vendeur Pages
import 'package:marketplacemada/features/vendeur/presentation/pages/vendeur_dashboard_screen.dart';
import 'package:marketplacemada/features/vendeur/presentation/pages/mes_produits_screen.dart';
import 'package:marketplacemada/features/vendeur/presentation/pages/produit_form_screen.dart';
import 'package:marketplacemada/features/vendeur/presentation/pages/commandes_vendeur_screen.dart';
import 'package:marketplacemada/features/vendeur/presentation/pages/commande_vendeur_detail_screen.dart';
import 'package:marketplacemada/features/vendeur/presentation/pages/vendeur_public_profile_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String homeScreen = '/home-screen';
  static const String loginScreen = '/login-screen';
  static const String signUpScreen = '/sign-up-screen';
  static const String cartScreen = '/cart-screen';
  static const String profileScreen = '/profile-screen';
  static const String favoritesScreen = '/favorites-screen';
  static const String categoriesScreen = '/categories-screen';
  static const String categoryDetailScreen = '/category-detail-screen';
  static const String notificationsScreen = '/notifications-screen';
  static const String personalInfoScreen = '/personal-info-screen';
  static const String securityScreen = '/security-screen';
  static const String ordersListScreen = '/orders-list-screen';
  static const String orderDetailScreen = '/order-detail-screen';
  static const String checkoutScreen = '/checkout-screen';
  static const String searchScreen = '/search-screen';
  static const String productDetailPage = '/product-detail-page';
  static const String paiementFlow = '/paiement-flow';
  static const String artisanVerification = '/artisan-verification';
  static const String vendeurValidation = '/vendeur-validation';
  static const String vendeur = '/vendeur';
  static const String vendeurPublicProfile = '/vendeur-public';
  static const String adminDashboard = '/admin';
  static const String adminUsers = '/admin/users';
  static const String adminCategories = '/admin/categories';
  static const String adminProducts = '/admin/products';
  static const String adminReviews = '/admin/reviews';
  static const String avisForm = '/avis-form';

  static final GoRouter router = GoRouter(
    initialLocation: initial,
    redirect: (context, state) {
      // Vérifier l'état d'authentification
      final authBloc = context.read<AuthBloc>();
      final authState = authBloc.state;
      final isAuth = authState is AuthAuthenticated;
      final path = state.matchedLocation;

      // Routes protégées : nécessitent une connexion
      const protectedRoutes = {
        AppRoutes.avisForm,
        AppRoutes.profileScreen,
        AppRoutes.ordersListScreen,
        AppRoutes.orderDetailScreen,
        AppRoutes.checkoutScreen,
        AppRoutes.personalInfoScreen,
        AppRoutes.securityScreen,
        AppRoutes.notificationsScreen,
        AppRoutes.artisanVerification,
        AppRoutes.vendeurValidation,
        AppRoutes.paiementFlow,
        AppRoutes.vendeur,
        '/vendeur/mes-produits',
        '/vendeur/produit-form',
        '/vendeur/commandes',
        '/vendeur/commande-detail',
      };

      // Routes admin : réservées au rôle ADMIN
      const adminRoutes = {
        AppRoutes.adminDashboard,
        AppRoutes.adminUsers,
        AppRoutes.adminCategories,
        AppRoutes.adminProducts,
        AppRoutes.adminReviews,
      };

      if (protectedRoutes.contains(path) && !isAuth) {
        return AppRoutes.loginScreen;
      }

      if (adminRoutes.contains(path)) {
        if (!isAuth) return AppRoutes.loginScreen;
        if (!authState.user.isAdmin) return AppRoutes.homeScreen;
      }

      return null; // pas de redirect
    },
    routes: [
      GoRoute(path: initial, builder: (context, state) => const HomeScreen()),
      GoRoute(path: homeScreen, builder: (context, state) => const HomeScreen()),
      GoRoute(path: loginScreen, builder: (context, state) => const LoginPage()),
      GoRoute(path: signUpScreen, builder: (context, state) => const SignUpPage()),
      GoRoute(path: cartScreen, builder: (context, state) => const CartScreen()),
      GoRoute(path: profileScreen, builder: (context, state) => const ProfileScreen()),
      GoRoute(path: favoritesScreen, builder: (context, state) => const FavoritesScreen()),
      GoRoute(path: categoriesScreen, builder: (context, state) => const CategoriesScreen()),
      GoRoute(
        path: categoryDetailScreen,
        builder: (context, state) => CategoryDetailScreen(
          categoryData: state.extra as Map<String, dynamic>?,
        ),
      ),
      GoRoute(path: notificationsScreen, builder: (context, state) => const NotificationScreen()),
      GoRoute(path: personalInfoScreen, builder: (context, state) => const PersonalInfoScreen()),
      GoRoute(path: securityScreen, builder: (context, state) => const SecurityScreen()),
      GoRoute(path: ordersListScreen, builder: (context, state) => const OrdersListScreen()),
      GoRoute(
        path: orderDetailScreen,
        builder: (context, state) {
          final extra = state.extra;
          if (extra is Map<String, dynamic>) {
            // Legacy support for old mock data navigation
            return OrderDetailScreen(
              commandeData: null,
            );
          }
          return OrderDetailScreen(
            commandeData: state.extra as CommandeEntity?,
          );
        },
      ),
      GoRoute(path: checkoutScreen, builder: (context, state) => const CheckoutScreen()),
      GoRoute(path: searchScreen, builder: (context, state) => const SearchScreen()),
      GoRoute(
        path: productDetailPage,
        builder: (context, state) => ProductDetailPage(
          product: state.extra as ProduitEntity,
        ),
      ),
      GoRoute(
        path: paiementFlow,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return PaiementFlowScreen(
            idCommande: (extra?['idCommande'] as int?) ?? 0,
            idPaiement: (extra?['idPaiement'] as int?) ?? 0,
            montant: (extra?['montant'] as double?) ?? 0,
            modePaiement: (extra?['modePaiement'] as String?) ?? 'MVOLA',
            idVendeur: (extra?['idVendeur'] as String?) ?? '',
          );
        },
      ),
      GoRoute(
        path: artisanVerification,
        builder: (context, state) => const ArtisanVerificationScreen(),
      ),
      GoRoute(
        path: vendeurValidation,
        builder: (context, state) => const VendeurValidationScreen(),
      ),
      GoRoute(
        path: vendeur,
        builder: (context, state) => const VendeurDashboardScreen(),
      ),
      GoRoute(
        path: '$vendeur/mes-produits',
        builder: (context, state) => const MesProduitsScreen(),
      ),
      GoRoute(
        path: '$vendeur/produit-form',
        builder: (context, state) => ProduitFormScreen(
          product: state.extra as ProduitEntity?,
        ),
      ),
      GoRoute(
        path: '$vendeur/commandes',
        builder: (context, state) => const CommandesVendeurScreen(),
      ),
      GoRoute(
        path: '$vendeur/commande-detail',
        builder: (context, state) => CommandeVendeurDetailScreen(
          order: state.extra as CommandeEntity,
        ),
      ),
      GoRoute(
        path: vendeurPublicProfile,
        builder: (context, state) {
          final idVendeur = state.uri.queryParameters['id'] ?? state.extra as String? ?? '';
          return VendeurPublicProfileScreen(idVendeur: idVendeur);
        },
      ),
      // Routes admin
      GoRoute(path: adminDashboard, builder: (context, state) => const AdminDashboardScreen()),
      GoRoute(path: adminUsers, builder: (context, state) => const AdminUsersScreen()),
      GoRoute(path: adminCategories, builder: (context, state) => const AdminCategoriesScreen()),
      GoRoute(path: adminProducts, builder: (context, state) => const AdminProductsScreen()),
      GoRoute(path: adminReviews, builder: (context, state) => const AdminReviewsScreen()),
      GoRoute(
        path: avisForm,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return AvisFormScreen(
            idProduit: extra['idProduit'] as int,
            nomProduit: extra['nomProduit'] as String,
          );
        },
      ),
    ],
  );
}
