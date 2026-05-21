// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employer_worklist_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$employerWorklistControllerHash() =>
    r'bdc0b10e64efe0d0b2849a9df001c7e47674ba40';

/// State controller for the Employer Worklist APIs.
///
/// Covers:
///   - [fetchRequestJobList] → GET  ApplicationsController/new_requested_job_list
///   - [acceptJobRequest]    → POST ApplicationsController/accept_job_request
///   - [rejectJobRequest]    → POST ApplicationsController/reject_job_request
///
/// State type is [Object?] to accommodate both [WorklistResponse]
/// and [JobListResponse] return types across methods.
///
/// Copied from [EmployerWorklistController].
@ProviderFor(EmployerWorklistController)
final employerWorklistControllerProvider =
    AutoDisposeNotifierProvider<
      EmployerWorklistController,
      AsyncValue<Object?>
    >.internal(
      EmployerWorklistController.new,
      name: r'employerWorklistControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$employerWorklistControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$EmployerWorklistController = AutoDisposeNotifier<AsyncValue<Object?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
