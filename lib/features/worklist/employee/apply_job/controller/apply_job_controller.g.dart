// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_job_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$applyJobControllerHash() =>
    r'1c61e8a0cfdc8d45317feafdba6fd86fc71fed0f';

/// State controller for the Apply Job API.
///
/// Covers:
///   - [applyJob] → POST JobsController/apply_vacancy
///
/// Copied from [ApplyJobController].
@ProviderFor(ApplyJobController)
final applyJobControllerProvider =
    AutoDisposeNotifierProvider<
      ApplyJobController,
      AsyncValue<ApplyVacancyResponse?>
    >.internal(
      ApplyJobController.new,
      name: r'applyJobControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$applyJobControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ApplyJobController =
    AutoDisposeNotifier<AsyncValue<ApplyVacancyResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
