import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_constants.dart';

/// Outlined secondary button used for alternative actions.
/// Pairs with [PrimaryButton] to create clear action hierarchy.
///
/// Usage:
/// ```dart
/// SecondaryButton(
///   label: 'Skip',
///   onPressed: () {},
/// )
/// ```
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.enabled   = true,
    this.icon,
    this.height = AppConstants.buttonHeight,
    this.foregroundColor,
    this.borderColor,
  });

  final String    label;
  final VoidCallback? onPressed;
  final bool      isLoading;
  final bool      enabled;
  final IconData? icon;
  final double    height;
  final Color?    foregroundColor;
  final Color?    borderColor;

  @override
  Widget build(BuildContext context) {
    final isDisabled = !enabled || isLoading || onPressed == null;
    final fgColor    = foregroundColor ?? AppColors.primaryDark;
    final bdColor    = borderColor     ?? AppColors.primaryDark;

    return SizedBox(
      height: height,
      child: OutlinedButton(
        onPressed: isDisabled ? null : onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: fgColor,
          side:            BorderSide(color: isDisabled ? AppColors.border : bdColor, width: 1.5),
          shape:           RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
          ),
          minimumSize: const Size(double.infinity, 0),
        ),
        child: isLoading
            ? SizedBox(
                width:  22,
                height: 22,
                child:  CircularProgressIndicator(
                  color:       fgColor,
                  strokeWidth: 2.5,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20, color: fgColor),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    label,
                    style: AppTypography.labelLarge.copyWith(color: fgColor),
                  ),
                ],
              ),
      ),
    );
  }
}
