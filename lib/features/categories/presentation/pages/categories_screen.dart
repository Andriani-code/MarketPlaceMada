import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_place_mada/config/di/di.dart';
import 'package:market_place_mada/shared/widgets/app_navigation.dart';
import '../bloc/categories_bloc.dart';
import '../bloc/categories_event.dart';
import '../bloc/categories_state.dart';
import '../widgets/category_tile.dart';

// Using absolute imports based on the project root
import 'package:market_place_mada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:market_place_mada/features/auth/presentation/bloc/auth_state.dart';
import 'package:market_place_mada/features/auth/presentation/widgets/auth_modal.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CategoriesBloc>()..add(LoadCategories()),
      child: const CategoriesView(),
    );
  }
}

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = BlocProvider.of<AuthBloc>(context);
    final authStatus = authBloc.state.status;

    void onNavTap(int index) {
      if (index == 0) {
        // Navigate to Home
      } else if (index == 4 || index == 3) {
        if (authStatus == AuthStatus.authenticated) {
          // Navigate to Profile or Cart
        } else {
          showAuthModal(context);
        }
      }
    }

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CategoriesBloc, CategoriesState>(
          builder: (context, state) {
            if (state is CategoriesLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CategoriesLoaded) {
              return Column(
                children: [
                  _buildAppBar(context),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          _buildFeaturedSection(context, state.featuredCategories),
                          _buildAllCategoriesSection(context, state.categories),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            } else if (state is CategoriesError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
      bottomNavigationBar: AppNavigation(
        currentIndex: 1,
        onTap: onNavTap,
        cartCount: 0,
      ),
    );
  }
  
  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: const Row(
        children: [
          Text('Catégories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildFeaturedSection(BuildContext context, List categories) {
    return Column(
      children: [
        const Text('Featured'),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          itemCount: categories.length,
          itemBuilder: (context, index) => CategoryTile(category: categories[index], onTap: (){}),
        ),
      ],
    );
  }

  Widget _buildAllCategoriesSection(BuildContext context, List categories) {
    return Column(
      children: [
        const Text('All Categories'),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          itemCount: categories.length,
          itemBuilder: (context, index) => CategoryTile(category: categories[index], onTap: (){}),
        ),
      ],
    );
  }
}
