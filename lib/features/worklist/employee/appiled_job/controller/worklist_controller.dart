import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/data/repository/worklist_repository.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/data/models/worklist_response.dart';

part 'worklist_controller.g.dart';

/// State controller for the Worklist / Applied Job List API.
///
/// Covers:
///   - [fetchApplyJobList] → GET ApplicationsController/new_applied_job_list
@riverpod
class WorklistController extends _$WorklistController {
  @override
  AsyncValue<WorklistResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch applied job list
  // ---------------------------------------------------------------------------

  /// Fetches the list of applied jobs for the given user.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(worklistControllerProvider.notifier).fetchApplyJobList(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchApplyJobList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(worklistRepositoryProvider).getApplyJobList(
        key: key,
        iv: iv,
        userId: userId,
      );
    });
  }
}