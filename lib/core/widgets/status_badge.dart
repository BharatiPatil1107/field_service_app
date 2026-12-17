import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import '../../app/theme/app_text_styles.dart';

enum StatusType { success, warning, error, info, neutral }

class StatusBadge extends StatelessWidget {
  final String label;
  final StatusType type;
  final IconData? icon;
  final bool small;

  const StatusBadge({
    super.key,
    required this.label,
    this.type = StatusType.neutral,
    this.icon,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = _getBackgroundColor(isDark);
    final fgColor = _getTextColor(isDark);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 6 : 10,
        vertical: small ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: AppSpacing.borderRadiusMd,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: small ? 10 : 12, color: fgColor),
            SizedBox(width: small ? 2 : 4),
          ],
          Text(
            label,
            style: (small ? AppTextStyles.labelSmall : AppTextStyles.labelMedium)
                .copyWith(color: fgColor),
          ),
        ],
      ),
    );
  }

  Color _getBackgroundColor(bool isDark) {
    switch (type) {
      case StatusType.success:
        return isDark ? AppColors.success.withValues(alpha: 0.2) : AppColors.successLight;
      case StatusType.warning:
        return isDark ? AppColors.warning.withValues(alpha: 0.2) : AppColors.warningLight;
      case StatusType.error:
        return isDark ? AppColors.error.withValues(alpha: 0.2) : AppColors.errorLight;
      case StatusType.info:
        return isDark ? AppColors.info.withValues(alpha: 0.2) : AppColors.infoLight;
      case StatusType.neutral:
        return isDark ? AppColors.cardDark : AppColors.background;
    }
  }

  Color _getTextColor(bool isDark) {
    switch (type) {
      case StatusType.success:
        return isDark ? const Color(0xFF4ADE80) : AppColors.success;
      case StatusType.warning:
        return isDark ? const Color(0xFFFBBF24) : AppColors.warning;
      case StatusType.error:
        return isDark ? const Color(0xFFF87171) : AppColors.error;
      case StatusType.info:
        return isDark ? const Color(0xFF38BDF8) : AppColors.info;
      case StatusType.neutral:
        return isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
    }
  }
}
