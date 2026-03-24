// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$quizListControllerHash() =>
    r'bf726e520d9185e472f7783741ad4e8b36b7ea9d';

/// State controller for the Quiz List API.
///
/// Covers:
///   - [fetchQuizList] → GET CatalogController/get_quiz_list
///
/// Copied from [QuizListController].
@ProviderFor(QuizListController)
final quizListControllerProvider =
    AutoDisposeNotifierProvider<
      QuizListController,
      AsyncValue<QuizListResponse?>
    >.internal(
      QuizListController.new,
      name: r'quizListControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$quizListControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$QuizListController =
    AutoDisposeNotifier<AsyncValue<QuizListResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
