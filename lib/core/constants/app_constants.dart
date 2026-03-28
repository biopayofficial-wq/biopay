/// BioPay application-wide constants.
/// Centralizes spacing, radius, durations, and sizing tokens.
class AppConstants {
  AppConstants._();

  // ── App Meta ─────────────────────────────────────────────────────────────
  static const String appName    = 'BioPay';
  static const String appVersion = '1.0.0';

  // ── Padding / Spacing ────────────────────────────────────────────────────
  static const double paddingXS  =  4.0;
  static const double paddingS   =  8.0;
  static const double paddingM   = 16.0;
  static const double paddingL   = 24.0;
  static const double paddingXL  = 32.0;
  static const double paddingXXL = 48.0;

  /// Standard horizontal screen padding
  static const double screenPadding = 24.0;

  // ── Border Radius ────────────────────────────────────────────────────────
  static const double radiusXS  =  4.0;
  static const double radiusS   =  8.0;
  static const double radiusM   = 12.0;
  static const double radiusL   = 16.0;
  static const double radiusXL  = 24.0;
  static const double radiusXXL = 32.0;
  static const double radiusFull = 999.0; // Fully rounded / pill

  // ── Icon Sizes ──────────────────────────────────────────────────────────
  static const double iconS  = 16.0;
  static const double iconM  = 24.0;
  static const double iconL  = 32.0;
  static const double iconXL = 48.0;

  // ── Button ──────────────────────────────────────────────────────────────
  static const double buttonHeight = 56.0;
  static const double buttonHeightS = 44.0;

  // ── Input ────────────────────────────────────────────────────────────────
  static const double inputHeight = 56.0;

  // ── Animations / Durations ──────────────────────────────────────────────
  static const Duration durationFast   = Duration(milliseconds: 150);
  static const Duration durationNormal = Duration(milliseconds: 300);
  static const Duration durationSlow   = Duration(milliseconds: 600);

  /// Splash screen hold duration before auto-navigation
  static const Duration splashDuration = Duration(milliseconds: 2500);

  /// OTP countdown timer
  static const int otpResendSeconds = 60;

  // ── OTP ─────────────────────────────────────────────────────────────────
  static const int otpLength = 6;
}
