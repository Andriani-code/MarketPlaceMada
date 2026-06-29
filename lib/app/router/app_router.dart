import 'package:go_router/go_router.dart';
import 'package:marketplacemada/features/cart/presentation/pages/cart_screen.dart';
import 'package:marketplacemada/features/home/presentation/pages/home_screen.dart';
import 'package:marketplacemada/features/profile/presentation/pages/profile_screen.dart';
import 'package:marketplacemada/features/favorites/presentation/pages/favorites_screen.dart';
import 'package:marketplacemada/features/categories/presentation/pages/categories_screen.dart';
import 'package:marketplacemada/features/category_detail/presentation/pages/category_detail_screen.dart';
import 'package:marketplacemada/features/notifications/presentation/pages/notifications_screen.dart';

import 'package:marketplacemada/features/auth/presentation/pages/login_page.dart';
import 'package:marketplacemada/features/auth/presentation/pages/sign_up_page.dart';
import 'package:marketplacemada/features/profile/presentation/pages/personal_info_screen.dart';
import 'package:marketplacemada/features/profile/presentation/pages/security_screen.dart';
import 'package:marketplacemada/features/orders/presentation/pages/orders_list_screen.dart';
import 'package:marketplacemada/features/orders/presentation/pages/order_detail_screen.dart';
import 'package:marketplacemada/features/checkout/presentation/pages/checkout_screen.dart';
import 'package:marketplacemada/features/produits/presentation/pages/search_screen.dart';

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

  static final GoRouter router = GoRouter(
    initialLocation: initial,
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
      GoRoute(path: notificationsScreen, builder: (context, state) => const NotificationsScreen()),
      GoRoute(path: personalInfoScreen, builder: (context, state) => const PersonalInfoScreen()),
      GoRoute(path: securityScreen, builder: (context, state) => const SecurityScreen()),
      GoRoute(path: ordersListScreen, builder: (context, state) => const OrdersListScreen()),
      GoRoute(
        path: orderDetailScreen,
        builder: (context, state) => OrderDetailScreen(
          orderData: state.extra as Map<String, dynamic>?,
        ),
      ),
      GoRoute(path: checkoutScreen, builder: (context, state) => const CheckoutScreen()),
      GoRoute(path: searchScreen, builder: (context, state) => const SearchScreen()),
    ],
  );
}
