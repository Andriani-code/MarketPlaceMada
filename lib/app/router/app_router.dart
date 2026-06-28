import 'package:flutter/material.dart';

import 'package:marketplacemada/features/cart/presentation/pages/cart_screen.dart';
import 'package:marketplacemada/features/home/presentation/pages/home_screen.dart';
import 'package:marketplacemada/features/profile/presentation/pages/profile_screen.dart';
import 'package:marketplacemada/features/favorites/presentation/pages/favorites_screen.dart';
import 'package:marketplacemada/features/categories/presentation/pages/categories_screen.dart';
import 'package:marketplacemada/features/category_detail/presentation/pages/category_detail_screen.dart';
import 'package:marketplacemada/features/notifications/presentation/pages/notifications_screen.dart';

import 'package:marketplacemada/features/auth/presentation/pages/login_page.dart';
import 'package:marketplacemada/features/auth/presentation/pages/sign_up_page.dart';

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

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const HomeScreen(),
    homeScreen: (context) => const HomeScreen(),
    loginScreen: (context) => const LoginPage(),
    signUpScreen: (context) => const SignUpPage(),
    cartScreen: (context) => const CartScreen(),
    profileScreen: (context) => const ProfileScreen(),
    favoritesScreen: (context) => const FavoritesScreen(),
    categoriesScreen: (context) => const CategoriesScreen(),
    categoryDetailScreen: (context) => const CategoryDetailScreen(),
    notificationsScreen: (context) => const NotificationsScreen(),
  };
}
