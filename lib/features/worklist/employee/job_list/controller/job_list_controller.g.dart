// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$jobListControllerHash() => r'47c407b96ad53c3c7d2272d9bf591c8923940a6a';

/// State controller for Job List APIs.
///
/// Covers:
///   - [fetchJobList]     → GET JobsController/job_list
///   - [fetchJobDetails]  → GET JobsController/job_details
///   - [fetchVacancyList] → GET JobsController/vacancy_list
///
/// Copied from [JobListController].
@ProviderFor(JobListController)
final jobListControllerProvider =
    AutoDisposeNotifierProvider<
      JobListController,
      AsyncValue<JobListResponse?>
    >.internal(
      JobListController.new,
      name: r'jobListControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$jobListControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$JobListController = AutoDisposeNotifier<AsyncValue<JobListResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
