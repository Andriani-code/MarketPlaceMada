import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/categories/domain/entities/categorie_entity.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_bloc.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_event.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_state.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<CategorieBloc>().add(const LoadCategories());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    if (index == 0) {
      context.go(AppRoutes.homeScreen);
    } else if (index == 2) {
      context.push(AppRoutes.favoritesScreen);
    } else if (index == 3) {
      context.push(AppRoutes.cartScreen);
    } else if (index == 4) {
      context.push(AppRoutes.profileScreen);
    }
  }

  void _openCategory(CategorieEntity category) {
    context.push(AppRoutes.categoryDetailScreen, extra: {
      'id': category.idCategorie,
      'label': category.nom,
      'iconName': category.iconName ?? 'shopping_bag',
      'color': category.color?.toARGB32() ?? 0xFF2A5F2A,
      'bgColor': category.bgColor?.toARGB32() ?? 0xFFE8F5E8,
      'description': category.description ?? '',
      'productCount': 0,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: BlocBuilder<CategorieBloc, CategorieState>(
                builder: (context, state) {
                  if (state is CategorieLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is CategorieError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(state.message, textAlign: TextAlign.center,
                            style: const TextStyle(color: Color(0xFF888888))),
                      ),
                    );
                  }
                  final categories = state is CategorieLoaded
                      ? state.categories
                      : <CategorieEntity>[];
                  final featured = categories.take(4).toList();

                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        _buildSearchBar(),
                        const SizedBox(height: 20),
                        _buildFeaturedSection(featured),
                        const SizedBox(height: 20),
                        _buildAllCategoriesSection(categories),
                        const SizedBox(height: 24),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppNavigation(
        currentIndex: 1, onTap: _onNavTap, cartCount: 0,
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A), size: 22),
            onPressed: () => context.go(AppRoutes.homeScreen),
          ),
          const Expanded(
            child: Text('Catégories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A))),
          ),
          IconButton(icon: const Icon(Icons.search, color: Color(0xFF1A1A1A), size: 24), onPressed: () => context.push(AppRoutes.searchScreen)),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: () => context.push(AppRoutes.searchScreen),
        child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Row(
          children: [
            const Padding(padding: EdgeInsets.only(left: 14), child: Icon(Icons.search, color: Color(0xFF999999), size: 20)),
            Expanded(
              child: TextField(
                controller: _searchController,
                readOnly: true,
                decoration: const InputDecoration(
                  hintText: 'Rechercher un produit, un artisan...',
                  hintStyle: TextStyle(fontSize: 13, color: Color(0xFF999999)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                ),
              ),
            ),
            Padding(padding: const EdgeInsets.only(right: 14), child: Icon(Icons.tune, color: AppTheme.primary, size: 20)),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildFeaturedSection(List<CategorieEntity> categories) {
    if (categories.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text('Explorez nos catégories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A))),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.78,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) => _CategoryTile(category: categories[index], onTap: () => _openCategory(categories[index])),
          ),
        ),
      ],
    );
  }

  Widget _buildAllCategoriesSection(List<CategorieEntity> categories) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text('Catégories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A))),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.78,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) => _CategoryTile(category: categories[index], onTap: () => _openCategory(categories[index])),
          ),
        ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final CategorieEntity category;
  final VoidCallback onTap;

  const _CategoryTile({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: double.infinity, height: 68,
            decoration: BoxDecoration(
              color: category.bgColor ?? const Color(0xFFE8F5E8),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: category.iconName ?? 'shopping_bag',
                color: category.color ?? const Color(0xFF2A5F2A),
                size: 30,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            category.nom,
            textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: Color(0xFF333333), height: 1.3),
          ),
        ],
      ),
    );
  }
}
