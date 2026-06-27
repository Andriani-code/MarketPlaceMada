import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/models/product_model.dart';
import '../../../../shared/widgets/custom_image_widget.dart';

class HomePopularProductsWidget extends StatelessWidget {
  final List<ProductModel> products;
  const HomePopularProductsWidget({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Produits populaires', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Voir tout', style: TextStyle(color: AppColors.primary)),
            ],
          ),
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return Container(
                width: 140,
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    Expanded(
                      child: CustomImageWidget(
                        // Assuming product might have images in the future,
                        // for now use a placeholder as no imageUrl is in ProductModel.
                        imageUrl: null, 
                        fit: BoxFit.cover,
                        radius: const BorderRadius.vertical(top: Radius.circular(12)),
                      ),
                    ),
                    Text(product.nom, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('${product.prix} Ar', style: const TextStyle(color: AppColors.primary)),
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
