import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/employer_response.dart';
import 'package:upxgen/features/home/dashboard/employer/data/repository/employer_repository.dart';

part 'employer_controller.g.dart';

// =============================================================================
// EmployerListController — GET read endpoints
// =============================================================================

/// State controller for Employer read/fetch APIs.
///
/// Covers:
///   - [fetchAvailableEmp]         → GET JobsController/available_employee_list
///   - [fetchAvailEmp]             → GET JobsController/available_employee_list (duplicate)
///   - [fetchPostJobList]          → GET JobsController/get_employer_job_post_list
///   - [fetchJobAcceptList]        → GET ApplicationsController/new_employer_accepted_job_request_list
///   - [fetchJobDataSpinner]       → GET JobsController/get_job_data
///   - [fetchVoiceJobDataSpinner]  → GET JobsController/voice_get_job_data
///   - [fetchEmpDetails]           → GET UserProfileController/available_employee_details
///   - [fetchCategoryWiseEmp]      → GET JobsController/category_wise_employee_list
///   - [fetchJobPostStatus]        → GET JobsController/user_posted_job_status
///   - [fetchVoiceCategoryWiseEmp] → GET JobsController/voice_category_wise_employee_list
@riverpod
class EmployerListController extends _$EmployerListController {
  @override
  AsyncValue<EmployeerResponse?> build() => const AsyncValue.data(null);

  Future<void> fetchAvailableEmp({
    required String userId,
    required String mainCategoryId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(employerRepositoryProvider).getAvailableEmp(
        userId: userId,
        mainCategoryId: mainCategoryId,
      ),
    );
  }

  /// Duplicate of [fetchAvailableEmp] — same endpoint, preserved per Kotlin.
  Future<void> fetchAvailEmp({
    required String userId,
    required String mainCategoryId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(employerRepositoryProvider).getAvailEmp(
        userId: userId,
        mainCategoryId: mainCategoryId,
      ),
    );
  }

  Future<void> fetchPostJobList({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(employerRepositoryProvider)
          .getPostJobList(userId: userId),
    );
  }

  Future<void> fetchJobAcceptList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(employerRepositoryProvider).getJobAcceptList(
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }

  Future<void> fetchJobDataSpinner({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(employerRepositoryProvider)
          .getJobDataSpinner(userId: userId),
    );
  }

  Future<void> fetchVoiceJobDataSpinner({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(employerRepositoryProvider)
          .getVoiceJobDataSpinner(userId: userId),
    );
  }

  Future<void> fetchEmpDetails({
    required String userId,
    required String mentorId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(employerRepositoryProvider).getEmpDetails(
        userId: userId,
        mentorId: mentorId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(employerListControllerProvider.notifier).fetchCategoryWiseEmp(
  ///   userId: loginData.id,
  ///   jobId: '23',
  ///   mainCategoryId: '1',
  ///   categoryId: [140, 173],
  ///   stateValue: '27',
  ///   districtValue: '386',
  ///   keyword: '',
  /// );
  /// ```
  Future<void> fetchCategoryWiseEmp({
    required String userId,
    required String jobId,
    required String mainCategoryId,
    required List<int> categoryId,
    required String stateValue,    // renamed to avoid shadowing Riverpod state
    required String districtValue, // renamed to avoid shadowing
    required String keyword,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(employerRepositoryProvider).getCategoryWiseEmp(
        userId: userId,
        jobId: jobId,
        mainCategoryId: mainCategoryId,
        categoryId: categoryId,
        state: stateValue,
        district: districtValue,
        keyword: keyword,
      ),
    );
  }

  Future<void> fetchJobPostStatus({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref
          .read(employerRepositoryProvider)
          .checkJobPostStatus(userId: userId),
    );
  }

  /// Note: [categoryId] is String here (not List<Int>) — matches Kotlin exactly.
  Future<void> fetchVoiceCategoryWiseEmp({
    required String userId,
    required String jobId,
    required String mainCategoryId,
    required String categoryId, // String — not List<Int>
    required String stateValue,
    required String districtValue,
    required String keyword,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(employerRepositoryProvider).getVoiceCategoryWiseEmp(
        userId: userId,
        jobId: jobId,
        mainCategoryId: mainCategoryId,
        categoryId: categoryId,
        state: stateValue,
        district: districtValue,
        keyword: keyword,
      ),
    );
  }
}

// =============================================================================
// EmployerActionController — POST action endpoints
// =============================================================================

/// State controller for Employer action POST APIs.
///
/// Covers:
///   - [deleteJob]                  → POST JobsController/delete_job                           (@FormUrlEncoded)
///   - [addSelectedEmployees]       → POST ApplicationsController/add_select_employees_data    (@Body)
///   - [addVoiceSelectedEmployees]  → POST ApplicationsController/voice_add_select_employees_data (@Body)
@riverpod
class EmployerActionController extends _$EmployerActionController {
  @override
  AsyncValue<EmployeerResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(employerActionControllerProvider.notifier).deleteJob(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   jobId: '23',
  /// );
  /// ```
  Future<void> deleteJob({
    required String token,
    required String userId,
    required String jobId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(employerRepositoryProvider).getDeleteJobList(
        token: token,
        userId: userId,
        jobId: jobId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(employerActionControllerProvider.notifier).addSelectedEmployees(
  ///   token: loginData.token,
  ///   requestBody: EmployeerRequest(
  ///     token: loginData.token,
  ///     user_id: loginData.id,
  ///     job_id: '23',
  ///     employee_ids: ['2', '5', '9'],
  ///   ),
  /// );
  /// ```
  Future<void> addSelectedEmployees({
    required String token,
    required EmployeerRequest requestBody,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(employerRepositoryProvider).addSelectedEmployees(
        token: token,
        requestBody: requestBody,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(employerActionControllerProvider.notifier).addVoiceSelectedEmployees(
  ///   token: loginData.token,
  ///   requestBody: EmployeerRequest(
  ///     token: loginData.token,
  ///     user_id: loginData.id,
  ///     job_id: '23',
  ///     employee_ids: ['2', '5'],
  ///   ),
  /// );
  /// ```
  Future<void> addVoiceSelectedEmployees({
    required String token,
    required EmployeerRequest requestBody,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(employerRepositoryProvider).addVoiceSelectedEmployees(
        token: token,
        requestBody: requestBody,
      ),
    );
  }
}