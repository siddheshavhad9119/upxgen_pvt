import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/TAB/data/model/tab_response.dart';
import 'package:upxgen/features//home/TAB/data/repository/tab_repository.dart';

part 'tab_controller.g.dart';

/// State controller for the Tab List API.
///
/// Covers:
///   - [fetchTabName] → GET CatalogController/tab_list
@riverpod
class TabController extends _$TabController {
  @override
  AsyncValue<TabResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch tab names
  // ---------------------------------------------------------------------------

  /// Fetches the list of tab names for the given role.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(tabControllerProvider.notifier)
  ///     .fetchTabName(roleId: loginData.roleId);
  /// ```
  Future<void> fetchTabName({
    required String roleId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(tabRepositoryProvider);
      return await repo.fetchTabName(roleId: roleId);
    });
  }
}