import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/employer_response.dart';

part 'employer_repository.g.dart';

/// Flutter/Dio equivalent of all Kotlin Retrofit Employer endpoints.
///
/// Covers:
///   - GET  JobsController/available_employee_list                          → [getAvailableEmp]
///   - GET  JobsController/available_employee_list                          → [getAvailEmp]  (duplicate endpoint — kept per Kotlin)
///   - GET  JobsController/get_employer_job_post_list                       → [getPostJobList]
///   - POST JobsController/delete_job                                       → [getDeleteJobList]        (@FormUrlEncoded)
///   - GET  ApplicationsController/new_employer_accepted_job_request_list   → [getJobAcceptList]
///   - POST ApplicationsController/add_select_employees_data                → [addSelectedEmployees]    (@Body)
///   - POST ApplicationsController/voice_add_select_employees_data          → [addVoiceSelectedEmployees] (@Body)
///   - GET  JobsController/get_job_data                                     → [getJobDataSpinner]
///   - GET  JobsController/voice_get_job_data                               → [getVoiceJobDataSpinner]
///   - GET  UserProfileController/available_employee_details                → [getEmpDetails]
///   - GET  JobsController/category_wise_employee_list                      → [getCategoryWiseEmp]
///   - GET  JobsController/user_posted_job_status                           → [checkJobPostStatus]
///   - GET  JobsController/voice_category_wise_employee_list                → [getVoiceCategoryWiseEmp]
class EmployerRepository {
  EmployerRepository(this._dio);

  final Dio _dio;

  static const String _availableEmployeeListEndpoint =
      'JobsController/available_employee_list';
  static const String _getEmployerJobPostListEndpoint =
      'JobsController/get_employer_job_post_list';
  static const String _deleteJobEndpoint =
      'JobsController/delete_job';
  static const String _newEmployerAcceptedJobRequestEndpoint =
      'ApplicationsController/new_employer_accepted_job_request_list';
  static const String _addSelectEmployeesEndpoint =
      'ApplicationsController/add_select_employees_data';
  static const String _voiceAddSelectEmployeesEndpoint =
      'ApplicationsController/voice_add_select_employees_data';
  static const String _getJobDataEndpoint =
      'JobsController/get_job_data';
  static const String _voiceGetJobDataEndpoint =
      'JobsController/voice_get_job_data';
  static const String _availableEmployeeDetailsEndpoint =
      'UserProfileController/available_employee_details';
  static const String _categoryWiseEmployeeListEndpoint =
      'JobsController/category_wise_employee_list';
  static const String _userPostedJobStatusEndpoint =
      'JobsController/user_posted_job_status';
  static const String _voiceCategoryWiseEmployeeListEndpoint =
      'JobsController/voice_category_wise_employee_list';

  // ---------------------------------------------------------------------------
  // Get available employee list
  // ---------------------------------------------------------------------------

  /// Fetches the list of available employees.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/available_employee_list")
  /// suspend fun getAvailableEmp(
  ///     @Query("user_id") user_id: String,
  ///     @Query("main_category_id") main_category_id: String
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> getAvailableEmp({
    required String userId,
    required String mainCategoryId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _availableEmployeeListEndpoint,
      queryParameters: {
        'user_id': userId,                   // @Query("user_id")
        'main_category_id': mainCategoryId,  // @Query("main_category_id")
      },
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get avail emp (duplicate endpoint — kept per Kotlin)
  // ---------------------------------------------------------------------------

  /// Fetches available employees — duplicate of [getAvailableEmp], same endpoint.
  ///
  /// Note: Both [getAvailableEmp] and [getAvailEmp] map to the same
  /// `JobsController/available_employee_list` endpoint in Kotlin.
  /// Both are preserved as separate methods exactly as in Kotlin.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/available_employee_list")
  /// suspend fun getAvailEmp(
  ///     @Query("user_id") user_id: String,
  ///     @Query("main_category_id") main_category_id: String
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> getAvailEmp({
    required String userId,
    required String mainCategoryId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _availableEmployeeListEndpoint,
      queryParameters: {
        'user_id': userId,
        'main_category_id': mainCategoryId,
      },
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get post job list
  // ---------------------------------------------------------------------------

  /// Fetches the employer's job post list.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/get_employer_job_post_list")
  /// suspend fun getPostJobList(
  ///     @Query("user_id") user_id: String
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> getPostJobList({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _getEmployerJobPostListEndpoint,
      queryParameters: {'user_id': userId}, // @Query("user_id")
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Delete job (@FormUrlEncoded)
  // ---------------------------------------------------------------------------

  /// Deletes a job posting.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("JobsController/delete_job")
  /// suspend fun getDeleteJobList(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") user_id: String,
  ///     @Field("job_id") job_id: String
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> getDeleteJobList({
    required String token,
    required String userId,
    required String jobId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _deleteJobEndpoint,
      data: FormData.fromMap({
        'user_id': userId, // @Field("user_id")
        'job_id': jobId,   // @Field("job_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get job accept list
  // ---------------------------------------------------------------------------

  /// Fetches the employer's accepted job request list.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ApplicationsController/new_employer_accepted_job_request_list")
  /// suspend fun getJobAcceptList(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") user_id: String
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> getJobAcceptList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newEmployerAcceptedJobRequestEndpoint,
      queryParameters: {
        'key': key,        // @Query("key")
        'iv': iv,          // @Query("iv")
        'user_id': userId, // @Query("user_id")
      },
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Add selected employees (@Body)
  // ---------------------------------------------------------------------------

  /// Submits selected employee data.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @POST("ApplicationsController/add_select_employees_data")
  /// suspend fun addSelectedEmployees(
  ///     @Header("Authorization") token: String,
  ///     @Body requestBody: EmployeerRequest
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> addSelectedEmployees({
    required String token,
    required EmployeerRequest requestBody,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _addSelectEmployeesEndpoint,
      data: requestBody.toJson(), // @Body
      options: Options(
        headers: {'Authorization': token}, // @Header
      ),
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Add voice selected employees (@Body)
  // ---------------------------------------------------------------------------

  /// Submits voice-selected employee data.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @POST("ApplicationsController/voice_add_select_employees_data")
  /// suspend fun addVoiceSelectedEmployees(
  ///     @Header("Authorization") token: String,
  ///     @Body requestBody: EmployeerRequest
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> addVoiceSelectedEmployees({
    required String token,
    required EmployeerRequest requestBody,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _voiceAddSelectEmployeesEndpoint,
      data: requestBody.toJson(), // @Body
      options: Options(
        headers: {'Authorization': token}, // @Header
      ),
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get job data spinner
  // ---------------------------------------------------------------------------

  /// Fetches job data for spinner/dropdown.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/get_job_data")
  /// suspend fun getJobDataSpinner(
  ///     @Query("user_id") user_id: String
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> getJobDataSpinner({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _getJobDataEndpoint,
      queryParameters: {'user_id': userId},
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get voice job data spinner
  // ---------------------------------------------------------------------------

  /// Fetches voice job data for spinner/dropdown.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/voice_get_job_data")
  /// suspend fun getVoiceJobDataSpinner(
  ///     @Query("user_id") user_id: String
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> getVoiceJobDataSpinner({
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _voiceGetJobDataEndpoint,
      queryParameters: {'user_id': userId},
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get employee details
  // ---------------------------------------------------------------------------

  /// Fetches detailed info for a specific available employee.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("UserProfileController/available_employee_details")
  /// suspend fun getEmpDetails(
  ///     @Query("user_id") user_id: String,
  ///     @Query("mentor_id") mentor_id: String
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> getEmpDetails({
    required String userId,
    required String mentorId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _availableEmployeeDetailsEndpoint,
      queryParameters: {
        'user_id': userId,    // @Query("user_id")
        'mentor_id': mentorId,// @Query("mentor_id")
      },
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get category-wise employee list
  // ---------------------------------------------------------------------------

  /// Fetches employees filtered by category, location and keyword.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/category_wise_employee_list")
  /// suspend fun getCategoryWiseEmp(
  ///     @Query("user_id") user_id: String,
  ///     @Query("job_id") job_id: String,
  ///     @Query("main_category_id") main_category_id: String,
  ///     @Query("category_id") category_id: List<Int>,
  ///     @Query("state") state: String,
  ///     @Query("district") district: String,
  ///     @Query("keyword") keyword: String
  /// ): Response<EmployeerResponse>
  /// ```
  ///
  /// [categoryId] – List of Int sent as repeated query params.
  Future<EmployeerResponse> getCategoryWiseEmp({
    required String userId,
    required String jobId,
    required String mainCategoryId,
    required List<int> categoryId, // @Query("category_id") List<Int>
    required String state,
    required String district,
    required String keyword,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _categoryWiseEmployeeListEndpoint,
      queryParameters: {
        'user_id': userId,
        'job_id': jobId,
        'main_category_id': mainCategoryId,
        'category_id': categoryId, // Dio sends as repeated params
        'state': state,
        'district': district,
        'keyword': keyword,
      },
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Check job post status
  // ---------------------------------------------------------------------------

  /// Checks whether the user has posted a job.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/user_posted_job_status")
  /// suspend fun checkJobPostStatus(
  ///     @Query("user_id") user_id: String
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> checkJobPostStatus({
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _userPostedJobStatusEndpoint,
      queryParameters: {'user_id': userId},
    );
    return EmployeerResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get voice category-wise employee list
  // ---------------------------------------------------------------------------

  /// Fetches voice-filtered employees by category, location and keyword.
  ///
  /// Note: [categoryId] is a single [String] here (not List<Int> like
  /// [getCategoryWiseEmp]) — matches Kotlin exactly.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/voice_category_wise_employee_list")
  /// suspend fun getVoiceCategoryWiseEmp(
  ///     @Query("user_id") user_id: String,
  ///     @Query("job_id") job_id: String,
  ///     @Query("main_category_id") main_category_id: String,
  ///     @Query("category_id") category_id: String,  // String — not List<Int>
  ///     @Query("state") state: String,
  ///     @Query("district") district: String,
  ///     @Query("keyword") keyword: String
  /// ): Response<EmployeerResponse>
  /// ```
  Future<EmployeerResponse> getVoiceCategoryWiseEmp({
    required String userId,
    required String jobId,
    required String mainCategoryId,
    required String categoryId, // String — not List<Int>
    required String state,
    required String district,
    required String keyword,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _voiceCategoryWiseEmployeeListEndpoint,
      queryParameters: {
        'user_id': userId,
        'job_id': jobId,
        'main_category_id': mainCategoryId,
        'category_id': categoryId, // String — not List<Int>
        'state': state,
        'district': district,
        'keyword': keyword,
      },
    );
    return EmployeerResponse.fromJson(response.data!);
  }
}

@riverpod
EmployerRepository employerRepository(EmployerRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return EmployerRepository(dio);
}