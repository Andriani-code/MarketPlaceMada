import 'package:flutter/material.dart';
import '../../../shared/widgets/custom_icon_widget.dart';
import '../../domain/entities/category_model.dart';

class CategoryTile extends StatelessWidget {
  final Category category;

  const CategoryTile({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Handle tap
      },
      child: Column(
        children: [
          Container(
            width: double.infinity,
            height: 68,
            decoration: BoxDecoration(
              color: Color(category.bgColor),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: category.iconName,
                color: Color(category.color),
                size: 30,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            category.label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
