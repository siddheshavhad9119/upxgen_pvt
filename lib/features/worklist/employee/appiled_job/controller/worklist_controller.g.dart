// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worklist_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$worklistControllerHash() =>
    r'6635a63adc76b4f989b7a27f66567db61215704b';

/// State controller for the Worklist / Applied Job List API.
///
/// Covers:
///   - [fetchApplyJobList] → GET ApplicationsController/new_applied_job_list
///
/// Copied from [WorklistController].
@ProviderFor(WorklistController)
final worklistControllerProvider =
    AutoDisposeNotifierProvider<
      WorklistController,
      AsyncValue<WorklistResponse?>
    >.internal(
      WorklistController.new,
      name: r'worklistControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$worklistControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$WorklistController =
    AutoDisposeNotifier<AsyncValue<WorklistResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
