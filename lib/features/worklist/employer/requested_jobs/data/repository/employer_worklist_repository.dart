import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/data/models/worklist_response.dart';
import 'package:upxgen/features/worklist/employee/job_list/data/models/job_list_response.dart';

part 'employer_worklist_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Employer Worklist endpoints.
///
/// Covers:
///   - GET  ApplicationsController/new_requested_job_list → [getRequestJobList]
///   - POST ApplicationsController/accept_job_request     → [requestAccept]
///   - POST ApplicationsController/reject_job_request     → [requestReject]
///
/// Reuses:
///   - [WorklistResponse] from worklist feature
///     (Kotlin: com.uvk.internkart.ui.worklist.list)
///   - [JobListResponse] from job_list feature
///     (Kotlin: com.uvk.internkart.ui.joblist)
class EmployerWorklistRepository {
  EmployerWorklistRepository(this._dio);

  final Dio _dio;

  static const String _requestJobListEndpoint =
      'ApplicationsController/new_requested_job_list';
  static const String _acceptJobRequestEndpoint =
      'ApplicationsController/accept_job_request';
  static const String _rejectJobRequestEndpoint =
      'ApplicationsController/reject_job_request';

  // ---------------------------------------------------------------------------
  // Get requested job list (employer worklist)
  // ---------------------------------------------------------------------------

  /// Fetches the list of job requests received by the employer.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ApplicationsController/new_requested_job_list")
  /// suspend fun getRequestJobList(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") user_id: String,
  /// ): Response<WorklistResponse>
  /// ```
  ///
  /// [key]    – AES encryption key (from generate_key step).
  /// [iv]     – AES IV (from generate_key step).
  /// [userId] – Logged-in employer's user ID.
  ///
  /// Returns [WorklistResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<WorklistResponse> getRequestJobList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _requestJobListEndpoint,
      queryParameters: {
        'key': key,        // @Query("key")
        'iv': iv,          // @Query("iv")
        'user_id': userId, // @Query("user_id")
      },
    );
    return WorklistResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Accept job request
  // ---------------------------------------------------------------------------

  /// Accepts a job request from an applicant.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("ApplicationsController/accept_job_request")
  /// suspend fun requestAccept(
  ///     @Header("Authorization") token: String,
  ///     @Field("receiver_id") receiver_id: String,
  ///     @Field("job_id") job_id: String,
  /// ): Response<JobListResponse>
  /// ```
  ///
  /// [token]      – Bearer/raw token from [LoginData.token] after successful login.
  /// [receiverId] – ID of the applicant whose request is being accepted.
  /// [jobId]      – ID of the job the request is for.
  ///
  /// Returns [JobListResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<JobListResponse> requestAccept({
    required String token,
    required String receiverId,
    required String jobId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _acceptJobRequestEndpoint,
      data: FormData.fromMap({
        'receiver_id': receiverId, // @Field("receiver_id")
        'job_id': jobId,           // @Field("job_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {
          'Authorization': token, // @Header("Authorization")
        },
      ),
    );
    return JobListResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Reject job request
  // ---------------------------------------------------------------------------

  /// Rejects a job request from an applicant.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("ApplicationsController/reject_job_request")
  /// suspend fun requestReject(
  ///     @Header("Authorization") token: String,
  ///     @Field("receiver_id") receiver_id: String,
  ///     @Field("job_id") job_id: String,
  /// ): Response<JobListResponse>
  /// ```
  ///
  /// [token]      – Bearer/raw token from [LoginData.token] after successful login.
  /// [receiverId] – ID of the applicant whose request is being rejected.
  /// [jobId]      – ID of the job the request is for.
  ///
  /// Returns [JobListResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<JobListResponse> requestReject({
    required String token,
    required String receiverId,
    required String jobId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _rejectJobRequestEndpoint,
      data: FormData.fromMap({
        'receiver_id': receiverId, // @Field("receiver_id")
        'job_id': jobId,           // @Field("job_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {
          'Authorization': token, // @Header("Authorization")
        },
      ),
    );
    return JobListResponse.fromJson(response.data!);
  }
}

@riverpod
EmployerWorklistRepository employerWorklistRepository(
    EmployerWorklistRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return EmployerWorklistRepository(dio);
}