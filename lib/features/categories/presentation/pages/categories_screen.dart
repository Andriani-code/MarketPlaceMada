
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';

import 'package:marketplacemada/app/router/app_router.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final int _cartCount = 2;
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _featuredCategories = [
    {
      'id': 1,
      'label': 'Artisanat',
      'iconName': 'shopping_bag',
      'color': 0xFF2A5F2A,
      'bgColor': 0xFFE8F5E8,
      'description':
          'Créations uniques faites à la main par des artisans malgaches.',
      'productCount': 124,
    },
    {
      'id': 2,
      'label': 'Mode &\nAccessoires',
      'iconName': 'checkroom',
      'color': 0xFFF5A623,
      'bgColor': 0xFFFFF3E0,
      'description':
          'Vêtements et accessoires tendance inspirés de Madagascar.',
      'productCount': 89,
    },
    {
      'id': 3,
      'label': 'Maison &\nDécoration',
      'iconName': 'spa',
      'color': 0xFF2A5F2A,
      'bgColor': 0xFFE8F5E8,
      'description': 'Décorez votre intérieur avec des pièces authentiques.',
      'productCount': 67,
    },
    {
      'id': 4,
      'label': 'Beauté &\nBien-être',
      'iconName': 'volunteer_activism',
      'color': 0xFFE91E8C,
      'bgColor': 0xFFFCE4EC,
      'description': 'Produits naturels pour prendre soin de vous.',
      'productCount': 45,
    },
  ];

  final List<Map<String, dynamic>> _allCategories = [
    {
      'id': 1,
      'label': 'Artisanat',
      'iconName': 'shopping_bag',
      'color': 0xFF2A5F2A,
      'bgColor': 0xFFE8F5E8,
      'productCount': 124,
    },
    {
      'id': 2,
      'label': 'Mode &\nAccessoires',
      'iconName': 'checkroom',
      'color': 0xFFF5A623,
      'bgColor': 0xFFFFF3E0,
      'productCount': 89,
    },
    {
      'id': 3,
      'label': 'Maison &\nDécoration',
      'iconName': 'spa',
      'color': 0xFF2A5F2A,
      'bgColor': 0xFFE8F5E8,
      'productCount': 67,
    },
    {
      'id': 4,
      'label': 'Beauté &\nBien-être',
      'iconName': 'volunteer_activism',
      'color': 0xFFE91E8C,
      'bgColor': 0xFFFCE4EC,
      'productCount': 45,
    },
    {
      'id': 5,
      'label': 'Alimentation',
      'iconName': 'kitchen',
      'color': 0xFFF5A623,
      'bgColor': 0xFFFFF3E0,
      'productCount': 78,
    },
    {
      'id': 6,
      'label': 'Bijoux &\nMontres',
      'iconName': 'watch',
      'color': 0xFF9E9E9E,
      'bgColor': 0xFFF5F5F5,
      'productCount': 56,
    },
    {
      'id': 7,
      'label': 'Jeux &\nJouets',
      'iconName': 'toys',
      'color': 0xFFF5A623,
      'bgColor': 0xFFFFF9C4,
      'productCount': 33,
    },
    {
      'id': 8,
      'label': 'Produits\nd\'Épicerie',
      'iconName': 'local_grocery_store',
      'color': 0xFF8D6E63,
      'bgColor': 0xFFEFEBE9,
      'productCount': 92,
    },
    {
      'id': 9,
      'label': 'Art Malgache',
      'iconName': 'palette',
      'color': 0xFF8D6E63,
      'bgColor': 0xFFEFEBE9,
      'productCount': 41,
    },
    {
      'id': 10,
      'label': 'Valilla',
      'iconName': 'local_florist',
      'color': 0xFF8D6E63,
      'bgColor': 0xFFEFEBE9,
      'productCount': 18,
    },
    {
      'id': 11,
      'label': 'Musique &\nInstruments',
      'iconName': 'music_note',
      'color': 0xFFF5A623,
      'bgColor': 0xFFFFF9C4,
      'productCount': 27,
    },
    {
      'id': 12,
      'label': 'Santé',
      'iconName': 'local_hospital',
      'color': 0xFFE53935,
      'bgColor': 0xFFFFEBEE,
      'productCount': 39,
    },
    {
      'id': 13,
      'label': 'Sports &\nLoisirs',
      'iconName': 'sports_soccer',
      'color': 0xFF2A5F2A,
      'bgColor': 0xFFE8F5E8,
      'productCount': 51,
    },
    {
      'id': 14,
      'label': 'Vêtements\nTraditionnels',
      'iconName': 'dry_cleaning',
      'color': 0xFFE91E8C,
      'bgColor': 0xFFFCE4EC,
      'productCount': 63,
    },
    {
      'id': 15,
      'label': 'Papeterie',
      'iconName': 'edit_note',
      'color': 0xFFF5A623,
      'bgColor': 0xFFFFF9C4,
      'productCount': 22,
    },
  ];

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

  void _openCategory(Map<String, dynamic> category) {
    context.push(
      AppRoutes.categoryDetailScreen,
      extra: category,
    );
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
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _buildSearchBar(),
                    const SizedBox(height: 20),
                    _buildFeaturedSection(),
                    const SizedBox(height: 20),
                    _buildAllCategoriesSection(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppNavigation(
        currentIndex: 1,
        onTap: _onNavTap,
        cartCount: _cartCount,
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
            icon: const Icon(
              Icons.arrow_back,
              color: Color(0xFF1A1A1A),
              size: 22,
            ),
            onPressed: () => context.go(AppRoutes.homeScreen),
          ),
          const Expanded(
            child: Text(
              'Catégories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF1A1A1A), size: 24),
            onPressed: () {},
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.shopping_cart_outlined,
                  color: Color(0xFF1A1A1A),
                  size: 24,
                ),
                onPressed: () =>
                    context.push(AppRoutes.cartScreen),
              ),
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: AppTheme.accent,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      '2',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Row(
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 14),
              child: Icon(Icons.search, color: Color(0xFF999999), size: 20),
            ),
            Expanded(
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Rechercher un produit, un artisan...',
                  hintStyle: TextStyle(fontSize: 13, color: Color(0xFF999999)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Icon(Icons.tune, color: AppTheme.primary, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Explorez nos catégories',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'Voir tout',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.78,
            ),
            itemCount: _featuredCategories.length,
            itemBuilder: (context, index) {
              return _CategoryTile(
                category: _featuredCategories[index],
                onTap: () => _openCategory(_featuredCategories[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAllCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Catégories',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'Voir tout',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.78,
            ),
            itemCount: _allCategories.length,
            itemBuilder: (context, index) {
              return _CategoryTile(
                category: _allCategories[index],
                onTap: () => _openCategory(_allCategories[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final Map<String, dynamic> category;
  final VoidCallback onTap;

  const _CategoryTile({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 68,
            decoration: BoxDecoration(
              color: Color(category['bgColor'] as int),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: category['iconName'] as String,
                color: Color(category['color'] as int),
                size: 30,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            category['label'] as String,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
