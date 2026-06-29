import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_bloc.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_event.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_state.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_bloc.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_event.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_state.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_bloc.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_event.dart';
import 'package:marketplacemada/shared/widgets/panier_vendor_conflict_handler.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _hasSearched = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search(String query) {
    if (query.trim().isEmpty) return;
    setState(() => _hasSearched = true);
    context.read<ProduitBloc>().add(SearchProduits(query.trim()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: PanierVendorConflictHandler(
        child: SafeArea(
          child: Column(
            children: [
              _buildSearchBar(),
              Expanded(
                child: BlocBuilder<ProduitBloc, ProduitState>(
                  builder: (context, state) {
                    if (state is ProduitLoading && _hasSearched) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is ProduitError) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 14, color: Color(0xFF888888)),
                          ),
                        ),
                      );
                    }
                    if (state is ProduitLoaded && _hasSearched) {
                      return _buildResults(state.produits);
                    }
                    return _buildEmptyState();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(4, 8, 16, 12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A), size: 22),
            onPressed: () => context.pop(),
          ),
          Expanded(
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: AppTheme.backgroundLight,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: TextField(
                controller: _searchController,
                autofocus: true,
                textInputAction: TextInputAction.search,
                onSubmitted: _search,
                decoration: const InputDecoration(
                  hintText: 'Rechercher un produit...',
                  hintStyle: TextStyle(fontSize: 14, color: Color(0xFF999999)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(iconName: 'search', color: const Color(0xFFCCCCCC), size: 64),
          const SizedBox(height: 16),
          const Text(
            'Recherchez un produit',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF666666)),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tapez le nom d\'un produit\npour le trouver rapidement',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Color(0xFF999999)),
          ),
        ],
      ),
    );
  }

  Widget _buildResults(List<ProduitEntity> produits) {
    if (produits.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(iconName: 'inventory_2', color: const Color(0xFFCCCCCC), size: 48),
            const SizedBox(height: 12),
            const Text(
              'Aucun résultat trouvé',
              style: TextStyle(fontSize: 14, color: Color(0xFF888888)),
            ),
          ],
        ),
      );
    }

    return BlocBuilder<FavoriBloc, FavoriState>(
      builder: (context, favState) {
        final favoris = favState is FavoriLoaded ? favState.favoris : <FavoriEntity>[];
        final favoriIds = favoris.map((f) => f.idProduit).toSet();

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${produits.length} résultat${produits.length > 1 ? 's' : ''}',
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF444444)),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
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
                          BoxShadow(color: Colors.black.withAlpha(12), blurRadius: 8, offset: const Offset(0, 2)),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                                child: CustomImageWidget(imageUrl: imageUrl, width: double.infinity, height: 130, fit: BoxFit.cover),
                              ),
                              Positioned(
                                top: 8, right: 8,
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
                                    width: 30, height: 30,
                                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                    child: Center(
                                      child: CustomIconWidget(
                                        iconName: isFav ? 'favorite' : 'favorite_border',
                                        color: isFav ? AppTheme.error : const Color(0xFF999999),
                                        size: 16,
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
                                Text(product.nom, maxLines: 2, overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A), height: 1.3)),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('${_formatPrice(product.prix.toInt())} Ar',
                                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppTheme.primary)),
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
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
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
