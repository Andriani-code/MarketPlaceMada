import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/categories/domain/entities/categorie_entity.dart';
import 'package:marketplacemada/features/categories/presentation/bloc/categorie_bloc.dart';

import 'package:marketplacemada/features/categories/presentation/bloc/categorie_state.dart';

class HomeCategoriesWidget extends StatefulWidget {
  const HomeCategoriesWidget({super.key});

  @override
  State<HomeCategoriesWidget> createState() => _HomeCategoriesWidgetState();
}

class _HomeCategoriesWidgetState extends State<HomeCategoriesWidget> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategorieBloc, CategorieState>(
      builder: (context, state) {
        final categories = state is CategorieLoaded ? state.categories : <CategorieEntity>[];
        final display = categories.take(5).toList();

        if (display.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Catégories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF1A1A1A))),
                  GestureDetector(
                    onTap: () => context.push(AppRoutes.categoriesScreen),
                    child: const Text('Voir tout', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.primary)),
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
                itemCount: display.length,
                itemBuilder: (context, index) {
                  final cat = display[index];
                  final isSelected = _selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _selectedIndex = index);
                      context.push(AppRoutes.categoryDetailScreen, extra: {
                        'id': cat.idCategorie,
                        'label': cat.nom,
                        'iconName': cat.iconName ?? 'shopping_bag',
                        'color': cat.color?.toARGB32() ?? 0xFF2A5F2A,
                        'bgColor': cat.bgColor?.toARGB32() ?? 0xFFE8F5E8,
                        'description': cat.description ?? '',
                        'productCount': 0,
                      });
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
                            width: 56, height: 56,
                            decoration: BoxDecoration(
                              color: isSelected ? AppTheme.primary : (cat.bgColor ?? const Color(0xFFE8F5E8)),
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: isSelected
                                  ? [BoxShadow(color: AppTheme.primary.withAlpha(77), blurRadius: 8, offset: const Offset(0, 4))]
                                  : [],
                            ),
                            child: Center(
                              child: CustomIconWidget(
                                iconName: cat.iconName ?? 'shopping_bag',
                                color: isSelected ? Colors.white : (cat.color ?? const Color(0xFF2A5F2A)),
                                size: 26,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            cat.nom,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                              color: isSelected ? AppTheme.primary : const Color(0xFF444444),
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
      },
    );
  }
}
