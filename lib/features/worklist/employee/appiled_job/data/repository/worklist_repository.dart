import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/data/models/worklist_response.dart';

part 'worklist_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Worklist endpoint.
///
/// Covers:
///   - GET  ApplicationsController/new_applied_job_list → [getApplyJobList]
class WorklistRepository {
  WorklistRepository(this._dio);

  final Dio _dio;

  static const String _applyJobListEndpoint =
      'ApplicationsController/new_applied_job_list';

  // ---------------------------------------------------------------------------
  // Get applied job list
  // ---------------------------------------------------------------------------

  /// Fetches the list of applied jobs for the given user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ApplicationsController/new_applied_job_list")
  /// suspend fun getApplyJobList(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") user_id: String,
  /// ): Response<WorklistResponse>
  /// ```
  ///
  /// [key]    – AES encryption key (from generate_key step).
  /// [iv]     – AES IV (from generate_key step).
  /// [userId] – Logged-in user's ID.
  ///
  /// Returns [WorklistResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<WorklistResponse> getApplyJobList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _applyJobListEndpoint,
      queryParameters: {
        'key': key,          // @Query("key")
        'iv': iv,            // @Query("iv")
        'user_id': userId,   // @Query("user_id")
      },
    );
    return WorklistResponse.fromJson(response.data!);
  }
}

@riverpod
WorklistRepository worklistRepository(WorklistRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return WorklistRepository(dio);
}