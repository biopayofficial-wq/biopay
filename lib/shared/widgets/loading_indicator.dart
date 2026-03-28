import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Centered circular progress indicator using BioPay accent color.
/// Can be overlaid on a screen or embedded inline.
///
/// Usage:
/// ```dart
/// const LoadingIndicator()
/// // or full-screen overlay:
/// LoadingIndicator.fullScreen()
/// ```
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({
    super.key,
    this.color,
    this.size = 36.0,
    this.strokeWidth = 3.0,
  });

  final Color? color;
  final double size;
  final double strokeWidth;

  /// Full-screen transparent loading overlay.
  static Widget fullScreen({Color? color}) {
    return Container(
      color: Colors.black.withOpacity(0.3),
      child: Center(
        child: Container(
          width:  80,
          height: 80,
          decoration: BoxDecoration(
            color:        Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: LoadingIndicator(color: color),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width:  size,
        height: size,
        child:  CircularProgressIndicator(
          color:       color ?? AppColors.accent,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}
