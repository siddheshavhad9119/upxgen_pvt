import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/data/models/worklist_response.dart';

part 'apply_job_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Apply Job endpoint.
///
/// Covers:
///   - POST  JobsController/apply_vacancy → [applyJob]
///
/// Reuses [ApplyVacancyRequest] and [ApplyVacancyResponse] from job_list feature
/// (Kotlin: com.uvk.internkart.ui.joblist).
class ApplyJobRepository {
  ApplyJobRepository(this._dio);

  final Dio _dio;

  static const String _applyVacancyEndpoint = 'JobsController/apply_vacancy';

  // ---------------------------------------------------------------------------
  // Apply for a job vacancy
  // ---------------------------------------------------------------------------

  /// Submits a job vacancy application for the given user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @POST("JobsController/apply_vacancy")
  /// suspend fun applyJob(
  ///     @Header("Authorization") token: String,
  ///     @Body request: ApplyVacancyRequest
  /// ): Response<ApplyVacancyResponse>
  /// ```
  ///
  /// [token]   – Bearer/raw token from [LoginData.token] after successful login.
  /// [request] – [ApplyVacancyRequest] body containing user_id, job_id,
  ///             and the list of category_id (List<Int>).
  ///
  /// Returns [ApplyVacancyResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<ApplyVacancyResponse> applyJob({
    required String token,
    required ApplyVacancyRequest request,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _applyVacancyEndpoint,
      data: request.toJson(), // @Body — sends as JSON
      options: Options(
        headers: {
          'Authorization': token, // @Header("Authorization")
        },
      ),
    );
    return ApplyVacancyResponse.fromJson(response.data!);
  }
}

@riverpod
ApplyJobRepository applyJobRepository(ApplyJobRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return ApplyJobRepository(dio);
}