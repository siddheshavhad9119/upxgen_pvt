import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/worklist/employer/requested_jobs/data/repository/employer_worklist_repository.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/data/models/worklist_response.dart';
import 'package:upxgen/features/worklist/employee/job_list/data/models/job_list_response.dart';

part 'employer_worklist_controller.g.dart';

/// State controller for the Employer Worklist APIs.
///
/// Covers:
///   - [fetchRequestJobList] → GET  ApplicationsController/new_requested_job_list
///   - [acceptJobRequest]    → POST ApplicationsController/accept_job_request
///   - [rejectJobRequest]    → POST ApplicationsController/reject_job_request
///
/// State type is [Object?] to accommodate both [WorklistResponse]
/// and [JobListResponse] return types across methods.
@riverpod
class EmployerWorklistController extends _$EmployerWorklistController {
  @override
  AsyncValue<Object?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch requested job list
  // ---------------------------------------------------------------------------

  /// Fetches the list of job requests received by the employer.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(employerWorklistControllerProvider.notifier).fetchRequestJobList(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// final result = ref.watch(employerWorklistControllerProvider).value as WorklistResponse?;
  /// ```
  Future<void> fetchRequestJobList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref
          .read(employerWorklistRepositoryProvider)
          .getRequestJobList(
        key: key,
        iv: iv,
        userId: userId,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Accept job request
  // ---------------------------------------------------------------------------

  /// Accepts a job request from an applicant.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(employerWorklistControllerProvider.notifier).acceptJobRequest(
  ///   token: loginData.token,
  ///   receiverId: applicant.userId,
  ///   jobId: job.id,
  /// );
  /// final result = ref.watch(employerWorklistControllerProvider).value as JobListResponse?;
  /// ```
  Future<void> acceptJobRequest({
    required String token,
    required String receiverId,
    required String jobId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref
          .read(employerWorklistRepositoryProvider)
          .requestAccept(
        token: token,
        receiverId: receiverId,
        jobId: jobId,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Reject job request
  // ---------------------------------------------------------------------------

  /// Rejects a job request from an applicant.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(employerWorklistControllerProvider.notifier).rejectJobRequest(
  ///   token: loginData.token,
  ///   receiverId: applicant.userId,
  ///   jobId: job.id,
  /// );
  /// final result = ref.watch(employerWorklistControllerProvider).value as JobListResponse?;
  /// ```
  Future<void> rejectJobRequest({
    required String token,
    required String receiverId,
    required String jobId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref
          .read(employerWorklistRepositoryProvider)
          .requestReject(
        token: token,
        receiverId: receiverId,
        jobId: jobId,
      );
    });
  }
}