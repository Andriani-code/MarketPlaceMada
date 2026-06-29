
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/core/app_export.dart';

class ProfileOrdersWidget extends StatelessWidget {
  const ProfileOrdersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> statuses = [
      {
        'label': 'En attente',
        'iconName': 'inventory',
        'count': 2,
        'hasCount': true,
      },
      {
        'label': 'En cours',
        'iconName': 'local_shipping',
        'count': 1,
        'hasCount': true,
      },
      {'label': 'Livrées', 'iconName': 'check', 'count': 5, 'hasCount': true},
      {'label': 'Retours', 'iconName': 'replay', 'count': 0, 'hasCount': true},
      {
        'label': 'Évaluations',
        'iconName': 'star_border',
        'count': 0,
        'hasCount': false,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Mes commandes',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A1A),
              ),
            ),
            GestureDetector(
              onTap: () => context.push(AppRoutes.ordersListScreen),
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
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(10),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: statuses.map((status) {
              final count = status['count'] as int;
              final hasCount = status['hasCount'] as bool;
              final showBadge = hasCount && count > 0;
              return GestureDetector(
                onTap: () => context.push(AppRoutes.ordersListScreen),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: CustomIconWidget(
                              iconName: status['iconName'] as String,
                              color: AppTheme.primary,
                              size: 22,
                            ),
                          ),
                        ),
                        if (showBadge)
                          Positioned(
                            top: -4,
                            right: -4,
                            child: Container(
                              width: 18,
                              height: 18,
                              decoration: const BoxDecoration(
                                color: AppTheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  '$count',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      status['label'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF444444),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
