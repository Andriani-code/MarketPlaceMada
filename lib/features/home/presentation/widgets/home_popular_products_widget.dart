import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_bloc.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_event.dart';
import 'package:marketplacemada/features/favoris/presentation/bloc/favori_state.dart';
import 'package:marketplacemada/features/favoris/domain/entities/favori_entity.dart';

class HomePopularProductsWidget extends StatefulWidget {
  final VoidCallback onProductTap;

  const HomePopularProductsWidget({super.key, required this.onProductTap});

  @override
  State<HomePopularProductsWidget> createState() =>
      _HomePopularProductsWidgetState();
}

class _HomePopularProductsWidgetState extends State<HomePopularProductsWidget> {
  final List<Map<String, dynamic>> _productMaps = [
    {
      'id': 1,
      'name': 'Sac en raphia fait main',
      'category': 'Artisanat',
      'price': 60000,
      'rating': 4.8,
      'reviews': 120,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1af089884-1772732598706.png',
      'semanticLabel':
          'Handwoven natural raphia tote bag with leather handles, traditional Madagascar craftsmanship',
    },
    {
      'id': 2,
      'name': 'Éléphant en bois sculpté',
      'category': 'Maison & Décoration',
      'price': 45000,
      'rating': 4.6,
      'reviews': 98,
      'imageUrl':
          'https://images.unsplash.com/photo-1722532476187-70120c1dca4c',
      'semanticLabel':
          'Hand-carved dark rosewood elephant sculpture in walking pose on white background',
    },
    {
      'id': 3,
      'name': 'Robe en wax',
      'category': 'Mode & Accessoires',
      'price': 70000,
      'rating': 4.7,
      'reviews': 76,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_13b6e2cb6-1765354968164.png',
      'semanticLabel':
          'Vibrant red green yellow traditional wax print African dress with flowing skirt',
    },
    {
      'id': 4,
      'name': 'Panier mural décoratif',
      'category': 'Maison & Décoration',
      'price': 35000,
      'rating': 4.5,
      'reviews': 64,
      'imageUrl':
          'https://images.unsplash.com/photo-1734456415428-7c773f1aa049',
      'semanticLabel':
          'Round woven wall basket with black and tan geometric spiral pattern',
    },
    {
      'id': 5,
      'name': 'Huile essentielle ylang-ylang',
      'category': 'Beauté & Bien-être',
      'price': 22000,
      'rating': 4.9,
      'reviews': 203,
      'imageUrl':
          'https://images.unsplash.com/photo-1636410507701-13c2f4118ab6',
      'semanticLabel':
          'Small amber glass bottle of ylang-ylang essential oil with yellow flowers beside it',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriBloc, FavoriState>(
      builder: (context, state) {
        final favoris =
            state is FavoriLoaded ? state.favoris : <FavoriEntity>[];
        final favoriIds = favoris.map((f) => f.idProduit).toSet();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Produits populaires',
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
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                physics: const BouncingScrollPhysics(),
                itemCount: _productMaps.length,
                itemBuilder: (context, index) {
                  final product = _productMaps[index];
                  final isFav = favoriIds.contains(product['id'] as int);
                  return _ProductCard(
                    product: product,
                    isFavorite: isFav,
                    onFavoriteTap: () {
                      final authState = context.read<AuthBloc>().state;
                      if (authState is AuthAuthenticated) {
                        context.read<FavoriBloc>().add(ToggleFavori(
                              idClient: authState.user.id,
                              idProduit: product['id'] as int,
                            ));
                      }
                    },
                    onTap: widget.onProductTap,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onTap;

  const _ProductCard({
    required this.product,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 12),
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
                    imageUrl: product['imageUrl'] as String,
                    width: 150,
                    height: 120,
                    fit: BoxFit.cover,
                    semanticLabel: product['semanticLabel'] as String,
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
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.primary,
                    ),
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
                        '${product['rating']}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF555555),
                        ),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '(${product['reviews']})',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF999999),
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
