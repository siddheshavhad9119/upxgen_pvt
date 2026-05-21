import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/quiz/data/models/quiz_list_response.dart';

part 'quiz_list_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Quiz List endpoint.
///
/// Covers:
///   - GET  CatalogController/get_quiz_list → [getQuizList]
class QuizListRepository {
  QuizListRepository(this._dio);

  final Dio _dio;

  static const String _getQuizListEndpoint = 'CatalogController/get_quiz_list';

  // ---------------------------------------------------------------------------
  // Get quiz list
  // ---------------------------------------------------------------------------

  /// Fetches the full quiz list.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/get_quiz_list")
  /// suspend fun getQuizList(): Response<QuizListResponse>
  /// ```
  ///
  /// No query parameters — matches Kotlin exactly.
  ///
  /// Returns [QuizListResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<QuizListResponse> getQuizList() async {
    final response = await _dio.get<Map<String, dynamic>>(
      _getQuizListEndpoint,
    );
    return QuizListResponse.fromJson(response.data!);
  }
}

@riverpod
QuizListRepository quizListRepository(QuizListRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return QuizListRepository(dio);
}