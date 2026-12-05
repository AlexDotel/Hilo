import 'dart:convert';
import 'dart:isolate';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:hilo/core/error/result.dart';

/// Encrypts and decrypts `.hilo` backup payloads using AES-256-GCM
/// with keys derived via PBKDF2-HMAC-SHA256 in a background isolate
/// to prevent blocking the UI thread (ANR prevention).
final class BackupCryptoService {
  BackupCryptoService({
    this.pbkdf2Iterations = 100000,
  });

  static const int formatVersion = 1;
  static const int maxBackupBytes = 10 * 1024 * 1024; // 10 MB DoS guard
  static const int minPassphraseLength = 8;

  final int pbkdf2Iterations;

  Future<Result<String, AppFailure>> encryptJson({
    required Map<String, dynamic> payload,
    required String passphrase,
  }) async {
    if (passphrase.length < minPassphraseLength) {
      return const Failure(
        ValidationFailure(
          'La contraseña debe tener al menos $minPassphraseLength caracteres.',
        ),
      );
    }

    try {
      final plaintextJson = jsonEncode(payload);
      final iterations = pbkdf2Iterations;
      final envelopeJson = await Isolate.run(
        () => _encryptInBackground(
          plaintextJson: plaintextJson,
          passphrase: passphrase,
          iterations: iterations,
        ),
      );
      return Success(envelopeJson);
    } catch (e) {
      return Failure(SecurityFailure('Error al cifrar el respaldo.', e));
    }
  }

  Future<Result<Map<String, dynamic>, AppFailure>> decryptJson({
    required String encryptedEnvelope,
    required String passphrase,
  }) async {
    if (encryptedEnvelope.length > maxBackupBytes) {
      return const Failure(
        ValidationFailure('El archivo de respaldo excede el tamaño permitido.'),
      );
    }

    try {
      final decoded = jsonDecode(encryptedEnvelope);
      if (decoded is! Map<String, dynamic>) {
        return const Failure(
          ValidationFailure('Formato de respaldo inválido.'),
        );
      }

      if (decoded['app'] != 'nuviapps.co.hilo' ||
          decoded['version'] != formatVersion ||
          decoded['cipher'] != 'AES-256-GCM') {
        return const Failure(
          ValidationFailure('Archivo de respaldo no compatible con Hilo.'),
        );
      }

      final iterations = decoded['iterations'];
      if (iterations is! int || iterations < 10000 || iterations > 1000000) {
        return const Failure(
          SecurityFailure('Parámetros criptográficos inválidos en el respaldo.'),
        );
      }

      final saltB64 = decoded['salt'];
      final nonceB64 = decoded['nonce'];
      final macB64 = decoded['mac'];
      final cipherB64 = decoded['ciphertext'];
      if (saltB64 is! String ||
          nonceB64 is! String ||
          macB64 is! String ||
          cipherB64 is! String) {
        return const Failure(
          ValidationFailure('Campos criptográficos faltantes o inválidos.'),
        );
      }

      final salt = base64Decode(saltB64);
      final nonce = base64Decode(nonceB64);
      final macBytes = base64Decode(macB64);
      final cipherText = base64Decode(cipherB64);

      if (salt.length != 16 || nonce.length != 12 || macBytes.length != 16) {
        return const Failure(
          SecurityFailure('Longitudes criptográficas inválidas en el respaldo.'),
        );
      }

      final clearTextJson = await Isolate.run(
        () => _decryptInBackground(
          salt: salt,
          nonce: nonce,
          macBytes: macBytes,
          cipherText: cipherText,
          iterations: iterations,
          passphrase: passphrase,
        ),
      );

      final jsonPayload = jsonDecode(clearTextJson);
      if (jsonPayload is! Map<String, dynamic>) {
        return const Failure(
          ValidationFailure('Contenido del respaldo corrupto.'),
        );
      }
      return Success(jsonPayload);
    } on SecretBoxAuthenticationError {
      return const Failure(
        SecurityFailure(
          'Contraseña incorrecta o archivo de respaldo alterado.',
        ),
      );
    } catch (e) {
      return Failure(
        SecurityFailure('No se pudo descifrar el respaldo.', e),
      );
    }
  }

  static Future<String> _encryptInBackground({
    required String plaintextJson,
    required String passphrase,
    required int iterations,
  }) async {
    final cipher = AesGcm.with256bits();
    final salt = _randomBytes(16);
    final nonce = _randomBytes(12);
    final pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: iterations,
      bits: 256,
    );
    final secretKey = await pbkdf2.deriveKeyFromPassword(
      password: passphrase,
      nonce: salt,
    );
    final secretBox = await cipher.encrypt(
      utf8.encode(plaintextJson),
      secretKey: secretKey,
      nonce: nonce,
    );

    final envelope = <String, dynamic>{
      'app': 'nuviapps.co.hilo',
      'version': formatVersion,
      'kdf': 'PBKDF2-HMAC-SHA256',
      'iterations': iterations,
      'cipher': 'AES-256-GCM',
      'salt': base64Encode(salt),
      'nonce': base64Encode(secretBox.nonce),
      'mac': base64Encode(secretBox.mac.bytes),
      'ciphertext': base64Encode(secretBox.cipherText),
    };
    return jsonEncode(envelope);
  }

  static Future<String> _decryptInBackground({
    required List<int> salt,
    required List<int> nonce,
    required List<int> macBytes,
    required List<int> cipherText,
    required int iterations,
    required String passphrase,
  }) async {
    final cipher = AesGcm.with256bits();
    final pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: iterations,
      bits: 256,
    );
    final secretKey = await pbkdf2.deriveKeyFromPassword(
      password: passphrase,
      nonce: salt,
    );
    final secretBox = SecretBox(
      cipherText,
      nonce: nonce,
      mac: Mac(macBytes),
    );
    final clearBytes = await cipher.decrypt(
      secretBox,
      secretKey: secretKey,
    );
    return utf8.decode(clearBytes);
  }

  static List<int> _randomBytes(int length) {
    final random = Random.secure();
    return List<int>.generate(length, (_) => random.nextInt(256));
  }
}
