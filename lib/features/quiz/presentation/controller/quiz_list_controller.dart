import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/quiz/data/models/quiz_list_response.dart';
import 'package:upxgen/features/quiz/data/repository/quiz_list_repository.dart';

part 'quiz_list_controller.g.dart';

/// State controller for the Quiz List API.
///
/// Covers:
///   - [fetchQuizList] → GET CatalogController/get_quiz_list
@riverpod
class QuizListController extends _$QuizListController {
  @override
  AsyncValue<QuizListResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch quiz list
  // ---------------------------------------------------------------------------

  /// Fetches the full quiz list.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(quizListControllerProvider.notifier).fetchQuizList();
  /// ```
  Future<void> fetchQuizList() async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(quizListRepositoryProvider).getQuizList(),
    );
  }
}