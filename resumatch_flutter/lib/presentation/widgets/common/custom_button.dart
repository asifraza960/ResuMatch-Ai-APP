import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../animations/scale_tap_animation.dart';

enum ButtonVariant { primary, secondary, outlined, text }

enum ButtonSize { small, medium, large }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final ButtonSize size;
  final Widget? icon;
  final bool isFullWidth;
  final bool enableAnimation;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.medium,
    this.icon,
    this.isFullWidth = false,
    this.enableAnimation = true,
  });

  @override
  Widget build(BuildContext context) {
    final content = icon != null
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              icon!,
              const SizedBox(width: AppSpacing.spacing2),
              Text(text),
            ],
          )
        : Text(text);

    final double height = size == ButtonSize.large
        ? AppSpacing.buttonHeightLg
        : size == ButtonSize.medium
            ? AppSpacing.buttonHeightMd
            : AppSpacing.buttonHeightSm;

    final textStyle = size == ButtonSize.large
        ? AppTextStyles.buttonLarge
        : size == ButtonSize.medium
            ? AppTextStyles.buttonMedium
            : AppTextStyles.buttonSmall;

    Widget button;

    switch (variant) {
      case ButtonVariant.primary:
        button = ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(isFullWidth ? double.infinity : 0, height),
            textStyle: textStyle,
          ),
          child: content,
        );
        break;
      case ButtonVariant.secondary:
        button = ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.backgroundWhite,
            foregroundColor: AppColors.primaryBlue,
            minimumSize: Size(isFullWidth ? double.infinity : 0, height),
            textStyle: textStyle,
          ),
          child: content,
        );
        break;
      case ButtonVariant.outlined:
        button = OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            minimumSize: Size(isFullWidth ? double.infinity : 0, height),
            textStyle: textStyle,
          ),
          child: content,
        );
        break;
      case ButtonVariant.text:
        button = TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            minimumSize: Size(isFullWidth ? double.infinity : 0, height),
            textStyle: textStyle,
          ),
          child: content,
        );
        break;
    }

    // Wrap with scale animation if enabled and button is active
    if (enableAnimation && onPressed != null) {
      return ScaleTapAnimation(
        onTap: onPressed,
        child: AbsorbPointer(child: button),
      );
    }

    return button;
  }
}
