import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/worklist/employee/job_list/data/repositories/job_list_repository.dart';
import 'package:upxgen/features/worklist/employee/job_list/data/models/job_list_response.dart';

part 'job_list_controller.g.dart';

/// State controller for Job List APIs.
///
/// Covers:
///   - [fetchJobList]     → GET JobsController/job_list
///   - [fetchJobDetails]  → GET JobsController/job_details
///   - [fetchVacancyList] → GET JobsController/vacancy_list
@riverpod
class JobListController extends _$JobListController {
  @override
  AsyncValue<JobListResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch job list
  // ---------------------------------------------------------------------------

  /// Fetches the filtered job list.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobListControllerProvider.notifier).fetchJobList(
  ///   userId: loginData.id,
  ///   mainCategoryId: '1',
  ///   categoryId: [134, 140],
  ///   keyword: '',
  ///   stateId: '27',
  ///   districtId: '386',
  /// );
  /// ```
  Future<void> fetchJobList({
    required String userId,
    required String mainCategoryId,
    required List<int> categoryId,
    required String keyword,
    required String stateId,
    required String districtId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(jobListRepositoryProvider).getJobList(
        userId: userId,
        mainCategoryId: mainCategoryId,
        categoryId: categoryId,
        keyword: keyword,
        stateId: stateId,
        districtId: districtId,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch job details
  // ---------------------------------------------------------------------------

  /// Fetches the details for a specific job.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobListControllerProvider.notifier).fetchJobDetails(
  ///   jobId: '23',
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchJobDetails({
    required String jobId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(jobListRepositoryProvider).getJobDetails(
        jobId: jobId,
        userId: userId,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch vacancy list
  // ---------------------------------------------------------------------------

  /// Fetches the vacancy list for a specific job.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobListControllerProvider.notifier).fetchVacancyList(
  ///   jobId: '23',
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchVacancyList({
    required String jobId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(jobListRepositoryProvider).getVacancyList(
        jobId: jobId,
        userId: userId,
      );
    });
  }
}