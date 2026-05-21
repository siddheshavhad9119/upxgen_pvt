import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/got_job/data/repository/got_job_repository.dart';
import 'package:upxgen/features/home/dashboard/got_job/data/model/got_job_response.dart';

part 'got_job_controller.g.dart';

/// State controller for Got Job / Available Job APIs.
///
/// Covers:
///   - [fetchGotJobList]       → GET AppController/got_job_request_data
///   - [fetchHomeGotJobList]   → GET AppController/get_got_job_request_data
///   - [fetchAvailableJobList] → GET JobsController/get_job_list
@riverpod
class GotJobController extends _$GotJobController {
  @override
  AsyncValue<GotJobResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch got job list
  // ---------------------------------------------------------------------------

  /// Fetches the got job request list.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(gotJobControllerProvider.notifier).fetchGotJobList();
  /// ```
  Future<void> fetchGotJobList() async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(gotJobRepositoryProvider).getGotJobList();
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch home got job list
  // ---------------------------------------------------------------------------

  /// Fetches the home screen got job request list.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(gotJobControllerProvider.notifier).fetchHomeGotJobList();
  /// ```
  Future<void> fetchHomeGotJobList() async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(gotJobRepositoryProvider).getHomeGotJobList();
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch available job list
  // ---------------------------------------------------------------------------

  /// Fetches the available job list with filters.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(gotJobControllerProvider.notifier).fetchAvailableJobList(
  ///   userId: loginData.id,
  ///   mainCategoryId: '1',
  ///   keyword: '',
  ///   stateId: '27',
  ///   districtId: '386',
  /// );
  /// ```
  Future<void> fetchAvailableJobList({
    required String userId,
    required String mainCategoryId,
    required String keyword,
    required String stateId,
    required String districtId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(gotJobRepositoryProvider).getAvailableJobList(
        userId: userId,
        mainCategoryId: mainCategoryId,
        keyword: keyword,
        stateId: stateId,
        districtId: districtId,
      );
    });
  }
}