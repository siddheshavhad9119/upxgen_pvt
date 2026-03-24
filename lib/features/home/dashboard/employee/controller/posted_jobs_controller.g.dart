// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posted_jobs_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$postedJobsControllerHash() =>
    r'8058e6b79d8ea0154d07ddb3a84a93f24d16d1e9';

/// State controller for the Posted Job List API.
///
/// Covers:
///   - [fetchPostedJobList] → GET JobsController/new_employer_job_post_list
///
/// Copied from [PostedJobsController].
@ProviderFor(PostedJobsController)
final postedJobsControllerProvider =
    AutoDisposeNotifierProvider<
      PostedJobsController,
      AsyncValue<PostJobResponse?>
    >.internal(
      PostedJobsController.new,
      name: r'postedJobsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$postedJobsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$PostedJobsController =
    AutoDisposeNotifier<AsyncValue<PostJobResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
