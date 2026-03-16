import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/filter/state_data/state_repository/state_repository.dart';
import 'package:upxgen/features/filter/state_data/state_models/state_api_response.dart';

part 'state_controller.g.dart';

/// State controller for the States API.
///
/// Covers:
///   - [fetchStates] → GET CatalogController/new_states
@riverpod
class StateController extends _$StateController {
  @override
  AsyncValue<StateApiResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch states
  // ---------------------------------------------------------------------------

  /// Fetches the list of states for the given language code.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(stateControllerProvider.notifier)
  ///     .fetchStates(languageCode: 'en');
  /// ```
  Future<void> fetchStates({
    required String languageCode,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(stateRepositoryProvider);
      return await repo.getNewState(languageCode: languageCode);
    });
  }
}