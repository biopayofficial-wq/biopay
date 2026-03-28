import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';

/// Reusable auth screen header with optional back button, title, and subtitle.
/// Used on Login, Signup, and OTP screens.
class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showBack = true,
    this.dark     = false,
  });

  final String  title;
  final String? subtitle;
  final bool    showBack;
  final bool    dark; // true for dark-background screens

  @override
  Widget build(BuildContext context) {
    final titleColor    = dark ? AppColors.textOnDark     : AppColors.textPrimary;
    final subtitleColor = dark ? AppColors.textOnDark.withOpacity(0.7) : AppColors.textSecondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Back button
        if (showBack)
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width:  40,
              height: 40,
              decoration: BoxDecoration(
                color:        dark
                    ? Colors.white.withOpacity(0.15)
                    : AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(AppConstants.radiusM),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: titleColor,
                size:  18,
              ),
            ),
          ),

        SizedBox(height: showBack ? AppConstants.paddingL : 0),

        // Title
        Text(title, style: AppTypography.displayMedium.copyWith(color: titleColor)),

        // Subtitle
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(subtitle!, style: AppTypography.bodyMedium.copyWith(color: subtitleColor)),
        ],
      ],
    );
  }
}
