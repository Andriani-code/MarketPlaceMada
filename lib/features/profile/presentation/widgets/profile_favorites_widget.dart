
import 'package:marketplacemada/core/app_export.dart';

class ProfileFavoritesWidget extends StatefulWidget {
  const ProfileFavoritesWidget({super.key});

  @override
  State<ProfileFavoritesWidget> createState() => _ProfileFavoritesWidgetState();
}

class _ProfileFavoritesWidgetState extends State<ProfileFavoritesWidget> {
  // TODO: Replace with Riverpod/Bloc for production

  final List<Map<String, dynamic>> _favMaps = [
    {
      'id': 'f1',
      'name': 'Sac en raphia fait main',
      'price': 60000,
      'isFavorite': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_199eb8512-1766966892932.png',
      'semanticLabel':
          'Handwoven natural raphia tote bag with leather handles on beige background',
    },
    {
      'id': 'f2',
      'name': 'Éléphant en bois sculpté',
      'price': 45000,
      'isFavorite': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1722532476187-70120c1dca4c',
      'semanticLabel':
          'Dark rosewood hand-carved elephant sculpture in walking pose on white background',
    },
    {
      'id': 'f3',
      'name': 'Robe en wax',
      'price': 70000,
      'isFavorite': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_13b6e2cb6-1765354968164.png',
      'semanticLabel':
          'Vibrant red green yellow traditional wax print African dress with flowing skirt',
    },
    {
      'id': 'f4',
      'name': 'Panier mural décoratif',
      'price': 35000,
      'isFavorite': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1734456415428-7c773f1aa049',
      'semanticLabel':
          'Round woven wall basket with black and tan geometric spiral pattern for home decor',
    },
  ];

  late List<Map<String, dynamic>> _favs;

  @override
  void initState() {
    super.initState();
    _favs = List<Map<String, dynamic>>.from(_favMaps);
  }

  void _toggleFav(int index) {
    setState(() {
      _favs[index] = {
        ..._favs[index],
        'isFavorite': !(_favs[index]['isFavorite'] as bool),
      };
    });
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
          height: 190,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            physics: const BouncingScrollPhysics(),
            itemCount: _favs.length,
            itemBuilder: (context, index) {
              final fav = _favs[index];
              final isFav = fav['isFavorite'] as bool;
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
                            imageUrl: fav['imageUrl'] as String,
                            width: 130,
                            height: 100,
                            fit: BoxFit.cover,
                            semanticLabel: fav['semanticLabel'] as String,
                          ),
                        ),
                        Positioned(
                          top: 6,
                          right: 6,
                          child: GestureDetector(
                            onTap: () => _toggleFav(index),
                            child: Container(
                              width: 28,
                              height: 28,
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
                            fav['name'] as String,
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
                            '${_formatPrice(fav['price'] as int)} Ar',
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
            },
          ),
        ),
      ],
    );
  }
}
