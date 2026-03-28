import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../wallet/providers/wallet_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/transaction_item.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = context.watch<WalletProvider>().transactions;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: Text(
          'Transaction History',
          style: AppTypography.heading3.copyWith(color: AppColors.textPrimary),
        ),
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: transactions.isEmpty
          ? Center(
              child: Text(
                'No transactions yet.',
                style:
                    AppTypography.bodyText.copyWith(color: AppColors.textHint),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(24.0),
              itemCount: transactions.length,
              separatorBuilder: (_, __) =>
                  const Divider(color: AppColors.divider),
              itemBuilder: (context, index) {
                return TransactionItem(
                  transaction: transactions[index],
                  onTap: () {
                    // Could show transaction details
                  },
                );
              },
            ),
    );
  }
}
