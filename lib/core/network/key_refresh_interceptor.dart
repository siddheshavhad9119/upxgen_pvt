// lib/core/network/key_refresh_interceptor.dart

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:upxgen/core/encryption/key_manager.dart';

class KeyRefreshInterceptor extends Interceptor {
  KeyRefreshInterceptor(this._dio);
  final Dio _dio;

  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    if (options.path.contains('generate_key')) return handler.next(options);

    await KeyManager.ensureFreshKeys(_dio);
    handler.next(options);
  }

  @override
  Future<void> onResponse(
      Response response,
      ResponseInterceptorHandler handler,
      ) async {
    if (response.requestOptions.path.contains('generate_key')) {
      return handler.next(response);
    }

    if (_isKeyExpired(response.data)) {
      debugPrint('🔑 Key expired — refreshing and retrying...');
      await KeyManager.refreshKeys(_dio);

      try {
        final retried = await _dio.fetch(response.requestOptions);
        return handler.resolve(retried);
      } catch (e) {
        debugPrint('🔑 Retry failed: $e');
        return handler.next(response);
      }
    }

    handler.next(response);
  }

  bool _isKeyExpired(dynamic data) {
    if (data is! Map) return false;
    final code    = data['code']?.toString()                  ?? '';
    final message = data['message']?.toString().toLowerCase() ?? '';
    final status  = data['status']?.toString()                ?? '';
    return code == '401' &&
        status == 'false' &&
        (message.contains('key') ||
            message.contains('expired') ||
            message.contains('invalid'));
  }
}