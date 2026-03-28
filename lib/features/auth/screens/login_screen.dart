import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/secondary_button.dart';
import '../widgets/auth_header.dart';
import '../widgets/phone_input.dart';
import '../services/auth_service.dart';

/// BioPay Login Screen.
/// Sends Supabase OTP to the provided phone number.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey   = GlobalKey<FormState>();
  final _phoneCtrl = TextEditingController();
  bool  _isLoading = false;

  Future<void> _onContinue() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final phone  = _phoneCtrl.text.trim();
    final result = await AuthService.instance.sendOtp(phone);

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result.success) {
      Navigator.of(context).pushNamed(
        AppRouter.otp,
        arguments: {'phone': phone},
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:  Text(result.errorMessage ?? 'Failed to send OTP.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  Future<void> _onBiometric() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:  Text('Biometric authentication coming soon'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.screenPadding),
          child:   Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // Header
                const AuthHeader(
                  title:    AppStrings.welcome,
                  subtitle: AppStrings.welcomeSubtitle,
                  showBack: false,
                ),

                const SizedBox(height: 40),

                // Decorative card split into form section
                Container(
                  padding:    const EdgeInsets.all(AppConstants.paddingL),
                  decoration: BoxDecoration(
                    color:        AppColors.backgroundWhite,
                    borderRadius: BorderRadius.circular(AppConstants.radiusXL),
                    boxShadow:    AppColors.cardShadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Phone input
                      PhoneInput(
                        controller: _phoneCtrl,
                        validator:  Validators.phone,
                      ),

                      const SizedBox(height: 28),

                      // Send OTP / Login
                      PrimaryButton(
                        label:     'Send OTP',
                        onPressed: _onContinue,
                        isLoading: _isLoading,
                      ),

                      const SizedBox(height: 20),

                      // Divider
                      Row(
                        children: [
                          const Expanded(child: Divider()),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child:   Text('or',
                              style: AppTypography.bodySmall,
                            ),
                          ),
                          const Expanded(child: Divider()),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Biometric login button
                      SecondaryButton(
                        label:     AppStrings.loginBiometric,
                        onPressed: _onBiometric,
                        icon:      Icons.fingerprint_rounded,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Sign up link
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppStrings.dontHaveAccount,
                        style: AppTypography.bodyMedium,
                      ),
                      GestureDetector(
                        onTap: () =>
                            Navigator.of(context).pushNamed(AppRouter.signup),
                        child: Text(AppStrings.signUp,
                          style: AppTypography.bodyMedium.copyWith(
                            color:      AppColors.primaryDark,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Trust note
                _TrustBadge(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Small security trust indicator shown at bottom of auth screens.
class _TrustBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingM,
        vertical:   AppConstants.paddingS,
      ),
      decoration: BoxDecoration(
        color:        AppColors.success.withOpacity(0.08),
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.lock_outline_rounded,
            color: AppColors.success, size: 16),
          const SizedBox(width: 8),
          Text(
            'Bank-grade security & end-to-end encryption',
            style: AppTypography.labelSmall.copyWith(color: AppColors.success),
          ),
        ],
      ),
    );
  }
}
