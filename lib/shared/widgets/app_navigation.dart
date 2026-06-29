import 'package:flutter/material.dart';

import 'package:marketplacemada/app/theme/app_theme.dart';
import './custom_icon_widget.dart';

class AppNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final int cartCount;

  const AppNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.cartCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE), width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                iconName: currentIndex == 0 ? 'home' : 'home_outlined',
                label: 'Accueil',
                isActive: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _NavItem(
                iconName: 'grid_view',
                label: 'Catégories',
                isActive: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              _NavItem(
                iconName: currentIndex == 2 ? 'favorite' : 'favorite_border',
                label: 'Favoris',
                isActive: currentIndex == 2,
                onTap: () => onTap(2),
              ),
              _NavItemWithBadge(
                iconName: 'shopping_cart',
                label: 'Panier',
                isActive: currentIndex == 3,
                badge: cartCount,
                onTap: () => onTap(3),
              ),
              _NavItem(
                iconName: currentIndex == 4 ? 'person' : 'person_outlined',
                label: 'Profil',
                isActive: currentIndex == 4,
                onTap: () => onTap(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String iconName;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.iconName,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: isActive
            ? BoxDecoration(
                color: AppTheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              )
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: isActive ? AppTheme.primary : const Color(0xFF999999),
              size: 24,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive ? AppTheme.primary : const Color(0xFF999999),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItemWithBadge extends StatefulWidget {
  final String iconName;
  final String label;
  final bool isActive;
  final int badge;
  final VoidCallback onTap;

  const _NavItemWithBadge({
    required this.iconName,
    required this.label,
    required this.isActive,
    required this.badge,
    required this.onTap,
  });

  @override
  State<_NavItemWithBadge> createState() => _NavItemWithBadgeState();
}

class _NavItemWithBadgeState extends State<_NavItemWithBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _scaleAnim;
  int _previousBadge = 0;

  @override
  void initState() {
    super.initState();
    _previousBadge = widget.badge;
    _animController = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );
    _scaleAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 60),
    ]).animate(CurvedAnimation(
      parent: _animController,
      curve: Curves.easeInOutCubic,
    ));
  }

  @override
  void didUpdateWidget(covariant _NavItemWithBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.badge > _previousBadge) {
      _animController.forward(from: 0.0);
    }
    _previousBadge = widget.badge;
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: widget.isActive
            ? BoxDecoration(
                color: AppTheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              )
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _scaleAnim,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnim.value,
                  child: child,
                );
              },
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  CustomIconWidget(
                    iconName: widget.iconName,
                    color: widget.isActive ? AppTheme.primary : const Color(0xFF999999),
                    size: 24,
                  ),
                  if (widget.badge > 0)
                    Positioned(
                      top: -4,
                      right: -6,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: AppTheme.accent,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            widget.badge > 9 ? '9+' : '${widget.badge}',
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
              ),
            ),
            const SizedBox(height: 2),
            Text(
              widget.label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: widget.isActive ? FontWeight.w700 : FontWeight.w500,
                color: widget.isActive ? AppTheme.primary : const Color(0xFF999999),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
