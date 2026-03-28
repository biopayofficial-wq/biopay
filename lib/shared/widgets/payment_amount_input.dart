import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

class PaymentAmountInput extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String)? onChanged;

  const PaymentAmountInput({
    Key? key,
    required this.controller,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '₹',
            style: AppTypography.heading1.copyWith(
              color: AppColors.textSecondary,
              fontSize: 40,
            ),
          ),
          const SizedBox(width: 8),
          IntrinsicWidth(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: AppTypography.heading1.copyWith(
                color: AppColors.textPrimary,
                fontSize: 48,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: '0.00',
                hintStyle: AppTypography.heading1.copyWith(
                  color: AppColors.textHint,
                  fontSize: 48,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
