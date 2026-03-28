import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth/error_codes.dart' as auth_error;
import 'package:shared_preferences/shared_preferences.dart';

class BiometricAuthService {
  BiometricAuthService._();
  static final BiometricAuthService instance = BiometricAuthService._();

  final LocalAuthentication auth = LocalAuthentication();

  /// Check if the device has biometric hardware and is enrolled.
  Future<bool> canVerifyBiometrics() async {
    try {
      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
      final bool canAuthenticate = canAuthenticateWithBiometrics || await auth.isDeviceSupported();
      return canAuthenticate;
    } catch (e) {
      return false;
    }
  }

  /// Request biometric authentication (e.g., face, fingerprint, or fallback PIN).
  /// Returns [true] if successfully authenticated, [false] otherwise.
  Future<bool> authenticate({required String reason}) async {
    try {
      final bool didAuthenticate = await auth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          biometricOnly: false, // fallback to PIN/Pattern if biometrics fail or aren't set
          stickyAuth: true,
        ),
      );
      return didAuthenticate;
    } on PlatformException catch (e) {
      if (e.code == auth_error.notAvailable) {
        // Handle no biometrics on device
      } else if (e.code == auth_error.notEnrolled) {
        // Handle user hasn't enrolled biometrics
      }
      return false;
    }
  }

  /// Check user preferences if biometric login is enabled
  Future<bool> isBiometricLoginEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('biometric_login_enabled') ?? false;
  }

  /// Toggle user preference for biometric login
  Future<void> setBiometricLoginEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('biometric_login_enabled', enabled);
  }
}
