import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:market_place_mada/config/di/di.dart';
import 'package:market_place_mada/shared/widgets/app_navigation.dart';
import '../bloc/home_bloc.dart';
import '../widgets/home_app_bar_widget.dart';
import '../widgets/home_search_bar_widget.dart';
import '../widgets/home_hero_banner_widget.dart';
import '../widgets/home_categories_widget.dart';
import '../widgets/home_popular_products_widget.dart';
import '../widgets/home_vendor_cta_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeBloc>()..add(LoadHomeData()),
      child: Scaffold(
        appBar: const HomeAppBarWidget(),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is HomeLoaded) {
              return ListView(
                children: [
                  const HomeSearchBarWidget(),
                  const SizedBox(height: 16),
                  HomeHeroBannerWidget(banners: state.banners),
                  const SizedBox(height: 24),
                  HomeCategoriesWidget(categories: state.categories),
                  const SizedBox(height: 24),
                  HomePopularProductsWidget(products: state.popularProducts),
                  const SizedBox(height: 16),
                  const HomeVendorCtaWidget(),
                  const SizedBox(height: 16),
                ],
              );
            } else if (state is HomeError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
        bottomNavigationBar: AppNavigation(
          currentIndex: 0,
          onTap: (index) {
            // Navigation logic based on index
            switch (index) {
              case 0: break; // Already here
              case 1: context.go('/categories'); break;
              case 2: context.go('/favorites'); break;
              case 3: context.go('/cart'); break;
              case 4: context.go('/profile'); break;
            }
          },
        ),
      ),
    );
  }
}
