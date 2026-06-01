// lib/core/encryption/controller/generate_key_controller.dart

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/repository/generate_key_repository.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/features/authentication/login/data/model/otp_response.dart';

part 'generate_key_controller.g.dart';

@riverpod
class GenerateKeyController extends _$GenerateKeyController {
  @override
  AsyncValue<OtpResponse?> build() => const AsyncValue.data(null);

  Future<bool> generateKey() async {
    state = const AsyncValue.loading();

    final result = await AsyncValue.guard<OtpResponse?>(   // ← explicit type
          () => ref.read(generateKeyRepositoryProvider).generateKey(),
    );

    state = result;

    final data = result.valueOrNull;
    if (data != null && data.key.isNotEmpty && data.iv.isNotEmpty) {
      AppPrefs.instance.encryptionKey  = data.key;
      AppPrefs.instance.encryptionIv   = data.iv;
      AppPrefs.instance.keyGeneratedAt = DateTime.now();

      debugPrint('🔑 Key : ${data.key}');
      debugPrint('🔑 IV  : ${data.iv}');
      return true;
    }

    debugPrint('🔑 generate_key failed: ${data?.message}');
    return false;
  }
}