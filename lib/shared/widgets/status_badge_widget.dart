import 'package:flutter/material.dart';
import 'package:marketplacemada/app/theme/app_theme.dart';

enum BadgeType { success, warning, error, info, neutral }

class StatusBadgeWidget extends StatelessWidget {
  final String label;
  final BadgeType type;
  final double fontSize;

  const StatusBadgeWidget({
    super.key,
    required this.label,
    this.type = BadgeType.neutral,
    this.fontSize = 11,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    switch (type) {
      case BadgeType.success:
        bgColor = AppTheme.primaryContainer;
        textColor = AppTheme.primary;
        break;
      case BadgeType.warning:
        bgColor = AppTheme.accentLight;
        textColor = const Color(0xFFB45309);
        break;
      case BadgeType.error:
        bgColor = AppTheme.errorLight;
        textColor = AppTheme.error;
        break;
      case BadgeType.info:
        bgColor = const Color(0xFFE3F2FD);
        textColor = const Color(0xFF1565C0);
        break;
      case BadgeType.neutral:
        bgColor = const Color(0xFFF0F0F0);
        textColor = const Color(0xFF666666);
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          color: textColor,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
