import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/add_job_post_response.dart';

part 'add_job_post_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Add Job Post endpoint.
///
/// Covers:
///   - POST JobsController/add_job_post → [addJobPost]  (@Body)
class AddJobPostRepository {
  AddJobPostRepository(this._dio);

  final Dio _dio;

  static const String _addJobPostEndpoint = 'JobsController/add_job_post';

  // ---------------------------------------------------------------------------
  // Add job post
  // ---------------------------------------------------------------------------

  /// Creates a new job post.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @POST("JobsController/add_job_post")
  /// suspend fun addJobPost(
  ///     @Header("Authorization") token: String,
  ///     @Body body: AddJobPostRequest
  /// ): Response<AddJobPostResponse>
  /// ```
  ///
  /// [token] – Bearer/raw token from [LoginData.token] after successful login.
  /// [body]  – [AddJobPostRequest] sent as JSON body.
  ///
  /// Returns [AddJobPostResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<AddJobPostResponse> addJobPost({
    required String token,
    required AddJobPostRequest body,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _addJobPostEndpoint,
      data: body.toJson(), // @Body — sent as JSON
      options: Options(
        headers: {'Authorization': token}, // @Header("Authorization")
      ),
    );
    return AddJobPostResponse.fromJson(response.data!);
  }
}

@riverpod
AddJobPostRepository addJobPostRepository(AddJobPostRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return AddJobPostRepository(dio);
}