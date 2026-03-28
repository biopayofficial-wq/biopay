import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

class WalletBalanceCard extends StatelessWidget {
  final double balance;
  final VoidCallback onAddMoneyTap;

  const WalletBalanceCard({
    Key? key,
    required this.balance,
    required this.onAddMoneyTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(24.0),
        boxShadow: AppColors.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Wallet Balance',
                style: AppTypography.bodyText.copyWith(
                  color: AppColors.textHint,
                ),
              ),
              const Icon(
                Icons.account_balance_wallet_outlined,
                color: AppColors.textHint,
                size: 24,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '₹ ${balance.toStringAsFixed(2)}',
            style: AppTypography.heading2.copyWith(
              color: AppColors.textOnDark,
              fontSize: 36,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onAddMoneyTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: AppColors.textOnAccent,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              icon: const Icon(Icons.add, size: 20),
              label: Text(
                'Add Money',
                style: AppTypography.buttonText.copyWith(
                  color: AppColors.textOnAccent,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
