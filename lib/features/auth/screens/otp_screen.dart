import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routing/app_router.dart';
import '../../../shared/widgets/primary_button.dart';
import '../widgets/auth_header.dart';
import '../services/auth_service.dart';

/// BioPay OTP Verification Screen.
/// Verifies the 6-digit SMS OTP via Supabase authentication.
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _otpCtrl     = TextEditingController();
  bool  _isLoading   = false;
  bool  _hasError    = false;
  String? _errorMsg;
  int   _resendTimer = AppConstants.otpResendSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _resendTimer = AppConstants.otpResendSeconds;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_resendTimer == 0) {
        t.cancel();
      } else {
        setState(() => _resendTimer--);
      }
    });
  }

  // ── Resend OTP ─────────────────────────────────────────────────────────
  Future<void> _onResend() async {
    if (_resendTimer > 0) return;

    final args  = ModalRoute.of(context)?.settings.arguments as Map?;
    final phone = args?['phone'] as String? ?? '';

    _otpCtrl.clear();
    setState(() { _hasError = false; _errorMsg = null; });

    final result = await AuthService.instance.sendOtp(phone);
    if (!mounted) return;

    if (result.success) {
      _startTimer();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:  Text('OTP resent successfully'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:     Text(result.errorMessage ?? 'Failed to resend OTP'),
          behavior:    SnackBarBehavior.floating,
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  // ── Verify OTP ─────────────────────────────────────────────────────────
  Future<void> _onVerify() async {
    final token = _otpCtrl.text.trim();
    if (token.length != AppConstants.otpLength) {
      setState(() { _hasError = true; _errorMsg = 'Please enter the complete 6-digit OTP'; });
      return;
    }

    final args  = ModalRoute.of(context)?.settings.arguments as Map?;
    final phone = args?['phone'] as String? ?? '';

    setState(() { _isLoading = true; _hasError = false; _errorMsg = null; });

    final result = await AuthService.instance.verifyOtp(phone, token);

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result.success) {
      // Replace entire stack — user is now logged in
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRouter.home,
        (route) => false,
      );
    } else {
      setState(() {
        _hasError = true;
        _errorMsg  = result.errorMessage ?? 'Verification failed.';
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args  = ModalRoute.of(context)?.settings.arguments as Map?;
    final phone = args?['phone'] as String? ?? '**********';

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              AuthHeader(
                title:    AppStrings.otpTitle,
                subtitle: '${AppStrings.otpSubtitle} +91 $phone',
                showBack: true,
              ),

              // ── Dev Mode Banner ─────────────────────────────────────────
              // Shown when Supabase Phone Auth (Twilio) is not configured.
              if (AuthService.instance.isLoggedIn == false) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.amber.shade300),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline_rounded, color: Colors.amber.shade800, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Dev mode: enter 123456 to proceed',
                          style: TextStyle(
                            color: Colors.amber.shade900,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 48),

              // OTP icon
              Center(
                child: Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(
                    gradient:  AppColors.primaryGradient,
                    shape:     BoxShape.circle,
                    boxShadow: AppColors.cardShadow,
                  ),
                  child: const Icon(Icons.sms_outlined, color: Colors.white, size: 36),
                ),
              ),

              const SizedBox(height: 40),

              // PIN field
              PinCodeTextField(
                appContext:    context,
                length:        AppConstants.otpLength,
                controller:    _otpCtrl,
                animationType: AnimationType.scale,
                keyboardType:  TextInputType.number,
                autoFocus:     true,
                onChanged:     (_) => setState(() { _hasError = false; _errorMsg = null; }),
                onCompleted:   (_) => _onVerify(),
                pinTheme: PinTheme(
                  shape:             PinCodeFieldShape.box,
                  borderRadius:      BorderRadius.circular(AppConstants.radiusM),
                  fieldHeight:       56,
                  fieldWidth:        48,
                  activeFillColor:   AppColors.backgroundWhite,
                  selectedFillColor: AppColors.backgroundWhite,
                  inactiveFillColor: AppColors.backgroundLight,
                  activeColor:       _hasError ? AppColors.error : AppColors.primaryDark,
                  selectedColor:     AppColors.accent,
                  inactiveColor:     AppColors.inputBorder,
                ),
                textStyle: AppTypography.headlineMedium.copyWith(fontWeight: FontWeight.w700),
                enableActiveFill: true,
                cursorColor: AppColors.primaryDark,
              ),

              // Error message
              if (_hasError && _errorMsg != null) ...[
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    _errorMsg!,
                    style: AppTypography.bodySmall.copyWith(color: AppColors.error),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],

              const SizedBox(height: 36),

              PrimaryButton(
                label:     AppStrings.verifyOtp,
                onPressed: _onVerify,
                isLoading: _isLoading,
              ),

              const SizedBox(height: 28),

              // Resend counter / button
              Center(
                child: _resendTimer > 0
                    ? RichText(
                        text: TextSpan(
                          style: AppTypography.bodyMedium,
                          children: [
                            const TextSpan(text: AppStrings.resendCode),
                            TextSpan(
                              text:  '$_resendTimer${AppStrings.seconds}',
                              style: TextStyle(
                                color:      AppColors.primaryDark,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      )
                    : GestureDetector(
                        onTap: _onResend,
                        child: Text(
                          AppStrings.resendNow,
                          style: AppTypography.bodyMedium.copyWith(
                            color:      AppColors.primaryDark,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
