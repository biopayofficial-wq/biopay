import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';

/// Profile Screen — Phase 1 Placeholder.
/// Full profile management, biometric settings, KYC will be in Phase 2.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Avatar
            Container(
              width:  80,
              height: 80,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape:    BoxShape.circle,
              ),
              child: const Center(
                child: Text('A',
                  style: TextStyle(
                    color:      Colors.white,
                    fontSize:   32,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Alex Johnson', style: AppTypography.headlineMedium),
            const SizedBox(height: 4),
            Text('+91 98765 43210', style: AppTypography.bodyMedium),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              child:   Text(
                'Full profile management, biometric settings and KYC verification coming in Phase 2.',
                style:     AppTypography.bodySmall,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
