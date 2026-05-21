import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/employee/data/model/post_job_response.dart';
import 'package:upxgen/features/home/dashboard/employee/data/repository/posted_jobs_repository.dart';

part 'posted_jobs_controller.g.dart';

/// State controller for the Posted Job List API.
///
/// Covers:
///   - [fetchPostedJobList] → GET JobsController/new_employer_job_post_list
@riverpod
class PostedJobsController extends _$PostedJobsController {
  @override
  AsyncValue<PostJobResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch posted job list
  // ---------------------------------------------------------------------------

  /// Fetches the employer's posted job list.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(postedJobsControllerProvider.notifier).fetchPostedJobList(
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchPostedJobList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(postedJobsRepositoryProvider).getPostedJobList(
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }
}