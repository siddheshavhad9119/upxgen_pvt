import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/worklist/employee/job_list/data/models/job_list_response.dart';

part 'applied_job_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Applied Job Details endpoint.
///
/// Covers:
///   - GET  ApplicationsController/applied_job_details → [getApplyJobDetails]
///
/// Reuses [JobListResponse] from the job_list feature
/// (same Kotlin package: com.uvk.internkart.ui.joblist).
class AppliedJobRepository {
  AppliedJobRepository(this._dio);

  final Dio _dio;

  static const String _applyJobDetailsEndpoint =
      'ApplicationsController/applied_job_details';

  // ---------------------------------------------------------------------------
  // Get apply job details
  // ---------------------------------------------------------------------------

  /// Fetches the details for a specific applied job.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ApplicationsController/applied_job_details")
  /// suspend fun getApplyJobDetails(
  ///     @Query("applied_job_id") applied_job_id: String,
  /// ): Response<JobListResponse>
  /// ```
  ///
  /// [appliedJobId] – ID of the applied job to fetch details for.
  ///
  /// Returns [JobListResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<JobListResponse> getApplyJobDetails({
    required String appliedJobId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _applyJobDetailsEndpoint,
      queryParameters: {
        'applied_job_id': appliedJobId, // @Query("applied_job_id")
      },
    );
    return JobListResponse.fromJson(response.data!);
  }
}

@riverpod
AppliedJobRepository appliedJobRepository(AppliedJobRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return AppliedJobRepository(dio);
}