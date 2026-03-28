import 'package:flutter/material.dart';

/// BioPay global color palette.
/// All colors are defined here as a single source of truth.
/// Never hard-code colors anywhere else in the app.
class AppColors {
  AppColors._();

  // ─── Primary Brand ─────────────────────────────────────────────────────────
  static const Color primaryDark   = Color(0xFF0D1B4B); // Deep navy
  static const Color primaryMid    = Color(0xFF1A3072); // Lighter navy
  static const Color accent        = Color(0xFF00D2D3); // Cyan accent
  static const Color accentLight   = Color(0xFF7FFFD4); // Aquamarine

  // ─── Backgrounds ───────────────────────────────────────────────────────────
  static const Color backgroundLight  = Color(0xFFF5F7FA); // Main background
  static const Color backgroundWhite  = Color(0xFFFFFFFF);
  static const Color backgroundCard   = Color(0xFFFFFFFF);
  static const Color backgroundDark   = Color(0xFF0A0F2C); // Dark screen bg

  // ─── Semantic ──────────────────────────────────────────────────────────────
  static const Color success  = Color(0xFF10B981); // Emerald green
  static const Color warning  = Color(0xFFF59E0B); // Amber
  static const Color error    = Color(0xFFEF4444); // Red
  static const Color info     = Color(0xFF3B82F6); // Blue

  // ─── Text ──────────────────────────────────────────────────────────────────
  static const Color textPrimary   = Color(0xFF0D1B4B); // Same as brand
  static const Color textSecondary = Color(0xFF6B7280); // Medium grey
  static const Color textHint      = Color(0xFFB0B7C3); // Light grey
  static const Color textOnDark    = Color(0xFFFFFFFF);
  static const Color textOnAccent  = Color(0xFF0D1B4B);

  // ─── Borders & Dividers ────────────────────────────────────────────────────
  static const Color border       = Color(0xFFE5E7EB);
  static const Color divider      = Color(0xFFF3F4F6);
  static const Color inputBorder  = Color(0xFFD1D5DB);

  // ─── Gradients ─────────────────────────────────────────────────────────────
  static const Gradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end:   Alignment.bottomRight,
    colors: [primaryDark, primaryMid],
  );

  static const Gradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end:   Alignment.bottomRight,
    colors: [accent, accentLight],
  );

  static const Gradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end:   Alignment.bottomCenter,
    colors: [primaryDark, Color(0xFF0F3460)],
  );

  // ─── Shadows ───────────────────────────────────────────────────────────────
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color:       primaryDark.withOpacity(0.08),
      blurRadius:  20,
      offset:      const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> get buttonShadow => [
    BoxShadow(
      color:       accent.withOpacity(0.35),
      blurRadius:  16,
      offset:      const Offset(0, 6),
    ),
  ];
}
