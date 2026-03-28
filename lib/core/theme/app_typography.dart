import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// BioPay typography system built on Poppins.
/// Use these text styles throughout the app for consistency.
class AppTypography {
  AppTypography._();

  // ─── Base Font ──────────────────────────────────────────────────────────────
  static String get fontFamily => GoogleFonts.poppins().fontFamily ?? 'Poppins';

  // ─── Display ────────────────────────────────────────────────────────────────
  static TextStyle get displayLarge => GoogleFonts.poppins(
    fontSize:   32,
    fontWeight: FontWeight.w700,
    color:      AppColors.textPrimary,
    height:     1.2,
    letterSpacing: -0.5,
  );

  static TextStyle get displayMedium => GoogleFonts.poppins(
    fontSize:   26,
    fontWeight: FontWeight.w700,
    color:      AppColors.textPrimary,
    height:     1.3,
    letterSpacing: -0.3,
  );

  // ─── Headline ───────────────────────────────────────────────────────────────
  static TextStyle get headlineLarge => GoogleFonts.poppins(
    fontSize:   22,
    fontWeight: FontWeight.w600,
    color:      AppColors.textPrimary,
    height:     1.35,
  );

  static TextStyle get headlineMedium => GoogleFonts.poppins(
    fontSize:   18,
    fontWeight: FontWeight.w600,
    color:      AppColors.textPrimary,
    height:     1.4,
  );

  static TextStyle get headlineSmall => GoogleFonts.poppins(
    fontSize:   16,
    fontWeight: FontWeight.w600,
    color:      AppColors.textPrimary,
    height:     1.45,
  );

  // ─── Title ──────────────────────────────────────────────────────────────────
  static TextStyle get titleMedium => GoogleFonts.poppins(
    fontSize:   15,
    fontWeight: FontWeight.w500,
    color:      AppColors.textPrimary,
    height:     1.5,
  );

  static TextStyle get titleSmall => GoogleFonts.poppins(
    fontSize:   13,
    fontWeight: FontWeight.w500,
    color:      AppColors.textSecondary,
    height:     1.5,
  );

  // ─── Body ───────────────────────────────────────────────────────────────────
  static TextStyle get bodyLarge => GoogleFonts.poppins(
    fontSize:   16,
    fontWeight: FontWeight.w400,
    color:      AppColors.textPrimary,
    height:     1.6,
  );

  static TextStyle get bodyMedium => GoogleFonts.poppins(
    fontSize:   14,
    fontWeight: FontWeight.w400,
    color:      AppColors.textSecondary,
    height:     1.6,
  );

  static TextStyle get bodySmall => GoogleFonts.poppins(
    fontSize:   12,
    fontWeight: FontWeight.w400,
    color:      AppColors.textSecondary,
    height:     1.6,
  );

  // ─── Label / Button ─────────────────────────────────────────────────────────
  static TextStyle get labelLarge => GoogleFonts.poppins(
    fontSize:   15,
    fontWeight: FontWeight.w600,
    color:      AppColors.textOnDark,
    letterSpacing: 0.3,
  );

  static TextStyle get labelMedium => GoogleFonts.poppins(
    fontSize:   13,
    fontWeight: FontWeight.w500,
    color:      AppColors.textPrimary,
    letterSpacing: 0.2,
  );

  static TextStyle get labelSmall => GoogleFonts.poppins(
    fontSize:   11,
    fontWeight: FontWeight.w500,
    color:      AppColors.textHint,
    letterSpacing: 0.4,
  );

  // ─── Overline ───────────────────────────────────────────────────────────────
  static TextStyle get overline => GoogleFonts.poppins(
    fontSize:   10,
    fontWeight: FontWeight.w600,
    color:      AppColors.textHint,
    letterSpacing: 1.2,
  );

  // ─── Convenience: On Dark Background ────────────────────────────────────────
  static TextStyle get displayLargeOnDark =>
      displayLarge.copyWith(color: AppColors.textOnDark);

  static TextStyle get headlineLargeOnDark =>
      headlineLarge.copyWith(color: AppColors.textOnDark);

  static TextStyle get bodyMediumOnDark =>
      bodyMedium.copyWith(color: AppColors.textOnDark.withOpacity(0.7));

  // ─── Backward-Compatible Aliases ─────────────────────────────────────────
  /// heading1 → displayLarge
  static TextStyle get heading1 => displayLarge;
  /// heading2 → headlineLarge
  static TextStyle get heading2 => headlineLarge;
  /// heading3 → headlineSmall
  static TextStyle get heading3 => headlineSmall;
  /// bodyText → bodyMedium
  static TextStyle get bodyText => bodyMedium;
  /// caption → labelSmall
  static TextStyle get caption => labelSmall;
  /// buttonText → labelLarge
  static TextStyle get buttonText => labelLarge;
}
