import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_constants.dart';

/// Full-width primary button with gradient background and optional loading state.
/// This is the main CTA button used throughout BioPay.
///
/// Usage:
/// ```dart
/// PrimaryButton(
///   label: 'Continue',
///   onPressed: () {},
///   isLoading: false,
/// )
/// ```
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,
    this.icon,
    this.height = AppConstants.buttonHeight,
    this.gradient,
  });

  final String   label;
  final VoidCallback? onPressed;
  final bool     isLoading;
  final bool     enabled;
  final IconData? icon;
  final double   height;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final isDisabled = !enabled || isLoading || onPressed == null;

    return AnimatedOpacity(
      opacity:  isDisabled ? 0.6 : 1.0,
      duration: AppConstants.durationFast,
      child: Container(
        height:     height,
        decoration: BoxDecoration(
          gradient:     isDisabled
              ? const LinearGradient(colors: [Color(0xFF9CA3AF), Color(0xFF9CA3AF)])
              : (gradient ?? AppColors.primaryGradient),
          borderRadius: BorderRadius.circular(AppConstants.radiusL),
          boxShadow:    isDisabled ? [] : AppColors.cardShadow,
        ),
        child: Material(
          color:        Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.radiusL),
          child: InkWell(
            onTap:        isDisabled ? null : onPressed,
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
            splashColor:  Colors.white.withOpacity(0.15),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      width:  22,
                      height: 22,
                      child:  CircularProgressIndicator(
                        color:       Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (icon != null) ...[
                          Icon(icon, color: Colors.white, size: 20),
                          const SizedBox(width: 8),
                        ],
                        Text(label, style: AppTypography.labelLarge),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
