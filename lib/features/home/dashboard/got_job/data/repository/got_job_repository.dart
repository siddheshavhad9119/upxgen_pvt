import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/got_job/data/model/got_job_response.dart';

part 'got_job_repository.g.dart';

/// Flutter/Dio equivalent of all Kotlin Retrofit Got Job / Available Job endpoints.
///
/// Covers:
///   - GET  AppController/got_job_request_data      → [getGotJobList]
///   - GET  AppController/get_got_job_request_data  → [getHomeGotJobList]
///   - GET  JobsController/get_job_list             → [getAvailableJobList]
class GotJobRepository {
  GotJobRepository(this._dio);

  final Dio _dio;

  static const String _gotJobRequestEndpoint     = 'AppController/got_job_request_data';
  static const String _homeGotJobRequestEndpoint = 'AppController/get_got_job_request_data';
  static const String _availableJobListEndpoint  = 'JobsController/get_job_list';

  // ---------------------------------------------------------------------------
  // Get got job list
  // ---------------------------------------------------------------------------

  /// Fetches the got job request list.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("AppController/got_job_request_data")
  /// suspend fun getGotJobList(): Response<GotJobResponse>
  /// ```
  ///
  /// Returns [GotJobResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<GotJobResponse> getGotJobList() async {
    final response = await _dio.get<Map<String, dynamic>>(
      _gotJobRequestEndpoint,
    );
    return GotJobResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get home got job list
  // ---------------------------------------------------------------------------

  /// Fetches the home screen got job request list.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("AppController/get_got_job_request_data")
  /// suspend fun getHomeGotJobList(): Response<GotJobResponse>
  /// ```
  ///
  /// Returns [GotJobResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<GotJobResponse> getHomeGotJobList() async {
    final response = await _dio.get<Map<String, dynamic>>(
      _homeGotJobRequestEndpoint,
    );
    return GotJobResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get available job list
  // ---------------------------------------------------------------------------

  /// Fetches the available job list with filters.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/get_job_list")
  /// suspend fun getAvailableJobList(
  ///     @Query("user_id") user_id: String,
  ///     @Query("main_category_id") main_category_id: String,
  ///     @Query("keyword") keyword: String,
  ///     @Query("state_id") state_id: String,
  ///     @Query("district_id") district_id: String
  /// ): Response<GotJobResponse>
  /// ```
  ///
  /// [userId]         – Logged-in user's ID.
  /// [mainCategoryId] – Main category ID filter.
  /// [keyword]        – Search keyword filter.
  /// [stateId]        – State ID filter.
  /// [districtId]     – District ID filter.
  ///
  /// Returns [GotJobResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<GotJobResponse> getAvailableJobList({
    required String userId,
    required String mainCategoryId,
    required String keyword,
    required String stateId,
    required String districtId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _availableJobListEndpoint,
      queryParameters: {
        'user_id': userId,                   // @Query("user_id")
        'main_category_id': mainCategoryId,  // @Query("main_category_id")
        'keyword': keyword,                  // @Query("keyword")
        'state_id': stateId,                 // @Query("state_id")
        'district_id': districtId,           // @Query("district_id")
      },
    );
    return GotJobResponse.fromJson(response.data!);
  }
}

@riverpod
GotJobRepository gotJobRepository(GotJobRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return GotJobRepository(dio);
}