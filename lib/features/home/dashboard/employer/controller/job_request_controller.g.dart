// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_request_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$jobRequestListControllerHash() =>
    r'9ebe1b4d80c2d3b4233b2add6c2a66235af6fe96';

/// State controller for Job Request read/fetch APIs.
///
/// Covers:
///   - [fetchJobRequestList]          → GET ApplicationsController/new_employer_job_request_list
///   - [fetchJobRequestDetails]       → GET ApplicationsController/employer_job_request_details
///   - [fetchAcceptJobRequestDetails] → GET ApplicationsController/employer_accepted_job_request_details
///
/// Copied from [JobRequestListController].
@ProviderFor(JobRequestListController)
final jobRequestListControllerProvider =
    AutoDisposeNotifierProvider<
      JobRequestListController,
      AsyncValue<JobResponse?>
    >.internal(
      JobRequestListController.new,
      name: r'jobRequestListControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$jobRequestListControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$JobRequestListController =
    AutoDisposeNotifier<AsyncValue<JobResponse?>>;
String _$jobRequestActionControllerHash() =>
    r'7ebae418e711ef2031fc854d36613ac48d206534';

/// State controller for Job Request action POST APIs.
///
/// Covers:
///   - [acceptEmployee] → POST ApplicationsController/select_employee_by_employer (@FormUrlEncoded)
///   - [rejectEmployee] → POST ApplicationsController/reject_employee_by_employer (@FormUrlEncoded)
///
/// Copied from [JobRequestActionController].
@ProviderFor(JobRequestActionController)
final jobRequestActionControllerProvider =
    AutoDisposeNotifierProvider<
      JobRequestActionController,
      AsyncValue<JobResponse?>
    >.internal(
      JobRequestActionController.new,
      name: r'jobRequestActionControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$jobRequestActionControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$JobRequestActionController =
    AutoDisposeNotifier<AsyncValue<JobResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
