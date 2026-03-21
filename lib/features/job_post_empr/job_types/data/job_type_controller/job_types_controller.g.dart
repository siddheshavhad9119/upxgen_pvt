// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_types_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$jobTypesControllerHash() =>
    r'ce996642a5ab36eb0a2509182a0ff2d336dff93e';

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
///
/// Copied from [JobTypesController].
@ProviderFor(JobTypesController)
final jobTypesControllerProvider =
    AutoDisposeNotifierProvider<
      JobTypesController,
      AsyncValue<Object?>
    >.internal(
      JobTypesController.new,
      name: r'jobTypesControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$jobTypesControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$JobTypesController = AutoDisposeNotifier<AsyncValue<Object?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
