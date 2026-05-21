import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'base_url_response.dart';

part 'base_url_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit [BaseUrlApi] interface.
///
/// Kotlin original:
/// ```kotlin
/// @GET("UpxgenProd.php")
/// suspend fun getBaseUrl(): BaseUrlResponse
/// ```
///
/// Commented-out historical endpoints (kept for reference):
/// - shramkart/shramkartbaseurl.php
/// - shramkart.php
/// - internkartMicro.php
/// - UpxgenDev/UpxgenDev.php  ← dev endpoint
class BaseUrlRepository {
  BaseUrlRepository(this._dio);

  final Dio _dio;

  // Active endpoint — mirrors the uncommented @GET in Kotlin.
  //static const String _endpoint = 'UpxgenProd.php';

  // Dev endpoint (swap _endpoint above when needed):
  static const String _endpoint = 'UpxgenDev.php';
  //static const String _endpoint = 'UpxgenDev/UpxgenDev.php';

  /// Fetches the remote base URL configuration.
  ///
  /// Throws [DioException] on network / server errors (handled by
  /// [ApiInterceptor] and surfaced to the calling controller).
  // Future<BaseUrlResponse> getBaseUrl() async {
  //   final response = await _dio.get<Map<String, dynamic>>(_endpoint);
  //   return BaseUrlResponse.fromJson(response.data!);
  // }
  // Future<BaseUrlResponse> getBaseUrl() async {
  //   final response = await _dio.get<dynamic>(_endpoint);
  //
  //   // Print raw bytes to see exactly what's returned
  //   final raw = response.data.toString();
  //   debugPrint('🔍 RAW: ${raw.codeUnits.take(20).toList()}'); // prints char codes
  //   debugPrint('🔍 RAW string: "$raw"');
  //
  //   // Strip everything before 'http'
  //   final httpIndex = raw.indexOf('http');
  //   final cleanUrl = httpIndex >= 0
  //       ? raw.substring(httpIndex).trim()
  //       : raw.trim();
  //
  //   debugPrint('✅ Clean URL: "$cleanUrl"');
  //   return BaseUrlResponse.fromPlainString(cleanUrl);
  // }
  Future<BaseUrlResponse> getBaseUrl() async {
    final response = await _dio.get<dynamic>(_endpoint);
    final raw = response.data.toString().trim();

    // Response is JSON: {"url":"https://upxgen.com/UpxgenDev/"}
    // Parse the "url" field directly
    final urlMatch = RegExp(r'"url"\s*:\s*"([^"]+)"').firstMatch(raw);
    final cleanUrl = urlMatch?.group(1) ?? raw;

    debugPrint(' Base URL set to: $cleanUrl');
    return BaseUrlResponse.fromPlainString(cleanUrl);
  }
}

@riverpod
BaseUrlRepository baseUrlRepository(BaseUrlRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return BaseUrlRepository(dio);
}
