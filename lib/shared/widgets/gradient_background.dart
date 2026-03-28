import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Gradient scaffold background wrapper.
/// Use for dark hero screens (Splash, Onboarding header).
///
/// Usage:
/// ```dart
/// GradientBackground(
///   gradient: AppColors.primaryGradient,
///   child: myContent,
/// )
/// ```
class GradientBackground extends StatelessWidget {
  const GradientBackground({
    super.key,
    required this.child,
    this.gradient,
    this.safeArea = true,
  });

  final Widget    child;
  final Gradient? gradient;
  final bool      safeArea;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      width:      double.infinity,
      height:     double.infinity,
      decoration: BoxDecoration(
        gradient: gradient ?? AppColors.heroGradient,
      ),
      child: child,
    );

    return safeArea ? SafeArea(child: content) : content;
  }
}
