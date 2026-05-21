import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/filter/district_data/district_models/district_api_response.dart';

part 'district_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit District endpoint.
///
/// Covers:
///   - GET  CatalogController/new_districts → [getNewDistricts]
class DistrictRepository {
  DistrictRepository(this._dio);

  final Dio _dio;

  // Trailing '?' preserved from Kotlin: @GET("CatalogController/new_districts?")
  static const String _newDistrictsEndpoint = 'CatalogController/new_districts';

  // ---------------------------------------------------------------------------
  // Get districts
  // ---------------------------------------------------------------------------

  /// Fetches the list of districts for the given state and language code.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/new_districts?")
  /// suspend fun getNewDistricts(
  ///     @Query("state_id") state_id: Int,
  ///     @Query("language_code") language_code: String
  /// ): Response<DistrictApiResponse>
  /// ```
  ///
  /// [stateId]      – ID of the state to fetch districts for.
  /// [languageCode] – Language code for district name localisation (e.g. `'en'`).
  ///
  /// Returns [DistrictApiResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<DistrictApiResponse> getNewDistricts({
    required int stateId,
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newDistrictsEndpoint,
      queryParameters: {
        'state_id': stateId,           // @Query("state_id")
        'language_code': languageCode, // @Query("language_code")
      },
    );
    return DistrictApiResponse.fromJson(response.data!);
  }
}

@riverpod
DistrictRepository districtRepository(DistrictRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return DistrictRepository(dio);
}