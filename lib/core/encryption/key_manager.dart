// lib/core/encryption/key_manager.dart

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:upxgen/core/encryption/repository/generate_key_repository.dart';
import 'package:upxgen/core/local/app_prefs.dart';

class KeyManager {
  KeyManager._();

  static const _ttlHours = 23;

  static bool get isExpired {
    final savedAt = AppPrefs.instance.keyGeneratedAt;
    if (savedAt == null) return true;
    return DateTime.now().difference(savedAt).inHours >= _ttlHours;
  }

  static Future<void> refreshKeys(Dio dio) async {
    try {
      final result = await GenerateKeyRepository(dio).generateKey();

      if (result.key.isNotEmpty && result.iv.isNotEmpty) {
        AppPrefs.instance.encryptionKey  = result.key;
        AppPrefs.instance.encryptionIv   = result.iv;
        AppPrefs.instance.keyGeneratedAt = DateTime.now();
        debugPrint('🔑 Keys refreshed — valid for 24h');
      } else {
        debugPrint('🔑 generate_key returned empty key/iv');
      }
    } catch (e) {
      debugPrint('🔑 refreshKeys error: $e');
    }
  }

  static Future<void> ensureFreshKeys(Dio dio) async {
    if (isExpired) {
      debugPrint('🔑 Keys stale — refreshing...');
      await refreshKeys(dio);
    } else {
      debugPrint('🔑 Keys fresh — skipping');
    }
  }

  static void invalidate() {
    AppPrefs.instance.keyGeneratedAt = null;
    debugPrint('🔑 Keys invalidated');
  }
}