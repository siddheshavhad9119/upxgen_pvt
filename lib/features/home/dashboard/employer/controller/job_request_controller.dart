import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/job_response.dart';
import 'package:upxgen/features/home/dashboard/employer/data/repository/job_request_repository.dart';

part 'job_request_controller.g.dart';

// =============================================================================
// JobRequestListController — GET read endpoints
// =============================================================================

/// State controller for Job Request read/fetch APIs.
///
/// Covers:
///   - [fetchJobRequestList]          → GET ApplicationsController/new_employer_job_request_list
///   - [fetchJobRequestDetails]       → GET ApplicationsController/employer_job_request_details
///   - [fetchAcceptJobRequestDetails] → GET ApplicationsController/employer_accepted_job_request_details
@riverpod
class JobRequestListController extends _$JobRequestListController {
  @override
  AsyncValue<JobResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobRequestListControllerProvider.notifier).fetchJobRequestList(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchJobRequestList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(jobRequestRepositoryProvider).getJobRequestList(
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobRequestListControllerProvider.notifier).fetchJobRequestDetails(
  ///   userId: loginData.id,
  ///   applyJobId: '5',
  ///   applyStatus: 'pending',
  ///   jobRequestId: '10',
  /// );
  /// ```
  Future<void> fetchJobRequestDetails({
    required String userId,
    required String applyJobId,
    required String applyStatus,
    required String jobRequestId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(jobRequestRepositoryProvider).getJobRequestDetails(
        userId: userId,
        applyJobId: applyJobId,
        applyStatus: applyStatus,
        jobRequestId: jobRequestId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobRequestListControllerProvider.notifier).fetchAcceptJobRequestDetails(
  ///   jobRequestId: '10',
  /// );
  /// ```
  Future<void> fetchAcceptJobRequestDetails({
    required String jobRequestId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(jobRequestRepositoryProvider).getAcceptJobRequestDetails(
        jobRequestId: jobRequestId,
      ),
    );
  }
}

// =============================================================================
// JobRequestActionController — POST action endpoints
// =============================================================================

/// State controller for Job Request action POST APIs.
///
/// Covers:
///   - [acceptEmployee] → POST ApplicationsController/select_employee_by_employer (@FormUrlEncoded)
///   - [rejectEmployee] → POST ApplicationsController/reject_employee_by_employer (@FormUrlEncoded)
@riverpod
class JobRequestActionController extends _$JobRequestActionController {
  @override
  AsyncValue<JobResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobRequestActionControllerProvider.notifier).acceptEmployee(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   employeeId: '42',
  ///   jobId: '23',
  /// );
  /// ```
  Future<void> acceptEmployee({
    required String token,
    required String userId,
    required String employeeId,
    required String jobId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(jobRequestRepositoryProvider).acceptSelectEmp(
        token: token,
        userId: userId,
        employeeId: employeeId,
        jobId: jobId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobRequestActionControllerProvider.notifier).rejectEmployee(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   employeeId: '42',
  ///   jobId: '23',
  /// );
  /// ```
  Future<void> rejectEmployee({
    required String token,
    required String userId,
    required String employeeId,
    required String jobId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(jobRequestRepositoryProvider).rejectEmp(
        token: token,
        userId: userId,
        employeeId: employeeId,
        jobId: jobId,
      ),
    );
  }
}