import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/job_post_empr/job_types/data/job_type _repository/job_types_repository.dart';
import 'package:upxgen/features/job_post_empr/job_types/data/job_type_model/job_response.dart';

part 'job_types_controller.g.dart';

/// State controller for all helper catalog/job endpoints.
///
/// Covers:
///   - [fetchJobTypes]      → GET CatalogController/new_job_types
///   - [fetchJobRole]       → GET JobsController/job_role_list
///   - [fetchExperience]    → GET CatalogController/new_experience
///   - [fetchWorkExperience]→ GET JobsController/work_experience_list
///   - [fetchCurrentYear]   → GET JobsController/current_year_list
///   - [fetchGender]        → GET CatalogController/new_gender
///   - [fetchEducation]     → GET CatalogController/new_education
///   - [fetchSalaryRange]   → GET CatalogController/new_salary_range
///   - [fetchSalaryType]    → GET CatalogController/new_salary_types
@riverpod
class JobTypesController extends _$JobTypesController {
  @override
  AsyncValue<Object?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch job types
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobTypesControllerProvider.notifier)
  ///     .fetchJobTypes(languageCode: 'en');
  /// final result = ref.watch(jobTypesControllerProvider).value as JobResponse?;
  /// ```
  Future<void> fetchJobTypes({required String languageCode}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(jobTypesRepositoryProvider).getJobTypes(
        languageCode: languageCode,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch job role
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobTypesControllerProvider.notifier).fetchJobRole();
  /// final result = ref.watch(jobTypesControllerProvider).value as JobResponse?;
  /// ```
  Future<void> fetchJobRole() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(jobTypesRepositoryProvider).getJobRole();
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch experience
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobTypesControllerProvider.notifier)
  ///     .fetchExperience(languageCode: 'en');
  /// final result = ref.watch(jobTypesControllerProvider).value as ExperienceResponse?;
  /// ```
  Future<void> fetchExperience({required String languageCode}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(jobTypesRepositoryProvider).getExperience(
        languageCode: languageCode,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch work experience
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobTypesControllerProvider.notifier).fetchWorkExperience();
  /// final result = ref.watch(jobTypesControllerProvider).value as ExperienceResponse?;
  /// ```
  Future<void> fetchWorkExperience() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(jobTypesRepositoryProvider).getWorkExperience();
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch current year
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobTypesControllerProvider.notifier).fetchCurrentYear();
  /// final result = ref.watch(jobTypesControllerProvider).value as CurrentYearResponse?;
  /// ```
  Future<void> fetchCurrentYear() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(jobTypesRepositoryProvider).getCurrentYear();
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch gender
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobTypesControllerProvider.notifier)
  ///     .fetchGender(languageCode: 'en');
  /// final result = ref.watch(jobTypesControllerProvider).value as GenderResponse?;
  /// ```
  Future<void> fetchGender({required String languageCode}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(jobTypesRepositoryProvider).getGender(
        languageCode: languageCode,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch education
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobTypesControllerProvider.notifier)
  ///     .fetchEducation(languageCode: 'en');
  /// final result = ref.watch(jobTypesControllerProvider).value as EducationResponse?;
  /// ```
  Future<void> fetchEducation({required String languageCode}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(jobTypesRepositoryProvider).getNewEducation(
        languageCode: languageCode,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch salary range
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobTypesControllerProvider.notifier).fetchSalaryRange(
  ///   salaryTypeId: 1,
  ///   languageCode: 'en',
  /// );
  /// final result = ref.watch(jobTypesControllerProvider).value as SalaryResponse?;
  /// ```
  Future<void> fetchSalaryRange({
    required int salaryTypeId,
    required String languageCode,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(jobTypesRepositoryProvider).getSalaryRange(
        salaryTypeId: salaryTypeId,
        languageCode: languageCode,
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Fetch salary type
  // ---------------------------------------------------------------------------

  /// Usage in UI:
  /// ```dart
  /// await ref.read(jobTypesControllerProvider.notifier)
  ///     .fetchSalaryType(languageCode: 'en');
  /// final result = ref.watch(jobTypesControllerProvider).value as SalaryResponse?;
  /// ```
  Future<void> fetchSalaryType({required String languageCode}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(jobTypesRepositoryProvider).getSalaryType(
        languageCode: languageCode,
      );
    });
  }
}
