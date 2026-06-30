import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:go_router/go_router.dart';
import 'package:marketplacemada/app/router/app_router.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:marketplacemada/features/auth/presentation/bloc/auth_state.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:marketplacemada/features/notifications/presentation/bloc/notification_state.dart';

class HomeAppBarWidget extends StatelessWidget {
  final int cartCount;

  const HomeAppBarWidget({super.key, this.cartCount = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          InkWell(
            onTap: () => _showDrawer(context),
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
          Expanded(child: Center(child: _LogoWidget())),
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

  void _showDrawer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _AppDrawer(),
    );
  }
}

class _LogoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Shopping bag logo icon
        SizedBox(
          width: 36,
          height: 36,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Bag shape
              CustomPaint(size: const Size(32, 34), painter: _BagLogoPainter()),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Marketplace',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.primary,
                      height: 1.1,
                    ),
                  ),
                  TextSpan(
                    text: 'Mada',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.accent,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),
            const Text(
              'Achetez local, soutenez Madagascar',
              style: TextStyle(
                fontSize: 8,
                color: AppTheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final isAuthenticated = authState is AuthAuthenticated;
        final user = isAuthenticated ? authState.user : null;

        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryContainer,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.person,
                          color: AppTheme.primary,
                          size: 26,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isAuthenticated
                                ? 'Bonjour, ${user!.prenom} !'
                                : 'Bienvenue !',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          Text(
                            isAuthenticated
                                ? user!.email
                                : 'Connectez-vous pour plus de fonctionnalités',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF888888),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: Color(0xFFEEEEEE)),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  children: [
                    _DrawerItem(
                      iconName: 'home',
                      label: 'Accueil',
                      onTap: () {
                        Navigator.of(context).pop();
                        context.go(AppRoutes.homeScreen);
                      },
                    ),
                    _DrawerItem(
                      iconName: 'grid_view',
                      label: 'Catégories',
                      onTap: () {
                        Navigator.of(context).pop();
                        context.push(AppRoutes.categoriesScreen);
                      },
                    ),
                    _DrawerItem(
                      iconName: 'favorite_border',
                      label: 'Mes Favoris',
                      onTap: () {
                        Navigator.of(context).pop();
                        context.push(AppRoutes.favoritesScreen);
                      },
                    ),
                    _DrawerItem(
                      iconName: 'shopping_cart_outlined',
                      label: 'Mon Panier',
                      onTap: () {
                        Navigator.of(context).pop();
                        context.push(AppRoutes.cartScreen);
                      },
                    ),
                    BlocBuilder<NotificationBloc, NotificationState>(
                      builder: (context, nState) {
                        final nCount = nState is NotificationLoaded ? nState.unreadCount : 0;
                        return _DrawerItem(
                          iconName: 'notifications_outlined',
                          label: 'Notifications',
                          badge: nCount,
                          onTap: () {
                            Navigator.of(context).pop();
                            context.push(AppRoutes.notificationsScreen);
                          },
                        );
                      },
                    ),
                    const Divider(
                      height: 1,
                      color: Color(0xFFEEEEEE),
                      indent: 20,
                      endIndent: 20,
                    ),
                    _DrawerItem(
                      iconName: 'person_outlined',
                      label: 'Mon Profil',
                      onTap: () {
                        Navigator.of(context).pop();
                        context.push(AppRoutes.profileScreen);
                      },
                    ),
                    _DrawerItem(
                      iconName: 'store',
                      label: 'Devenir Vendeur',
                      onTap: () {
                        Navigator.of(context).pop();
                        if (isAuthenticated) {
                          context.push(AppRoutes.profileScreen);
                        } else {
                          context.push(AppRoutes.signUpScreen);
                        }
                      },
                    ),
                    _DrawerItem(
                      iconName: 'help_outline',
                      label: 'Aide & Support',
                      onTap: () => context.pop(),
                    ),
                  ],
                ),
              ),
              if (!isAuthenticated)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        context.push(AppRoutes.loginScreen);
                      },
                      child: const Text('Se connecter'),
                    ),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        context.push(AppRoutes.profileScreen);
                      },
                      child: const Text('Mon profil'),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final String iconName;
  final String label;
  final int badge;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.iconName,
    required this.label,
    required this.onTap,
    this.badge = 0,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      leading: CustomIconWidget(
        iconName: iconName,
        color: AppTheme.primary,
        size: 22,
      ),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1A1A1A),
        ),
      ),
      trailing: badge > 0
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.error,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$badge',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            )
          : const Icon(Icons.chevron_right, color: Color(0xFFCCCCCC), size: 18),
      onTap: onTap,
    );
  }
}

class _BagLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final greenPaint = Paint()..color = AppTheme.primary;
    final orangePaint = Paint()..color = AppTheme.accent;

    // Left half of bag (green)
    final leftPath = Path()
      ..moveTo(size.width * 0.1, size.height * 0.35)
      ..lineTo(size.width * 0.05, size.height * 0.95)
      ..quadraticBezierTo(
        size.width * 0.05,
        size.height,
        size.width * 0.12,
        size.height,
      )
      ..lineTo(size.width * 0.5, size.height)
      ..lineTo(size.width * 0.5, size.height * 0.35)
      ..close();
    canvas.drawPath(leftPath, greenPaint);

    // Right half of bag (orange)
    final rightPath = Path()
      ..moveTo(size.width * 0.5, size.height * 0.35)
      ..lineTo(size.width * 0.5, size.height)
      ..lineTo(size.width * 0.88, size.height)
      ..quadraticBezierTo(
        size.width * 0.95,
        size.height,
        size.width * 0.95,
        size.height * 0.95,
      )
      ..lineTo(size.width * 0.9, size.height * 0.35)
      ..close();
    canvas.drawPath(rightPath, orangePaint);

    // Handle (orange arc)
    final handlePaint = Paint()
      ..color = AppTheme.accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    final handleRect = Rect.fromLTWH(
      size.width * 0.25,
      size.height * 0.02,
      size.width * 0.5,
      size.height * 0.35,
    );
    canvas.drawArc(handleRect, 3.14, 3.14, false, handlePaint);

    // Madagascar silhouette (white)
    final madaPaint = Paint()
      ..color = Colors.white.withAlpha(230)
      ..style = PaintingStyle.fill;
    final madaPath = Path()
      ..moveTo(size.width * 0.42, size.height * 0.42)
      ..lineTo(size.width * 0.38, size.height * 0.55)
      ..lineTo(size.width * 0.4, size.height * 0.7)
      ..lineTo(size.width * 0.45, size.height * 0.85)
      ..lineTo(size.width * 0.5, size.height * 0.88)
      ..lineTo(size.width * 0.55, size.height * 0.75)
      ..lineTo(size.width * 0.52, size.height * 0.55)
      ..lineTo(size.width * 0.48, size.height * 0.42)
      ..close();
    canvas.drawPath(madaPath, madaPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
