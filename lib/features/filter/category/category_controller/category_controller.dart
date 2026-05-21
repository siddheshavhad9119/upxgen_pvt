import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/filter/category/category_repository/category_repository.dart';
import 'package:upxgen/features/filter/category/category_model/category_response.dart';

part 'category_controller.g.dart';

/// State controller for the Category API.
///
/// Covers:
///   - [fetchCategories] → POST CatalogController/new_category
@riverpod
class CategoryController extends _$CategoryController {
  @override
  AsyncValue<CategoryResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch categories
  // ---------------------------------------------------------------------------

  /// Fetches the list of categories for the given main category and language.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(categoryControllerProvider.notifier).fetchCategories(
  ///   mainCategoryId: '1',
  ///   languageCode: 'en',
  /// );
  /// ```
  Future<void> fetchCategories({
    required String mainCategoryId,
    required String languageCode,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(categoryRepositoryProvider);
      return await repo.getNewCategories(
        mainCategoryId: mainCategoryId,
        languageCode: languageCode,
      );
    });
  }
}