import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/common/onboarding/data/models/walkthrough_response.dart';

part 'walkthrough_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Walkthrough endpoint.
///
/// Covers:
///   - GET  JobsController/walkthrough_list → [getWalkthrough]
class WalkthroughRepository {
  WalkthroughRepository(this._dio);

  final Dio _dio;

  static const String _walkthroughListEndpoint =
      'JobsController/walkthrough_list';

  // ---------------------------------------------------------------------------
  // Get walkthrough
  // ---------------------------------------------------------------------------

  /// Fetches the onboarding walkthrough items for the given language.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/walkthrough_list")
  /// suspend fun getWalkthrough(
  ///     @Query("language") language: String
  /// ): Response<WalkthroughResponse>
  /// ```
  ///
  /// [language] – Language code for localised walkthrough content (e.g. `'en'`).
  ///
  /// Returns [WalkthroughResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<WalkthroughResponse> getWalkthrough({
    required String language,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _walkthroughListEndpoint,
      queryParameters: {
        'language': language, // @Query("language")
      },
    );
    return WalkthroughResponse.fromJson(response.data!);
  }
}

@riverpod
WalkthroughRepository walkthroughRepository(WalkthroughRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return WalkthroughRepository(dio);
}