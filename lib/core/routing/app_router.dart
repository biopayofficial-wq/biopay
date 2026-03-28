import 'package:flutter/material.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/signup_screen.dart';
import '../../features/auth/screens/otp_screen.dart';
import '../../features/wallet/screens/wallet_screen.dart';
import '../../features/payments/screens/qr_scanner_screen.dart';
import '../../features/payments/screens/send_money_screen.dart';
import '../../features/transactions/screens/transaction_history_screen.dart';
import '../../features/payments/screens/payment_success_screen.dart';
import '../../features/wallet/screens/notification_screen.dart';
import '../../features/kyc/screens/kyc_verification_screen.dart';

/// BioPay named route definitions.
/// All navigation goes through named routes for consistency and testability.
/// Routes are organized by feature module.
class AppRouter {
  AppRouter._();

  // ── Route Names ────────────────────────────────────────────────────────────
  static const String splash      = '/';
  static const String onboarding  = '/onboarding';
  static const String login       = '/login';
  static const String signup      = '/signup';
  static const String otp         = '/otp';
  static const String home        = '/home';
  static const String qrScanner   = '/qr_scanner';
  static const String sendMoney   = '/send_money';
  static const String transactionHistory = '/transaction_history';
  static const String paymentSuccess = '/payment_success';
  static const String notifications  = '/notifications';
  static const String kycVerification = '/kyc-verification';

  // ── Route Map ─────────────────────────────────────────────────────────────
  static Map<String, WidgetBuilder> get routes => {
    splash:     (_) => const SplashScreen(),
    onboarding: (_) => const OnboardingScreen(),
    login:      (_) => const LoginScreen(),
    signup:     (_) => const SignupScreen(),
    otp:        (_) => const OtpScreen(),
    home:       (_) => const WalletScreen(),
    // Phase 2 Routes
    qrScanner:  (_) => const QRScannerScreen(),
    sendMoney:  (_) => const SendMoneyScreen(),
    transactionHistory: (_) => const TransactionHistoryScreen(),
    paymentSuccess: (_) => const PaymentSuccessScreen(),
    notifications: (_) => const NotificationScreen(),
    kycVerification: (_) => const KycVerificationScreen(),
  };

  // ── Custom Page Transitions ──────────────────────────────────────────────
  /// Fade transition — used for major screen changes (e.g., splash → onboarding).
  static Route<dynamic> fadeRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder:     (_, __, ___) => page,
      transitionDuration: const Duration(milliseconds: 400),
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  /// Slide-up transition — used for modal-like flows (e.g., OTP screen).
  static Route<dynamic> slideUpRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionDuration: const Duration(milliseconds: 350),
      transitionsBuilder: (_, animation, __, child) {
        final tween = Tween(begin: const Offset(0, 1), end: Offset.zero)
            .chain(CurveTween(curve: Curves.easeOutCubic));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
