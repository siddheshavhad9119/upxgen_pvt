import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/filter/main_category_filter/data/repositories/main_category_repository.dart';
import 'package:upxgen/features/filter/main_category_filter/data/models/main_category_response.dart';

part 'main_category_controller.g.dart';

/// State controller for the Main Category API.
///
/// Covers:
///   - [fetchMainCategories] → GET CatalogController/new_main_category
@riverpod
class MainCategoryController extends _$MainCategoryController {
  @override
  AsyncValue<MainCategoryResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch main categories
  // ---------------------------------------------------------------------------

  /// Fetches the list of main categories for the given language code.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(mainCategoryControllerProvider.notifier)
  ///     .fetchMainCategories(languageCode: 'en');
  /// ```
  Future<void> fetchMainCategories({
    required String languageCode,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(mainCategoryRepositoryProvider);
      return await repo.fetchNewMainCategories(languageCode: languageCode);
    });
  }
}