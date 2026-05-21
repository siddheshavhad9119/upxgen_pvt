import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/data/models/worklist_response.dart';
import 'package:upxgen/features/worklist/employee/job_list/data/models/job_list_response.dart';

part 'saved_job_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Saved Job endpoints.
///
/// Covers:
///   - GET  ApplicationsController/new_saved_job_list → [getSaveJobList]
///   - GET  ApplicationsController/saved_job_details  → [getSaveJobDetails]
///   - POST ApplicationsController/new_save_job       → [saveJob]
///
/// Reuses:
///   - [WorklistResponse] from worklist feature
///     (Kotlin: com.uvk.internkart.ui.worklist.list)
///   - [JobListResponse] from job_list feature
///     (Kotlin: com.uvk.internkart.ui.joblist)
class SavedJobRepository {
  SavedJobRepository(this._dio);

  final Dio _dio;

  static const String _savedJobListEndpoint    = 'ApplicationsController/new_saved_job_list';
  static const String _savedJobDetailsEndpoint = 'ApplicationsController/saved_job_details';
  static const String _saveJobEndpoint         = 'ApplicationsController/new_save_job';

  // ---------------------------------------------------------------------------
  // Get saved job list
  // ---------------------------------------------------------------------------

  /// Fetches the list of saved jobs for the given user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ApplicationsController/new_saved_job_list")
  /// suspend fun getSaveJobList(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") user_id: String
  /// ): Response<WorklistResponse>
  /// ```
  ///
  /// [key]    – AES encryption key (from generate_key step).
  /// [iv]     – AES IV (from generate_key step).
  /// [userId] – Logged-in user's ID.
  ///
  /// Returns [WorklistResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<WorklistResponse> getSaveJobList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _savedJobListEndpoint,
      queryParameters: {
        'key': key,        // @Query("key")
        'iv': iv,          // @Query("iv")
        'user_id': userId, // @Query("user_id")
      },
    );
    return WorklistResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get saved job details
  // ---------------------------------------------------------------------------

  /// Fetches the details of a specific saved job.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ApplicationsController/saved_job_details")
  /// suspend fun getSaveJobDetails(
  ///     @Query("save_job_id") save_job_id: String
  /// ): Response<JobListResponse>
  /// ```
  ///
  /// [saveJobId] – ID of the saved job to fetch details for.
  ///
  /// Returns [JobListResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<JobListResponse> getSaveJobDetails({
    required String saveJobId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _savedJobDetailsEndpoint,
      queryParameters: {
        'save_job_id': saveJobId, // @Query("save_job_id")
      },
    );
    return JobListResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Save job
  // ---------------------------------------------------------------------------

  /// Saves a job for the given user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("ApplicationsController/new_save_job")
  /// suspend fun saveJob(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") user_id: String,
  ///     @Field("job_id") job_id: String
  /// ): Response<WorklistResponse>
  /// ```
  ///
  /// [token]  – Bearer/raw token from [LoginData.token] after successful login.
  /// [key]    – AES encryption key (from generate_key step).
  /// [iv]     – AES IV (from generate_key step).
  /// [userId] – Logged-in user's ID.
  /// [jobId]  – ID of the job to save.
  ///
  /// Returns [WorklistResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<WorklistResponse> saveJob({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String jobId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _saveJobEndpoint,
      data: FormData.fromMap({
        'key': key,        // @Field("key")
        'iv': iv,          // @Field("iv")
        'user_id': userId, // @Field("user_id")
        'job_id': jobId,   // @Field("job_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {
          'Authorization': token, // @Header("Authorization")
        },
      ),
    );
    return WorklistResponse.fromJson(response.data!);
  }
}

@riverpod
SavedJobRepository savedJobRepository(SavedJobRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return SavedJobRepository(dio);
}