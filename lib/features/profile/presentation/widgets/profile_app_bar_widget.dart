
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_state.dart';

class ProfileAppBarWidget extends StatelessWidget {
  final String userName;

  const ProfileAppBarWidget({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: CustomIconWidget(
                iconName: 'menu',
                color: const Color(0xFF1A1A1A),
                size: 26,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'Marketplace',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primary,
                      ),
                    ),
                    TextSpan(
                      text: 'Mada',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.accent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          BlocBuilder<NotificationBloc, NotificationState>(
            builder: (context, state) {
              final count = state is NotificationLoaded ? state.unreadCount : 0;
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  InkWell(
                    onTap: () => context.push(AppRoutes.notificationsScreen),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: CustomIconWidget(
                        iconName: 'notifications_outlined',
                        color: const Color(0xFF1A1A1A),
                        size: 26,
                      ),
                    ),
                  ),
                  if (count > 0)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: AppTheme.accent,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            count > 9 ? '9+' : '$count',
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
