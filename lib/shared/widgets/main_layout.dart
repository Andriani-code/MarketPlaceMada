import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'app_navigation.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).matchedLocation;
    if (location == '/') return 0;
    if (location == '/categories') return 1;
    if (location == '/favorites') return 2;
    if (location == '/cart') return 3;
    if (location == '/profile') return 4;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: AppNavigation(
        currentIndex: _calculateSelectedIndex(context),
        onTap: (index) {
          switch (index) {
            case 0: context.go('/'); break;
            case 1: context.go('/categories'); break;
            case 2: context.go('/favorites'); break;
            case 3: context.go('/cart'); break;
            case 4: context.go('/profile'); break;
          }
        },
        // cartCount could be fetched from a Bloc/Provider here
      ),
    );
  }
}
