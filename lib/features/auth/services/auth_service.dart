import 'package:supabase_flutter/supabase_flutter.dart';

/// Result wrapper for auth operations.
class AuthResult {
  final bool success;
  final String? errorMessage;
  final User? user;

  const AuthResult._({required this.success, this.errorMessage, this.user});

  factory AuthResult.ok({User? user}) =>
      AuthResult._(success: true, user: user);

  factory AuthResult.fail(String message) =>
      AuthResult._(success: false, errorMessage: message);
}

/// Centralized authentication service using Supabase Phone OTP.
///
/// DEV MODE: If Supabase Phone Auth (Twilio) is not configured,
/// the service automatically falls back to a local mock session.
/// Use OTP code [123456] to bypass Supabase during development.
///
/// To enable real SMS OTP:
///   Supabase Dashboard → Authentication → Providers → Phone → Enable + add Twilio.
class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final _supabase = Supabase.instance.client;

  // ── Dev mode ──────────────────────────────────────────────────────────────
  static const _devOtp  = '123456';
  bool    _devModeActive = false;
  String? _devModePhone;

  // ── Session helpers ───────────────────────────────────────────────────────
  User? get currentUser => _supabase.auth.currentUser;
  bool  get isLoggedIn  => currentUser != null || _devModeActive;

  // ── Send OTP ──────────────────────────────────────────────────────────────
  /// Sends SMS OTP via Supabase.
  /// Falls back to dev-mode automatically if phone provider is not configured.
  Future<AuthResult> sendOtp(String phoneNumber) async {
    final normalized = _normalizePhone(phoneNumber);
    try {
      await _supabase.auth.signInWithOtp(phone: normalized);
      _devModeActive = false;
      return AuthResult.ok();
    } on AuthException catch (e) {
      if (_isPhoneProviderError(e)) {
        // Phone/Twilio not set up yet — activate dev mode silently
        _devModeActive = true;
        _devModePhone  = normalized;
        return AuthResult.ok();
      }
      return AuthResult.fail(_friendlyAuthError(e));
    } catch (_) {
      return AuthResult.fail('Network error. Please check your connection.');
    }
  }

  // ── Verify OTP ────────────────────────────────────────────────────────────
  /// Verifies the OTP received by the user.
  /// In dev-mode accepts [123456] as the magic token.
  Future<AuthResult> verifyOtp(String phoneNumber, String token) async {
    if (_devModeActive) {
      if (token.trim() == _devOtp) return AuthResult.ok();
      return AuthResult.fail(
          'Incorrect OTP. Use $_devOtp for development testing.');
    }
    try {
      final normalized = _normalizePhone(phoneNumber);
      final res = await _supabase.auth.verifyOTP(
        phone: normalized,
        token: token.trim(),
        type: OtpType.sms,
      );
      return AuthResult.ok(user: res.user);
    } on AuthException catch (e) {
      return AuthResult.fail(_friendlyAuthError(e));
    } catch (_) {
      return AuthResult.fail('Verification failed. Please try again.');
    }
  }

  // ── Logout ────────────────────────────────────────────────────────────────
  Future<void> logout() async {
    _devModeActive = false;
    _devModePhone  = null;
    try { await _supabase.auth.signOut(); } catch (_) {}
  }

  // ── Helpers ───────────────────────────────────────────────────────────────
  String _normalizePhone(String raw) {
    final clean = raw.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (clean.startsWith('+'))                          return clean;
    if (clean.startsWith('91') && clean.length == 12)  return '+$clean';
    return '+91$clean';
  }

  bool _isPhoneProviderError(AuthException e) {
    final msg = e.message.toLowerCase();
    return msg.contains('unsupported phone provider') ||
           msg.contains('phone provider') ||
           msg.contains('sms provider') ||
           msg.contains('twilio');
  }

  String _friendlyAuthError(AuthException e) {
    final msg = e.message.toLowerCase();
    if (msg.contains('invalid') && msg.contains('phone'))
      return 'Invalid phone number. Enter digits only, e.g. 9876543210';
    if (msg.contains('expired'))
      return 'OTP has expired. Please request a new one.';
    if (msg.contains('invalid') || msg.contains('token'))
      return 'Incorrect OTP. Please check and try again.';
    if (msg.contains('rate') || msg.contains('limit'))
      return 'Too many attempts. Please wait a moment.';
    return e.message;
  }
}
