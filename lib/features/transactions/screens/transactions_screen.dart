import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';

/// Transactions Screen — Phase 1 Placeholder.
/// Full paginated transaction history with filters will be in Phase 2.
class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Transaction History')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width:  80,
              height: 80,
              decoration: BoxDecoration(
                color:        AppColors.primaryDark.withOpacity(0.08),
                borderRadius: BorderRadius.circular(AppConstants.radiusXL),
              ),
              child: const Icon(Icons.receipt_long_rounded,
                color: AppColors.primaryDark, size: 38),
            ),
            const SizedBox(height: 20),
            Text('Transaction History', style: AppTypography.headlineMedium),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48),
              child:   Text(
                'Full transaction history with filters coming in Phase 2.',
                style:     AppTypography.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
