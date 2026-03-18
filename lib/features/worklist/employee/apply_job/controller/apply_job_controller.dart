import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/worklist/employee/apply_job/data/repository/apply_job_repository.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/data/models/worklist_response.dart';

part 'apply_job_controller.g.dart';

/// State controller for the Apply Job API.
///
/// Covers:
///   - [applyJob] → POST JobsController/apply_vacancy
@riverpod
class ApplyJobController extends _$ApplyJobController {
  @override
  AsyncValue<ApplyVacancyResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Apply for a job vacancy
  // ---------------------------------------------------------------------------

  /// Submits a job vacancy application for the given user.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(applyJobControllerProvider.notifier).applyJob(
  ///   token: loginData.token,
  ///   request: ApplyVacancyRequest(
  ///     user_id: loginData.id,
  ///     job_id: '23',
  ///     category_id: [140, 173],
  ///   ),
  /// );
  /// ```
  Future<void> applyJob({
    required String token,
    required ApplyVacancyRequest request,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(applyJobRepositoryProvider).applyJob(
        token: token,
        request: request,
      );
    });
  }
}