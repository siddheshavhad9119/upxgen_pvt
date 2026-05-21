import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/add_job_post_response.dart';
import 'package:upxgen/features/home/dashboard/employer/data/repository/add_job_post_repository.dart';

part 'add_job_post_controller.g.dart';

/// State controller for the Add Job Post API.
///
/// Covers:
///   - [addJobPost] → POST JobsController/add_job_post
@riverpod
class AddJobPostController extends _$AddJobPostController {
  @override
  AsyncValue<AddJobPostResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Add job post
  // ---------------------------------------------------------------------------

  /// Creates a new job post.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(addJobPostControllerProvider.notifier).addJobPost(
  ///   token: loginData.token,
  ///   body: AddJobPostRequest(
  ///     user_id: loginData.id,
  ///     job_role_id: '1',
  ///     title: 'Flutter Developer',
  ///     description: 'We are looking for...',
  ///     state_id: 27,
  ///     district_id: 386,
  ///     gender_id: 0,
  ///     location: 'Nashik',
  ///     job_type_ids: [1, 3],
  ///     company_name: 'UVK Tech',
  ///     cin_no: '',
  ///     salary_type_id: 1,
  ///     salary_range_id: 2,
  ///     categories: [CategoryVacancy(category_id: 140, vacancies: 2)],
  ///     main_category_id: '2',
  ///     sub_categories: [],
  ///     key_responsibilities: 'Build Flutter apps',
  ///     skill: 'Dart, Flutter',
  ///     education_id: 2,
  ///     experience: '0-1 year',
  ///     qualification: 'B.Tech',
  ///     company_description: 'UVK Tech Pvt Ltd',
  ///     job_expiry_date: '31-12-2026',
  ///     job_post_image: '',
  ///     salary_amount: '8000-12000',
  ///   ),
  /// );
  /// ```
  Future<void> addJobPost({
    required String token,
    required AddJobPostRequest body,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(addJobPostRepositoryProvider).addJobPost(
        token: token,
        body: body,
      ),
    );
  }
}