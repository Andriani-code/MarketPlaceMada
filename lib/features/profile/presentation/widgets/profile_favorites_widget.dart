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

class ProfileFavoritesWidget extends StatefulWidget {
  const ProfileFavoritesWidget({super.key});

  @override
  State<ProfileFavoritesWidget> createState() => _ProfileFavoritesWidgetState();
}

class _ProfileFavoritesWidgetState extends State<ProfileFavoritesWidget> {
  @override
  void initState() {
    super.initState();
    _loadFavoris();
  }

  void _loadFavoris() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<FavoriBloc>().add(LoadFavoris(authState.user.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriBloc, FavoriState>(
      builder: (context, state) {
        if (state is FavoriLoading && state is! FavoriLoaded) {
          return const SizedBox.shrink();
        }

        final favoris = state is FavoriLoaded ? state.favoris : <FavoriEntity>[];
        final displayFavs = favoris.take(4).toList();

        if (displayFavs.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Mes favoris',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.push(AppRoutes.favoritesScreen),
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
              height: 190,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                physics: const BouncingScrollPhysics(),
                itemCount: displayFavs.length,
                itemBuilder: (context, index) {
                  final fav = displayFavs[index];
                  return _FavCard(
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
      },
    );
  }
}

class _FavCard extends StatelessWidget {
  final FavoriEntity favori;
  final VoidCallback onToggle;

  const _FavCard({required this.favori, required this.onToggle});

  String _formatPrice(int price) {
    final str = price.toString();
    if (str.length > 3) {
      return '${str.substring(0, str.length - 3)} ${str.substring(str.length - 3)}';
    }
    return str;
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = favori.imageUrl ?? '';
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
                  onTap: onToggle,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: CustomIconWidget(
                        iconName: 'favorite',
                        color: AppTheme.error,
                        size: 15,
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
                  favori.nomProduit ?? 'Produit',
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
                Text(
                  '${favori.prixProduit != null ? _formatPrice(favori.prixProduit!.toInt()) : '---'} Ar',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
