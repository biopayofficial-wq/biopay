import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';

/// Payments Screen — Phase 1 Placeholder.
/// Full QR scan + merchant payment flow will be implemented in Phase 2.
class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Pay')),
      body: _PlaceholderContent(
        icon:    Icons.qr_code_scanner_rounded,
        title:   'Scan & Pay',
        message: 'QR code payment flow coming in the next phase.',
      ),
    );
  }
}

/// Reusable coming-soon placeholder content widget.
class _PlaceholderContent extends StatelessWidget {
  const _PlaceholderContent({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String   title;
  final String   message;

  @override
  Widget build(BuildContext context) {
    return Center(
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
            child: Icon(icon, color: AppColors.primaryDark, size: 38),
          ),
          const SizedBox(height: 20),
          Text(title, style: AppTypography.headlineMedium),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            child:   Text(message,
              style:     AppTypography.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
