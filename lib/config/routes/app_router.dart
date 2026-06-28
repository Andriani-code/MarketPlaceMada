import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_place_mada/features/splash/presentation/pages/splash_page.dart';
import 'package:market_place_mada/features/home/presentation/screens/home_screen.dart';
import 'package:market_place_mada/features/auth/presentation/pages/login_page.dart';
import 'package:market_place_mada/features/auth/presentation/pages/signup_page.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_state.dart';
import 'package:market_place_mada/features/cart/presentation/pages/cart_screen.dart';
import 'package:market_place_mada/features/favorites/presentation/pages/favorites_screen.dart';
import 'package:market_place_mada/features/profile/presentation/pages/profile_screen.dart';
import 'package:market_place_mada/features/categories/presentation/pages/categories_screen.dart';
import 'package:market_place_mada/shared/widgets/main_layout.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final authState = context.read<AuthBloc>().state;
      final bool isAuthenticated = authState.status == AuthStatus.authenticated;
      
      final bool isLoggingIn = state.matchedLocation == '/login';
      final bool isSigningUp = state.matchedLocation == '/signup';

      if (isAuthenticated && (isLoggingIn || isSigningUp)) {
        return '/';
      }
      
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupPage(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainLayout(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/categories',
            builder: (context, state) => const CategoriesScreen(),
          ),
          GoRoute(
            path: '/favorites',
            builder: (context, state) => const FavoritesScreen(),
          ),
          GoRoute(
            path: '/cart',
            builder: (context, state) => const CartScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],

  );
}
