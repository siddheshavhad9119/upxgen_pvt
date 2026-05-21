import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/job_post_empr/job_types/data/job_type_model/job_response.dart';

part 'job_types_repository.g.dart';

/// Flutter/Dio equivalent of all Kotlin Retrofit helper endpoints.
///
/// Covers:
///   - GET  CatalogController/new_job_types          → [getJobTypes]
///   - GET  JobsController/job_role_list             → [getJobRole]
///   - GET  CatalogController/new_experience         → [getExperience]
///   - GET  JobsController/work_experience_list      → [getWorkExperience]
///   - GET  JobsController/current_year_list         → [getCurrentYear]
///   - GET  CatalogController/new_gender             → [getGender]
///   - GET  CatalogController/new_education          → [getNewEducation]
///   - GET  CatalogController/new_salary_range       → [getSalaryRange]
///   - GET  CatalogController/new_salary_types       → [getSalaryType]
class JobTypesRepository {
  JobTypesRepository(this._dio);

  final Dio _dio;

  static const String _newJobTypesEndpoint    = 'CatalogController/new_job_types';
  static const String _jobRoleListEndpoint    = 'JobsController/job_role_list';
  static const String _newExperienceEndpoint  = 'CatalogController/new_experience';
  static const String _workExperienceEndpoint = 'JobsController/work_experience_list';
  static const String _currentYearEndpoint    = 'JobsController/current_year_list';
  static const String _newGenderEndpoint      = 'CatalogController/new_gender';
  static const String _newEducationEndpoint   = 'CatalogController/new_education';
  static const String _newSalaryRangeEndpoint = 'CatalogController/new_salary_range';
  static const String _newSalaryTypesEndpoint = 'CatalogController/new_salary_types';

  // ---------------------------------------------------------------------------
  // Get job types
  // ---------------------------------------------------------------------------

  /// Fetches the list of job types for the given language code.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/new_job_types")
  /// suspend fun getJobTypes(
  ///     @Query("language_code") language_code: String
  /// ): Response<JobResponse>
  /// ```
  Future<JobResponse> getJobTypes({
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newJobTypesEndpoint,
      queryParameters: {
        'language_code': languageCode, // @Query("language_code")
      },
    );
    return JobResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get job role
  // ---------------------------------------------------------------------------

  /// Fetches the list of job roles.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/job_role_list")
  /// suspend fun getJobRole(): Response<JobResponse>
  /// ```
  Future<JobResponse> getJobRole() async {
    final response = await _dio.get<Map<String, dynamic>>(
      _jobRoleListEndpoint,
    );
    return JobResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get experience
  // ---------------------------------------------------------------------------

  /// Fetches the list of experience levels for the given language code.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// // Commented-out alternative (kept for reference):
  /// // @GET("CatalogController/experience")
  /// // suspend fun getExperience(): Response<ExperienceResponse>
  ///
  /// @GET("CatalogController/new_experience")
  /// suspend fun getExperience(
  ///     @Query("language_code") language_code: String
  /// ): Response<ExperienceResponse>
  /// ```
  Future<ExperienceResponse> getExperience({
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newExperienceEndpoint,
      queryParameters: {
        'language_code': languageCode, // @Query("language_code")
      },
    );
    return ExperienceResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get work experience
  // ---------------------------------------------------------------------------

  /// Fetches the list of work experience options.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/work_experience_list")
  /// suspend fun getWorkExperience(): Response<ExperienceResponse>
  /// ```
  Future<ExperienceResponse> getWorkExperience() async {
    final response = await _dio.get<Map<String, dynamic>>(
      _workExperienceEndpoint,
    );
    return ExperienceResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get current year
  // ---------------------------------------------------------------------------

  /// Fetches the list of current year options.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("JobsController/current_year_list")
  /// suspend fun getCurrentYear(): Response<CurrentYearResponse>
  /// ```
  Future<CurrentYearResponse> getCurrentYear() async {
    final response = await _dio.get<Map<String, dynamic>>(
      _currentYearEndpoint,
    );
    return CurrentYearResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get gender
  // ---------------------------------------------------------------------------

  /// Fetches the list of gender options for the given language code.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/new_gender")
  /// suspend fun getGender(
  ///     @Query("language_code") language_code: String
  /// ): Response<GenderResponse>
  ///
  /// // Commented-out alternative (kept for reference):
  /// // @GET("CatalogController/gender")
  /// // suspend fun getGender(): Response<GenderResponse>
  /// ```
  Future<GenderResponse> getGender({
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newGenderEndpoint,
      queryParameters: {
        'language_code': languageCode, // @Query("language_code")
      },
    );
    return GenderResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get education
  // ---------------------------------------------------------------------------

  /// Fetches the list of education options for the given language code.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// // Commented-out alternative (kept for reference):
  /// // @GET("CatalogController/education")
  /// // suspend fun getEducation(): Response<EducationResponse>
  ///
  /// @GET("CatalogController/new_education")
  /// suspend fun getNewEducation(
  ///     @Query("language_code") language_code: String
  /// ): Response<EducationResponse>
  /// ```
  Future<EducationResponse> getNewEducation({
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newEducationEndpoint,
      queryParameters: {
        'language_code': languageCode, // @Query("language_code")
      },
    );
    return EducationResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get salary range
  // ---------------------------------------------------------------------------

  /// Fetches the list of salary ranges filtered by salary type and language.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/new_salary_range")
  /// suspend fun getSalaryRange(
  ///     @Query("salary_type_id") salary_type_id: Int,
  ///     @Query("language_code") language_code: String
  /// ): Response<SalaryResponse>
  /// ```
  ///
  /// [salaryTypeId] – ID of the salary type to filter ranges.
  /// [languageCode] – Language code for localised salary labels.
  Future<SalaryResponse> getSalaryRange({
    required int salaryTypeId,
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newSalaryRangeEndpoint,
      queryParameters: {
        'salary_type_id': salaryTypeId, // @Query("salary_type_id") Int
        'language_code': languageCode,  // @Query("language_code")
      },
    );
    return SalaryResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get salary types
  // ---------------------------------------------------------------------------

  /// Fetches the list of salary types for the given language code.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/new_salary_types")
  /// suspend fun getSalaryType(
  ///     @Query("language_code") language_code: String
  /// ): Response<SalaryResponse>
  /// ```
  Future<SalaryResponse> getSalaryType({
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newSalaryTypesEndpoint,
      queryParameters: {
        'language_code': languageCode, // @Query("language_code")
      },
    );
    return SalaryResponse.fromJson(response.data!);
  }
}

@riverpod
JobTypesRepository jobTypesRepository(JobTypesRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return JobTypesRepository(dio);
}