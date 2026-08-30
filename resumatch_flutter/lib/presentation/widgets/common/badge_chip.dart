import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

class BadgeChip extends StatelessWidget {
  final String label;
  final Color? color;
  final Color? textColor;
  final Widget? icon;

  const BadgeChip({
    super.key,
    required this.label,
    this.color,
    this.textColor,
    this.icon,
  });

  factory BadgeChip.success({required String label, Widget? icon}) {
    return BadgeChip(
      label: label,
      color: AppColors.emerald50,
      textColor: AppColors.emerald700,
      icon: icon,
    );
  }

  factory BadgeChip.primary({required String label, Widget? icon}) {
    return BadgeChip(
      label: label,
      color: AppColors.blue50,
      textColor: AppColors.blue800,
      icon: icon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spacing3,
        vertical: AppSpacing.spacing1,
      ),
      decoration: BoxDecoration(
        color: color ?? AppColors.slate100,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(
          color: (color ?? AppColors.slate100).withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            icon!,
            const SizedBox(width: AppSpacing.spacing1),
          ],
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              fontWeight: AppTextStyles.bold,
              color: textColor ?? AppColors.slate700,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ],
      ),
    );
  }
}
