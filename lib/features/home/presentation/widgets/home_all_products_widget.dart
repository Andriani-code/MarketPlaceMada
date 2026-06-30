import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_bloc.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_event.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_state.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_bloc.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_event.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_state.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_bloc.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_event.dart';
import 'package:marketplacemada/shared/widgets/panier_vendor_conflict_handler.dart';

class HomeAllProductsWidget extends StatefulWidget {
  const HomeAllProductsWidget({super.key});

  @override
  State<HomeAllProductsWidget> createState() => _HomeAllProductsWidgetState();
}

class _HomeAllProductsWidgetState extends State<HomeAllProductsWidget> {
  @override
  void initState() {
    super.initState();
    context.read<ProduitBloc>().add(const LoadProduitsPopulaires(limit: 50));
  }

  @override
  Widget build(BuildContext context) {
    return PanierVendorConflictHandler(
      child: BlocBuilder<ProduitBloc, ProduitState>(
        builder: (context, produitState) {
          return BlocBuilder<FavoriBloc, FavoriState>(
            builder: (context, favState) {
              final favoris =
                  favState is FavoriLoaded ? favState.favoris : <FavoriEntity>[];
              final favoriIds = favoris.map((f) => f.idProduit).toSet();

              final produits = produitState is ProduitLoaded ? produitState.produits : <ProduitEntity>[];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Tous les produits',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (produitState is ProduitLoading && produits.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator(strokeWidth: 3)),
                    )
                  else if (produitState is ProduitError && produits.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: Text(produitState.message, style: const TextStyle(color: Color(0xFF888888))),
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Wrap(
                        runSpacing: 12,
                        spacing: 12,
                        children: produits.map((p) => _ProductCard(
                          product: p,
                          isFavorite: favoriIds.contains(p.idProduit),
                          onFavoriteTap: () {
                            final authState = context.read<AuthBloc>().state;
                            if (authState is AuthAuthenticated) {
                              context.read<FavoriBloc>().add(ToggleFavori(
                                idClient: authState.user.id,
                                idProduit: p.idProduit,
                              ));
                            }
                          },
                        )).toList(),
                      ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final ProduitEntity product;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const _ProductCard({
    required this.product,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  void _addToCart(BuildContext context) {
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
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = product.imageUrl ?? '';
    return GestureDetector(
      onTap: () => context.push(
        AppRoutes.productDetailPage,
        extra: product,
      ),
      child: Container(
        width: (MediaQuery.of(context).size.width - 44) / 2,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(15),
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
                    height: 116,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: onFavoriteTap,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: CustomIconWidget(
                          iconName: isFavorite ? 'favorite' : 'favorite_border',
                          color: isFavorite
                              ? AppTheme.error
                              : const Color(0xFF999999),
                          size: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10),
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
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.primary,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _addToCart(context),
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: AppTheme.primary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(
                            child: Icon(Icons.add, size: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'star',
                        color: AppTheme.accent,
                        size: 12,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        product.noteMoyenne != null
                            ? product.noteMoyenne!.toStringAsFixed(1)
                            : '-',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF555555),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(int price) {
    final str = price.toString();
    if (str.length > 3) {
      return '${str.substring(0, str.length - 3)} ${str.substring(str.length - 3)}';
    }
    return str;
  }
}