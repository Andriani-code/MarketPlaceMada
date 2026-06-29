import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';

import 'package:marketplacemada/app/router/app_router.dart';

class HomeCategoriesWidget extends StatefulWidget {
  const HomeCategoriesWidget({super.key});

  @override
  State<HomeCategoriesWidget> createState() => _HomeCategoriesWidgetState();
}

class _HomeCategoriesWidgetState extends State<HomeCategoriesWidget> {
  // TODO: Replace with Riverpod/Bloc for production
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _categories = [
    {
      'id': 1,
      'label': 'Artisanat',
      'iconName': 'shopping_bag',
      'color': 0xFF2A5F2A,
      'bgColor': 0xFFE8F5E8,
    },
    {
      'id': 2,
      'label': 'Mode &\nAccessoires',
      'iconName': 'checkroom',
      'color': 0xFFF5A623,
      'bgColor': 0xFFFFF3E0,
    },
    {
      'id': 3,
      'label': 'Maison &\nDécoration',
      'iconName': 'spa',
      'color': 0xFF2A5F2A,
      'bgColor': 0xFFE8F5E8,
    },
    {
      'id': 4,
      'label': 'Beauté &\nBien-être',
      'iconName': 'volunteer_activism',
      'color': 0xFFE91E8C,
      'bgColor': 0xFFFCE4EC,
    },
    {
      'id': 5,
      'label': 'Alimentation',
      'iconName': 'kitchen',
      'color': 0xFFF5A623,
      'bgColor': 0xFFFFF3E0,
    },
  ];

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
                'Catégories',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              GestureDetector(
                onTap: () => context.push(AppRoutes.categoriesScreen),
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
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final cat = _categories[index];
              final isSelected = _selectedIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedIndex = index);
                  context.push(
                    AppRoutes.categoryDetailScreen,
                    extra: cat,
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  margin: const EdgeInsets.only(right: 12),
                  width: 72,
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppTheme.primary
                              : Color(cat['bgColor'] as int),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: AppTheme.primary.withAlpha(77),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ]
                              : [],
                        ),
                        child: Center(
                          child: CustomIconWidget(
                            iconName: cat['iconName'] as String,
                            color: isSelected
                                ? Colors.white
                                : Color(cat['color'] as int),
                            size: 26,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        cat['label'] as String,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: isSelected
                              ? AppTheme.primary
                              : const Color(0xFF444444),
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
