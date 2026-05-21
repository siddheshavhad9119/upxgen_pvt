// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'applied_job_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$appliedJobControllerHash() =>
    r'39009273047eebe770ab00430a81f37614ac5d0b';

/// State controller for the Applied Job Details API.
///
/// Covers:
///   - [fetchApplyJobDetails] → GET ApplicationsController/applied_job_details
///
/// Reuses [JobListResponse] from the job_list feature.
///
/// Copied from [AppliedJobController].
@ProviderFor(AppliedJobController)
final appliedJobControllerProvider =
    AutoDisposeNotifierProvider<
      AppliedJobController,
      AsyncValue<JobListResponse?>
    >.internal(
      AppliedJobController.new,
      name: r'appliedJobControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$appliedJobControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$AppliedJobController =
    AutoDisposeNotifier<AsyncValue<JobListResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
