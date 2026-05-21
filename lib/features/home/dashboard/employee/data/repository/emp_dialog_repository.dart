import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/job_response.dart';

part 'emp_dialog_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Employer Dialog endpoints.
///
/// Covers:
///   - GET  AppController/get_job_request_data           → [getJobRequestDialog]
///   - POST AppController/update_final_employee_status   → [updateFinalEmployeeStatus] (@Body)
///   - POST AppController/add_employer_offer_call        → [employerOfferCall]         (@FormUrlEncoded)
///
/// Reuses [JobResponse], [UpdateStatusRequest], [UpdateStatusResponse]
/// from job_request_list feature
/// (Kotlin: com.uvk.internkart.ui.employeer.worklist.list.job_request_list).
class EmpDialogRepository {
  EmpDialogRepository(this._dio);

  final Dio _dio;

  static const String _getJobRequestDataEndpoint =
      'AppController/get_job_request_data';
  static const String _updateFinalEmployeeStatusEndpoint =
      'AppController/update_final_employee_status';
  static const String _addEmployerOfferCallEndpoint =
      'AppController/add_employer_offer_call';

  // ---------------------------------------------------------------------------
  // Get job request dialog (Emp show dialog)
  // ---------------------------------------------------------------------------

  /// Fetches job request data for the employer dialog.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// // Emp show dialog
  /// @GET("AppController/get_job_request_data")
  /// suspend fun getJobRequestDialog(
  ///     @Query("user_id") user_id: String   // user_id as form data
  /// ): Response<JobResponse>
  /// ```
  ///
  /// [userId] – Logged-in employer's user ID.
  ///
  /// Returns [JobResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<JobResponse> getJobRequestDialog({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _getJobRequestDataEndpoint,
      queryParameters: {
        'user_id': userId, // @Query("user_id")
      },
    );
    return JobResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Update final employee status (@Body)
  // ---------------------------------------------------------------------------

  /// Updates the final status of an employee selection.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @POST("AppController/update_final_employee_status")
  /// suspend fun updateFinalEmployeeStatus(
  ///     @Header("Authorization") token: String,  // Pass token as Bearer token
  ///     @Body body: UpdateStatusRequest
  /// ): Response<UpdateStatusResponse>
  /// ```
  ///
  /// [token] – Bearer/raw token from [LoginData.token].
  /// [body]  – [UpdateStatusRequest] sent as JSON body.
  ///
  /// Returns [UpdateStatusResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<UpdateStatusResponse> updateFinalEmployeeStatus({
    required String token,
    required UpdateStatusRequest body,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _updateFinalEmployeeStatusEndpoint,
      data: body.toJson(), // @Body — sent as JSON
      options: Options(
        headers: {'Authorization': token}, // @Header — Bearer token
      ),
    );
    return UpdateStatusResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Employer offer call (@FormUrlEncoded)
  // ---------------------------------------------------------------------------

  /// Sends an offer call from employer to employee for a specific job.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("AppController/add_employer_offer_call")
  /// suspend fun employerOfferCall(
  ///     @Header("Authorization") token: String,
  ///     @Field("employer_id") employer_id: String,
  ///     @Field("employee_id") employee_id: String,
  ///     @Field("job_id") job_id: String,
  /// ): Response<JobResponse>
  /// ```
  ///
  /// [token]      – Bearer/raw token from [LoginData.token].
  /// [employerId] – The employer's user ID.
  /// [employeeId] – The target employee's user ID.
  /// [jobId]      – ID of the job the offer is for.
  ///
  /// Returns [JobResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<JobResponse> employerOfferCall({
    required String token,
    required String employerId,
    required String employeeId,
    required String jobId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _addEmployerOfferCallEndpoint,
      data: FormData.fromMap({
        'employer_id': employerId, // @Field("employer_id")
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
}

@riverpod
EmpDialogRepository empDialogRepository(EmpDialogRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return EmpDialogRepository(dio);
}