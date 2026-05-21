import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/job_response.dart';
import 'package:upxgen/features/home/dashboard/employee/data/repository/emp_dialog_repository.dart';

part 'emp_dialog_controller.g.dart';

// =============================================================================
// EmpDialogController — JobResponse endpoints
// =============================================================================

/// State controller for Employer Dialog APIs that return [JobResponse].
///
/// Covers:
///   - [fetchJobRequestDialog] → GET  AppController/get_job_request_data
///   - [offerCall]             → POST AppController/add_employer_offer_call (@FormUrlEncoded)
@riverpod
class EmpDialogController extends _$EmpDialogController {
  @override
  AsyncValue<JobResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch job request dialog
  // ---------------------------------------------------------------------------

  /// Fetches job request data for the employer dialog.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(empDialogControllerProvider.notifier)
  ///     .fetchJobRequestDialog(userId: loginData.id);
  /// ```
  Future<void> fetchJobRequestDialog({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(empDialogRepositoryProvider)
          .getJobRequestDialog(userId: userId),
    );
  }

  // ---------------------------------------------------------------------------
  // Employer offer call
  // ---------------------------------------------------------------------------

  /// Sends an offer call from employer to employee for a specific job.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(empDialogControllerProvider.notifier).offerCall(
  ///   token: loginData.token,
  ///   employerId: loginData.id,
  ///   employeeId: '42',
  ///   jobId: '23',
  /// );
  /// ```
  Future<void> offerCall({
    required String token,
    required String employerId,
    required String employeeId,
    required String jobId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(empDialogRepositoryProvider).employerOfferCall(
        token: token,
        employerId: employerId,
        employeeId: employeeId,
        jobId: jobId,
      ),
    );
  }
}

// =============================================================================
// UpdateFinalStatusController — UpdateStatusResponse endpoint
// =============================================================================

/// State controller for the Update Final Employee Status API.
///
/// Covers:
///   - [updateFinalEmployeeStatus] → POST AppController/update_final_employee_status (@Body)
@riverpod
class UpdateFinalStatusController extends _$UpdateFinalStatusController {
  @override
  AsyncValue<UpdateStatusResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Update final employee status
  // ---------------------------------------------------------------------------

  /// Updates the final status of an employee selection.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(updateFinalStatusControllerProvider.notifier).updateFinalEmployeeStatus(
  ///   token: loginData.token,
  ///   body: UpdateStatusRequest(
  ///     token: loginData.token,
  ///     employer_ids: ['4'],
  ///     employee_id: '42',
  ///     job_ids: ['23'],
  ///     action: ['selected'],
  ///   ),
  /// );
  /// ```
  Future<void> updateFinalEmployeeStatus({
    required String token,
    required UpdateStatusRequest body,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(empDialogRepositoryProvider).updateFinalEmployeeStatus(
        token: token,
        body: body,
      ),
    );
  }
}