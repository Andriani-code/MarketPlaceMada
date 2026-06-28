import 'package:flutter/material.dart';

import '../presentation/cart_screen/cart_screen.dart';
import '../presentation/home_screen/home_screen.dart';
import '../presentation/profile_screen/profile_screen.dart';
import '../presentation/favorites_screen/favorites_screen.dart';
import '../presentation/categories_screen/categories_screen.dart';
import '../presentation/category_detail_screen/category_detail_screen.dart';
import '../presentation/notifications_screen/notifications_screen.dart';
import '../presentation/personal_info_screen/personal_info_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String homeScreen = '/home-screen';
  static const String cartScreen = '/cart-screen';
  static const String profileScreen = '/profile-screen';
  static const String favoritesScreen = '/favorites-screen';
  static const String categoriesScreen = '/categories-screen';
  static const String categoryDetailScreen = '/category-detail-screen';
  static const String notificationsScreen = '/notifications-screen';
  static const String personalInfoScreen = '/personal-info-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const HomeScreen(),
    homeScreen: (context) => const HomeScreen(),
    cartScreen: (context) => const CartScreen(),
    profileScreen: (context) => const ProfileScreen(),
    favoritesScreen: (context) => const FavoritesScreen(),
    categoriesScreen: (context) => const CategoriesScreen(),
    categoryDetailScreen: (context) => const CategoryDetailScreen(),
    notificationsScreen: (context) => const NotificationsScreen(),
    personalInfoScreen: (context) => const PersonalInfoScreen(),
  };
}
