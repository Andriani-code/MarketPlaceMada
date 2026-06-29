import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_vendeur_entity.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_bloc.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_event.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_state.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadFavoris();
  }

  void _loadFavoris() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      final idClient = authState.user.id;
      context.read<FavoriBloc>().add(LoadFavoris(idClient));
      context.read<FavoriBloc>().add(LoadFavorisVendeurs(idClient));
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onNavTap(int index) {
    if (index == 0) {
      context.go(AppRoutes.homeScreen);
    } else if (index == 1) {
      context.push(AppRoutes.categoriesScreen);
    } else if (index == 3) {
      context.push(AppRoutes.cartScreen);
    } else if (index == 4) {
      context.push(AppRoutes.profileScreen);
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
            ...['Prix croissant', 'Prix décroissant', 'Mieux notés', 'Récemment ajoutés'].map(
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
                children: [
                  BlocBuilder<FavoriBloc, FavoriState>(
                    builder: (context, state) => _buildProductsTab(state),
                  ),
                  BlocBuilder<FavoriBloc, FavoriState>(
                    builder: (context, state) => _buildVendorsTab(state),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppNavigation(
        currentIndex: 2,
        onTap: _onNavTap,
        cartCount: 0,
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
        unselectedLabelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        indicatorColor: AppTheme.primary,
        indicatorWeight: 2.5,
        tabs: const [
          Tab(text: 'Produits'),
          Tab(text: 'Artisans / Vendeurs'),
        ],
      ),
    );
  }

  Widget _buildProductsTab(FavoriState state) {
    if (state is FavoriLoading && state is! FavoriLoaded) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is FavoriError && state is! FavoriLoaded) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(iconName: 'favorite_border', color: const Color(0xFFCCCCCC), size: 48),
            const SizedBox(height: 12),
            Text(
              state.message,
              style: const TextStyle(fontSize: 14, color: Color(0xFF888888)),
            ),
          ],
        ),
      );
    }

    final favoris = state is FavoriLoaded ? state.favoris : <FavoriEntity>[];

    if (favoris.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(iconName: 'favorite_border', color: const Color(0xFFCCCCCC), size: 64),
            const SizedBox(height: 16),
            const Text(
              'Aucun favori pour le moment',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF666666)),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ajoutez des produits à vos favoris\nen cliquant sur le cœur ❤️',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Color(0xFF999999)),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${favoris.length} favori${favoris.length > 1 ? 's' : ''}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF444444),
                ),
              ),
              GestureDetector(
                onTap: _showSortFilter,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFDDDDDD)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.tune, size: 16, color: Color(0xFF444444)),
                      SizedBox(width: 6),
                      Text('Trier et filtrer', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF444444))),
                      SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down, size: 16, color: Color(0xFF444444)),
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
            itemCount: favoris.length,
            itemBuilder: (context, index) {
              final fav = favoris[index];
              return _FavoriteProductCard(
                favori: fav,
                onToggle: () {
                  final authState = context.read<AuthBloc>().state;
                  if (authState is AuthAuthenticated) {
                    context.read<FavoriBloc>().add(ToggleFavori(
                      idClient: authState.user.id,
                      idProduit: fav.idProduit,
                    ));
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVendorsTab(FavoriState state) {
    if (state is FavoriLoading && state is! FavoriLoaded) {
      return const Center(child: CircularProgressIndicator());
    }

    final vendeurs = state is FavoriLoaded ? state.favorisVendeurs : <FavoriVendeurEntity>[];

    if (vendeurs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(iconName: 'storefront', color: const Color(0xFFCCCCCC), size: 64),
            const SizedBox(height: 16),
            const Text(
              'Aucun artisan suivi',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF666666)),
            ),
            const SizedBox(height: 8),
            const Text(
              'Suivez vos artisans préférés\npour ne rien manquer de leurs créations',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Color(0xFF999999)),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      physics: const BouncingScrollPhysics(),
      itemCount: vendeurs.length,
      itemBuilder: (context, index) {
        final vendor = vendeurs[index];
        final logoUrl = vendor.logoBoutique ?? '';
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
                  imageUrl: logoUrl,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      vendor.nomBoutique ?? 'Boutique',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    if (vendor.description != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        vendor.description!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
                      ),
                    ],
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  final authState = context.read<AuthBloc>().state;
                  if (authState is AuthAuthenticated) {
                    context.read<FavoriBloc>().add(ToggleFavoriVendeur(
                      idClient: authState.user.id,
                      idVendeur: vendor.idVendeur,
                    ));
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.error.withAlpha(30),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Retirer',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.error),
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
  final FavoriEntity favori;
  final VoidCallback onToggle;

  const _FavoriteProductCard({required this.favori, required this.onToggle});

  @override
  State<_FavoriteProductCard> createState() => _FavoriteProductCardState();
}

class _FavoriteProductCardState extends State<_FavoriteProductCard> {
  @override
  Widget build(BuildContext context) {
    final fav = widget.favori;
    final imageUrl = fav.imageUrl ?? '';
    return GestureDetector(
      onTap: () => context.push(
        AppRoutes.productDetailPage,
        extra: ProduitEntity(
          idProduit: fav.idProduit,
          nom: fav.nomProduit ?? 'Produit',
          prix: fav.prixProduit ?? 0,
          stock: 0, // Not available in FavoriEntity, will be loaded in detail page if needed (though current detail page uses provided entity)
          imageUrl: imageUrl,
          nomVendeur: fav.nomVendeur,
        ),
      ),
      child: Container(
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
                  height: 140,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: widget.onToggle,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.favorite,
                        color: AppTheme.error,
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
                  fav.nomProduit ?? 'Produit',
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
                  '${fav.prixProduit != null ? _formatPrice(fav.prixProduit!.toInt()) : '---'} Ar',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.primary,
                  ),
                ),
                if (fav.nomVendeur != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.storefront_outlined, color: AppTheme.primary, size: 12),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          fav.nomVendeur!,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 10, color: Color(0xFF666666)),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ));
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
