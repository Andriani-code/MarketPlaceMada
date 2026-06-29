import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/produits/domain/entities/produit_entity.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_bloc.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_event.dart';
import 'package:marketplacemada/features/produits/presentation/bloc/produit_state.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_bloc.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_event.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_state.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_bloc.dart';
import 'package:marketplacemada/features/panier/presentation/bloc/panier_event.dart';
import 'package:marketplacemada/shared/widgets/panier_vendor_conflict_handler.dart';

class CartRecommendationsWidget extends StatefulWidget {
  const CartRecommendationsWidget({super.key});

  @override
  State<CartRecommendationsWidget> createState() =>
      _CartRecommendationsWidgetState();
}

class _CartRecommendationsWidgetState extends State<CartRecommendationsWidget> {
  @override
  void initState() {
    super.initState();
    context.read<ProduitBloc>().add(const LoadProduitsPopulaires(limit: 6));
  }

  String _formatPrice(int price) {
    final str = price.toString();
    if (str.length > 3) {
      return '${str.substring(0, str.length - 3)} ${str.substring(str.length - 3)}';
    }
    return str;
  }

  @override
  Widget build(BuildContext context) {
    return PanierVendorConflictHandler(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Vous aimerez aussi',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          const SizedBox(height: 12),
        BlocBuilder<ProduitBloc, ProduitState>(
          builder: (context, state) {
            final produits = state is ProduitLoaded ? state.produits : <ProduitEntity>[];
            final isLoading = state is ProduitLoading;

            if (isLoading && produits.isEmpty) {
              return const SizedBox(
                height: 180,
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (produits.isEmpty) {
              return const SizedBox(height: 8);
            }

            return BlocBuilder<FavoriBloc, FavoriState>(
              builder: (context, favState) {
                final favoris = favState is FavoriLoaded ? favState.favoris : <FavoriEntity>[];
                final favoriIds = favoris.map((f) => f.idProduit).toSet();

                return SizedBox(
                  height: 200,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    physics: const BouncingScrollPhysics(),
                    itemCount: produits.length,
                    itemBuilder: (context, index) {
                      final produit = produits[index];
                      final isFav = favoriIds.contains(produit.idProduit);
                      final imageUrl = produit.imageUrl ?? '';

                      return Container(
                        width: 130,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(13),
                              blurRadius: 6,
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
                                    topLeft: Radius.circular(14),
                                    topRight: Radius.circular(14),
                                  ),
                                  child: CustomImageWidget(
                                    imageUrl: imageUrl,
                                    width: 130,
                                    height: 100,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: 6,
                                  right: 6,
                                  child: GestureDetector(
                                    onTap: () {
                                      final authState = context.read<AuthBloc>().state;
                                      if (authState is AuthAuthenticated) {
                                        context.read<FavoriBloc>().add(ToggleFavori(
                                          idClient: authState.user.id,
                                          idProduit: produit.idProduit,
                                        ));
                                      }
                                    },
                                    child: Container(
                                      width: 26,
                                      height: 26,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: CustomIconWidget(
                                          iconName: isFav
                                              ? 'favorite'
                                              : 'favorite_border',
                                          color: isFav
                                              ? AppTheme.error
                                              : const Color(0xFF999999),
                                          size: 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    produit.nom,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 11,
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
                                        '${_formatPrice(produit.prix.toInt())} Ar',
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800,
                                          color: AppTheme.primary,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          final authState = context.read<AuthBloc>().state;
                                          if (authState is AuthAuthenticated) {
                                            context.read<PanierBloc>().add(AddToPanierWithCheck(
                                              idClient: authState.user.id,
                                              idProduit: produit.idProduit,
                                              idVendeur: produit.idVendeur,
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
                );
              },
            );
          },
        ),
      ],
    ),
    );
  }
}
