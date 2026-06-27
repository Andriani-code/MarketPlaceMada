import 'package:flutter/material.dart';
import 'package:market_place_mada/shared/widgets/custom_icon_widget.dart';
import '../../domain/entities/category.dart';

class CategoryTile extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryTile({super.key, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 68,
            decoration: BoxDecoration(
              color: category.bgColor != null ? Color(int.parse(category.bgColor!.replaceFirst('#', '0xFF'))) : Colors.grey[200],
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: category.iconName ?? 'category',
                color: category.color != null ? Color(int.parse(category.color!.replaceFirst('#', '0xFF'))) : Colors.black,
                size: 30,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            category.nom,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
