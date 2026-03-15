import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/main_category_common/data/model/main_category_response.dart';
import 'package:upxgen/features/home/dashboard/main_category_common/data/repository/manage_main_category_repository.dart';

part 'manage_main_category_controller.g.dart';

/// State controller for the Manage Main Category API (home dashboard).
///
/// Covers:
///   - [fetchManageMainCategories] → GET CatalogController/manage_main_category
@riverpod
class ManageMainCategoryController extends _$ManageMainCategoryController {
  @override
  AsyncValue<MainCategoryResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch manage main categories
  // ---------------------------------------------------------------------------

  /// Fetches the list of manage main categories for the given language code.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(manageMainCategoryControllerProvider.notifier)
  ///     .fetchManageMainCategories(languageCode: 'en');
  /// ```
  Future<void> fetchManageMainCategories({
    required String languageCode,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(manageMainCategoryRepositoryProvider);
      return await repo.fetchManageMainCategories(
        languageCode: languageCode,
      );
    });
  }
}