import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

/// Outcome of a biometric authentication attempt.
enum BiometricAuthOutcome {
  authenticated,
  cancelled,
  unavailable,
}

/// Coordinates optional biometric app lock and Android FLAG_SECURE screen protection.
class BiometricGuard {
  BiometricGuard({LocalAuthentication? localAuth})
      : _localAuth = localAuth ?? LocalAuthentication();

  static const _securityChannel = MethodChannel('nuviapps.co.hilo/security');
  final LocalAuthentication _localAuth;

  Future<bool> isDeviceSupported() async {
    try {
      return await _localAuth.isDeviceSupported();
    } on PlatformException {
      return false;
    }
  }

  Future<BiometricAuthOutcome> authenticate({
    required String localizedReason,
  }) async {
    try {
      final supported = await _localAuth.isDeviceSupported();
      if (!supported) return BiometricAuthOutcome.unavailable;

      final ok = await _localAuth.authenticate(
        localizedReason: localizedReason,
      );
      return ok
          ? BiometricAuthOutcome.authenticated
          : BiometricAuthOutcome.cancelled;
    } on PlatformException catch (e) {
      // Handle runtime revocation of biometrics / device credentials gracefully
      // so the user is never permanently locked out of their local data.
      final code = e.code.toLowerCase();
      if (code.contains('notenrolled') ||
          code.contains('notavailable') ||
          code.contains('passcodenotset')) {
        return BiometricAuthOutcome.unavailable;
      }
      return BiometricAuthOutcome.cancelled;
    }
  }

  Future<void> setScreenPrivacy(bool enabled) async {
    try {
      await _securityChannel.invokeMethod<void>(
        'setFlagSecure',
        {'enabled': enabled},
      );
    } on MissingPluginException {
      // Safe no-op on non-Android platforms or widget tests.
    } on PlatformException {
      // Safe no-op if platform channel is unavailable.
    }
  }
}
