
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';

class CategoryDetailScreen extends StatefulWidget {
  const CategoryDetailScreen({super.key});

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  final int _cartCount = 2;
  String _sortBy = 'Populaires';

  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Sac en raphia fait main',
      'price': 60000,
      'rating': 4.8,
      'reviews': 120,
      'isFavorite': false,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_199eb8512-1766966892932.png',
      'semanticLabel':
          'Handwoven natural raphia tote bag with leather handles on beige background',
    },
    {
      'name': 'Éléphant en bois sculpté',
      'price': 45000,
      'rating': 4.6,
      'reviews': 98,
      'isFavorite': false,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_16415336e-1772237325895.png',
      'semanticLabel':
          'Hand-carved dark rosewood elephant sculpture in walking pose',
    },
    {
      'name': 'Robe en wax',
      'price': 70000,
      'rating': 4.7,
      'reviews': 76,
      'isFavorite': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_14ccc7b51-1772633809152.png',
      'semanticLabel':
          'Vibrant red green yellow traditional wax print African dress',
    },
    {
      'name': 'Panier mural décoratif',
      'price': 35000,
      'rating': 4.5,
      'reviews': 64,
      'isFavorite': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1734456415428-7c773f1aa049',
      'semanticLabel':
          'Round woven wall basket with black and tan geometric spiral pattern',
    },
    {
      'name': 'Ustensiles en bois',
      'price': 25000,
      'rating': 4.4,
      'reviews': 53,
      'isFavorite': false,
      'imageUrl': 'https://images.unsplash.com/photo-1664794507691-bb6b28794883',
      'semanticLabel':
          'Wooden spoon and fork set in a round wooden holder on beige background',
    },
    {
      'name': 'Panier avec couvercle',
      'price': 40000,
      'rating': 4.6,
      'reviews': 81,
      'isFavorite': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1732408577748-d0077218fe0d',
      'semanticLabel':
          'Handwoven basket with lid in black and tan pattern on white background',
    },
  ];

  late List<Map<String, dynamic>> _displayProducts;

  @override
  void initState() {
    super.initState();
    _displayProducts = List.from(_products);
  }

  void _toggleFavorite(int index) {
    setState(() {
      _displayProducts[index] = {
        ..._displayProducts[index],
        'isFavorite': !(_displayProducts[index]['isFavorite'] as bool),
      };
    });
  }

  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Trier par',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            ...[
              'Populaires',
              'Prix croissant',
              'Prix décroissant',
              'Mieux notés',
            ].map(
              (opt) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(opt, style: const TextStyle(fontSize: 14)),
                trailing: _sortBy == opt
                    ? const Icon(Icons.check, color: AppTheme.primary)
                    : null,
                onTap: () {
                  setState(() => _sortBy = opt);
                  Navigator.pop(ctx);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilters() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filtres',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            const Text(
              'Prix',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFDDDDDD)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Min: 0 Ar',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFDDDDDD)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Max: 200 000 Ar',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Appliquer les filtres'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final categoryName = args?['label'] as String? ?? 'Artisanat';
    final categoryIcon = args?['iconName'] as String? ?? 'shopping_bag';
    final categoryColor = args?['color'] as int? ?? 0xFF2A5F2A;
    final categoryBgColor = args?['bgColor'] as int? ?? 0xFFE8F5E8;
    final description =
        args?['description'] as String? ??
        'Découvrez des créations uniques faites à la main par des artisans malgaches.';
    final productCount = args?['productCount'] as int? ?? 124;
    final cleanName = categoryName.replaceAll('\n', ' ');

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(cleanName),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCategoryHeader(
                      cleanName,
                      categoryIcon,
                      categoryColor,
                      categoryBgColor,
                      description,
                      productCount,
                    ),
                    const SizedBox(height: 12),
                    _buildFilterBar(),
                    const SizedBox(height: 12),
                    _buildProductGrid(),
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
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.homeScreen,
              (_) => false,
            );
          } else if (index == 1)
            Navigator.pushNamed(context, AppRoutes.categoriesScreen);
          else if (index == 2)
            Navigator.pushNamed(context, AppRoutes.favoritesScreen);
          else if (index == 3)
            Navigator.pushNamed(context, AppRoutes.cartScreen);
          else if (index == 4)
            Navigator.pushNamed(context, AppRoutes.profileScreen);
        },
        cartCount: _cartCount,
      ),
    );
  }

  Widget _buildAppBar(String title) {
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
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              'Catégorie',
              style: const TextStyle(
                fontSize: 18,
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
                    Navigator.pushNamed(context, AppRoutes.cartScreen),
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

  Widget _buildCategoryHeader(
    String name,
    String iconName,
    int color,
    int bgColor,
    String description,
    int productCount,
  ) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Color(bgColor),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: iconName,
                color: Color(color),
                size: 40,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF666666),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$productCount produits',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF888888),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: _showFilters,
              child: const Row(
                children: [
                  Icon(Icons.tune, size: 16, color: Color(0xFF444444)),
                  SizedBox(width: 6),
                  Text(
                    'Filtres',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF444444),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: _showSortOptions,
              child: Row(
                children: [
                  Text(
                    'Trier par : $_sortBy',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF444444),
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    size: 16,
                    color: Color(0xFF444444),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.68,
        ),
        itemCount: _displayProducts.length,
        itemBuilder: (context, index) {
          final product = _displayProducts[index];
          final isFav = product['isFavorite'] as bool;
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(12),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                      child: CustomImageWidget(
                        imageUrl: product['imageUrl'] as String,
                        width: double.infinity,
                        height: 140,
                        fit: BoxFit.cover,
                        semanticLabel: product['semanticLabel'] as String,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () => _toggleFavorite(index),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav
                                  ? AppTheme.error
                                  : const Color(0xFF999999),
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product['name'] as String,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A1A1A),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_formatPrice(product['price'] as int)} Ar',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Color(0xFFF5A623),
                            size: 12,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            '${product['rating']} (${product['reviews']})',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xFF666666),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _formatPrice(int price) {
    if (price >= 1000) {
      final thousands = price ~/ 1000;
      final remainder = price % 1000;
      if (remainder == 0) return '$thousands 000';
      return '$thousands ${remainder.toString().padLeft(3, '0')}';
    }
    return '$price';
  }
}
