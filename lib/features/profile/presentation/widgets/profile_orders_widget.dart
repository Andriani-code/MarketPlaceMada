
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_bloc.dart';
import 'package:marketplacemada/features/orders/presentation/bloc/commande_state.dart';
import 'package:marketplacemada/features/orders/domain/entities/commande_entity.dart';

class ProfileOrdersWidget extends StatelessWidget {
  const ProfileOrdersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CommandeBloc, CommandeState>(
      builder: (context, state) {
        List<CommandeEntity> commandes = [];
        if (state is CommandesLoaded) {
          commandes = state.commandes;
        }

        final List<Map<String, dynamic>> statuses = [
          {
            'label': 'En attente',
            'iconName': 'inventory',
            'count': commandes.where((c) => c.statut == 'EN_ATTENTE' || c.statut == 'A_VERIFIER').length,
            'hasCount': true,
          },
          {
            'label': 'En cours',
            'iconName': 'local_shipping',
            'count': commandes.where((c) => c.statut == 'EXPEDIEE' || c.statut == 'CONFIRMEE').length,
            'hasCount': true,
          },
          {
            'label': 'Livrées',
            'iconName': 'check',
            'count': commandes.where((c) => c.statut == 'LIVREE').length,
            'hasCount': true,
          },
          {
            'label': 'Retours',
            'iconName': 'replay',
            'count': commandes.where((c) => c.statut == 'ANNULEE').length,
            'hasCount': true,
          },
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
              child: Wrap(
                spacing: 8,
                runSpacing: 12,
                alignment: WrapAlignment.spaceAround,
                runAlignment: WrapAlignment.center,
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
      },
    );
  }
}
