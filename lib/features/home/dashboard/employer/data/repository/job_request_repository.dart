import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/job_response.dart';

part 'job_request_repository.g.dart';

/// Flutter/Dio equivalent of all Kotlin Retrofit Job Request List endpoints.
///
/// Covers:
///   - GET  ApplicationsController/new_employer_job_request_list          → [getJobRequestList]
///   - GET  ApplicationsController/employer_job_request_details           → [getJobRequestDetails]
///   - GET  ApplicationsController/employer_accepted_job_request_details  → [getAcceptJobRequestDetails]
///   - POST ApplicationsController/select_employee_by_employer            → [acceptSelectEmp]  (@FormUrlEncoded)
///   - POST ApplicationsController/reject_employee_by_employer            → [rejectEmp]        (@FormUrlEncoded)
class JobRequestRepository {
  JobRequestRepository(this._dio);

  final Dio _dio;

  static const String _newEmployerJobRequestListEndpoint =
      'ApplicationsController/new_employer_job_request_list';
  static const String _employerJobRequestDetailsEndpoint =
      'ApplicationsController/employer_job_request_details';
  static const String _employerAcceptedJobRequestDetailsEndpoint =
      'ApplicationsController/employer_accepted_job_request_details';
  static const String _selectEmployeeByEmployerEndpoint =
      'ApplicationsController/select_employee_by_employer';
  static const String _rejectEmployeeByEmployerEndpoint =
      'ApplicationsController/reject_employee_by_employer';

  // ---------------------------------------------------------------------------
  // Get job request list
  // ---------------------------------------------------------------------------

  /// Fetches the employer's job request list.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ApplicationsController/new_employer_job_request_list")
  /// suspend fun getJobRequestList(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") user_id: String,
  /// ): Response<JobResponse>
  /// ```
  Future<JobResponse> getJobRequestList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newEmployerJobRequestListEndpoint,
      queryParameters: {
        'key': key,        // @Query("key")
        'iv': iv,          // @Query("iv")
        'user_id': userId, // @Query("user_id")
      },
    );
    return JobResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get job request details
  // ---------------------------------------------------------------------------

  /// Fetches details of a specific job request.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ApplicationsController/employer_job_request_details")
  /// suspend fun getJobRequestDetails(
  ///     @Query("user_id") user_id: String,
  ///     @Query("apply_job_id") apply_job_id: String,
  ///     @Query("apply_status") apply_status: String,
  ///     @Query("job_request_id") job_request_id: String
  /// ): Response<JobResponse>
  /// ```
  Future<JobResponse> getJobRequestDetails({
    required String userId,
    required String applyJobId,
    required String applyStatus,
    required String jobRequestId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _employerJobRequestDetailsEndpoint,
      queryParameters: {
        'user_id': userId,               // @Query("user_id")
        'apply_job_id': applyJobId,      // @Query("apply_job_id")
        'apply_status': applyStatus,     // @Query("apply_status")
        'job_request_id': jobRequestId,  // @Query("job_request_id")
      },
    );
    return JobResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get accept job request details
  // ---------------------------------------------------------------------------

  /// Fetches details of an accepted job request.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ApplicationsController/employer_accepted_job_request_details")
  /// suspend fun getAcceptJobRequestDetails(
  ///     @Query("job_request_id") job_request_id: String
  /// ): Response<JobResponse>
  /// ```
  Future<JobResponse> getAcceptJobRequestDetails({
    required String jobRequestId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _employerAcceptedJobRequestDetailsEndpoint,
      queryParameters: {
        'job_request_id': jobRequestId, // @Query("job_request_id")
      },
    );
    return JobResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Accept / select employee (@FormUrlEncoded)
  // ---------------------------------------------------------------------------

  /// Accepts and selects an employee for a job.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("ApplicationsController/select_employee_by_employer")
  /// suspend fun acceptSelectEmp(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") user_id: String,
  ///     @Field("employee_id") employee_id: String,
  ///     @Field("job_id") job_id: String
  /// ): Response<JobResponse>
  /// ```
  Future<JobResponse> acceptSelectEmp({
    required String token,
    required String userId,
    required String employeeId,
    required String jobId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _selectEmployeeByEmployerEndpoint,
      data: FormData.fromMap({
        'user_id': userId,         // @Field("user_id")
        'employee_id': employeeId, // @Field("employee_id")
        'job_id': jobId,           // @Field("job_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    return JobResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Reject employee (@FormUrlEncoded)
  // ---------------------------------------------------------------------------

  /// Rejects an employee's job application.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("ApplicationsController/reject_employee_by_employer")
  /// suspend fun rejectEmp(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") user_id: String,
  ///     @Field("employee_id") employee_id: String,
  ///     @Field("job_id") job_id: String
  /// ): Response<JobResponse>
  /// ```
  Future<JobResponse> rejectEmp({
    required String token,
    required String userId,
    required String employeeId,
    required String jobId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _rejectEmployeeByEmployerEndpoint,
      data: FormData.fromMap({
        'user_id': userId,         // @Field("user_id")
        'employee_id': employeeId, // @Field("employee_id")
        'job_id': jobId,           // @Field("job_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return JobResponse.fromJson(response.data!);
  }
}

@riverpod
JobRequestRepository jobRequestRepository(JobRequestRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return JobRequestRepository(dio);
}