import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:market_place_mada/shared/widgets/custom_icon_widget.dart';
import '../../domain/entities/home_entities.dart';

class HomeCategoriesWidget extends StatelessWidget {
  final List<CategoryEntity> categories;
  const HomeCategoriesWidget({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Catégories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Voir tout', style: TextStyle(color: AppColors.primary)),
            ],
          ),
        ),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: cat.bgColor != null 
                            ? Color(int.parse(cat.bgColor!.replaceFirst('#', '0xFF'))) 
                            : AppColors.primaryLight,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: CustomIconWidget(
                          iconName: cat.iconName ?? 'category',
                          color: cat.color != null 
                              ? Color(int.parse(cat.color!.replaceFirst('#', '0xFF'))) 
                              : AppColors.primary,
                          size: 30,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(cat.nom, style: const TextStyle(fontSize: 12)),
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
