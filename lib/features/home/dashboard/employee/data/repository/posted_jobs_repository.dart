import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/employee/data/model/post_job_response.dart';

part 'posted_jobs_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Posted Job List endpoint.
///
/// Covers:
///   - GET  JobsController/new_employer_job_post_list → [getPostedJobList]
class PostedJobsRepository {
  PostedJobsRepository(this._dio);

  final Dio _dio;

  static const String _newEmployerJobPostListEndpoint =
      'JobsController/new_employer_job_post_list';

  // ---------------------------------------------------------------------------
  // Get posted job list
  // ---------------------------------------------------------------------------

  /// Fetches the employer's posted job list.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/new_employer_job_post_list")
  /// suspend fun getPostedJobList(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") user_id: String   // user_id as form data
  /// ): Response<PostJobResponse>
  /// ```
  ///
  /// [key]    – AES encryption key (from generate_key step).
  /// [iv]     – AES IV (from generate_key step).
  /// [userId] – Logged-in employer's user ID.
  ///
  /// Returns [PostJobResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<PostJobResponse> getPostedJobList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newEmployerJobPostListEndpoint,
      queryParameters: {
        'key': key,        // @Query("key")
        'iv': iv,          // @Query("iv")
        'user_id': userId, // @Query("user_id")
      },
    );
    return PostJobResponse.fromJson(response.data!);
  }
}

@riverpod
PostedJobsRepository postedJobsRepository(PostedJobsRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return PostedJobsRepository(dio);
}