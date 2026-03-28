import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'core/routing/app_router.dart';

// New Providers
import 'features/wallet/providers/wallet_provider.dart';
import 'features/payments/providers/payment_provider.dart';
import 'features/kyc/providers/kyc_provider.dart';

/// Root application widget.
/// Checks for an existing Supabase session and routes accordingly.
class BioPay extends StatelessWidget {
  const BioPay({super.key});

  /// Returns [AppRouter.home] if a valid session exists, otherwise [AppRouter.splash].
  String get _initialRoute {
    final session = Supabase.instance.client.auth.currentSession;
    return session != null ? AppRouter.home : AppRouter.splash;
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WalletProvider()),
        ChangeNotifierProvider(create: (_) => PaymentProvider()),
        ChangeNotifierProvider(create: (_) => KycProvider()),
      ],
      child: MaterialApp(
        // ── App identity ─────────────────────────────────────────────────────
        title:                      AppConstants.appName,
        debugShowCheckedModeBanner: false,

        // ── Global theme ─────────────────────────────────────────────────────
        theme: AppTheme.light,

        // ── Navigation ───────────────────────────────────────────────────────
        // Skip splash/login entirely when the user is already authenticated
        initialRoute:    _initialRoute,
        routes:          AppRouter.routes,

        // ── Unknown route fallback ───────────────────────────────────────────
        onGenerateRoute: (settings) {
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              body: Center(
                child: Text('404 — Route "${settings.name}" not found'),
              ),
            ),
          );
        },
      ),
    );
  }
}
