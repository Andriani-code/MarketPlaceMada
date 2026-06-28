
import 'package:marketplacemada/core/app_export.dart';

class HomeHeroBannerWidget extends StatefulWidget {
  const HomeHeroBannerWidget({super.key});

  @override
  State<HomeHeroBannerWidget> createState() => _HomeHeroBannerWidgetState();
}

class _HomeHeroBannerWidgetState extends State<HomeHeroBannerWidget> {
  // TODO: Replace with Riverpod/Bloc for production
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _banners = [
    {
      'title': 'Soutenez nos artisans\net vendeurs locaux',
      'subtitle':
          'Découvrez des produits uniques,\nfaits avec passion à Madagascar.',
      'buttonLabel': 'Découvrir',
      'imageUrl':
          'https://images.unsplash.com/photo-1630158501825-885382af2ed7',
      'semanticLabel':
          'Wicker basket and wooden decorative items on cream background representing Malagasy artisan crafts',
      'bgColor': 0xFFF5EDD8,
    },
    {
      'title': 'Mode & Accessoires\nMalagasy',
      'subtitle':
          'Robes en wax, bijoux traditionnels\net accessoires faits main.',
      'buttonLabel': 'Explorer',
      'imageUrl':
          'https://images.unsplash.com/photo-1727512599061-4d4fee94f4a5',
      'semanticLabel':
          'Colorful traditional Malagasy wax fabric dress displayed on mannequin',
      'bgColor': 0xFFE8F5E8,
    },
    {
      'title': 'Artisanat\nAuthentique',
      'subtitle':
          'Sculptures en bois, paniers tressés\net objets décoratifs uniques.',
      'buttonLabel': 'Voir tout',
      'imageUrl':
          'https://images.unsplash.com/photo-1585886030364-8c25abbd95ab',
      'semanticLabel':
          'Hand-carved wooden elephant sculpture and woven basket showing traditional Madagascar craftsmanship',
      'bgColor': 0xFFFFF3E0,
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          SizedBox(
            height: 180,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (i) => setState(() => _currentPage = i),
              itemCount: _banners.length,
              itemBuilder: (context, index) {
                final banner = _banners[index];
                return _BannerCard(banner: banner);
              },
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_banners.length, (i) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: _currentPage == i ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentPage == i
                      ? AppTheme.primary
                      : const Color(0xFFCCCCCC),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _BannerCard extends StatelessWidget {
  final Map<String, dynamic> banner;

  const _BannerCard({required this.banner});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(banner['bgColor'] as int),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Background decorative circle
          Positioned(
            right: -20,
            bottom: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppTheme.primary.withAlpha(38),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 60,
            top: -10,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppTheme.accent.withAlpha(204),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Content
          Row(
            children: [
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        banner['title'] as String,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.primary,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        banner['subtitle'] as String,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF555555),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          banner['buttonLabel'] as String,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  child: CustomImageWidget(
                    imageUrl: banner['imageUrl'] as String,
                    height: 180,
                    fit: BoxFit.cover,
                    semanticLabel: banner['semanticLabel'] as String,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
