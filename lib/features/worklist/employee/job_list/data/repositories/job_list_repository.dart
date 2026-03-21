import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/worklist/employee/job_list/data/models/job_list_response.dart';

part 'job_list_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Job List endpoints.
///
/// Covers:
///   - GET  JobsController/job_list      → [getJobList]
///   - GET  JobsController/job_details   → [getJobDetails]
///   - GET  JobsController/vacancy_list  → [getVacancyList]
class JobListRepository {
  JobListRepository(this._dio);

  final Dio _dio;

  static const String _jobListEndpoint     = 'JobsController/job_list';
  static const String _jobDetailsEndpoint  = 'JobsController/job_details';
  static const String _vacancyListEndpoint = 'JobsController/vacancy_list';

  // ---------------------------------------------------------------------------
  // Get job list
  // ---------------------------------------------------------------------------

  /// Fetches the filtered job list.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/job_list")
  /// suspend fun getJobList(
  ///     @Query("user_id") user_id: String,
  ///     @Query("main_category_id") main_category_id: String,
  ///     @Query("category_id") category_id: List<Int>,
  ///     @Query("keyword") keyword: String,
  ///     @Query("state_id") state_id: String,
  ///     @Query("district_id") district_id: String
  /// ): Response<JobListResponse>
  /// ```
  ///
  /// [userId]         – Logged-in user's ID.
  /// [mainCategoryId] – Main category ID filter.
  /// [categoryId]     – List of category IDs filter (@Query sends as repeated param).
  /// [keyword]        – Search keyword filter.
  /// [stateId]        – State ID filter.
  /// [districtId]     – District ID filter.
  ///
  /// Returns [JobListResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<JobListResponse> getJobList({
    required String userId,
    required String mainCategoryId,
    required List<int> categoryId,
    required String keyword,
    required String stateId,
    required String districtId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _jobListEndpoint,
      queryParameters: {
        'user_id': userId,                   // @Query("user_id")
        'main_category_id': mainCategoryId,  // @Query("main_category_id")
        'category_id': categoryId,           // @Query("category_id") List<Int>
        'keyword': keyword,                  // @Query("keyword")
        'state_id': stateId,                 // @Query("state_id")
        'district_id': districtId,           // @Query("district_id")
      },
    );
    return JobListResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get job details
  // ---------------------------------------------------------------------------

  /// Fetches the details for a specific job.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/job_details")
  /// suspend fun getJobDetails(
  ///     @Query("job_id") job_id: String,
  ///     @Query("user_id") user_id: String
  /// ): Response<JobListResponse>
  /// ```
  ///
  /// [jobId]  – ID of the job to fetch details for.
  /// [userId] – Logged-in user's ID.
  ///
  /// Returns [JobListResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<JobListResponse> getJobDetails({
    required String jobId,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _jobDetailsEndpoint,
      queryParameters: {
        'job_id': jobId,   // @Query("job_id")
        'user_id': userId, // @Query("user_id")
      },
    );
    return JobListResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get vacancy list
  // ---------------------------------------------------------------------------

  /// Fetches the vacancy list for a specific job.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/vacancy_list")
  /// suspend fun getVacancyList(
  ///     @Query("job_id") job_id: String,
  ///     @Query("user_id") user_id: String
  /// ): Response<JobListResponse>
  /// ```
  ///
  /// [jobId]  – ID of the job to fetch vacancies for.
  /// [userId] – Logged-in user's ID.
  ///
  /// Returns [JobListResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<JobListResponse> getVacancyList({
    required String jobId,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _vacancyListEndpoint,
      queryParameters: {
        'job_id': jobId,   // @Query("job_id")
        'user_id': userId, // @Query("user_id")
      },
    );
    return JobListResponse.fromJson(response.data!);
  }
}

@riverpod
JobListRepository jobListRepository(JobListRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return JobListRepository(dio);
}