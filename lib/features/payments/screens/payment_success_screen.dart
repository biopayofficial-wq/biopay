import 'package:flutter/material.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/primary_button.dart';

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // We can extract args if passed, e.g., {'amount': 500, 'recipient': 'John'}
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ?? {};
    final double amount = args['amount'] ?? 0.0;
    final String recipient = args['recipient'] ?? 'Unknown Recipient';

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              
              // Success Icon
              Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(
                    Icons.check_circle,
                    color: AppColors.success,
                    size: 80,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              
              Text(
                'Payment Successful!',
                textAlign: TextAlign.center,
                style: AppTypography.heading2.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 16),
              
              Text(
                '₹ ${amount.toStringAsFixed(2)}',
                textAlign: TextAlign.center,
                style: AppTypography.heading1.copyWith(
                  color: AppColors.accent,
                  fontSize: 48,
                ),
              ),
              const SizedBox(height: 16),
              
              Text(
                'has been securely sent to\n$recipient',
                textAlign: TextAlign.center,
                style: AppTypography.bodyText.copyWith(color: AppColors.textHint),
              ),
              
              const Spacer(),
              
              PrimaryButton(
                label: 'Done',
                onPressed: () {
                  // Pop back to HomeDashboard
                  Navigator.of(context).popUntil((route) => route.settings.name == AppRouter.home);
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
