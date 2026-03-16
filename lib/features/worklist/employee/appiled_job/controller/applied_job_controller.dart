import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/data/repository/applied_job_repository.dart';
import 'package:upxgen/features/worklist/employee/job_list/data/models/job_list_response.dart';

part 'applied_job_controller.g.dart';

/// State controller for the Applied Job Details API.
///
/// Covers:
///   - [fetchApplyJobDetails] → GET ApplicationsController/applied_job_details
///
/// Reuses [JobListResponse] from the job_list feature.
@riverpod
class AppliedJobController extends _$AppliedJobController {
  @override
  AsyncValue<JobListResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch apply job details
  // ---------------------------------------------------------------------------

  /// Fetches the details for a specific applied job.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(appliedJobControllerProvider.notifier).fetchApplyJobDetails(
  ///   appliedJobId: '42',
  /// );
  /// ```
  Future<void> fetchApplyJobDetails({
    required String appliedJobId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(appliedJobRepositoryProvider).getApplyJobDetails(
        appliedJobId: appliedJobId,
      );
    });
  }
}