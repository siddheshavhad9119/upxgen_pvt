// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_job_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$savedJobControllerHash() =>
    r'70e10d706a9e09cd24e155e45d80da1dd69a0646';

/// State controller for Saved Job APIs.
///
/// Covers:
///   - [fetchSaveJobList]    → GET  ApplicationsController/new_saved_job_list
///   - [fetchSaveJobDetails] → GET  ApplicationsController/saved_job_details
///   - [saveJob]             → POST ApplicationsController/new_save_job
///
/// State type is [Object?] to accommodate both [WorklistResponse]
/// and [JobListResponse] return types across methods.
///
/// Copied from [SavedJobController].
@ProviderFor(SavedJobController)
final savedJobControllerProvider =
    AutoDisposeNotifierProvider<
      SavedJobController,
      AsyncValue<Object?>
    >.internal(
      SavedJobController.new,
      name: r'savedJobControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$savedJobControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SavedJobController = AutoDisposeNotifier<AsyncValue<Object?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
