import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/wallet/models/wallet_transaction_models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;
  final VoidCallback? onTap;

  const TransactionItem({
    Key? key,
    required this.transaction,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userId = Supabase.instance.client.auth.currentUser?.id;
    final isCredit = transaction.receiverId == userId;
    final color = isCredit ? AppColors.success : AppColors.error;
    final prefix = isCredit ? '+' : '-';
    
    // Dynamic title based on direction
    final title = isCredit 
        ? 'Received from ${transaction.senderName ?? 'User'}' 
        : 'Paid to ${transaction.receiverName ?? 'User'}';

    // Simple date formatting
    final String dateStr = 
        '${transaction.createdAt.day}/${transaction.createdAt.month}/${transaction.createdAt.year}';

    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: AppColors.backgroundLight,
          shape: BoxShape.circle,
        ),
        child: Icon(
          isCredit ? Icons.arrow_downward : Icons.arrow_upward,
          color: isCredit ? AppColors.success : AppColors.error,
          size: 24,
        ),
      ),
      title: Text(
        title,
        style: AppTypography.bodyText.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        '$dateStr • ${transaction.status.toUpperCase()}',
        style: AppTypography.caption.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      trailing: Text(
        '$prefix ₹${transaction.amount.toStringAsFixed(2)}',
        style: AppTypography.bodyText.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
