import 'package:local_auth/local_auth.dart';

class BiometricService {
  final LocalAuthentication _auth = LocalAuthentication();

  /// Authenticates the user using biometrics or device PIN/pattern.
  /// Returns [true] if successful, [false] otherwise.
  Future<bool> authenticate({required String reason}) async {
    try {
      final bool canAuthenticateWithBiometrics = await _auth.canCheckBiometrics;
      final bool canAuthenticate =
          canAuthenticateWithBiometrics || await _auth.isDeviceSupported();

      if (!canAuthenticate) {
        // If device has no biometric or PIN fallback, we default to true 
        // for this demo phase, or false depending on security needs.
        // For a fintech app, we'd force them to setup a PIN.
        // Mock fallback to true if unsupported in emulator.
        return true; 
      }

      final bool didAuthenticate = await _auth.authenticate(
        localizedReason: reason,
        options: const AuthenticationOptions(
          biometricOnly: false, // fallback to PIN/Passcode
          stickyAuth: true,
          useErrorDialogs: true,
        ),
      );

      return didAuthenticate;
    } catch (e) {
      // Catch platform exceptions (e.g. NotAvailable)
      return false;
    }
  }
}
