import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_bloc.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_event.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_state.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_bloc.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_event.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_state.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_bloc.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_event.dart';
import 'package:marketplacemada/shared/widgets/panier_vendor_conflict_handler.dart';

class CategoryDetailScreen extends StatefulWidget {
  final Map<String, dynamic>? categoryData;

  const CategoryDetailScreen({super.key, this.categoryData});

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  String _sortBy = 'Populaires';

  int? get _idCategorie => widget.categoryData?['id'] as int?;

  @override
  void initState() {
    super.initState();
    _loadProduits();
  }

  void _loadProduits() {
    if (_idCategorie != null) {
      context.read<ProduitBloc>().add(LoadProduitsByCategorie(_idCategorie!));
    }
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
            const Text('Trier par', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            ...['Populaires', 'Prix croissant', 'Prix décroissant', 'Mieux notés'].map(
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
            const Text('Filtres', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            const Text('Prix', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFDDDDDD)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Min: 0 Ar', style: TextStyle(fontSize: 12)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFDDDDDD)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Max: 200 000 Ar', style: TextStyle(fontSize: 12)),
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
    final args = widget.categoryData;
    final categoryName = args?['label'] as String? ?? 'Artisanat';
    final categoryIcon = args?['iconName'] as String? ?? 'shopping_bag';
    final categoryColor = args?['color'] as int? ?? 0xFF2A5F2A;
    final categoryBgColor = args?['bgColor'] as int? ?? 0xFFE8F5E8;
    final description =
        args?['description'] as String? ??
        'Découvrez des créations uniques faites à la main par des artisans malgaches.';
    final cleanName = categoryName.replaceAll('\n', ' ');

    return BlocBuilder<ProduitBloc, ProduitState>(
      builder: (context, prodState) {
        final produits = prodState is ProduitLoaded ? prodState.produits : <ProduitEntity>[];

        return Scaffold(
          backgroundColor: AppTheme.backgroundLight,
          body: PanierVendorConflictHandler(
            child: SafeArea(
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
                            cleanName, categoryIcon, categoryColor, categoryBgColor,
                            description, produits.length,
                          ),
                          const SizedBox(height: 12),
                          _buildFilterBar(),
                          const SizedBox(height: 12),
                          _buildProductGrid(prodState),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: AppNavigation(
            currentIndex: 1,
            onTap: (index) {
              if (index == 0) {
                context.go(AppRoutes.homeScreen);
              } else if (index == 1) {
                context.push(AppRoutes.categoriesScreen);
              } else if (index == 2) {
                context.push(AppRoutes.favoritesScreen);
              } else if (index == 3) {
                context.push(AppRoutes.cartScreen);
              } else if (index == 4) {
                context.push(AppRoutes.profileScreen);
              }
            },
            cartCount: 0,
          ),
        );
      },
    );
  }

  Widget _buildAppBar(String title) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A), size: 22),
            onPressed: () => context.pop(),
          ),
          Expanded(
            child: Text(
              'Catégorie',
              style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF1A1A1A), size: 24),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryHeader(
    String name, String iconName, int color, int bgColor,
    String description, int productCount,
  ) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(
              color: Color(bgColor),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: CustomIconWidget(iconName: iconName, color: Color(color), size: 40),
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
                    fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(fontSize: 12, color: Color(0xFF666666), height: 1.4),
                ),
                const SizedBox(height: 6),
                Text(
                  '$productCount produits',
                  style: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF888888),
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
                  Text('Filtres', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF444444))),
                ],
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: _showSortOptions,
              child: Row(
                children: [
                  Text('Trier par : $_sortBy', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF444444))),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down, size: 16, color: Color(0xFF444444)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductGrid(ProduitState prodState) {
    return BlocBuilder<FavoriBloc, FavoriState>(
      builder: (context, favState) {
        final favoris =
            favState is FavoriLoaded ? favState.favoris : <FavoriEntity>[];
        final favoriIds = favoris.map((f) => f.idProduit).toSet();

        if (prodState is ProduitLoading) {
          return const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (prodState is ProduitError) {
          return Padding(
            padding: const EdgeInsets.all(32),
            child: Center(
              child: Column(
                children: [
                  CustomIconWidget(iconName: 'error_outline', color: Color(0xFFCCCCCC), size: 48),
                  const SizedBox(height: 12),
                  Text(
                    prodState.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14, color: Color(0xFF888888)),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadProduits,
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            ),
          );
        }

        final produits = prodState is ProduitLoaded ? prodState.produits : <ProduitEntity>[];

        if (produits.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(32),
            child: Center(
              child: Column(
                children: [
                  CustomIconWidget(iconName: 'inventory_2', color: Color(0xFFCCCCCC), size: 48),
                  SizedBox(height: 12),
                  Text(
                    'Aucun produit dans cette catégorie',
                    style: TextStyle(fontSize: 14, color: Color(0xFF888888)),
                  ),
                ],
              ),
            ),
          );
        }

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
            itemCount: produits.length,
            itemBuilder: (context, index) {
              final product = produits[index];
              final isFav = favoriIds.contains(product.idProduit);
              final imageUrl = product.imageUrl ?? '';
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
                            imageUrl: imageUrl,
                            width: double.infinity,
                            height: 130,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: GestureDetector(
                            onTap: () {
                              final authState = context.read<AuthBloc>().state;
                              if (authState is AuthAuthenticated) {
                                context.read<FavoriBloc>().add(ToggleFavori(
                                  idClient: authState.user.id,
                                  idProduit: product.idProduit,
                                ));
                              }
                            },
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
                            product.nom,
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

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${_formatPrice(product.prix.toInt())} Ar',
                                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppTheme.primary),
                              ),
                              GestureDetector(
                                onTap: () {
                                  final authState = context.read<AuthBloc>().state;
                                  if (authState is AuthAuthenticated) {
                                    context.read<PanierBloc>().add(AddToPanierWithCheck(
                                      idClient: authState.user.id,
                                      idProduit: product.idProduit,
                                      idVendeur: product.idVendeur,
                                    ));
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Connectez-vous pour ajouter au panier'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                    context.push(AppRoutes.loginScreen);
                                  }
                                },
                                child: Container(
                                  width: 28, height: 28,
                                  decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(8)),
                                  child: const Center(child: Icon(Icons.add, size: 16, color: Colors.white)),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          if (product.nomVendeur != null)
                            Row(
                              children: [
                                const Icon(Icons.storefront_outlined, color: AppTheme.primary, size: 12),
                                const SizedBox(width: 3),
                                Expanded(
                                  child: Text(
                                    product.nomVendeur!,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 10, color: Color(0xFF666666)),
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
      },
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
