
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final int _cartCount = 2;

  final List<Map<String, dynamic>> _favoriteProducts = [
    {
      'name': 'Sac en raphia fait main',
      'price': 60000,
      'rating': 4.8,
      'reviews': 120,
      'vendor': 'Artisan Rova',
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
      'vendor': 'Bois et Traditions',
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
      'vendor': 'Mode & Confections',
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
      'vendor': 'Déco Malgache',
      'imageUrl':
          'https://images.unsplash.com/photo-1734456415428-7c773f1aa049',
      'semanticLabel':
          'Round woven wall basket with black and tan geometric spiral pattern',
    },
    {
      'name': 'Plante d\'intérieur – Zamioculcas',
      'price': 20000,
      'rating': 4.6,
      'reviews': 42,
      'vendor': 'Green Mada',
      'imageUrl':
          'https://images.unsplash.com/photo-1485955900006-10f4d324d411',
      'semanticLabel':
          'Green Zamioculcas plant in white ceramic pot on wooden surface',
    },
    {
      'name': 'Ustensiles en bois',
      'price': 25000,
      'rating': 4.4,
      'reviews': 53,
      'vendor': 'Bois et Traditions',
      'imageUrl': 'https://images.unsplash.com/photo-1664794507691-bb6b28794883',
      'semanticLabel':
          'Wooden spoon and fork set in a round wooden holder on beige background',
    },
  ];

  final List<Map<String, dynamic>> _favoriteVendors = [
    {
      'name': 'Artisan Rova',
      'specialty': 'Artisanat & Vannerie',
      'rating': 4.9,
      'products': 34,
      'imageUrl': 'https://img.rocket.new/generatedImages/rocket_gen_img_1c4cdb119-1768491987787.png',
      'semanticLabel':
          'Artisan craftsman working with natural fibers in a workshop',
    },
    {
      'name': 'Bois et Traditions',
      'specialty': 'Sculpture sur bois',
      'rating': 4.8,
      'products': 52,
      'imageUrl':
          'https://images.unsplash.com/photo-1617857584972-71f63e831c1b',
      'semanticLabel':
          'Wooden sculptures and carvings displayed in a traditional shop',
    },
    {
      'name': 'Mode & Confections',
      'specialty': 'Mode & Accessoires',
      'rating': 4.7,
      'products': 28,
      'imageUrl': 'https://images.unsplash.com/photo-1611202335960-b7daf8627da8',
      'semanticLabel':
          'Colorful traditional wax print fabric rolls in a textile shop',
    },
    {
      'name': 'Déco Malgache',
      'specialty': 'Maison & Décoration',
      'rating': 4.6,
      'products': 41,
      'imageUrl':
          'https://images.unsplash.com/photo-1682354004005-9454a5b5e8f7',
      'semanticLabel':
          'Handwoven decorative baskets and home decor items on display',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    if (index == 0) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.homeScreen,
        (_) => false,
      );
    } else if (index == 1) {
      Navigator.pushNamed(context, AppRoutes.categoriesScreen);
    } else if (index == 3) {
      Navigator.pushNamed(context, AppRoutes.cartScreen);
    } else if (index == 4) {
      Navigator.pushNamed(context, AppRoutes.profileScreen);
    }
  }

  void _showSortFilter() {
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
              'Prix croissant',
              'Prix décroissant',
              'Mieux notés',
              'Récemment ajoutés',
            ].map(
              (opt) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(opt, style: const TextStyle(fontSize: 14)),
                onTap: () => Navigator.pop(ctx),
              ),
            ),
          ],
        ),
      ),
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
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [_buildProductsTab(), _buildVendorsTab()],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppNavigation(
        currentIndex: 2,
        onTap: _onNavTap,
        cartCount: _cartCount,
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Mes favoris',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.favorite_border,
                      color: AppTheme.primary,
                      size: 22,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                const Text(
                  'Retrouvez ici vos produits et artisans préférés.',
                  style: TextStyle(fontSize: 12, color: Color(0xFF888888)),
                ),
              ],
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

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        labelColor: AppTheme.primary,
        unselectedLabelColor: const Color(0xFF888888),
        labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        indicatorColor: AppTheme.primary,
        indicatorWeight: 2.5,
        tabs: const [
          Tab(text: 'Produits'),
          Tab(text: 'Artisans / Vendeurs'),
        ],
      ),
    );
  }

  Widget _buildProductsTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_favoriteProducts.length} favoris',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF444444),
                ),
              ),
              GestureDetector(
                onTap: _showSortFilter,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFDDDDDD)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.tune, size: 16, color: Color(0xFF444444)),
                      SizedBox(width: 6),
                      Text(
                        'Trier et filtrer',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF444444),
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 16,
                        color: Color(0xFF444444),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.62,
            ),
            itemCount: _favoriteProducts.length,
            itemBuilder: (context, index) {
              return _FavoriteProductCard(product: _favoriteProducts[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVendorsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      physics: const BouncingScrollPhysics(),
      itemCount: _favoriteVendors.length,
      itemBuilder: (context, index) {
        final vendor = _favoriteVendors[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(10),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CustomImageWidget(
                  imageUrl: vendor['imageUrl'] as String,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  semanticLabel: vendor['semanticLabel'] as String,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      vendor['name'] as String,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      vendor['specialty'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF888888),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Color(0xFFF5A623),
                          size: 14,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          '${vendor['rating']}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF444444),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.inventory_2_outlined,
                          color: AppTheme.primary,
                          size: 13,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          '${vendor['products']} produits',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF888888),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Voir',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FavoriteProductCard extends StatefulWidget {
  final Map<String, dynamic> product;
  const _FavoriteProductCard({required this.product});

  @override
  State<_FavoriteProductCard> createState() => _FavoriteProductCardState();
}

class _FavoriteProductCardState extends State<_FavoriteProductCard> {
  bool _isFavorite = true;

  @override
  Widget build(BuildContext context) {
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
                  imageUrl: widget.product['imageUrl'] as String,
                  width: double.infinity,
                  height: 140,
                  fit: BoxFit.cover,
                  semanticLabel: widget.product['semanticLabel'] as String,
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () => setState(() => _isFavorite = !_isFavorite),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(
                        _isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: _isFavorite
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
                  widget.product['name'] as String,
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
                  '${_formatPrice(widget.product['price'] as int)} Ar',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFF5A623), size: 12),
                    const SizedBox(width: 2),
                    Text(
                      '${widget.product['rating']} (${widget.product['reviews']})',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF666666),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.storefront_outlined,
                      color: AppTheme.primary,
                      size: 12,
                    ),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        widget.product['vendor'] as String,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF666666),
                        ),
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
