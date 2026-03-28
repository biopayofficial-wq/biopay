import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';

/// Reusable rounded card container with shadow.
/// Wraps content in a styled white card matching the BioPay design system.
///
/// Usage:
/// ```dart
/// CardContainer(
///   child: Text('Content here'),
///   padding: EdgeInsets.all(16),
/// )
/// ```
class CardContainer extends StatelessWidget {
  const CardContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.color,
    this.borderRadius,
    this.shadows,
    this.gradient,
    this.border,
    this.onTap,
  });

  final Widget        child;
  final EdgeInsets?   padding;
  final EdgeInsets?   margin;
  final Color?        color;
  final double?       borderRadius;
  final List<BoxShadow>? shadows;
  final Gradient?     gradient;
  final Border?       border;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? AppConstants.radiusL;

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color:        gradient == null ? (color ?? AppColors.backgroundCard) : null,
        gradient:     gradient,
        borderRadius: BorderRadius.circular(radius),
        boxShadow:    shadows ?? AppColors.cardShadow,
        border:       border,
      ),
      child: Material(
        color:        Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          onTap:        onTap,
          borderRadius: BorderRadius.circular(radius),
          splashColor:  onTap != null
              ? AppColors.primaryDark.withOpacity(0.04)
              : Colors.transparent,
          child: Padding(
            padding: padding ?? const EdgeInsets.all(AppConstants.paddingM),
            child:   child,
          ),
        ),
      ),
    );
  }
}
