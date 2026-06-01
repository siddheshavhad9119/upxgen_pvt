// lib/core/encryption/repository/generate_key_repository.dart

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/authentication/login/data/model/otp_response.dart';

part 'generate_key_repository.g.dart';   // ← was '../generate_key_repository.g.dart'

class GenerateKeyRepository {
  GenerateKeyRepository(this._dio);
  final Dio _dio;

  static const _endpoint = 'AppController/generate_key';

  Future<OtpResponse> generateKey() async {
    final response = await _dio.get<Map<String, dynamic>>(_endpoint);
    final raw = response.data ?? {};

    try {
      return OtpResponse.fromJson(raw);
    } catch (_) {
      return OtpResponse(
        code:    raw['code']?.toString()    ?? '',
        status:  raw['status']?.toString()  ?? '',
        key:     raw['key']?.toString()     ?? '',
        iv:      raw['iv']?.toString()      ?? '',
        message: raw['message']?.toString() ?? '',
      );
    }
  }
}

@riverpod
GenerateKeyRepository generateKeyRepository(GenerateKeyRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return GenerateKeyRepository(dio);
}