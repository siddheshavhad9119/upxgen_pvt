import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/filter/district_data/district_models/district_api_response.dart';
import 'package:upxgen/features/filter/district_data/district_repository/district_repository.dart';

part 'district_controller.g.dart';

/// State controller for the Districts API.
///
/// Covers:
///   - [fetchDistricts] → GET CatalogController/new_districts
@riverpod
class DistrictController extends _$DistrictController {
  @override
  AsyncValue<DistrictApiResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch districts
  // ---------------------------------------------------------------------------

  /// Fetches the list of districts for the given state and language code.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(districtControllerProvider.notifier).fetchDistricts(
  ///   stateId: 1,
  ///   languageCode: 'en',
  /// );
  /// ```
  Future<void> fetchDistricts({
    required int stateId,
    required String languageCode,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(districtRepositoryProvider);
      return await repo.getNewDistricts(
        stateId: stateId,
        languageCode: languageCode,
      );
    });
  }
}