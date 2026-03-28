import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/text_input_field.dart';
import '../widgets/auth_header.dart';
import '../widgets/phone_input.dart';

/// BioPay Signup Screen.
/// Collects full name + phone number for new user registration.
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey   = GlobalKey<FormState>();
  final _nameCtrl  = TextEditingController();
  final _phoneCtrl = TextEditingController();
  bool  _isLoading = false;

  Future<void> _onRegister() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _isLoading = false);

    Navigator.of(context).pushNamed(
      AppRouter.otp,
      arguments: {
        'phone': _phoneCtrl.text.trim(),
        'name':  _nameCtrl.text.trim(),
      },
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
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

                // Header with back navigation
                const AuthHeader(
                  title:    AppStrings.createAccount,
                  subtitle: AppStrings.createSubtitle,
                  showBack: true,
                ),

                const SizedBox(height: 40),

                // Form card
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
                      // Full name
                      TextInputField(
                        label:          AppStrings.fullName,
                        hint:           AppStrings.fullNameHint,
                        controller:     _nameCtrl,
                        validator:      Validators.fullName,
                        textInputAction: TextInputAction.next,
                        keyboardType:   TextInputType.name,
                        prefixIcon: const Icon(
                          Icons.person_outline_rounded,
                          color: AppColors.textHint,
                          size:  20,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Phone number
                      PhoneInput(
                        controller: _phoneCtrl,
                        validator:  Validators.phone,
                      ),

                      const SizedBox(height: 28),

                      // Terms note
                      _TermsNote(),

                      const SizedBox(height: 16),

                      // Create account button
                      PrimaryButton(
                        label:     'Create Account',
                        onPressed: _onRegister,
                        isLoading: _isLoading,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Already have account
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppStrings.haveAnAccount,
                        style: AppTypography.bodyMedium,
                      ),
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Text(AppStrings.signIn,
                          style: AppTypography.bodyMedium.copyWith(
                            color:      AppColors.primaryDark,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Terms of service note shown before sign-up submit.
class _TermsNote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: AppTypography.bodySmall,
        children: const [
          TextSpan(text: 'By creating an account, you agree to our '),
          TextSpan(
            text:  'Terms of Service',
            style: TextStyle(
              color:       AppColors.primaryDark,
              fontWeight:  FontWeight.w600,
            ),
          ),
          TextSpan(text: ' and '),
          TextSpan(
            text:  'Privacy Policy',
            style: TextStyle(
              color:       AppColors.primaryDark,
              fontWeight:  FontWeight.w600,
            ),
          ),
          TextSpan(text: '.'),
        ],
      ),
    );
  }
}
