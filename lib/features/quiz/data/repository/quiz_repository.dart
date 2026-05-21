import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/quiz/data/models/quiz_response.dart';

part 'quiz_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Quiz Streak endpoints.
///
/// Covers:
///   - POST CatalogController/new_quiz_strick  → [getStrick]        (@FormUrlEncoded)
///   - GET  CatalogController/get_total_strick → [getStrickCount]
class QuizRepository {
  QuizRepository(this._dio);

  final Dio _dio;

  // Quiz Strick
  static const String _newQuizStrickEndpoint =
      'CatalogController/new_quiz_strick';
  static const String _getTotalStrickEndpoint =
      'CatalogController/get_total_strick';

  // ---------------------------------------------------------------------------
  // Get quiz streak (strick)
  // ---------------------------------------------------------------------------

  /// Submits a quiz streak update.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// // Quiz Strick
  /// @FormUrlEncoded
  /// @POST("CatalogController/new_quiz_strick")
  /// suspend fun getStrick(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("type") type: String,
  ///     @Field("quiz_id") quizId: String
  /// ): Response<QuizResponse>
  /// ```
  ///
  /// [token]  – Bearer/raw token from [LoginData.token].
  /// [key]    – AES encryption key (from generate_key step).
  /// [iv]     – AES IV (from generate_key step).
  /// [userId] – Logged-in user's ID.
  /// [type]   – Quiz type identifier.
  /// [quizId] – ID of the quiz.
  ///
  /// Returns [QuizResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<QuizResponse> getStrick({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String type,
    required String quizId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newQuizStrickEndpoint,
      data: FormData.fromMap({
        'key': key,       // @Field("key")
        'iv': iv,         // @Field("iv")
        'user_id': userId,// @Field("user_id")
        'type': type,     // @Field("type")
        'quiz_id': quizId,// @Field("quiz_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    return QuizResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get total streak count
  // ---------------------------------------------------------------------------

  /// Fetches the user's total streak count.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/get_total_strick")
  /// suspend fun getStrickCount(
  ///     @Query("user_id") userId: String
  /// ): Response<QuizResponse>
  /// ```
  ///
  /// [userId] – Logged-in user's ID.
  ///
  /// Returns [QuizResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<QuizResponse> getStrickCount({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _getTotalStrickEndpoint,
      queryParameters: {
        'user_id': userId, // @Query("user_id")
      },
    );
    return QuizResponse.fromJson(response.data!);
  }
}

@riverpod
QuizRepository quizRepository(QuizRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return QuizRepository(dio);
}