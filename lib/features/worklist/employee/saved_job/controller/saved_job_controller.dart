import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/data/models/worklist_response.dart';
import 'package:upxgen/features/worklist/employee/job_list/data/models/job_list_response.dart';
import 'package:upxgen/features/worklist/employee/saved_job/data/repository/saved_job_repository.dart';

part 'saved_job_controller.g.dart';

/// State controller for Saved Job APIs.
///
/// Covers:
///   - [fetchSaveJobList]    → GET  ApplicationsController/new_saved_job_list
///   - [fetchSaveJobDetails] → GET  ApplicationsController/saved_job_details
///   - [saveJob]             → POST ApplicationsController/new_save_job
///
/// State type is [Object?] to accommodate both [WorklistResponse]
/// and [JobListResponse] return types across methods.
@riverpod
class SavedJobController extends _$SavedJobController {
  @override
  AsyncValue<Object?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch saved job list
  // ---------------------------------------------------------------------------

  /// Fetches the list of saved jobs for the given user.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(savedJobControllerProvider.notifier).fetchSaveJobList(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// final result = ref.watch(savedJobControllerProvider).value as WorklistResponse?;
  /// ```
  Future<void> fetchSaveJobList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(savedJobRepositoryProvider).getSaveJobList(
        key: key,
        iv: iv,
        userId: userId,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch saved job details
  // ---------------------------------------------------------------------------

  /// Fetches the details of a specific saved job.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(savedJobControllerProvider.notifier).fetchSaveJobDetails(
  ///   saveJobId: '10',
  /// );
  /// final result = ref.watch(savedJobControllerProvider).value as JobListResponse?;
  /// ```
  Future<void> fetchSaveJobDetails({
    required String saveJobId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(savedJobRepositoryProvider).getSaveJobDetails(
        saveJobId: saveJobId,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Save job
  // ---------------------------------------------------------------------------

  /// Saves a job for the given user.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(savedJobControllerProvider.notifier).saveJob(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  ///   jobId: '23',
  /// );
  /// final result = ref.watch(savedJobControllerProvider).value as WorklistResponse?;
  /// ```
  Future<void> saveJob({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String jobId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(savedJobRepositoryProvider).saveJob(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
        jobId: jobId,
      );
    });
  }
}