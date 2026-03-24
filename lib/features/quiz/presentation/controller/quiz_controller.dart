import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/quiz/data/models/quiz_response.dart';
import 'package:upxgen/features/quiz/data/repository/quiz_repository.dart';

part 'quiz_controller.g.dart';

/// State controller for the Quiz Streak APIs.
///
/// Covers:
///   - [fetchStrick]      → POST CatalogController/new_quiz_strick
///   - [fetchStrickCount] → GET  CatalogController/get_total_strick
@riverpod
class QuizController extends _$QuizController {
  @override
  AsyncValue<QuizResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch quiz streak (strick)
  // ---------------------------------------------------------------------------

  /// Submits a quiz streak update.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(quizControllerProvider.notifier).fetchStrick(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  ///   type: 'daily',
  ///   quizId: '5',
  /// );
  /// ```
  Future<void> fetchStrick({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String type,
    required String quizId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(quizRepositoryProvider).getStrick(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
        type: type,
        quizId: quizId,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Fetch total streak count
  // ---------------------------------------------------------------------------

  /// Fetches the user's total streak count.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(quizControllerProvider.notifier)
  ///     .fetchStrickCount(userId: loginData.id);
  /// ```
  Future<void> fetchStrickCount({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(quizRepositoryProvider).getStrickCount(userId: userId),
    );
  }
}