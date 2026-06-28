
import 'package:marketplacemada/core/app_export.dart';

class CartRecommendationsWidget extends StatefulWidget {
  const CartRecommendationsWidget({super.key});

  @override
  State<CartRecommendationsWidget> createState() =>
      _CartRecommendationsWidgetState();
}

class _CartRecommendationsWidgetState extends State<CartRecommendationsWidget> {
  // TODO: Replace with Riverpod/Bloc for production

  final List<Map<String, dynamic>> _recMaps = [
    {
      'id': 'r1',
      'name': 'Panier avec couvercle',
      'price': 40000,
      'rating': 4.6,
      'reviews': 81,
      'isFavorite': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1732408577748-d0077218fe0d',
      'semanticLabel':
          'Round woven basket with fitted lid and geometric black tan pattern on white background',
    },
    {
      'id': 'r2',
      'name': 'Ustensiles en bois',
      'price': 25000,
      'rating': 4.4,
      'reviews': 53,
      'isFavorite': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1664794507691-bb6b28794883',
      'semanticLabel':
          'Hand-carved wooden spoon and fork set standing in wooden cup on neutral background',
    },
    {
      'id': 'r3',
      'name': 'Panier mural décoratif',
      'price': 35000,
      'rating': 4.5,
      'reviews': 64,
      'isFavorite': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1734456415428-7c773f1aa049',
      'semanticLabel':
          'Decorative woven wall basket with black and tan spiral pattern for home decoration',
    },
    {
      'id': 'r4',
      'name': 'Plante décorative',
      'price': 15000,
      'rating': 4.3,
      'reviews': 32,
      'isFavorite': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1644632569282-a643fbb8c47d',
      'semanticLabel':
          'Small green leafy decorative plant in white ceramic pot on light background',
    },
  ];

  late List<Map<String, dynamic>> _recs;

  @override
  void initState() {
    super.initState();
    _recs = List<Map<String, dynamic>>.from(_recMaps);
  }

  void _toggleFav(int index) {
    setState(() {
      _recs[index] = {
        ..._recs[index],
        'isFavorite': !(_recs[index]['isFavorite'] as bool),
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
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            physics: const BouncingScrollPhysics(),
            itemCount: _recs.length,
            itemBuilder: (context, index) {
              final rec = _recs[index];
              final isFav = rec['isFavorite'] as bool;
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
                            imageUrl: rec['imageUrl'] as String,
                            width: 130,
                            height: 100,
                            fit: BoxFit.cover,
                            semanticLabel: rec['semanticLabel'] as String,
                          ),
                        ),
                        Positioned(
                          top: 6,
                          right: 6,
                          child: GestureDetector(
                            onTap: () => _toggleFav(index),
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
                            rec['name'] as String,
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
                            '${_formatPrice(rec['price'] as int)} Ar',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.primary,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              CustomIconWidget(
                                iconName: 'star',
                                color: AppTheme.accent,
                                size: 11,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                '${rec['rating']} (${rec['reviews']})',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF888888),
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
    );
  }
}
