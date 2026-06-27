import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class HomeVendorCtaWidget extends StatelessWidget {
  const HomeVendorCtaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.primaryContainer, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          const Icon(Icons.store, size: 40, color: AppColors.primary),
          const SizedBox(width: 10),
          const Expanded(child: Text('Vous êtes artisan ou vendeur ? Rejoignez-nous !')),
          ElevatedButton(onPressed: () {}, child: const Text('S\'inscrire')),
        ],
      ),
    );
  }
}
