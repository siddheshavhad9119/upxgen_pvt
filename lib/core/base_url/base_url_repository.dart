import 'package:dio/dio.dart';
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
  static const String _endpoint = 'UpxgenProd.php';

  // Dev endpoint (swap _endpoint above when needed):
  // static const String _endpoint = 'UpxgenDev/UpxgenDev.php';

  /// Fetches the remote base URL configuration.
  ///
  /// Throws [DioException] on network / server errors (handled by
  /// [ApiInterceptor] and surfaced to the calling controller).
  Future<BaseUrlResponse> getBaseUrl() async {
    final response = await _dio.get<Map<String, dynamic>>(_endpoint);
    return BaseUrlResponse.fromJson(response.data!);
  }
}

@riverpod
BaseUrlRepository baseUrlRepository(BaseUrlRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return BaseUrlRepository(dio);
}