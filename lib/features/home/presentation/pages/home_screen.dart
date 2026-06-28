import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import '../widgets/home_app_bar_widget.dart';
import '../widgets/home_categories_widget.dart';
import '../widgets/home_hero_banner_widget.dart';
import '../widgets/home_popular_products_widget.dart';
import '../widgets/home_search_bar_widget.dart';
import '../widgets/home_vendor_cta_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // TODO: Replace with Riverpod/Bloc for production
  int _currentNavIndex = 0;
  final int _cartCount = 2;

  void _onNavTap(int index) {
    if (index == 1) {
      Navigator.pushNamed(context, AppRoutes.categoriesScreen);
    } else if (index == 2) {
      Navigator.pushNamed(context, AppRoutes.favoritesScreen);
    } else if (index == 3) {
      Navigator.pushNamed(context, AppRoutes.cartScreen);
    } else if (index == 4) {
      Navigator.pushNamed(context, AppRoutes.profileScreen);
    } else {
      setState(() => _currentNavIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            HomeAppBarWidget(cartCount: _cartCount),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: HomeSearchBarWidget(),
                    ),
                    const SizedBox(height: 16),
                    const HomeHeroBannerWidget(),
                    const SizedBox(height: 20),
                    const HomeCategoriesWidget(),
                    const SizedBox(height: 20),
                    HomePopularProductsWidget(onProductTap: () {}),
                    const SizedBox(height: 20),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: HomeVendorCtaWidget(),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppNavigation(
        currentIndex: _currentNavIndex,
        onTap: _onNavTap,
        cartCount: _cartCount,
      ),
    );
  }
}
