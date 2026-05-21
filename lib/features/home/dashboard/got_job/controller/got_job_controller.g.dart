// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'got_job_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$gotJobControllerHash() => r'9d58e3b42e6dc99ff39f757c51d5f26ddd694ece';

/// State controller for Got Job / Available Job APIs.
///
/// Covers:
///   - [fetchGotJobList]       → GET AppController/got_job_request_data
///   - [fetchHomeGotJobList]   → GET AppController/get_got_job_request_data
///   - [fetchAvailableJobList] → GET JobsController/get_job_list
///
/// Copied from [GotJobController].
@ProviderFor(GotJobController)
final gotJobControllerProvider =
    AutoDisposeNotifierProvider<
      GotJobController,
      AsyncValue<GotJobResponse?>
    >.internal(
      GotJobController.new,
      name: r'gotJobControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$gotJobControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$GotJobController = AutoDisposeNotifier<AsyncValue<GotJobResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
