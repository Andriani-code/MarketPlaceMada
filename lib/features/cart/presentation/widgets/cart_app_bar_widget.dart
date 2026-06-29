
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/app/router/app_router.dart';

class CartAppBarWidget extends StatelessWidget {
  final int itemCount;
  final VoidCallback? onNotificationTap;

  const CartAppBarWidget({super.key, required this.itemCount, this.onNotificationTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          InkWell(
            onTap: () => context.pop(),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: CustomIconWidget(
                iconName: 'arrow_back',
                color: const Color(0xFF1A1A1A),
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'Panier',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1A1A1A),
            ),
          ),
          Expanded(child: Center(child: _LogoCompact())),
          Stack(
            clipBehavior: Clip.none,
            children: [
              InkWell(
                onTap: onNotificationTap ?? () => context.push(AppRoutes.notificationsScreen),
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
                  child: const Center(
                    child: Text(
                      '0',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LogoCompact extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        children: [
          TextSpan(
            text: 'Marketplace',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: AppTheme.primary,
            ),
          ),
          TextSpan(
            text: 'Mada',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: AppTheme.accent,
            ),
          ),
        ],
      ),
    );
  }
}
