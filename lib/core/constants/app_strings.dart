/// Centralized user-facing strings for the BioPay app.
/// Keeping all strings here enables future internationalization (i18n).
class AppStrings {
  AppStrings._();

  // ── App ─────────────────────────────────────────────────────────────────
  static const String appName    = 'BioPay';
  static const String appTagline = 'Pay with your identity';

  // ── Onboarding ──────────────────────────────────────────────────────────
  static const List<Map<String, String>> onboardingData = [
    {
      'title':       'Secure Biometric Payments',
      'description': 'Authorize every payment with your fingerprint or face — no PINs, no passwords.',
      'emoji':       '🔐',
    },
    {
      'title':       'Instant Money Transfers',
      'description': 'Send money to friends and family in seconds. No hidden fees, no delays.',
      'emoji':       '⚡',
    },
    {
      'title':       'Scan & Pay Merchants',
      'description': 'Simply scan a QR code at any merchant and confirm with your biometrics.',
      'emoji':       '📱',
    },
  ];

  // ── Auth ─────────────────────────────────────────────────────────────────
  static const String welcome         = 'Welcome Back';
  static const String welcomeSubtitle = 'Sign in to your BioPay account';
  static const String createAccount   = 'Create Account';
  static const String createSubtitle  = 'Join BioPay in seconds';
  static const String phoneNumber     = 'Phone Number';
  static const String phoneHint       = 'Enter your mobile number';
  static const String fullName        = 'Full Name';
  static const String fullNameHint    = 'Enter your full name';
  static const String continueBtn     = 'Continue';
  static const String sendOtp         = 'Send OTP';
  static const String loginBiometric  = 'Login with Biometrics';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String haveAnAccount   = 'Already have an account? ';
  static const String signIn          = 'Sign In';
  static const String signUp          = 'Sign Up';
  static const String getStarted      = 'Get Started';
  static const String skip            = 'Skip';

  // ── OTP ─────────────────────────────────────────────────────────────────
  static const String otpTitle       = 'Verify Your Number';
  static const String otpSubtitle    = 'Enter the 6-digit code sent to';
  static const String verifyOtp      = 'Verify OTP';
  static const String resendCode     = "Resend code in ";
  static const String resendNow      = 'Resend OTP';
  static const String seconds        = 's';

  // ── Home / Dashboard ────────────────────────────────────────────────────
  static const String goodMorning    = 'Good Morning';
  static const String walletBalance  = 'Wallet Balance';
  static const String pay            = 'Pay';
  static const String send           = 'Send';
  static const String receive        = 'Receive';
  static const String history        = 'History';
  static const String recentActivity = 'Recent Activity';
  static const String viewAll        = 'View All';

  // ── Errors / Validation ─────────────────────────────────────────────────
  static const String fieldRequired   = 'This field is required';
  static const String invalidPhone    = 'Enter a valid phone number';
  static const String invalidOtp      = 'Enter the complete OTP';
  static const String invalidName     = 'Enter your full name';
  static const String genericError    = 'Something went wrong. Please try again.';
  static const String biometricError  = 'Biometric authentication failed';
}
