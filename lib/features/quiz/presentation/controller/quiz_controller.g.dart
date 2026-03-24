// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$quizControllerHash() => r'17c91dd2de442f4f3bafdaeb8fe6bcd4bca6cdd2';

/// State controller for the Quiz Streak APIs.
///
/// Covers:
///   - [fetchStrick]      → POST CatalogController/new_quiz_strick
///   - [fetchStrickCount] → GET  CatalogController/get_total_strick
///
/// Copied from [QuizController].
@ProviderFor(QuizController)
final quizControllerProvider =
    AutoDisposeNotifierProvider<
      QuizController,
      AsyncValue<QuizResponse?>
    >.internal(
      QuizController.new,
      name: r'quizControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$quizControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$QuizController = AutoDisposeNotifier<AsyncValue<QuizResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
