import 'dart:convert';
import 'dart:typed_data';

import 'package:encrypt/encrypt.dart' as enc;

/// AES CBC encryption/decryption utility.
///
/// Drop-in Flutter equivalent of the Kotlin [AESUtil] object.
/// Uses AES-128/192/256 in CBC mode with PKCS7 padding (identical to
/// Java's PKCS5Padding for block-cipher use).
///
/// Dependencies – add to pubspec.yaml:
/// ```yaml
/// dependencies:
///   encrypt: ^5.0.3
/// ```
class AESUtil {
  AESUtil._(); // prevent instantiation

  // ---------------------------------------------------------------------------
  // Encrypt
  // ---------------------------------------------------------------------------

  /// Encrypts [data] with AES-CBC-PKCS7.
  ///
  /// [base64Key] – Base64-encoded AES key (16 / 24 / 32 bytes decoded).
  /// [base64Iv]  – Base64-encoded IV (must be exactly 16 bytes decoded).
  ///
  /// Returns the Base64-encoded cipher-text (no line-wrapping, equivalent to
  /// Android's `Base64.NO_WRAP`).
  ///
  /// Throws [ArgumentError] on invalid key / IV sizes.
  /// Throws [FormatException] if [base64Key] or [base64Iv] are not valid
  /// Base64 strings.
  static String encrypt({
    required String data,
    required String base64Key,
    required String base64Iv,
  }) {
    // ← ADD: PointyCastle crashes on 0-byte input in CBC mode
    if (data.isEmpty) return '';


    final keyBytes = _decodeBase64(base64Key, label: 'key');
    final ivBytes = _decodeBase64(base64Iv, label: 'iv');

    _validateKeyLength(keyBytes);
    _validateIvLength(ivBytes);

    final key = enc.Key(keyBytes);
    final iv = enc.IV(ivBytes);
    final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.cbc));

    final encrypted = encrypter.encryptBytes(
      utf8.encode(data),
      iv: iv,
    );

    // NO_WRAP → standard Base64 without line breaks
    return base64.encode(encrypted.bytes);
  }

  // ---------------------------------------------------------------------------
  // Decrypt
  // ---------------------------------------------------------------------------

  /// Decrypts a Base64-encoded AES-CBC-PKCS7 cipher-text.
  ///
  /// Mirrors the Kotlin defensive implementation:
  /// * Returns `''` when [base64Encrypted] is null or blank.
  /// * Returns the raw value when it cannot be Base64-decoded (plain text
  ///   pass-through).
  /// * Returns the raw value when decryption itself throws (fallback).
  ///
  /// [base64Key] – Base64-encoded AES key.
  /// [base64Iv]  – Base64-encoded IV.
  static String decrypt({
    required String? base64Encrypted,
    required String base64Key,
    required String base64Iv,
  }) {
    // ── Guard: null / blank ──────────────────────────────────────────────────
    if (base64Encrypted == null || base64Encrypted.trim().isEmpty) return '';

    try {
      final keyBytes = _decodeBase64(base64Key, label: 'key');
      final ivBytes = _decodeBase64(base64Iv, label: 'iv');

      _validateKeyLength(keyBytes);
      _validateIvLength(ivBytes);

      // ── Guard: not valid Base64 → plain-text pass-through ─────────────────
      final Uint8List cipherBytes;
      try {
        cipherBytes = _decodeBase64(base64Encrypted, label: 'ciphertext');
      } on FormatException {
        return base64Encrypted; // already plain text
      }

      final key = enc.Key(keyBytes);
      final iv = enc.IV(ivBytes);
      final encrypter = enc.Encrypter(enc.AES(key, mode: enc.AESMode.cbc));

      final decrypted = encrypter.decryptBytes(
        enc.Encrypted(cipherBytes),
        iv: iv,
      );

      return utf8.decode(decrypted);
    } catch (_) {
      // Fallback → return raw value, identical to Kotlin behaviour
      return base64Encrypted;
    }
  }

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  static Uint8List _decodeBase64(String value, {required String label}) {
    try {
      return base64.decode(value);
    } catch (e) {
      throw FormatException('AESUtil: invalid Base64 for $label – $e');
    }
  }

  static void _validateKeyLength(Uint8List key) {
    const valid = {16, 24, 32};
    if (!valid.contains(key.length)) {
      throw ArgumentError(
        'AESUtil: AES key must be 16, 24 or 32 bytes; got ${key.length}.',
      );
    }
  }

  static void _validateIvLength(Uint8List iv) {
    if (iv.length != 16) {
      throw ArgumentError(
        'AESUtil: IV must be exactly 16 bytes; got ${iv.length}.',
      );
    }
  }
}

///Usage:
// Encrypt
// final cipher = AESUtil.encrypt(
//   data: 'Hello World',
//   base64Key: yourBase64Key,
//   base64Iv: yourBase64Iv,
// );
//
// // Decrypt
// final plain = AESUtil.decrypt(
//   base64Encrypted: cipher,
//   base64Key: yourBase64Key,
//   base64Iv: yourBase64Iv,
// );

