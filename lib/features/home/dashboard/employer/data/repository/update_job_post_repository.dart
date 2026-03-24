import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/update_job_post_response.dart';

part 'update_job_post_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Update Job Post endpoint.
///
/// Covers:
///   - POST JobsController/update_job_post → [updateJobPost]  (@Body)
class UpdateJobPostRepository {
  UpdateJobPostRepository(this._dio);

  final Dio _dio;

  static const String _updateJobPostEndpoint = 'JobsController/update_job_post';

  // ---------------------------------------------------------------------------
  // Update job post
  // ---------------------------------------------------------------------------

  /// Updates an existing job post.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @POST("JobsController/update_job_post")
  /// suspend fun updateJobPost(
  ///     @Header("Authorization") token: String,
  ///     @Body body: UpdateJobPostRequest
  /// ): Response<UpdateJobPostResponse>
  /// ```
  ///
  /// [token] – Bearer/raw token from [LoginData.token] after successful login.
  /// [body]  – [UpdateJobPostRequest] sent as JSON body.
  ///
  /// Returns [UpdateJobPostResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<UpdateJobPostResponse> updateJobPost({
    required String token,
    required UpdateJobPostRequest body,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _updateJobPostEndpoint,
      data: body.toJson(), // @Body — sent as JSON
      options: Options(
        headers: {'Authorization': token}, // @Header("Authorization")
      ),
    );
    return UpdateJobPostResponse.fromJson(response.data!);
  }
}

@riverpod
UpdateJobPostRepository updateJobPostRepository(UpdateJobPostRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return UpdateJobPostRepository(dio);
}