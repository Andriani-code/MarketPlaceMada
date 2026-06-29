import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';

import 'package:marketplacemada/app/router/app_router.dart';

class ProfileSettingsWidget extends StatelessWidget {
  final VoidCallback onLogout;

  const ProfileSettingsWidget({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> settingsItems = [
      {
        'iconName': 'person_outlined',
        'label': 'Informations personnelles',
        'route': AppRoutes.personalInfoScreen,
      },
      {'iconName': 'lock', 'label': 'Sécurité', 'route': AppRoutes.securityScreen},
      {
        'iconName': 'notifications_outlined',
        'label': 'Notifications',
        'route': AppRoutes.notificationsScreen,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Paramètres',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 12),
        Container(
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
          child: Column(
            children: List.generate(settingsItems.length, (index) {
              final item = settingsItems[index];
              final isLast = index == settingsItems.length - 1;
              final route = item['route'] as String?;
              return Column(
                children: [
                  InkWell(
                    onTap: route != null
                        ? () => context.push(route)
                        : null,
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryContainer,
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: Center(
                              child: CustomIconWidget(
                                iconName: item['iconName'] as String,
                                color: AppTheme.primary,
                                size: 18,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item['label'] as String,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1A1A1A),
                              ),
                            ),
                          ),
                          CustomIconWidget(
                            iconName: 'chevron_right',
                            color: const Color(0xFFAAAAAA),
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (!isLast)
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Divider(height: 1, color: Color(0xFFF0F0F0)),
                    ),
                ],
              );
            }),
          ),
        ),
        const SizedBox(height: 16),
        // Logout button
        GestureDetector(
          onTap: onLogout,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.error.withAlpha(77)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomIconWidget(
                  iconName: 'logout',
                  color: AppTheme.error,
                  size: 18,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Se déconnecter',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.error,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
