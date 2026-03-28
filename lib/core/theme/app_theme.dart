import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_typography.dart';

/// BioPay global theme.
/// Applied at the top-level MaterialApp widget via [AppTheme.light].
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);

    return base.copyWith(
      // ── Color Scheme ─────────────────────────────────────────────────────
      colorScheme: const ColorScheme.light(
        primary:        AppColors.primaryDark,
        secondary:      AppColors.accent,
        surface:        AppColors.backgroundLight,
        error:          AppColors.error,
        onPrimary:      AppColors.textOnDark,
        onSecondary:    AppColors.textOnAccent,
        onSurface:      AppColors.textPrimary,
        onError:        AppColors.textOnDark,
      ),

      scaffoldBackgroundColor: AppColors.backgroundLight,

      // ── Typography ───────────────────────────────────────────────────────
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).copyWith(
        displayLarge:   AppTypography.displayLarge,
        displayMedium:  AppTypography.displayMedium,
        headlineLarge:  AppTypography.headlineLarge,
        headlineMedium: AppTypography.headlineMedium,
        headlineSmall:  AppTypography.headlineSmall,
        titleMedium:    AppTypography.titleMedium,
        titleSmall:     AppTypography.titleSmall,
        bodyLarge:      AppTypography.bodyLarge,
        bodyMedium:     AppTypography.bodyMedium,
        bodySmall:      AppTypography.bodySmall,
        labelLarge:     AppTypography.labelLarge,
        labelMedium:    AppTypography.labelMedium,
        labelSmall:     AppTypography.labelSmall,
      ),

      // ── App Bar ──────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor:  AppColors.backgroundWhite,
        foregroundColor:  AppColors.textPrimary,
        elevation:        0,
        centerTitle:      true,
        titleTextStyle:   AppTypography.headlineSmall,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),

      // ── Card ─────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color:       AppColors.backgroundCard,
        elevation:   0,
        shape:       RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin:      EdgeInsets.zero,
      ),

      // ── Input Decoration ─────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled:           true,
        fillColor:        AppColors.backgroundWhite,
        hintStyle:        AppTypography.bodyMedium,
        contentPadding:   const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:   const BorderSide(color: AppColors.inputBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:   const BorderSide(color: AppColors.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:   const BorderSide(color: AppColors.primaryDark, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:   const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:   const BorderSide(color: AppColors.error, width: 2),
        ),
      ),

      // ── Elevated Button ──────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor:  AppColors.primaryDark,
          foregroundColor:  AppColors.textOnDark,
          minimumSize:      const Size(double.infinity, 56),
          shape:            RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle:        AppTypography.labelLarge,
          elevation:        0,
        ),
      ),

      // ── Outlined Button ──────────────────────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor:  AppColors.primaryDark,
          minimumSize:      const Size(double.infinity, 56),
          shape:            RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          side: const BorderSide(color: AppColors.primaryDark, width: 1.5),
          textStyle:        AppTypography.labelLarge.copyWith(
            color: AppColors.primaryDark,
          ),
        ),
      ),

      // ── Text Button ──────────────────────────────────────────────────────
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.accent,
          textStyle:       AppTypography.labelMedium.copyWith(
            color: AppColors.accent,
          ),
        ),
      ),

      // ── Bottom Navigation Bar ────────────────────────────────────────────
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor:      AppColors.backgroundWhite,
        selectedItemColor:    AppColors.primaryDark,
        unselectedItemColor:  AppColors.textHint,
        selectedLabelStyle:   TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w400, fontSize: 11),
        type:                 BottomNavigationBarType.fixed,
        elevation:            8,
      ),

      // ── Divider ──────────────────────────────────────────────────────────
      dividerTheme: const DividerThemeData(
        color:     AppColors.divider,
        thickness: 1,
        space:     1,
      ),

      // ── Icon ─────────────────────────────────────────────────────────────
      iconTheme: const IconThemeData(
        color: AppColors.textPrimary,
        size:  24,
      ),
    );
  }
}
