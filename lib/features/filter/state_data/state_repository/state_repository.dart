import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/filter/state_data/state_models/state_api_response.dart';

part 'state_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit State endpoint.
///
/// Covers:
///   - GET  CatalogController/new_states → [getNewState]
class StateRepository {
  StateRepository(this._dio);

  final Dio _dio;

  static const String _newStatesEndpoint = 'CatalogController/new_states';

  // ---------------------------------------------------------------------------
  // Get states
  // ---------------------------------------------------------------------------

  /// Fetches the list of states for the given language code.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/new_states")
  /// suspend fun getNewState(
  ///     @Query("language_code") language_code: String
  /// ): Response<StateApiResponse>
  /// ```
  ///
  /// [languageCode] – Language code to fetch state names in (e.g. `'en'`).
  ///
  /// Returns [StateApiResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<StateApiResponse> getNewState({
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newStatesEndpoint,
      queryParameters: {
        'language_code': languageCode, // @Query("language_code")
      },
    );
    return StateApiResponse.fromJson(response.data!);
  }
}

@riverpod
StateRepository stateRepository(StateRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return StateRepository(dio);
}