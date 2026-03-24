import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/update_job_post_response.dart';
import 'package:upxgen/features/home/dashboard/employer/data/repository/update_job_post_repository.dart';

part 'update_job_post_controller.g.dart';

/// State controller for the Update Job Post API.
///
/// Covers:
///   - [updateJobPost] → POST JobsController/update_job_post
@riverpod
class UpdateJobPostController extends _$UpdateJobPostController {
  @override
  AsyncValue<UpdateJobPostResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Update job post
  // ---------------------------------------------------------------------------

  /// Updates an existing job post.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(updateJobPostControllerProvider.notifier).updateJobPost(
  ///   token: loginData.token,
  ///   body: UpdateJobPostRequest(
  ///     job_id: '23',
  ///     user_id: loginData.id,
  ///     job_role_id: '1',
  ///     title: 'Flutter Developer',
  ///     description: 'Updated description...',
  ///     location: 'Nashik',
  ///     job_type_ids: [1, 3],
  ///     company_name: 'UVK Tech',
  ///     cin_no: '',
  ///     salary_type_id: 1,
  ///     salary_range_id: 2,
  ///     salary_amount: '10000-15000',
  ///     main_category_id: '2',
  ///     categories: [CategoryVacancy(category_id: 140, vacancies: 2)],
  ///     sub_categories: [],
  ///     key_responsibilities: 'Build Flutter apps',
  ///     skill: 'Dart, Flutter',
  ///     qualification: 'B.Tech',
  ///     company_description: 'UVK Tech Pvt Ltd',
  ///     job_expiry_date: '31-12-2026',
  ///     state_id: 27,
  ///     district_id: 386,
  ///     gender_id: 0,
  ///     education_id: 2,
  ///     experience: '0-1 year',
  ///     job_post_image: '',
  ///   ),
  /// );
  /// ```
  Future<void> updateJobPost({
    required String token,
    required UpdateJobPostRequest body,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(updateJobPostRepositoryProvider).updateJobPost(
        token: token,
        body: body,
      ),
    );
  }
}